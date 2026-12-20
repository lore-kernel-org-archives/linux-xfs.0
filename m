Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753185;
	b=PoG652suAFkJbOrsR3H62a/U5jLm204Yo7nuJIZtRjsx0BDmFecaXGo+sAOET4KtIati
	 TPygTqZrpl5gO6qfdfLvTV3OR9uAhnIxHeVYN4owmA6ExmFLatREmhQKEQtRLGq8rqHjo
	 7lkq6YGKfWqG0DKYR0XCDrH3vQ26Hh4XSUubHcpSVo7IsLjY9MgRrFiGaZAgtOB7ghXsd
	 zu9lkl5bMQ4tu4xvlyvR0KyU/jkVuwn6inuDMg3CAErkN7HlYr+uxExVLJh1BB2tXZhGY
	 nikXesLkAY4LjAHpLdCwN7S+sbcQzQhljdmdTXLuKO9vkG7EOGwEi3ZK33D1yIolSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753185;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=SaicFfmKf/HdybucA/D0e0RowFTFZQL6AiqJmfCkw1Q=;
	b=4kN6ETZHDpuEe+LfiiCti/WDOCNuuULOkkIbev9ylwCAE9h6semy/1Sxc1Xpy1YM1vXR
	 s4Zr8yyixLORDLduvm7/fCZ4b8kJqOCaq2RcN2/nvPWVSGtXe0BMVrOVWyvQ10egeF/ii
	 scW3pXn2tleYsRhsHeEUHytE6RP1NdFGOQHk/nldHQdCsjmmgKimkwEgAm7zONbEd8Mwv
	 cDB2GVdalQ2XMXZmhEddQe7JzRvHcmDZ0X51EDk+5DPliEFLT4qVTbYeJy0TkIs/jfXC/
	 pySCgZ7+XHj/0dwWbrFl7jLLRAMlkoCM+gfiDlhaYWKibMsXnODrza9ivCJ9psqAdrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=J0iKoBnE;
	arc=none smtp.remote-ip=111.202.70.124
Received: from mx9.didiglobal.com (mx9.didiglobal.com [111.202.70.124])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 8A659606A31A
	for <linux-xfs@vger.kernel.org>; Sun, 20 Dec 2026 07:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A659606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=J0iKoBnE
Received: from mail.didiglobal.com (unknown [10.79.65.20])
	by mx9.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 206CB181E383E9;
	Sun, 20 Dec 2026 15:52:43 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ02-ACTMBX-02.didichuxing.com (10.79.65.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Sun, 20 Dec 2026 15:52:42 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Sun, 20 Dec 2026 15:52:41 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.65.20
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Carlos Maiolino <cem@kernel.org>
CC: <linux-xfs@vger.kernel.org>
Subject: [PATCH v1] xfs: skip inode flush on project quota ENOSPC
Date: Sun, 20 Dec 2026 15:52:27 +0800
Message-ID: <20261220075227.89696-1-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.54.0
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
Content-Type: text/plain
X-ClientProxiedBy: BJ03-PUBMBX-01.didichuxing.com (10.79.71.11) To
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1797753165;
	bh=SaicFfmKf/HdybucA/D0e0RowFTFZQL6AiqJmfCkw1Q=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=J0iKoBnEmwaRA++KOQl/AEH5Nse/dydVPYmzI50/4jdUQPbReTrCPkk5yqD1gpm46
	 MbOLOxxM5ZHmA4YnpjeidVy53KRkBJVATcGTelhwlq2qQh0ZV3RuirnKOdd/6ADRl9
	 AXGpkuEfWP4l3jU+YgQljbxJAdN3xdVo/JVWlMxg=

XFS returns ENOSPC when a project runs out of quota.  On a buffered
write, xfs_file_buffered_write() interprets this as a shortage of free
blocks and calls xfs_flush_inodes() before an unfiltered blockgc scan.
A single project at its limit can therefore force writeback of dirty
data belonging to unrelated projects on every failed write.

Record a project quota failure at the point where the quota reservation
fails.  Looking up quota usage after the write can race with other
reservations and frees.  The amount of free space in the filesystem
also cannot tell us which reservation failed.

Pass that information back through the iomap iterator's private data.
Only report the final reservation failure, since dropping speculative
preallocation can make a quota reservation succeed and expose a real
space shortage.  Include the transaction reservations for data and CoW
extents when an extent size hint bypasses delayed allocation.

Use the existing EDQUOT recovery path for project quota failures.
Zoned buffered writes already return quota errors without a writeback
retry.  Preserve ENOSPC for project quotas, EDQUOT for user and group
quotas, and the existing writeback retry for filesystem ENOSPC.

Link: https://lore.kernel.org/linux-xfs/20240104062248.3245102-1-wenjian1@xiaomi.com/
Link: https://lore.kernel.org/linux-xfs/20240109061442.GD722975@frogsfrogsfrogs/
Signed-off-by: Kunhai Dai <daikunhai@didiglobal.com>
---
This follows up on Jian Wen's buffered write series.  It keeps the
existing quota error codes and records the source of ENOSPC separately.

Tested on UML with and without this patch on the same base.  On a
2 GiB XFS loop image, fill project A to its 16 MiB hard limit, dirty
one block in project B, then issue a 4 KiB buffered write to A.  Check
B with FIEMAP without FIEMAP_FLAG_SYNC and trace work queued by the
writer and the filters passed to xfs_blockgc_free_space().

For ordinary writes, writes with an extent size hint, and CoW writes
with and without a hint, both kernels retried once and returned ENOSPC.
Before the patch, each write queued xfs_flush_inodes_worker once and
ran one unfiltered blockgc scan.  After the patch, neither occurred
and B retained its delayed allocation.  The synchronous scan used the
union of the user, group and project filters, including project A.

With the filesystem full and quota available, both kernels queued
writeback, ran an unfiltered scan and retried once.  User and group
quota failures still returned EDQUOT.  Short writes and writes within
quota returned the same byte counts.

xfstests xfs/508, generic/603, xfs/014 and generic/224 passed on both
kernels.  On the patched kernel the quota group had 56 passes, 13
skips and one failure.  xfs/515 produced identical failures on both
kernels due to a missing xfs_quota man page.  The enospc group had
23 passes and 3 skips.  Zoned writes were not exercised.

OpenAI Codex helped review Jian Wen's series and the discussion,
reproduce the issue, and draft the patch, test script and changelog.

 fs/xfs/libxfs/xfs_trans.h | 17 ++++++++--
 fs/xfs/xfs_file.c         | 36 +++++++++++++---------
 fs/xfs/xfs_iomap.c        | 65 +++++++++++++++++++++++++++++----------
 fs/xfs/xfs_iomap.h        |  8 ++++-
 fs/xfs/xfs_pnfs.c         |  2 +-
 fs/xfs/xfs_reflink.c      | 12 +++++---
 fs/xfs/xfs_reflink.h      |  2 +-
 fs/xfs/xfs_trans.c        | 13 ++++++--
 8 files changed, 111 insertions(+), 44 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_trans.h b/fs/xfs/libxfs/xfs_trans.h
index b0c7724d06196a8332b13bf82068f3aa42567507..f85c12015220195f42230abbcaf3a27aaad056b1 100644
--- a/fs/xfs/libxfs/xfs_trans.h
+++ b/fs/xfs/libxfs/xfs_trans.h
@@ -248,9 +248,9 @@ extern struct kmem_cache	*xfs_trans_cache;
 
 struct xfs_dquot;
 
-int xfs_trans_alloc_inode(struct xfs_inode *ip, struct xfs_trans_res *resv,
+int __xfs_trans_alloc_inode(struct xfs_inode *ip, struct xfs_trans_res *resv,
 		unsigned int dblocks, unsigned int rblocks, bool force,
-		struct xfs_trans **tpp);
+		struct xfs_trans **tpp, bool *pquota_enospc);
 int xfs_trans_reserve_more_inode(struct xfs_trans *tp, struct xfs_inode *ip,
 		unsigned int dblocks, unsigned int rblocks, bool force_quota);
 int xfs_trans_alloc_icreate(struct xfs_mount *mp, struct xfs_trans_res *resv,
@@ -264,6 +264,19 @@ int xfs_trans_alloc_dir(struct xfs_inode *dp, struct xfs_trans_res *resv,
 		struct xfs_inode *ip, unsigned int *dblocks,
 		struct xfs_trans **tpp, int *nospace_error);
 
+static inline int
+xfs_trans_alloc_inode(
+	struct xfs_inode	*ip,
+	struct xfs_trans_res	*resv,
+	unsigned int		dblocks,
+	unsigned int		rblocks,
+	bool			force,
+	struct xfs_trans	**tpp)
+{
+	return __xfs_trans_alloc_inode(ip, resv, dblocks, rblocks, force,
+			tpp, NULL);
+}
+
 static inline void
 xfs_trans_cancel(
 	struct xfs_trans	*tp)
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f7e474161c224ceca6b6846adc7cc1bfe7676fa3..093d1cdb3efe02661277bf0a1ff0ca877fea54c3 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1044,6 +1044,7 @@ xfs_file_buffered_write(
 	struct xfs_inode	*ip = XFS_I(inode);
 	ssize_t			ret;
 	bool			cleared_space = false;
+	struct xfs_write_ctx	ctx = { };
 	unsigned int		iolock;
 
 write_retry:
@@ -1059,26 +1060,30 @@ xfs_file_buffered_write(
 	trace_xfs_file_buffered_write(iocb, from);
 	ret = iomap_file_buffered_write(iocb, from,
 			xfs_buffered_write_iomap_next, &xfs_iomap_write_ops,
-			NULL);
+			&ctx);
+
+	if (ret >= 0 || cleared_space)
+		goto out;
 
 	/*
-	 * If we hit a space limit, try to free up some lingering preallocated
-	 * space before returning an error. In the case of ENOSPC, first try to
-	 * write back all dirty inodes to free up some of the excess reserved
-	 * metadata space. This reduces the chances that the eofblocks scan
-	 * waits on dirty mappings. Since xfs_flush_inodes() is serialized, this
-	 * also behaves as a filter to prevent too many eofblocks scans from
-	 * running at the same time.  Use a synchronous scan to increase the
-	 * effectiveness of the scan.
+	 * Project quota failures also return ENOSPC.  Use the result of
+	 * the reservation to select quota reclaim before retrying.
 	 */
-	if (ret == -EDQUOT && !cleared_space) {
+	if (ret == -EDQUOT || (ret == -ENOSPC && ctx.pquota_enospc)) {
 		xfs_iunlock(ip, iolock);
 		xfs_blockgc_free_quota(ip, XFS_ICWALK_FLAG_SYNC);
 		cleared_space = true;
 		goto write_retry;
-	} else if (ret == -ENOSPC && !cleared_space) {
+	}
+
+	if (ret == -ENOSPC) {
 		struct xfs_icwalk	icw = {0};
 
+		/*
+		 * Write back dirty inodes to free excess metadata reservations
+		 * and avoid waiting on dirty mappings in the eofblocks scan.
+		 * Serializing writeback also limits concurrent scans.
+		 */
 		cleared_space = true;
 		xfs_flush_inodes(ip->i_mount);
 
@@ -1110,6 +1115,7 @@ xfs_file_buffered_write_zoned(
 	unsigned int		iolock = XFS_IOLOCK_EXCL;
 	bool			cleared_space = false;
 	struct xfs_zone_alloc_ctx ac = { };
+	struct xfs_write_ctx	ctx = { .ac = &ac };
 	ssize_t			ret;
 
 	ret = xfs_zoned_write_space_reserve(mp, iocb, from, XFS_ZR_GREEDY, &ac);
@@ -1140,8 +1146,8 @@ xfs_file_buffered_write_zoned(
 	trace_xfs_file_buffered_write(iocb, from);
 	ret = iomap_file_buffered_write(iocb, from,
 			xfs_buffered_write_iomap_next, &xfs_iomap_write_ops,
-			&ac);
-	if (ret == -ENOSPC && !cleared_space) {
+			&ctx);
+	if (ret == -ENOSPC && !ctx.pquota_enospc && !cleared_space) {
 		/*
 		 * Kick off writeback to convert delalloc space and release the
 		 * usually too pessimistic indirect block reservations.
@@ -2090,8 +2096,10 @@ __xfs_write_fault(
 	} else if (IS_DAX(inode)) {
 		ret = xfs_dax_fault_locked(vmf, order, true);
 	} else {
+		struct xfs_write_ctx	ctx = { .ac = ac };
+
 		ret = iomap_page_mkwrite(vmf, xfs_buffered_write_iomap_next,
-				ac);
+				&ctx);
 	}
 	xfs_iunlock(ip, lock_mode);
 
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff6145349cb6ed4e87b4e2b69937d71f55..9b5892392e59a6007a4907b2d21ed80bfc305667 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -271,7 +271,8 @@ xfs_iomap_write_direct(
 	xfs_fileoff_t		count_fsb,
 	unsigned int		flags,
 	struct xfs_bmbt_irec	*imap,
-	u64			*seq)
+	u64			*seq,
+	bool			*pquota_enospc)
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	struct xfs_trans	*tp;
@@ -329,8 +330,8 @@ xfs_iomap_write_direct(
 		}
 	}
 
-	error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
-			rblocks, force, &tp);
+	error = __xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
+			rblocks, force, &tp, pquota_enospc);
 	if (error)
 		return error;
 
@@ -867,13 +868,14 @@ xfs_bmap_hw_atomic_write_possible(
 }
 
 static int
-xfs_direct_write_iomap_begin(
+__xfs_direct_write_iomap_begin(
 	struct inode		*inode,
 	loff_t			offset,
 	loff_t			length,
 	unsigned		flags,
 	struct iomap		*iomap,
-	struct iomap		*srcmap)
+	struct iomap		*srcmap,
+	bool			*pquota_enospc)
 {
 	struct xfs_inode	*ip = XFS_I(inode);
 	struct xfs_mount	*mp = ip->i_mount;
@@ -942,7 +944,8 @@ xfs_direct_write_iomap_begin(
 		/* may drop and re-acquire the ilock */
 		error = xfs_reflink_allocate_cow(ip, &imap, &cmap, &shared,
 				&lockmode,
-				(flags & IOMAP_DIRECT) || IS_DAX(inode));
+				(flags & IOMAP_DIRECT) || IS_DAX(inode),
+				pquota_enospc);
 		if (error)
 			goto out_unlock;
 		if (shared) {
@@ -1032,7 +1035,7 @@ xfs_direct_write_iomap_begin(
 	xfs_iunlock(ip, lockmode);
 
 	error = xfs_iomap_write_direct(ip, offset_fsb, end_fsb - offset_fsb,
-			flags, &imap, &seq);
+			flags, &imap, &seq, pquota_enospc);
 	if (error)
 		return error;
 
@@ -1059,6 +1062,19 @@ xfs_direct_write_iomap_begin(
 	return error;
 }
 
+static int
+xfs_direct_write_iomap_begin(
+	struct inode		*inode,
+	loff_t			offset,
+	loff_t			length,
+	unsigned int		flags,
+	struct iomap		*iomap,
+	struct iomap		*srcmap)
+{
+	return __xfs_direct_write_iomap_begin(inode, offset, length, flags,
+			iomap, srcmap, NULL);
+}
+
 DEFINE_IOMAP_ITER_NEXT(xfs_direct_write_iomap_next,
 		xfs_direct_write_iomap_begin);
 
@@ -1478,7 +1494,8 @@ xfs_bmapi_reserve_delalloc(
 	xfs_filblks_t		prealloc,
 	struct xfs_bmbt_irec	*got,
 	struct xfs_iext_cursor	*icur,
-	int			eof)
+	int			eof,
+	struct xfs_write_ctx	*ctx)
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	struct xfs_ifork	*ifp = xfs_ifork_ptr(ip, whichfork);
@@ -1486,6 +1503,7 @@ xfs_bmapi_reserve_delalloc(
 	xfs_extlen_t		indlen;
 	uint64_t		fdblocks;
 	int			error;
+	bool			pquota_enospc;
 	xfs_fileoff_t		aoff;
 	bool			use_cowextszhint =
 					whichfork == XFS_COW_FORK && !prealloc;
@@ -1529,6 +1547,7 @@ xfs_bmapi_reserve_delalloc(
 	 * allocated blocks already inside this loop.
 	 */
 	error = xfs_quota_reserve_blkres(ip, alen);
+	pquota_enospc = error == -ENOSPC;
 	if (error)
 		goto out;
 
@@ -1591,6 +1610,10 @@ xfs_bmapi_reserve_delalloc(
 			prealloc = 0;
 			goto retry;
 		}
+
+		/* Only the last reservation determines why the write failed. */
+		if (ctx)
+			ctx->pquota_enospc = pquota_enospc;
 	}
 	return error;
 }
@@ -1638,7 +1661,8 @@ xfs_zoned_buffered_write_iomap_begin(
 	struct iomap_iter	*iter =
 		container_of(iomap, struct iomap_iter, iomap);
 	struct address_space	*mapping = inode->i_mapping;
-	struct xfs_zone_alloc_ctx *ac = iter->private;
+	struct xfs_write_ctx	*ctx = iter->private;
+	struct xfs_zone_alloc_ctx *ac = ctx->ac;
 	struct xfs_inode	*ip = XFS_I(inode);
 	struct xfs_mount	*mp = ip->i_mount;
 	xfs_fileoff_t		offset_fsb = XFS_B_TO_FSBT(mp, offset);
@@ -1775,8 +1799,10 @@ xfs_zoned_buffered_write_iomap_begin(
 	}
 
 	error = xfs_quota_reserve_blkres(ip, count_fsb);
-	if (error)
+	if (error) {
+		ctx->pquota_enospc = error == -ENOSPC;
 		goto out_unlock;
+	}
 
 	indlen = xfs_bmap_worst_indlen(ip, count_fsb);
 	error = xfs_dec_fdblocks(mp, indlen, false);
@@ -1814,6 +1840,7 @@ xfs_buffered_write_iomap_begin(
 {
 	struct iomap_iter	*iter = container_of(iomap, struct iomap_iter,
 						     iomap);
+	struct xfs_write_ctx	*ctx = iter->private;
 	struct xfs_inode	*ip = XFS_I(inode);
 	struct xfs_mount	*mp = ip->i_mount;
 	xfs_fileoff_t		offset_fsb = XFS_B_TO_FSBT(mp, offset);
@@ -1839,8 +1866,9 @@ xfs_buffered_write_iomap_begin(
 
 	/* we can't use delayed allocations when using extent size hints */
 	if (xfs_get_extsz_hint(ip))
-		return xfs_direct_write_iomap_begin(inode, offset, count,
-				flags, iomap, srcmap);
+		return __xfs_direct_write_iomap_begin(inode, offset, count,
+				flags, iomap, srcmap,
+				ctx ? &ctx->pquota_enospc : NULL);
 
 	error = xfs_qm_dqattach(ip);
 	if (error)
@@ -2086,7 +2114,7 @@ xfs_buffered_write_iomap_begin(
 	if (allocfork == XFS_COW_FORK) {
 		error = xfs_bmapi_reserve_delalloc(ip, allocfork, offset_fsb,
 				end_fsb - offset_fsb, prealloc_blocks, &cmap,
-				&ccur, cow_eof);
+				&ccur, cow_eof, ctx);
 		if (error)
 			goto out_unlock;
 
@@ -2096,7 +2124,7 @@ xfs_buffered_write_iomap_begin(
 
 	error = xfs_bmapi_reserve_delalloc(ip, allocfork, offset_fsb,
 			end_fsb - offset_fsb, prealloc_blocks, &imap, &icur,
-			eof);
+			eof, ctx);
 	if (error)
 		goto out_unlock;
 
@@ -2147,11 +2175,12 @@ xfs_buffered_write_delalloc_punch(
 {
 	struct iomap_iter	*iter =
 		container_of(iomap, struct iomap_iter, iomap);
+	struct xfs_write_ctx	*ctx = iter->private;
 
 	xfs_bmap_punch_delalloc_range(XFS_I(inode),
 			(iomap->flags & IOMAP_F_SHARED) ?
 				XFS_COW_FORK : XFS_DATA_FORK,
-			offset, offset + length, iter->private);
+			offset, offset + length, ctx ? ctx->ac : NULL);
 }
 
 static int
@@ -2384,6 +2413,7 @@ xfs_zero_range(
 	bool			*did_zero)
 {
 	struct inode		*inode = VFS_I(ip);
+	struct xfs_write_ctx	ctx = { .ac = ac };
 
 	xfs_assert_ilocked(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
@@ -2392,7 +2422,7 @@ xfs_zero_range(
 				      xfs_dax_write_iomap_next);
 	return iomap_zero_range(inode, pos, len, did_zero,
 			xfs_buffered_write_iomap_next, &xfs_iomap_write_ops,
-			ac);
+			&ctx);
 }
 
 int
@@ -2403,11 +2433,12 @@ xfs_truncate_page(
 	bool			*did_zero)
 {
 	struct inode		*inode = VFS_I(ip);
+	struct xfs_write_ctx	ctx = { .ac = ac };
 
 	if (IS_DAX(inode))
 		return dax_truncate_page(inode, pos, did_zero,
 					xfs_dax_write_iomap_next);
 	return iomap_truncate_page(inode, pos, did_zero,
 			xfs_buffered_write_iomap_next, &xfs_iomap_write_ops,
-			ac);
+			&ctx);
 }
diff --git a/fs/xfs/xfs_iomap.h b/fs/xfs/xfs_iomap.h
index 071fff6665070e387f3e380dd927e4ec4b7893c9..cf255997bf15ed05f58f9ae40f31532cc414362c 100644
--- a/fs/xfs/xfs_iomap.h
+++ b/fs/xfs/xfs_iomap.h
@@ -12,9 +12,15 @@ struct xfs_inode;
 struct xfs_bmbt_irec;
 struct xfs_zone_alloc_ctx;
 
+/* Private state for buffered write mappings. */
+struct xfs_write_ctx {
+	struct xfs_zone_alloc_ctx	*ac;
+	bool				pquota_enospc;	/* project quota hit */
+};
+
 int xfs_iomap_write_direct(struct xfs_inode *ip, xfs_fileoff_t offset_fsb,
 		xfs_fileoff_t count_fsb, unsigned int flags,
-		struct xfs_bmbt_irec *imap, u64 *sequence);
+		struct xfs_bmbt_irec *imap, u64 *sequence, bool *pquota_enospc);
 int xfs_iomap_write_unwritten(struct xfs_inode *ip, xfs_off_t offset,
 		xfs_off_t count, bool update_isize, uint32_t bmapi_flags);
 xfs_fileoff_t xfs_iomap_eof_align_last_fsb(struct xfs_inode *ip,
diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index 945f7a3e11ca711cb327647a6809010ca0448e5a..b488ab0b9d6773bbe2d382f540e496aa73b13293 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -231,7 +231,7 @@ xfs_fs_map_blocks(
 		xfs_iunlock(ip, lock_flags);
 
 		error = xfs_iomap_write_direct(ip, offset_fsb,
-				end_fsb - offset_fsb, 0, &imap, &seq);
+				end_fsb - offset_fsb, 0, &imap, &seq, NULL);
 		if (error)
 			goto out_unlock;
 		update_inode = true;
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec1cda9af738711b0257cb47aa1cbd6..477d59cfc81e1177cafe2e2f1a1625be5cf72e1d 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -440,7 +440,8 @@ xfs_reflink_fill_cow_hole(
 	struct xfs_bmbt_irec	*cmap,
 	bool			*shared,
 	uint			*lockmode,
-	bool			convert_now)
+	bool			convert_now,
+	bool			*pquota_enospc)
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	struct xfs_trans	*tp;
@@ -464,8 +465,8 @@ xfs_reflink_fill_cow_hole(
 	xfs_iunlock(ip, *lockmode);
 	*lockmode = 0;
 
-	error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
-			rblocks, false, &tp);
+	error = __xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
+			rblocks, false, &tp, pquota_enospc);
 	if (error)
 		return error;
 
@@ -607,7 +608,8 @@ xfs_reflink_allocate_cow(
 	struct xfs_bmbt_irec	*cmap,
 	bool			*shared,
 	uint			*lockmode,
-	bool			convert_now)
+	bool			convert_now,
+	bool			*pquota_enospc)
 {
 	int			error;
 	bool			found;
@@ -633,7 +635,7 @@ xfs_reflink_allocate_cow(
 	 */
 	if (cmap->br_startoff > imap->br_startoff)
 		return xfs_reflink_fill_cow_hole(ip, imap, cmap, shared,
-				lockmode, convert_now);
+				lockmode, convert_now, pquota_enospc);
 
 	/*
 	 * CoW fork has a delalloc reservation. Replace it with a real extent.
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 683c1841e6407419e47e2c26252a2d5e8e636fcf..b0199523d49da5b3a172c8d2529e6d8b335f0f35 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -32,7 +32,7 @@ int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
 
 int xfs_reflink_allocate_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
 		struct xfs_bmbt_irec *cmap, bool *shared, uint *lockmode,
-		bool convert_now);
+		bool convert_now, bool *pquota_enospc);
 extern int xfs_reflink_convert_cow(struct xfs_inode *ip, xfs_off_t offset,
 		xfs_off_t count);
 int xfs_reflink_convert_cow_locked(struct xfs_inode *ip,
diff --git a/fs/xfs/xfs_trans.c b/fs/xfs/xfs_trans.c
index 973e82e1e32300c3ff7ee1f6a38580534213ecfd..fcbd1d7e25f2e8fe5a486b711ecafa45ed156cb5 100644
--- a/fs/xfs/xfs_trans.c
+++ b/fs/xfs/xfs_trans.c
@@ -1069,15 +1069,19 @@ xfs_trans_roll(
  * The caller must ensure that the on-disk dquots attached to this inode have
  * already been allocated and initialized.  The caller is responsible for
  * releasing ILOCK_EXCL if a new transaction is returned.
+ *
+ * Set @pquota_enospc, if supplied, only if the final quota reservation
+ * failed with ENOSPC.  A transaction reservation can also return ENOSPC.
  */
 int
-xfs_trans_alloc_inode(
+__xfs_trans_alloc_inode(
 	struct xfs_inode	*ip,
 	struct xfs_trans_res	*resv,
 	unsigned int		dblocks,
 	unsigned int		rblocks,
 	bool			force,
-	struct xfs_trans	**tpp)
+	struct xfs_trans	**tpp,
+	bool			*pquota_enospc)
 {
 	struct xfs_trans	*tp;
 	struct xfs_mount	*mp = ip->i_mount;
@@ -1109,8 +1113,11 @@ xfs_trans_alloc_inode(
 		retried = true;
 		goto retry;
 	}
-	if (error)
+	if (error) {
+		if (pquota_enospc && error == -ENOSPC)
+			*pquota_enospc = true;
 		goto out_cancel;
+	}
 
 	*tpp = tp;
 	return 0;

base-commit: 01501348095533e86c662735e2b45e32950f77a6
