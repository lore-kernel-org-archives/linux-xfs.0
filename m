Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704131;
	b=rIhos8AzVa9xbDmSq6QbJI9PAUxxjV+KPFFOl0PdKvehoiK5vuWJLsCxvRP5SiFfltW9
	 day4wwU/Th1vo2ctc1ti03Jhs7CsAcFAelxhMKMI+JBIZ+Nvn2KyEKBprKLiKLsspernT
	 sGdZs9qo0NP9Nydzyw1dR+o7n5VXvmvzT8KEzL2SXAiOAWXIt+6+N1XsCIpnLOUnwff6P
	 Do1WQoSkg7WhXRsaA3uGWc81e8Xel+a+vYal9LLqhfffNDOV3YSpkKsRpOlonxxkyxjhZ
	 3ekC0cEFDEDfu3QMbKgw16IhOIy5aMj3kSIR/xV5cSe/dZa2GyVHnzZthrYypr38jmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704131;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:X-GND-Cause:
	 X-GND-State;
	bh=Z89AKToyZimOCVc6DkJ+D8N5f6Eat4R4cuhGqfMah8o=;
	b=M6beqP5oOgIxyFfmy7uMaXxuGG5seCxh1B7vLUliR90D3Mt77d0tZ6H0Pf//2T5rmI86
	 /kOJElCMuLIfx105Rxjl3obsXO9sZedkzunn0glXuXeV0XA7Vlf8vlAdivs4+iYt8vvyp
	 PnOtBqOViYbRnPVal8kD01rQEhx442PLXl0ZbZrzfAOfXsI5hzxpvAXn4FuSAFZld/yzB
	 3bvi/Bea/nj8ho/Vsq8TuggDMnFFj4EpUY18B3iOq5WoivxtLTiyxF6q362+16QMeGqPe
	 vk8UsUP6FRQf0Tv55iGY6LknvsVRCxT/HZNkNqXI/T/1+oPt895rbevavaaHtdsNNSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=HSIOUHnQ;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3636F606A338
	for <linux-xfs@vger.kernel.org>; Sat, 19 Dec 2026 18:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3636F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=HSIOUHnQ
Received: by mail.gandi.net (Postfix) with ESMTPSA id DDAE322008;
	Sat, 19 Dec 2026 18:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797704124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z89AKToyZimOCVc6DkJ+D8N5f6Eat4R4cuhGqfMah8o=;
	b=HSIOUHnQrK3QlWqPOnTznCLxlIGqXdkPeXyotQkIsmIB8digJb7+qdQsUlN37oyGtbVr8W
	qu9IPFqIje1P3obNQ1oTPltDH63Iu96cy9G2vksPVIgOObybM/rlLRBHUtlWRE+KZbEZkO
	J34cGGOkkWmq+CaYz7/TSoc+MoEqraDcGCFgnB0jAMRVj04FqmjyRoDK1L7HAdn3I6fnST
	Q05qzZOkfjC9w/e/SELlHIXNhW7HTys0K/RFVWGFU7N/J9+azDPIk7NCUkekmCcVOWnsms
	oO3uGL5ntTteBt9D2O+fGTDdztaDZcaOVXJp6XYB2xoeHbwCd4sprUJ3opqivg==
From: Patrick Boettcher <p@yai.se>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	Jerome Bertorelle <jerome.bertorelle@vsora.com>,
	Dave Chinner <dgc@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: [PATCH v2 2/2] xfs: attach dquots before joining repair temporary files
Date: Sat, 19 Dec 2026 19:15:05 +0100
Message-ID: <30e0b6302a09338bf72f260f69e465a0bdb37955.1797702462.git.p@yai.se>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702462.git.p@yai.se>
References: <20261215231734.1290225-1-p@yai.se> <cover.1797702462.git.p@yai.se>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-GND-Sasl: p@yai.se
X-GND-Score: -100
X-GND-Cause: dmFkZTERIxCjxsBuip0uYY2Vfll8uN/DLJ/J1hG8gABFrTA7SODlTVpHkk1xF0PGHa1gUwoZD6FzP+SaHIfagOrzV09LetooqCDNteo3mYQH3hF1vApLSyh5WN/CeVdE++1Lm5O4OtQb32a2HhlPaztVmaLtLelF1bsvUtw8YmyzJtKosjrPe0UT1HfSMvuW/eXxPQI/Zf3v9lK06kpzrFJpWY5HQZiLUODvEmaRQSDX9zGpcRLsKYC8NS0tLJCIAsy82NhPL4407sRFDg8qOEEuNuPHxTuGc6ctBbNsvlsCCD4eEP2i0X+a+fxXAeZB5iKYEXW39UNl51ezQBvyhQOzQPIeRImub7k6512lB7mhpyAeI7IKc1oAGNjZ/sZ6l8uvLLKT8WWxFlDYlrJHFyK441wKjzztSXntVvmBRCfGx668Tif5TnG18bl/JA7up1gJX+XhSkxW/J94Rkuwh50RheaDM3jZVQDzo4Rmpxakp449+Uka8q4z7sMKFiovkgR9jbIcfAB7C2xB/DCcTWzrTJA3fpbSV11H7pNUTa9xOsXkpaC+yvXguyPDVtTXvaYJgvILvwWw4DCQfTariPP+5LMqcXcZKSXmuFS7wFtKrimlDB5Zfscnv/Er5MHBd1U3ThACPLBiaioxMuyiWIvzIBSgB7e+yzNzVnl6weUOng6crQ
X-GND-State: clean

Online repair has the same ordering problem as the transaction
allocation helpers: xrep_tempfile_remove_metadir() joins the temporary
file to a transaction and then attaches its dquots, which can cycle the
ILOCK of the joined inode.

The inode is still a metadata directory inode before the transaction, so
the inode based attach helpers do nothing for it.  Look the dquots up by
id before allocating the transaction and attach them with
xfs_qm_vop_create_dqattach(), which also accounts the inode.

xrep_tempfile_adjust_directory_tree() relies on the dquots that were
attached when the file was created.  Attach them explicitly before
joining the inode.

Fixes: 9dc31acb01a1 ("xfs: move repair temporary files to the metadata directory tree")
Cc: stable@vger.kernel.org
Signed-off-by: Jérôme Bertorelle <jerome.bertorelle@vsora.com>
Signed-off-by: Patrick Boettcher <p@yai.se>
---
 fs/xfs/scrub/tempfile.c | 98 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 87 insertions(+), 11 deletions(-)

diff --git a/fs/xfs/scrub/tempfile.c b/fs/xfs/scrub/tempfile.c
index 6340afcc22cf..e606d7865c25 100644
--- a/fs/xfs/scrub/tempfile.c
+++ b/fs/xfs/scrub/tempfile.c
@@ -14,6 +14,8 @@
 #include "xfs_inode.h"
 #include "xfs_ialloc.h"
 #include "xfs_quota.h"
+#include "xfs_dquot_item.h"
+#include "xfs_dquot.h"
 #include "xfs_bmap.h"
 #include "xfs_bmap_btree.h"
 #include "xfs_trans_space.h"
@@ -219,6 +221,15 @@ xrep_tempfile_adjust_directory_tree(
 	xfs_ilock(sc->tempip, XFS_IOLOCK_EXCL);
 	sc->temp_ilock_flags |= XFS_IOLOCK_EXCL;
 
+	/*
+	 * xrep_tempfile_create attached the dquots and we hold the inode, so
+	 * they should still be attached.  Make sure of it before joining the
+	 * inode, because attaching the dquots can cycle the ILOCK.
+	 */
+	error = xfs_qm_dqattach(sc->tempip);
+	if (error)
+		goto out_iolock;
+
 	error = xchk_trans_alloc(sc, 0);
 	if (error)
 		goto out_iolock;
@@ -243,6 +254,67 @@ xrep_tempfile_adjust_directory_tree(
 	return error;
 }
 
+#ifdef CONFIG_XFS_QUOTA
+/*
+ * Look up the dquots that the temporary file will be charged to once it
+ * leaves the metadata directory tree.  It is still a metadir file, so the
+ * inode-based attach functions do not apply; look them up by id before the
+ * transaction, so that no ILOCK is dropped while the inode is joined.  The
+ * ids cannot change: the file is private, xfs_metafile_set_iflag set its
+ * uid and gid to root, and we hold its IOLOCK.
+ */
+STATIC int
+xrep_tempfile_get_dquots(
+	struct xfs_scrub	*sc,
+	struct xfs_dquot	**udqpp,
+	struct xfs_dquot	**gdqpp,
+	struct xfs_dquot	**pdqpp)
+{
+	struct xfs_mount	*mp = sc->mp;
+	struct xfs_inode	*ip = sc->tempip;
+	int			error;
+
+	*udqpp = *gdqpp = *pdqpp = NULL;
+
+	if (XFS_IS_UQUOTA_ON(mp)) {
+		error = xfs_qm_dqget(mp, i_uid_read(VFS_I(ip)),
+				XFS_DQTYPE_USER, true, udqpp);
+		if (error)
+			goto out_rele;
+	}
+	if (XFS_IS_GQUOTA_ON(mp)) {
+		error = xfs_qm_dqget(mp, i_gid_read(VFS_I(ip)),
+				XFS_DQTYPE_GROUP, true, gdqpp);
+		if (error)
+			goto out_rele;
+	}
+	if (XFS_IS_PQUOTA_ON(mp)) {
+		error = xfs_qm_dqget(mp, ip->i_projid, XFS_DQTYPE_PROJ, true,
+				pdqpp);
+		if (error)
+			goto out_rele;
+	}
+	return 0;
+
+out_rele:
+	xfs_qm_dqrele(*udqpp);
+	xfs_qm_dqrele(*gdqpp);
+	*udqpp = *gdqpp = NULL;
+	return error;
+}
+#else
+static inline int
+xrep_tempfile_get_dquots(
+	struct xfs_scrub	*sc,
+	struct xfs_dquot	**udqpp,
+	struct xfs_dquot	**gdqpp,
+	struct xfs_dquot	**pdqpp)
+{
+	*udqpp = *gdqpp = *pdqpp = NULL;
+	return 0;
+}
+#endif /* CONFIG_XFS_QUOTA */
+
 /*
  * Remove this temporary file from the metadata directory tree so that it can
  * be inactivated the normal way.
@@ -251,6 +323,7 @@ STATIC int
 xrep_tempfile_remove_metadir(
 	struct xfs_scrub	*sc)
 {
+	struct xfs_dquot	*udqp, *gdqp, *pdqp;
 	int			error;
 
 	if (!sc->tempip || !xfs_is_metadir_inode(sc->tempip))
@@ -263,30 +336,33 @@ xrep_tempfile_remove_metadir(
 	xfs_ilock(sc->tempip, XFS_IOLOCK_EXCL);
 	sc->temp_ilock_flags |= XFS_IOLOCK_EXCL;
 
-	error = xchk_trans_alloc(sc, 0);
+	error = xrep_tempfile_get_dquots(sc, &udqp, &gdqp, &pdqp);
 	if (error)
 		goto out_iolock;
 
+	error = xchk_trans_alloc(sc, 0);
+	if (error)
+		goto out_dqrele;
+
 	xrep_tempfile_ilock(sc);
 	xfs_trans_ijoin(sc->tp, sc->tempip, 0);
 
 	xfs_metafile_clear_iflag(sc->tp, sc->tempip);
 
-	/* Non-metadir files are accounted in quota, so bump bcount/icount */
-	error = xfs_qm_dqattach_locked(sc->tempip, false);
-	if (error)
-		goto out_cancel;
-
-	xfs_trans_mod_dquot_byino(sc->tp, sc->tempip, XFS_TRANS_DQ_ICOUNT, 1L);
+	/*
+	 * Non-metadir files are accounted in quota: attach the dquots and bump
+	 * icount, then bcount.
+	 */
+	xfs_qm_vop_create_dqattach(sc->tp, sc->tempip, udqp, gdqp, pdqp);
 	xfs_trans_mod_dquot_byino(sc->tp, sc->tempip, XFS_TRANS_DQ_BCOUNT,
 			sc->tempip->i_nblocks);
 	error = xrep_trans_commit(sc);
-	goto out_ilock;
 
-out_cancel:
-	xchk_trans_cancel(sc);
-out_ilock:
 	xrep_tempfile_iunlock(sc);
+out_dqrele:
+	xfs_qm_dqrele(udqp);
+	xfs_qm_dqrele(gdqp);
+	xfs_qm_dqrele(pdqp);
 out_iolock:
 	xrep_tempfile_iounlock(sc);
 	return error;
-- 
2.55.0

