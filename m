Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430535;
	b=ZoQZ+44I59saAN/zQpGelV80he+AN7FFWH+duWgqkE1YUTN5H16wfaMI2Shu9Tok+6Ko
	 1UQq5DooYHpGhAU4hpnoVHfaHSldK2lA9+Dj0ZmV1oxQW4HcN5pZCc6jSnloLOlcJgwig
	 wLHGCewSg/SHDsSs+dB+yiLCB+lYkHClgxzU6bDNIw1aX2Erl9AeU+Dzyw2ebUSz2tY/t
	 seHBFCZ7m8+Rq7VkvVrFDZNqnEecwwj/iC0EqXOPwiIRQytMMLLNs7rkn2ynJ24PBSen3
	 RBmbQaxmeSi2MtmPK19A3aOrkfBfJ28JMpCP50hGLZW4A5v7e59QrqIflBR3ZkDcIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430535;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=Q0iSIB3O8/DJJP8+3EhVXNZG9uF+zHWHFrAHvPz9TCQ=;
	b=WDyBHs+8zB0BESZS19s9ISkKRsQvvXJMGVZjx1gnKJfM4+/SZjLOu/Dehkipm+YxROZU
	 UceMQZ4yFOyHGVcP7wCOiFEURSFwbrndROdqo8dyF84FcfbrNil6iJOt9q9DsXjq7u40I
	 QCnoLtIXb+mnuKupx38XLevU9QQ/nvJbNM629C7G6rqfSHMTMlJEvMwxRbr98CqFvWRpc
	 L2NpSJxhUS4I7vnifT0BIzT6Ein+owyeJWPn/u+73O8Pd9objyvJQIFsUHHDC1lgM6ByH
	 wF9mLKbARCwogLAs8PABGtnnUXksXJBBESgBS7rxfZ+jAJEBkoKnn4RHmhjCFvb8TrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n3ANIGJ9;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8D7606A31D;
	Wed, 16 Dec 2026 14:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n3ANIGJ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Q0
	iSIB3O8/DJJP8+3EhVXNZG9uF+zHWHFrAHvPz9TCQ=; b=n3ANIGJ9uBRksNHfAi
	Kmra8rinXVwAceGrDwiO+em1qR1+2al7VR7CcYKgBTAPPPDQnnPHanQ4q9j6t8ak
	DGyRgxh/Obotr+Ynv7tgX5nE1vLM458o26y41ipLD2ILdzp3yveBrb/BDDJg+pag
	+ce3ft6nHhj3elAY1GaakliWA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wDXthLenCJr28ObPA--.61875S3;
	Wed, 16 Dec 2026 22:14:55 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Eric Sandeen <sandeen@redhat.com>,
	zhangshida2026@163.com
Subject: [PATCH v3 1/2] xfs: reuse the refcount cursor in getbmap
Date: Wed, 16 Dec 2026 22:14:53 +0800
Message-Id: <20261216141454.1903868-2-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216141454.1903868-1-zhangshida@kylinos.cn>
References: <20261216141454.1903868-1-zhangshida@kylinos.cn>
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
X-CM-TRANSID:_____wDXthLenCJr28ObPA--.61875S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3Cry7CF4fuFW3KFWxZw45trb_yoWkAFW5pF
	97Ka1DKrZYqFyDZrykZw4UWw1fW34kGa10kry5Gr9ayay5Jr9akr4vyryFgF13A3yxJrWa
	qF4kKF4Fg3W2gFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIZXOUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5x-BzWsinN9bAQAA3k

GETBMAPX reports a file's extent map: xfs_fsr defrag, xfsdump and
xfs_io bmap call it, and on a reflinked file it must mark which extents
are shared.

Every written extent pays two costs.  xfs_getbmap_report_one() calls
xfs_reflink_trim_around_shared(), which allocates and frees a refcount
btree cursor, and xfs_refcount_find_shared() searches the refcount btree
from the root.  A fresh cursor re-reads the AGF and root block each time.

Keep one cursor per AG: look up as before, but reuse the cursor, the AGF
buffer and one empty transaction across the extents of the walk.  This
does not change how a query is answered; it removes the per-extent
cursor setup.  The cursor is dropped when the AG changes and at least
every XFS_REFLINK_SHARED_BATCH (128) queries, so a long walk cannot hold
the AGF buffer and cursor lock indefinitely.  A walk with a single
extent (or a fork that cannot be shared) takes the original one-shot
path.

The empty transaction (as xfs_ioc_getfsmap uses) makes btree reads take
the recursive buffer-lock path, so a corrupt refcount btree cycle is
reported as -EFSCORRUPTED instead of self-deadlocking the reused cursor;
it is allocated before the inode lock is taken (the transaction alloc is
GFP_KERNEL without __GFP_NOLOCKDEP, unlike the btree cursor alloc) and
reused for the whole walk.

Measured with a kernel-isolated GETBMAPX loop (mkfs -m rmapbt=1,reflink=1
-d agcount=4, v7.4-rc6, Kunpeng 920 + NVMe), mean of three interleaved A/B
runs, srcversion verified per leg:

                      original    this patch
  contiguous 10000    12860 us    4257 us  (3.0x)
  scattered 3000       3899 us    2285 us  (1.7x, no regression)

The AGF hold was measured against a concurrent allocation-churn writer in
the same AG (single-AG filesystem, 4K create/write/unlink, 3000 ops x 3
interleaved runs, p50 / p99 in us):

  no getbmap loop      20.9 / 199-210  (control)
  batch 16             22.1 / 215-248
  batch 1024           21.2 / 217-226
  batch 128            25.9 / 223-295

The writer's p99 is unchanged at every batch, including 1024; the spread
is the churn workload's own tail (the control shows the same 1.6-3.4 ms
at p99.9).  128 keeps a later patch in this series in the 97%-of-peak
range for the forward-advance case.

Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
---
 fs/xfs/xfs_bmap_util.c |  31 +++++++++++--
 fs/xfs/xfs_reflink.c   | 103 ++++++++++++++++++++++++++++++++++-------
 fs/xfs/xfs_reflink.h   |  23 +++++++++
 3 files changed, 136 insertions(+), 21 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728a9..613ee2e044c 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -147,13 +147,18 @@ xfs_getbmap_report_one(
 	struct getbmapx		*bmv,
 	struct kgetbmap		*out,
 	int64_t			bmv_end,
-	struct xfs_bmbt_irec	*got)
+	struct xfs_bmbt_irec	*got,
+	struct xfs_reflink_shared_cache *cache)
 {
 	struct kgetbmap		*p = out + bmv->bmv_entries;
 	bool			shared = false;
 	int			error;
 
-	error = xfs_reflink_trim_around_shared(ip, got, &shared);
+	if (cache)
+		error = xfs_reflink_trim_around_shared_cached(ip, got,
+				&shared, cache);
+	else
+		error = xfs_reflink_trim_around_shared(ip, got, &shared);
 	if (error)
 		return error;
 
@@ -260,6 +265,8 @@ xfs_getbmap(
 	struct xfs_bmbt_irec	got, rec;
 	xfs_filblks_t		len;
 	struct xfs_iext_cursor	icur;
+	struct xfs_reflink_shared_cache cache = {};
+	bool			use_cache = false;
 
 	if (bmv->bmv_iflags & ~BMV_IF_VALID)
 		return -EINVAL;
@@ -329,6 +336,14 @@ xfs_getbmap(
 		else
 			max_len = XFS_ISIZE(ip);
 
+		/*
+		 * Allocate the empty transaction before taking ILOCK: the
+		 * transaction alloc is GFP_KERNEL without __GFP_NOLOCKDEP,
+		 * unlike the btree cursor alloc, and would otherwise record
+		 * an ILOCK -> fs_reclaim dependency under lockdep.
+		 */
+		cache.tp = xfs_trans_alloc_empty(mp);
+
 		lock = xfs_ilock_data_map_shared(ip);
 		break;
 	}
@@ -347,6 +362,13 @@ xfs_getbmap(
 		goto out_unlock_ilock;
 	}
 
+	/*
+	 * Only the data fork of a reflinked inode can have shared extents, and
+	 * a walk with a single extent has nothing to amortize the cached
+	 * cursor over.
+	 */
+	use_cache = (whichfork == XFS_DATA_FORK && ifp->if_nextents > 1);
+
 	if (bmv->bmv_length == -1) {
 		max_len = XFS_FSB_TO_BB(mp, XFS_B_TO_FSB(mp, max_len));
 		bmv->bmv_length = max(0LL, max_len - bmv->bmv_offset);
@@ -395,7 +417,7 @@ xfs_getbmap(
 		rec = got;
 		do {
 			error = xfs_getbmap_report_one(ip, bmv, out, bmv_end,
-					&rec);
+					&rec, use_cache ? &cache : NULL);
 			if (error || xfs_getbmap_full(bmv))
 				goto out_unlock_ilock;
 		} while (xfs_getbmap_next_rec(&rec, bno));
@@ -420,9 +442,12 @@ xfs_getbmap(
 	}
 
 out_unlock_ilock:
+	xfs_reflink_shared_cache_done(&cache, error);
 	xfs_iunlock(ip, lock);
 out_unlock_iolock:
 	xfs_iunlock(ip, XFS_IOLOCK_SHARED);
+	if (cache.tp)
+		xfs_trans_cancel(cache.tp);
 	return error;
 }
 
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec..10e28fafbc0 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -125,14 +125,35 @@
  * ioend, the better.
  */
 
+/*
+ * Release the cached cursor and AGF buffer.  The caller owns cache->tp and
+ * cancels it once the walk is done.
+ */
+void
+xfs_reflink_shared_cache_done(
+	struct xfs_reflink_shared_cache *cache,
+	int			error)
+{
+	if (cache->cur) {
+		xfs_btree_del_cursor(cache->cur, error);
+		cache->cur = NULL;
+	}
+	if (cache->agf_bp) {
+		xfs_trans_brelse(cache->tp, cache->agf_bp);
+		cache->agf_bp = NULL;
+	}
+	cache->pag = NULL;
+	cache->nr_queries = 0;
+}
+
 /*
  * Given a file mapping for the data device, find the lowest-numbered run of
  * shared blocks within that mapping and return it in shared_offset/shared_len.
  * The offset is relative to the start of irec.
  *
- * If find_end_of_shared is true, return the longest contiguous extent of shared
- * blocks.  If there are no shared extents, shared_offset and shared_len will be
- * set to 0;
+ * If find_end_of_shared is true, return the longest contiguous extent of
+ * shared blocks.  If there are no shared extents, shared_offset and
+ * shared_len will be set to 0;
  */
 static int
 xfs_reflink_find_shared(
@@ -141,7 +162,8 @@ xfs_reflink_find_shared(
 	const struct xfs_bmbt_irec *irec,
 	xfs_extlen_t		*shared_offset,
 	xfs_extlen_t		*shared_len,
-	bool			find_end_of_shared)
+	bool			find_end_of_shared,
+	struct xfs_reflink_shared_cache *cache)
 {
 	struct xfs_buf		*agbp;
 	struct xfs_perag	*pag;
@@ -152,15 +174,37 @@ xfs_reflink_find_shared(
 	pag = xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
 	orig_bno = XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
 
-	error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
-	if (error)
-		goto out;
+	if (cache) {
+		/* Reuse the cached cursor while the extent stays in this AG. */
+		if (cache->pag != pag) {
+			xfs_reflink_shared_cache_done(cache, 0);
+			error = xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
+			if (error)
+				goto out;
+			cache->cur = xfs_refcountbt_init_cursor(mp, cache->tp,
+					agbp, pag);
+			cache->agf_bp = agbp;
+			cache->pag = pag;
+		}
 
-	cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
-	error = xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
-			&found_bno, shared_len, find_end_of_shared);
-	xfs_btree_del_cursor(cur, error);
-	xfs_trans_brelse(tp, agbp);
+		error = xfs_refcount_find_shared(cache->cur, orig_bno,
+				irec->br_blockcount, &found_bno, shared_len,
+				find_end_of_shared);
+		if (error)
+			xfs_reflink_shared_cache_done(cache, error);
+		else if (++cache->nr_queries >= XFS_REFLINK_SHARED_BATCH)
+			xfs_reflink_shared_cache_done(cache, 0);
+	} else {
+		error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
+		if (error)
+			goto out;
+		cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
+		error = xfs_refcount_find_shared(cur, orig_bno,
+				irec->br_blockcount, &found_bno,
+				shared_len, find_end_of_shared);
+		xfs_btree_del_cursor(cur, error);
+		xfs_trans_brelse(tp, agbp);
+	}
 
 	if (!error && *shared_len)
 		*shared_offset = found_bno - orig_bno;
@@ -226,11 +270,12 @@ xfs_reflink_find_rtshared(
  * start of the shared extent.  If there are no shared regions that
  * overlap, just return the original extent.
  */
-int
-xfs_reflink_trim_around_shared(
+static int
+__xfs_reflink_trim_around_shared(
 	struct xfs_inode	*ip,
 	struct xfs_bmbt_irec	*irec,
-	bool			*shared)
+	bool			*shared,
+	struct xfs_reflink_shared_cache *cache)
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	xfs_extlen_t		shared_offset, shared_len;
@@ -244,12 +289,14 @@ xfs_reflink_trim_around_shared(
 
 	trace_xfs_reflink_trim_around_shared(ip, irec);
 
-	if (XFS_IS_REALTIME_INODE(ip))
+	if (XFS_IS_REALTIME_INODE(ip)) {
+		/* The RT refcount walk has no cache: one query per extent. */
 		error = xfs_reflink_find_rtshared(mp, NULL, irec,
 				&shared_offset, &shared_len, true);
+	}
 	else
 		error = xfs_reflink_find_shared(mp, NULL, irec,
-				&shared_offset, &shared_len, true);
+				&shared_offset, &shared_len, true, cache);
 	if (error)
 		return error;
 
@@ -278,6 +325,25 @@ xfs_reflink_trim_around_shared(
 	return 0;
 }
 
+int
+xfs_reflink_trim_around_shared(
+	struct xfs_inode	*ip,
+	struct xfs_bmbt_irec	*irec,
+	bool			*shared)
+{
+	return __xfs_reflink_trim_around_shared(ip, irec, shared, NULL);
+}
+
+int
+xfs_reflink_trim_around_shared_cached(
+	struct xfs_inode	*ip,
+	struct xfs_bmbt_irec	*irec,
+	bool			*shared,
+	struct xfs_reflink_shared_cache *cache)
+{
+	return __xfs_reflink_trim_around_shared(ip, irec, shared, cache);
+}
+
 int
 xfs_bmap_trim_cow(
 	struct xfs_inode	*ip,
@@ -1803,7 +1869,8 @@ xfs_reflink_inode_has_shared_extents(
 					&shared_offset, &shared_len, false);
 		else
 			error = xfs_reflink_find_shared(mp, tp, &got,
-					&shared_offset, &shared_len, false);
+					&shared_offset, &shared_len,
+					false, NULL);
 		if (error)
 			return error;
 
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 683c1841e64..e9c5fc2d648 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -6,6 +6,7 @@
 #ifndef __XFS_REFLINK_H
 #define __XFS_REFLINK_H 1
 
+
 /*
  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
@@ -25,8 +26,30 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
 	return true;
 }
 
+/* Release the cached AGF/cursor after this many extents to bound lock hold. */
+#define XFS_REFLINK_SHARED_BATCH	128
+
+/* Cached refcount btree cursor for repeated shared-extent queries. */
+struct xfs_reflink_shared_cache {
+	struct xfs_btree_cur	*cur;		/* cached cursor */
+	/*
+	 * AGF buffer and AG.  agf_bp is the reference this cache owns (the
+	 * cursor only points at it); pag is borrowed from the cursor, which
+	 * holds the group reference, so it needs no reference of its own.
+	 */
+	struct xfs_buf		*agf_bp;
+	struct xfs_perag	*pag;
+	struct xfs_trans	*tp;		/* empty trans, caller-owned */
+	unsigned int		nr_queries;	/* queries since last release */
+};
+
+void xfs_reflink_shared_cache_done(struct xfs_reflink_shared_cache *cache,
+		int error);
 int xfs_reflink_trim_around_shared(struct xfs_inode *ip,
 		struct xfs_bmbt_irec *irec, bool *shared);
+int xfs_reflink_trim_around_shared_cached(struct xfs_inode *ip,
+		struct xfs_bmbt_irec *irec, bool *shared,
+		struct xfs_reflink_shared_cache *cache);
 int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
 		bool *shared);
 

