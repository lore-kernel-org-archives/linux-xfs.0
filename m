Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496438;
	b=TxHmmGI25R/V9lMnsQ35ZMmeaK7IXEU6axhn3TLPZsA2RE5MHkKfe3DLwNRsQBF1E4Bb
	 1HWbamKnJAyxpFleMcUH467W4ujoNoGH1v7kRrHi8a5pEHql9Ss7K35f42aAoAh+iN67Q
	 9g8FLT647m7EC8ht9uN720dlb69Q5SnR/qvDx3+EJcxlMYEJSfSxEUhxjQp03cRcPM1IX
	 B6p2PEDNL3HmJe71RkIERBCk2G1ifVBz7NhGPB+4QUqoN5KaMWBfy9No0ezplfcZz1Tac
	 DKNSgZeC6IThX5Jx6EVfVrGb2KHrnVv9pptM4HasK6oZX1SyU/xBN/kVOo2XIlX5TcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496438;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=UjbpdIRiDAMe6MA2HdEEmmYxAd28sEvZsgsec1PzAkM=;
	b=M2Bio8uM2TMJpo5H3EyIrmAgqOUdxy8MLgxaZhjqqBMYBqnnaoWiGEx21fu//PEKs92N
	 9R183kAL8uIFUDRsqUsvpws4GEWJwJFhDvZz2BBpTfn9WWSjSatNR7NbOWSHq/aO0rz/r
	 OZizfX/I3fn9F03QSCfRTpHRkQxmPb1J1SmsIlVwRk4NTJYMiSDrSGjqPeGiCf6h5G2yZ
	 DrBofqOKYDutHWzhvInXdJRluFqn53eWGCdIOIws76ntyyGzs7yr5XkXuB4OPmp3daKaM
	 g4NsO5a4RyRjtzOHxSEYY1TE2xksBtm+JnwouIQGQXwQVVjuONd+nVN7DtfGL1MbqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="JfJ/+jTs";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9718E606A329;
	Thu, 17 Dec 2026 08:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9718E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JfJ/+jTs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uj
	bpdIRiDAMe6MA2HdEEmmYxAd28sEvZsgsec1PzAkM=; b=JfJ/+jTsM0UQmWngxd
	5b3OtP7rYHmdnE+BIptUy61PndnPMGTGLAfw26LG8RJVFVYeTLnc3EboY8CBUPDV
	Zu4syxhvLzW8glwQOzoJGxqvL8rkaog3p8GIwgJNnxhbO6QavNTso8Ko2chp41Ic
	pckgNkHbzMmNRy9L/UhJC1ww8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBHTpdHniNrRWDdOQ--.34552S3;
	Thu, 17 Dec 2026 16:33:13 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Eric Sandeen <sandeen@redhat.com>,
	zhangshida2026@163.com
Subject: [PATCH v4 1/2] xfs: reuse the refcount cursor in getbmap
Date: Thu, 17 Dec 2026 16:33:10 +0800
Message-Id: <20261217083311.2455975-2-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217083311.2455975-1-zhangshida@kylinos.cn>
References: <20261217083311.2455975-1-zhangshida@kylinos.cn>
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
X-CM-TRANSID:_____wBHTpdHniNrRWDdOQ--.34552S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3Cry8Kw1UCrWDKr1UJF4xJFb_yoWkKFWUpF
	97KayDKrZYqFyDZrykZw4UWw1fW34kGa18Kry5Gr9ayay5JrySkr4vyr1FgF13A3ykJrW2
	qF4kKF1rK3WjgFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jVpBfUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5wldaWsjnkk-SAAA3y

GETBMAPX reports a file's extent map: xfs_fsr defrag, xfsdump and
xfs_io bmap call it, and on a reflinked file it must mark which extents
are shared.

Every written extent pays two costs.  xfs_getbmap_report_one() calls
xfs_reflink_trim_around_shared(), which allocates and frees a refcount
btree cursor, and xfs_refcount_find_shared() searches the refcount btree
from the root.  A fresh cursor re-reads the AGF and root block each time.

Keep one cursor per AG: look up as before, but reuse the cursor, the AGF
buffer and one empty transaction across the queries of the walk.  This
does not change how a query is answered; it removes the per-extent
cursor setup.  The cache is used only for a multi-entry data-fork walk of
a reflinked, non-realtime inode; everything else takes the original
one-shot path.  The empty transaction is allocated before the inode lock
is taken: the transaction alloc is GFP_KERNEL without __GFP_NOLOCKDEP,
unlike the btree cursor alloc, so allocating it under ILOCK would record
an ILOCK -> fs_reclaim dependency under lockdep.

The cursor and AGF buffer are released when the AG changes and at least
every XFS_REFLINK_SHARED_BATCH (128) queries, so a long walk cannot hold
the AGF buffer and cursor lock indefinitely.  128 bounds the hold to a
bounded number of btree reads while keeping the re-acquire cost
negligible.  Measured against a concurrent allocation-churn writer in the
same AG (single-AG filesystem, 4K create/write/unlink, 3000 ops x 3
interleaved runs, writer p99 in us):

  original (per-extent cursor)   200-228
  this patch (batch 128)         211-291

The writer's p99 overlaps the original at every run; the multi-ms tail at
p99.9 is present with and without the walk, i.e. the hold is below the
churn workload's natural variability.

The empty transaction (as xfs_ioc_getfsmap uses) makes btree reads take
the recursive buffer-lock path, so a corrupt refcount btree cycle is
reported as -EFSCORRUPTED instead of self-deadlocking the reused cursor.
xfs_reflink_shared_cache_destroy() releases the cache and cancels the
transaction in one place at the end of the walk.

Measured with a kernel-isolated GETBMAPX loop (mkfs -m rmapbt=1,reflink=1
-d agcount=4, v7.4-rc6, Kunpeng 920 + NVMe), mean of three interleaved A/B
runs, srcversion verified per leg:

                      original    this patch
  contiguous 10000    13242 us    4448 us  (3.0x)

bmap -v output is byte-identical to base.

Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
---
 fs/xfs/xfs_bmap_util.c |  34 ++++++++++--
 fs/xfs/xfs_reflink.c   | 119 ++++++++++++++++++++++++++++++++++-------
 fs/xfs/xfs_reflink.h   |  22 ++++++++
 3 files changed, 153 insertions(+), 22 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728a9..bb7e807a147 100644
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
@@ -329,6 +336,18 @@ xfs_getbmap(
 		else
 			max_len = XFS_ISIZE(ip);
 
+		/*
+		 * Allocate the empty transaction before taking ILOCK: the
+		 * transaction alloc is GFP_KERNEL without __GFP_NOLOCKDEP,
+		 * unlike the btree cursor alloc, and would otherwise record
+		 * an ILOCK -> fs_reclaim dependency under lockdep.  Only a
+		 * multi-entry walk of a reflinked non-realtime data fork uses
+		 * the cache, so skip the transaction otherwise.
+		 */
+		if (xfs_has_reflink(mp) && xfs_is_reflink_inode(ip) &&
+		    !XFS_IS_REALTIME_INODE(ip) && bmv->bmv_count > 2)
+			cache.tp = xfs_trans_alloc_empty(mp);
+
 		lock = xfs_ilock_data_map_shared(ip);
 		break;
 	}
@@ -347,6 +366,14 @@ xfs_getbmap(
 		goto out_unlock_ilock;
 	}
 
+	/*
+	 * The cache is set up only for a multi-entry data-fork walk of a
+	 * reflinked inode (cache.tp != NULL).  A single extent can still
+	 * report many shared/unshared boundaries, so gate on the number of
+	 * entries the caller can hold, not the extent count.
+	 */
+	use_cache = (whichfork == XFS_DATA_FORK && cache.tp != NULL);
+
 	if (bmv->bmv_length == -1) {
 		max_len = XFS_FSB_TO_BB(mp, XFS_B_TO_FSB(mp, max_len));
 		bmv->bmv_length = max(0LL, max_len - bmv->bmv_offset);
@@ -395,7 +422,7 @@ xfs_getbmap(
 		rec = got;
 		do {
 			error = xfs_getbmap_report_one(ip, bmv, out, bmv_end,
-					&rec);
+					&rec, use_cache ? &cache : NULL);
 			if (error || xfs_getbmap_full(bmv))
 				goto out_unlock_ilock;
 		} while (xfs_getbmap_next_rec(&rec, bno));
@@ -423,6 +450,7 @@ xfs_getbmap(
 	xfs_iunlock(ip, lock);
 out_unlock_iolock:
 	xfs_iunlock(ip, XFS_IOLOCK_SHARED);
+	xfs_reflink_shared_cache_destroy(&cache, error);
 	return error;
 }
 
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec..da5024fcd4e 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -125,14 +125,49 @@
  * ioend, the better.
  */
 
+/*
+ * Release the cached cursor and AGF buffer, keeping cache->tp for reuse.
+ */
+static void
+xfs_reflink_shared_cache_drop(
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
+/*
+ * Release the cache and cancel its empty transaction once the walk is done.
+ */
+void
+xfs_reflink_shared_cache_destroy(
+	struct xfs_reflink_shared_cache *cache,
+	int			error)
+{
+	xfs_reflink_shared_cache_drop(cache, error);
+	if (cache->tp) {
+		xfs_trans_cancel(cache->tp);
+		cache->tp = NULL;
+	}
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
@@ -141,7 +176,8 @@ xfs_reflink_find_shared(
 	const struct xfs_bmbt_irec *irec,
 	xfs_extlen_t		*shared_offset,
 	xfs_extlen_t		*shared_len,
-	bool			find_end_of_shared)
+	bool			find_end_of_shared,
+	struct xfs_reflink_shared_cache *cache)
 {
 	struct xfs_buf		*agbp;
 	struct xfs_perag	*pag;
@@ -152,15 +188,37 @@ xfs_reflink_find_shared(
 	pag = xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
 	orig_bno = XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
 
-	error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
-	if (error)
-		goto out;
+	if (cache) {
+		/* Reuse the cached cursor while the extent stays in this AG. */
+		if (cache->pag != pag) {
+			xfs_reflink_shared_cache_drop(cache, 0);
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
+			xfs_reflink_shared_cache_drop(cache, error);
+		else if (++cache->nr_queries >= XFS_REFLINK_SHARED_BATCH)
+			xfs_reflink_shared_cache_drop(cache, 0);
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
@@ -226,11 +284,12 @@ xfs_reflink_find_rtshared(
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
@@ -244,12 +303,14 @@ xfs_reflink_trim_around_shared(
 
 	trace_xfs_reflink_trim_around_shared(ip, irec);
 
-	if (XFS_IS_REALTIME_INODE(ip))
+	if (XFS_IS_REALTIME_INODE(ip)) {
+		/* The RT refcount walk has no cache: one query per extent. */
 		error = xfs_reflink_find_rtshared(mp, NULL, irec,
 				&shared_offset, &shared_len, true);
-	else
+	} else {
 		error = xfs_reflink_find_shared(mp, NULL, irec,
-				&shared_offset, &shared_len, true);
+				&shared_offset, &shared_len, true, cache);
+	}
 	if (error)
 		return error;
 
@@ -278,6 +339,25 @@ xfs_reflink_trim_around_shared(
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
@@ -1803,7 +1883,8 @@ xfs_reflink_inode_has_shared_extents(
 					&shared_offset, &shared_len, false);
 		else
 			error = xfs_reflink_find_shared(mp, tp, &got,
-					&shared_offset, &shared_len, false);
+					&shared_offset, &shared_len,
+					false, NULL);
 		if (error)
 			return error;
 
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 683c1841e64..0c56db42dc1 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -25,8 +25,30 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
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
+void xfs_reflink_shared_cache_destroy(struct xfs_reflink_shared_cache *cache,
+		int error);
 int xfs_reflink_trim_around_shared(struct xfs_inode *ip,
 		struct xfs_bmbt_irec *irec, bool *shared);
+int xfs_reflink_trim_around_shared_cached(struct xfs_inode *ip,
+		struct xfs_bmbt_irec *irec, bool *shared,
+		struct xfs_reflink_shared_cache *cache);
 int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
 		bool *shared);
 
-- 
2.34.1

