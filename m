Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704131;
	b=aK4tx31n0zyc0BR+rYfpDHkkYX5Gj1AmiJm8VUC0yuPTM7SbmBeRskgeaDH4U22qQhyp
	 XFtKwyS4IEFTJJFw+kr+Qk2J3/KO9/3vWjx2BMXrw71UIKenYvqmN+n/FG5EWnTEl/AaU
	 s7hnt8fvgWPLvy3lrQgWzjynZTwn6Gs8wmr0GQugA9sBfsuuGGKu8a+nCBjyiopz888Zw
	 O4qesskNhXq7eymRjC32BdWKZxQCN4CmUN5lyp7RkifZXBuSkYijplmaE9I5Csq78SOrs
	 wT8q8hcKbG44ayw+6Ti1QPZ/mdbaDl4vVFPHKS5C9CCakyHud9GQTzWIA787kzD1NkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704131;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-GND-Sasl:X-GND-Score:X-GND-Cause:
	 X-GND-State;
	bh=GoAgZkkVoR2qsI2eHmjr4Jt5EHmk9UUp4KIGMB3rxHQ=;
	b=OK0N01zSXkbdBHkItPUPA7NXhsxHu2C/PHMSYXgu3QuhWbLTQCDv3vfC2y2xLvbfB5p6
	 7+PqdEYpxQ3r3vRp5OlWseM6ybdgsybxB3U783kDeITe0SB4U/ud3UHK6YHIR3Hy3Poie
	 J42xzemA9LUZOSyWZVmMpNW3QxIQ0gXAHTDlR8tBktMpQbbNfSFvZ/1vra2SX2LK5RxZe
	 sPMZKNA0nY0INbmc7tsbHNsLc91p40tFEGZNCc0kfkFebJgrEXs+Qxkj4i6vq5p3W2CFW
	 jcPI6fLP0NJ9pgGDpCMC4f1qoJpPu7SuVeHIXyCWfAHsosQ/mX4Kge0UZisjnQ8/X/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=IrNCLGbV;
	arc=none smtp.remote-ip=217.70.183.195
Received: from relay3-d.mail.gandi.net (relay3-d.mail.gandi.net [217.70.183.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66726606A687
	for <linux-xfs@vger.kernel.org>; Sat, 19 Dec 2026 18:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66726606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=IrNCLGbV
Received: by mail.gandi.net (Postfix) with ESMTPSA id 9B18022007;
	Sat, 19 Dec 2026 18:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797704123;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GoAgZkkVoR2qsI2eHmjr4Jt5EHmk9UUp4KIGMB3rxHQ=;
	b=IrNCLGbVaT8gy7oe7CfvHwOBS7sf04O/xro85546xhyJrb3dQYwslPvOooJ0Jn10q9FE0h
	5pLjYDhVvV3a4VlPR//aEtblu4bLXggYNKCrcPLumMF3xE3pPHlp/pnu7QKgkMqRj8aS2k
	kCGBMhiy6mqXzoUQQXMZ7lyhf+r0ATg7FPLOP4Y+RdpQ2gOdyxxV69q4q6RjCdMe45s3wR
	D2FHUp2nrHTeujhHuQP6Mf64WZCFM+nvNFnFEKmYy04tjFOpXy5TwEjvV8xgKO+CUSRl2/
	eFYHVKyVZ9n90Wg/Uohy03pZMI/jgoCPX0f09sx2i2yt9Fy4cBA1xZV9RIfHYQ==
From: Patrick Boettcher <p@yai.se>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	Jerome Bertorelle <jerome.bertorelle@vsora.com>,
	Dave Chinner <dgc@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: [PATCH v2 1/2] xfs: prevent adding the same inode to different transactions
Date: Sat, 19 Dec 2026 19:15:04 +0100
Message-ID: <4b690882fd86797231dbc9c1cc5efb06bdaf73ce.1797702462.git.p@yai.se>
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
X-GND-Cause: dmFkZTERIxCjxsBuip0uYY2Vfll8uN/DLJ/J1hG8gABFrTA7SODlTVpHkk1xF0PGHa1gUwoZD6FzP+SaHIfagOrzV09LetooqCDNteo3mYQH3hF1vApLSyh5WN/CeVdE++1Lm5O4OtQb32a2HhlPaztVmaLtLelF1bsvUtw8YmyzJtKosjrPe0UT1HfSMvuW/eXxPQI/Zf3v9lK06kpzrFJpWY5HQZiLUODvEmaRQSDX9zGpcRLsKYC8NS0tLJCIAsy82NhPL4407sRFDg8qOEEuNuPHxTuGc6ctBbNsvlsCCD4eEP2i0X+a+fxXAeZB5iKYEXW39UNl51ezQBvyhQOzQPIehytgXUSd8TTAwgonJmT0lwzcA/BbXQIF07eLsNKB7FEdohkPj3Xz8/fonzeBxsE4b3LwLAwR7WjJ/PPYVtCaTofz7cNjsypGErLuQJ9UGCjgRx90RjeCrtcSWxrgccxUQTn9aVUMBqHbYtqaiEu7sDmfEM/HP29OBHDNtP26V+RvNHII3IHxd4aDZUaIOcattYPpX4ZWFQxpatxzPhGwwKtkPMsXliKxKGF6CXRgg2CJ0PaqcJIeLiyhglxzZx9mv1bDM+Nu4GBRtjBBzHnh9O5yeaDm0n4QXIVjZqtLuyyUheZhp1ZyYTVeTaECdXbwNHbniGJY8oCSyI8VgJ96EA
X-GND-State: clean

In some circumstances two racing threads can add the same inode log
item to two different transactions at the same time.  This corrupts the
item list of one of the transactions and can end in a livelock.

xfs_trans_alloc_inode(), xfs_trans_alloc_ichange() and
xfs_trans_alloc_dir() join the inode to the new transaction and then
attach its dquots, which can cycle the ILOCK.  Attach the dquots first
and join the inode afterwards.

xfs_trans_alloc_dir() locks two inodes.  Attach the dquots of both
before taking the ILOCKs, so that the ILOCK of one inode is not cycled
while the other one is held.

Fixes: 3a1af6c317d0 ("xfs: refactor common transaction/inode/quota allocation idiom")
Fixes: 7317a03df703 ("xfs: refactor inode ownership change transaction/inode/quota allocation idiom")
Fixes: 871b9316e7a7 ("xfs: reserve quota for dir expansion when linking/unlinking files")
Cc: stable@vger.kernel.org
Signed-off-by: Jérôme Bertorelle <jerome.bertorelle@vsora.com>
Signed-off-by: Patrick Boettcher <p@yai.se>
---
 fs/xfs/xfs_trans.c | 43 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/fs/xfs/xfs_trans.c b/fs/xfs/xfs_trans.c
index 973e82e1e323..01e6e8b7d803 100644
--- a/fs/xfs/xfs_trans.c
+++ b/fs/xfs/xfs_trans.c
@@ -1092,8 +1092,11 @@ xfs_trans_alloc_inode(
 		return error;
 
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
-	xfs_trans_ijoin(tp, ip, 0);
 
+	/*
+	 * Attaching the dquots can cycle the ILOCK, so do it before the inode
+	 * is joined to the transaction.
+	 */
 	error = xfs_qm_dqattach_locked(ip, false);
 	if (error) {
 		/* Caller should have allocated the dquots! */
@@ -1101,6 +1104,8 @@ xfs_trans_alloc_inode(
 		goto out_cancel;
 	}
 
+	xfs_trans_ijoin(tp, ip, 0);
+
 	error = xfs_trans_reserve_quota_nblks(tp, ip, dblocks, rblocks, force);
 	if ((error == -EDQUOT || error == -ENOSPC) && !retried) {
 		xfs_trans_cancel(tp);
@@ -1273,18 +1278,25 @@ xfs_trans_alloc_ichange(
 		return error;
 
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
-	xfs_trans_ijoin(tp, ip, XFS_ILOCK_EXCL);
-
-	if (xfs_is_metadir_inode(ip))
-		goto out;
 
+	/*
+	 * Attaching the dquots can cycle the ILOCK, so do it before the inode
+	 * is joined to the transaction.  This is a no-op for metadir inodes.
+	 */
 	error = xfs_qm_dqattach_locked(ip, false);
 	if (error) {
 		/* Caller should have allocated the dquots! */
 		ASSERT(error != -ENOENT);
-		goto out_cancel;
+		xfs_trans_cancel(tp);
+		xfs_iunlock(ip, XFS_ILOCK_EXCL);
+		return error;
 	}
 
+	xfs_trans_ijoin(tp, ip, XFS_ILOCK_EXCL);
+
+	if (xfs_is_metadir_inode(ip))
+		goto out;
+
 	/*
 	 * For each quota type, skip quota reservations if the inode's dquots
 	 * now match the ones that came from the caller, or the caller didn't
@@ -1383,6 +1395,19 @@ xfs_trans_alloc_dir(
 	bool			retried = false;
 	int			error;
 
+	/*
+	 * Attaching the dquots can cycle the ILOCK.  Do it before taking both
+	 * ILOCKs, so that neither is cycled while the other is held or while
+	 * the inodes are joined.  The dquots stay attached, so the locked
+	 * attach calls below find them.
+	 */
+	error = xfs_qm_dqattach(dp);
+	if (error)
+		return error;
+	error = xfs_qm_dqattach(ip);
+	if (error)
+		return error;
+
 retry:
 	*nospace_error = 0;
 	resblks = *dblocks;
@@ -1397,9 +1422,6 @@ xfs_trans_alloc_dir(
 
 	xfs_lock_two_inodes(dp, XFS_ILOCK_EXCL, ip, XFS_ILOCK_EXCL);
 
-	xfs_trans_ijoin(tp, dp, 0);
-	xfs_trans_ijoin(tp, ip, 0);
-
 	error = xfs_qm_dqattach_locked(dp, false);
 	if (error) {
 		/* Caller should have allocated the dquots! */
@@ -1414,6 +1436,9 @@ xfs_trans_alloc_dir(
 		goto out_cancel;
 	}
 
+	xfs_trans_ijoin(tp, dp, 0);
+	xfs_trans_ijoin(tp, ip, 0);
+
 	if (resblks == 0)
 		goto done;
 
-- 
2.55.0

