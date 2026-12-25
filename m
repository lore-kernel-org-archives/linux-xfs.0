Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184663;
	b=p8SRph54lVB3CxJEcwd7OVDdOUs0MzZSf/ZGuouhvDjXwezBp83yyd+Z2ahPs6F1WVf9
	 bL+NBgoXUmruWXfX0can63+IXEUd3zUWIr3L+LaQq1fI54DsUUX6v6vtr+SBnddHrO4NW
	 RizBrPFQj/lXLbOHfPvC2ixZpT14e4AKBvELKtT54iuUKVwytSBIUkNc/oww2U/dxqLGz
	 avVEr8SUoVQK3juMVcEBke72sAlfzNYkQAjaWqmiubRnkbmAkWvtVqzFVRZTnA/QoBFOF
	 YSR9zHRmhmHxllmtY8Mh+B0ha+iqC4Cjn5u01mZhY5GJvOOwllVbiZu4yOCZgrv6qCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ESuTObmSNQUpzlVp2LpWPj2xVlpdf0OLfI07yfKtMq4=;
	b=2Goac73qdHcoXPEgjT6WjRNWcurCGHMP/v3tg9svMt+joTMZSh4lUvyb9tzhvACzM/K5
	 ZaRUiWkdrYIkNAxESg+0orWehdycOH/fCelLh6f/1H0QOVfSi9mlWDHomdIxPmJQNQy8h
	 YBjxViHndVi6/G+7+tV2cPQ9E8dAxef07gLErAUELw4FegtqIiOhocb/h8x+tDOSN40rc
	 RBP8jA4pmPf1o5XbiIPDi5HH9zG8F2lHvyo5FXD+lIVYDWcp/uRoDLdQUoVF86goUAn/F
	 l8t9B/EonhW7FLIdya0DPEJUwwC24E5ryJGf4iOFmal6rpaylW7eG6V9xPPLPV/Y4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NI67biRG;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8570D606A31F
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 07:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8570D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NI67biRG
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1c00498b978so1941568c88.0
        for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 23:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184661; x=1798789461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESuTObmSNQUpzlVp2LpWPj2xVlpdf0OLfI07yfKtMq4=;
        b=NI67biRGdSybsud+Yyq7EveYL3oA+rzJzKQsMMWjrDcCRzia6+lHPHwPttl1Mr+Fe5
         VstD1czLLh72y6YLcV0+VMyyFmkP2EdI4dqPyaTDiyuFZRnDd3Gjnt1bbS7rqRsWTPRL
         gVn6/fZ0Z5Lu+O9Fxc+YiD8GKGbPp9Sr/zJ+cYXIDCTHVeGOpjRpJd+VnyUq/39kv/ay
         vWSRz56q7UyJef29zrZwOo5Do+a/TRcuNFNkhXkrU+b3kGbJ3dmQ3yLCaJLzsxAThBe6
         cOGnAYmZ7MdqDh58ZkaOTjdSsleE996WDsXydLbL9Pzsqu6U9x+yrWf4D8SxyXU89SXs
         Dplw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184661; x=1798789461;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESuTObmSNQUpzlVp2LpWPj2xVlpdf0OLfI07yfKtMq4=;
        b=z18QM5P0Utl4JdCyybw9O3J1abn3aRbAAhy7vBn44e4wxOphUVjXI/FdzEO5iQnh67
         TwTaGXZG8L8fL4phF8dMxlNZC0p20z3I4SepwN00ziec30sSEY+Ja2uSWs3j0U0YkKAu
         ti8qH3fi8DMGuMr1IORHOZPgbdcds60hGbjTRV7biBORcESjspFQh6A4ilZCL6kyu1G4
         q7DEEHiw3b4XA215GXnEH14KgSnTfA0V0gxmiMZTCFlMYnuVfDuSDeFmBJZ2T4M5aWuC
         efwqSKFPePCqphnyC5YjG0z6jzUxWC6H1PDSZkWqgDhYESXRne3zSYF69/lRd0RrESEi
         eJfw==
X-Gm-Message-State: AB4q+uG367YMYL/dc6Ga56lNU/SfbkpPBbNOpf3HC54z0SRM5PVcmltU
	2/E/hxPVh4dyH0EcjHiI566F3Zfvl6+VtSKytXiFKQIe615erIRQvSYVWYMDew30
X-Gm-Gg: AZFdTZcZS5LRpvKd7GeaEEwUiO6VEpYmMx0jvK9KANizrxTFfWPqpaW66ZHJCQDVM4j
	ueeYUeAyGLwGxR7zBSH3bWsprZyqQQVFYwazzhHQrLx/he5iFFU7RQc0BVX2Tiw0wQ3z17FMQxl
	DRe5nx1KvzyNLL9CB3dhN+kDIt4ygPBbB9JpSq5rA0DHYSZKYgCrkF1pmiuVVXH1+rSmFZtABRl
	Qabhk06Kh+ASLVKFUyHyRLz0wPsQcYJv+YkRngCtLhDKtpHvJafliPdMIx5MuUmSmEYrcihCeuy
	0nRtUDnJ1FhJUOhsMiXBsxeoKmeyHm30VeRpNVpaLeMokEgzRH7vLcSU1lcnY+Dmi+uOQTrfqCJ
	+L4Gcgicyer80Gk3y13N3vpUSMgCA1QKs7OzaLUTW3zcpaqWHbnlLrSnYrd8I+Zsh67xcxfH+Np
	LFw2k3OFTEAgtOxZ+o5PxD3ZBFjQdFN6a9Epddz1JEodpAFRlJeoZoignccI6FxQrEfRCBiCJpS
	kopkFTXciEgO0FMFVquMP90RC03UuK+1WLJAIYpEYHFcA8rH8Tcoch+V+fG1WuOXOvaEfqqlRi9
	PhGsa7a1iheb2bfc+SPCwhPFC0Gh9KjpjzxtZftvbE4yeTlikpX8SWWtuvD4nPiNWVfCkxlH7YV
	dWe3Wu3sA67Gx3ou7Cm7I8EbvoCce6ZeHwqYupfr2
X-Received: by 2002:a05:701a:6945:20b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1c8aec7ae6cmr12002654c88.2.1798184661461;
        Thu, 24 Dec 2026 23:44:21 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm59731802c88.10.2026.12.24.23.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:44:20 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: check the source mapping of a reflink again under the ILOCK
Date: Fri, 25 Dec 2026 16:44:16 +0900
Message-ID: <20261225074416.2028101-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xfs_reflink_remap_blocks() reads an extent of the source file, drops the
ILOCK, and adds the extent to the destination file in a transaction after
that.  It relies on the source extents not changing in between, because
the caller holds the IOLOCK and the MMAPLOCK, and has flushed the dirty
pages.

But writeback doesn't take these locks, and a page can still get dirty,
if it was pinned with FOLL_WRITE before the flush, and is released with
unpin_user_pages_dirty_lock().  If the source file has blocks for this
range in the COW fork, writeback then replaces the old blocks, and frees
them.  The reflink increases the refcount of free space, and maps it into
the destination file.  Another file can get the same blocks.  With
rmapbt=1, XFS notices this in some cases, and shuts down:

  XFS (vdc): Internal error LEFT.rm_startblock + LEFT.rm_blockcount > bno (-117) at line 1299 of file fs/xfs/libxfs/xfs_rmap.c.  Caller xfs_rmap_convert+0x7e2/0x11a0
  XFS (vdc): Corruption of in-memory data (0x8) detected at xfs_defer_finish_noroll+0x309/0x470 (fs/xfs/libxfs/xfs_defer.c:735).  Shutting down filesystem.

This is one more case of the pattern that is described in the link below.

Lock the source and the destination in the transaction, and read the
source mapping again.  xfs_reflink_end_cow() needs the ILOCK to replace
blocks.  If the mapping has changed, start again with the current one.
Join both inodes to the transaction, because it's rolled with the locks
held.

An AI assistant was used to find the bug and to write the fix.

Link: https://lore.kernel.org/linux-xfs/20260819001442.1451892-1-dgc@kernel.org/
Fixes: 862bb360ef56 ("xfs: reflink extents from one file to another")
Cc: stable@vger.kernel.org # 4.9+
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested on mainline in VMs with a reproducer that I'll send to the
maintainer privately.  With the patch, 1200 attempts didn't hit the race,
and 400 more with lockdep didn't either.

If the source changes during a dedupe, the destination now gets the new
extents, which haven't been compared.  Pinned pages can change a source
extent in place after the comparison, too, this patch doesn't change that.

The source ILOCK is taken exclusively now, so cloning the same file many
times in parallel gets slower.

 fs/xfs/xfs_reflink.c | 128 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 118 insertions(+), 10 deletions(-)

diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fe..48ba55a560 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -33,6 +33,7 @@
 #include "xfs_rtrefcount_btree.h"
 #include "xfs_rtalloc.h"
 #include "xfs_rtgroup.h"
+#include "xfs_rtbitmap.h"
 #include "xfs_metafile.h"
 #include "xfs_errortag.h"
 #include "xfs_error.h"
@@ -995,7 +996,8 @@ xfs_reflink_end_cow(
 	 * remapping and truncate.  Reflink remapping prevents races with
 	 * writeback by taking the iolock and mmaplock before flushing
 	 * the folios and remapping, which means there won't be any further
-	 * writeback or page cache dirtying until the reflink completes.
+	 * page cache dirtying until the reflink completes, except through GUP
+	 * pins.  So it checks the source mapping again under the ILOCK.
 	 *
 	 * We should never have two threads issuing writeback for the same file
 	 * region.  There are also have post-eof checks in the writeback
@@ -1346,12 +1348,99 @@ xfs_reflink_ag_has_free_space(
 	return error;
 }
 
+/*
+ * Is this still the mapping of the source file?  The caller must hold its
+ * ILOCK.
+ */
+static int
+xfs_reflink_check_src(
+	struct xfs_inode		*src,
+	xfs_fileoff_t			srcoff,
+	const struct xfs_bmbt_irec	*dmap)
+{
+	struct xfs_bmbt_irec		imap;
+	int				nimaps = 1;
+	int				error;
+
+	error = xfs_bmapi_read(src, srcoff, dmap->br_blockcount, &imap, &nimaps,
+			0);
+	if (error)
+		return error;
+	if (imap.br_startblock != dmap->br_startblock ||
+	    imap.br_blockcount != dmap->br_blockcount ||
+	    imap.br_state != dmap->br_state)
+		return -EAGAIN;
+	return 0;
+}
+
+/*
+ * Like xfs_trans_alloc_inode() for the destination of a reflink, but also lock
+ * the source.  Both are joined to the transaction, because it will be rolled.
+ */
+static int
+xfs_reflink_remap_trans_alloc(
+	struct xfs_inode	*src,
+	struct xfs_inode	*ip,
+	unsigned int		dblocks,
+	unsigned int		rblocks,
+	struct xfs_trans	**tpp)
+{
+	struct xfs_mount	*mp = ip->i_mount;
+	struct xfs_trans	*tp;
+	bool			retried = false;
+	int			error;
+
+	if (src == ip)
+		return xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
+				rblocks, false, tpp);
+
+retry:
+	error = xfs_trans_alloc(mp, &M_RES(mp)->tr_write, dblocks,
+			xfs_extlen_to_rtxlen(mp, rblocks), 0, &tp);
+	if (error)
+		return error;
+
+	xfs_lock_two_inodes(src, XFS_ILOCK_EXCL, ip, XFS_ILOCK_EXCL);
+	xfs_trans_ijoin(tp, src, 0);
+	xfs_trans_ijoin(tp, ip, 0);
+
+	error = xfs_qm_dqattach_locked(ip, false);
+	if (error) {
+		/* Caller should have allocated the dquots! */
+		ASSERT(error != -ENOENT);
+		goto out_cancel;
+	}
+
+	error = xfs_trans_reserve_quota_nblks(tp, ip, dblocks, rblocks, false);
+	if ((error == -EDQUOT || error == -ENOSPC) && !retried) {
+		xfs_trans_cancel(tp);
+		xfs_iunlock(ip, XFS_ILOCK_EXCL);
+		xfs_iunlock(src, XFS_ILOCK_EXCL);
+		xfs_blockgc_free_quota(ip, 0);
+		retried = true;
+		goto retry;
+	}
+	if (error)
+		goto out_cancel;
+
+	*tpp = tp;
+	return 0;
+
+out_cancel:
+	xfs_trans_cancel(tp);
+	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	xfs_iunlock(src, XFS_ILOCK_EXCL);
+	return error;
+}
+
 /*
  * Remap the given extent into the file.  The dmap blockcount will be set to
  * the number of blocks that were actually remapped.
  */
 STATIC int
 xfs_reflink_remap_extent(
+	struct xfs_inode	*src,
+	xfs_fileoff_t		srcoff,
 	struct xfs_inode	*ip,
 	struct xfs_bmbt_irec	*dmap,
 	xfs_off_t		new_isize)
@@ -1399,12 +1488,10 @@ xfs_reflink_remap_extent(
 		dblocks = resblks + dmap->br_blockcount;
 		rblocks = 0;
 	}
-	error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write,
-			dblocks, rblocks, false, &tp);
+	error = xfs_reflink_remap_trans_alloc(src, ip, dblocks, rblocks, &tp);
 	if (error == -EDQUOT || error == -ENOSPC) {
 		quota_reserved = false;
-		error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write,
-				resblks, 0, false, &tp);
+		error = xfs_reflink_remap_trans_alloc(src, ip, resblks, 0, &tp);
 	}
 	if (error)
 		goto out;
@@ -1431,6 +1518,17 @@ xfs_reflink_remap_extent(
 
 	trace_xfs_reflink_remap_extent_dest(ip, &smap);
 
+	/*
+	 * The source mapping can have changed since the caller has read it.
+	 * The IOLOCK and MMAPLOCK don't keep out writeback of folios that were
+	 * dirtied through a GUP pin, and if that is a copy-on-write, the old
+	 * blocks are free now.  Check it again.  The ILOCK is held until the new
+	 * reference is committed.
+	 */
+	error = xfs_reflink_check_src(src, srcoff, dmap);
+	if (error)
+		goto out_cancel;
+
 	/*
 	 * Two extents mapped to the same physical block must not have
 	 * different states; that's filesystem corruption.  Move on to the next
@@ -1474,8 +1572,8 @@ xfs_reflink_remap_extent(
 	 * before we started.  That should have removed all the delalloc
 	 * reservations, but we code defensively.
 	 *
-	 * xfs_trans_alloc_inode above already tried to grab an even larger
-	 * quota reservation, and kicked off a blockgc scan if it couldn't.
+	 * xfs_reflink_remap_trans_alloc above already tried to grab an even
+	 * larger quota reservation, and kicked off a blockgc scan if it couldn't.
 	 * If we can't get a potentially smaller quota reservation now, we're
 	 * done.
 	 */
@@ -1557,8 +1655,10 @@ xfs_reflink_remap_extent(
 	xfs_trans_cancel(tp);
 out_unlock:
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	if (src != ip)
+		xfs_iunlock(src, XFS_ILOCK_EXCL);
 out:
-	if (error)
+	if (error && error != -EAGAIN)
 		trace_xfs_reflink_remap_extent_error(ip, error, _RET_IP_);
 	return error;
 }
@@ -1617,8 +1717,9 @@ xfs_reflink_remap_blocks(
 
 		/* Remap into the destination file at the given offset. */
 		imap.br_startoff = destoff;
-		error = xfs_reflink_remap_extent(dest, &imap, new_isize);
-		if (error)
+		error = xfs_reflink_remap_extent(src, srcoff, dest, &imap,
+				new_isize);
+		if (error && error != -EAGAIN)
 			break;
 
 		if (fatal_signal_pending(current)) {
@@ -1626,6 +1727,13 @@ xfs_reflink_remap_blocks(
 			break;
 		}
 
+		/* The source mapping has changed, look at it again. */
+		if (error == -EAGAIN) {
+			error = 0;
+			cond_resched();
+			continue;
+		}
+
 		/* Advance drange/srange */
 		srcoff += imap.br_blockcount;
 		destoff += imap.br_blockcount;

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.43.0

