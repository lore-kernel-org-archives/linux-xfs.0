Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719437;
	b=B6Sq1v/hMvOecZj8M7v20hLd3zIxbWvswo3p+0eDOlk0enAIP4QGLbQVwtr0rIbBLwJt
	 wkY9HDyGLVXazw1HnUaooKnrzdC4+Te9ffoqiQs2XRMcUHG3tiI3V1P3bsSVcNCsRvSc+
	 HfZSQrTK+B2HkJcH0A1+g8YO5OgLQAYtmOAJ4zwM9AUPwOSoF7TTwVr9BgPBlUQpCDp5Z
	 JwMDYmLQ9j9FOjBnaoDT7VeTIotCm/hB30+RFCeaerICTxLalx+KiMxXtERJCFK3AGing
	 rvft2Xu7vtk3jFQJx0DgIigKaQqHb0iWoAs5F+0dkJPcUdJCvbT6ZgjMFI/bmiBUKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719437;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=cfhoC4rdLed4HJFqyDstdLW66K7mTdLMZJLIAm+UC6U=;
	b=3clLvUBxw6ti9M2LQw3bjUWckQgsNCCiItnWzbeuGoV80VTd+Ijxgk3O8S40VVg3wQor
	 BUzFSE7swVacpFndoMqwghezs//fB0owvrOEKHdSuwsbX9CD2wiYnAHxKDJeLcBdX2LWf
	 xq3HLecfaO8bZbg3ViHIvBmFChsK9cACfZvgJ9KI1zVxjqQeZBaUT6jugAjzBDuMX3nIS
	 8DsAeZqDfCuDtB7qJNwOVK0cHPwJlT54K/CiQOGK0SDWYfJAYXfthBKJDv6QGFPz8ndwt
	 ZcXmd23qvOZm5OQ5rU0pgrOyyD7J11t19GIWweoyb1ad0oLeCZj2Ej3s9Aofqpd1/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W18ZCmhk;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05075606A31D;
	Tue,  8 Dec 2026 08:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05075606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W18ZCmhk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=cf
	hoC4rdLed4HJFqyDstdLW66K7mTdLMZJLIAm+UC6U=; b=W18ZCmhk7RlxZMnq0+
	UGM639hK+uOI+xQY6z0mY0pllnC9p6I+3Hk9emHs8S3l2j6RWhN6+ygy77RHdY/C
	+HhxhhMFfolm/Xn00H1rrVUVLdHwZx5E5DFt//rnFVUfEL6Ta+eP3Mp2vfEJNR2Z
	4V6TYED4T7cIGD3W67/JG65xM=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD34X4bwxdrlGOFKg--.38692S2;
	Tue, 08 Dec 2026 16:43:09 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	zhangshida2026@163.com,
	Shida Zhang <zhangshida@kylinos.cn>
Subject: [PATCH] xfs: optimize getbmap shared-extent lookups with a cached refcount cursor
Date: Tue,  8 Dec 2026 16:43:07 +0800
Message-Id: <20261208084307.33860-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgD34X4bwxdrlGOFKg--.38692S2
X-Coremail-Antispam: 1Uf129KBjvAXoW3CryrCr45WFWkur1fCFyUKFg_yoW8WF1DCo
	WSkws3tw40gw17KFy5KF9rJrWDurs8Krs7J3yYqr4Y9F95Jr15ua1UKa13X3yDZFsYkr1r
	A3yIy348XwsrZ34fn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcS__UUUUU
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6B2YpGsXwx02LQAA3w

GETBMAPX reports a file's extent map: filefrag, xfs_fsr defrag and
imaging/backup tools call it, and on a reflinked file it must mark which
extents are shared.

Every written extent pays two costs.  xfs_getbmap_report_one() calls
xfs_reflink_trim_around_shared(), which allocates and frees a refcount
btree cursor, and xfs_refcount_find_shared() searches the refcount btree
from the root via xfs_btree_lookup().  A fresh cursor re-reads the AGF
and root block each time; the search re-descends root to leaf even when
the answer is the next slot.

Keep one cursor per AG and use its position: look up once, cache the
record, then step forward with xfs_btree_increment() instead of
re-searching from the root.  This gives the same answer as
xfs_refcount_find_shared(), with O(1) memory.  The cursor is dropped
when the AG changes, before the AGF buffer is released.

One GETBMAPX call asks trim_around_shared() once per written extent:
thousands of questions per walk, all about the file's physical blocks.

Small example: a reflinked file with three written extents:

  extent      answer      old code        new code
  10-19       shared      alloc + lookup  lookup once, cache
  20-29       shared      alloc + lookup  one step, cache hit
  30-39       not shared  alloc + lookup  one step, no overlap

The forward pattern is the common case: the allocator places a file's
blocks near the previous extent and mostly increasing
(xfs_bmap_adjacent), and a reflinked file's shared extents are the
source file's own blocks.

The real workload: a 10000-written-extent reflinked file.  Old code:
~10000 cursor allocs and ~10000 root-to-leaf descents per walk.  New
code: one cursor per AG and a cache hit or single forward step per extent.

Measured with a kernel-isolated GETBMAPX loop (mkfs -m rmapbt=1,reflink=1
-d agcount=4, Kunpeng 920 + NVMe), mean of three interleaved A/B runs,
srcversion verified per leg:

                      original    this patch
  walk time           11432 us    2068 us  (5.5x)
  xfs_btree_lookup    39.7%       <2.85%   (% of cycles)

getbmap visits extents in file offset order, which is not guaranteed to
be physical order, so the forward advance is bounded by
XFS_REFLINK_SHARED_ADVANCE (8 fsblocks).  On a fragmented file
with a shared record per block, cursor cached on the record at 102:

  next query   gap from 102   action
  106          4  (<= 8)      step forward: 103, 104, 105, 106
  200          98 (> 8)       one lookup_le(), not 97 increments
  50           backward       one lookup_le()

Records are non-overlapping and at least one fsblock long, so the bound
is at most 8 in-leaf steps - cheaper than one root-to-leaf descent.  An
unbounded version regressed 7.2x on a scattered file.

Backward jumps always reposition: a symmetric variant that also steps
backward within the bound measured ~4% slower on contiguous and equal on
scattered - near-backward jumps are too rare to pay for the per-query
direction logic.

Worst case: every extent a backward or far-forward jump.  Every query
then repositions with one descent and the advance never fires; the win
comes from the cursor hoist alone.  Total work stays O(N log N), the
same class as the original.  Measured on a scattered 3000-extent file
(1497 backward jumps), same method:

                      original    this patch
  walk time           3389 us     1655 us  (2.0x, no regression)

Only the getbmap shared cache uses the cached path; libxfs
xfs_refcount_find_shared() and the hot iomap/reflink callers pass a NULL
cache and are byte-for-byte unchanged: they issue single queries with no
walk to amortize over, and the CoW trim modifies the refcount btree,
where a cached cursor could go stale.  getbmap fills a kernel buffer and
copies to userspace after the walk, so no copy_to_user happens under the
cursor (generic/742 passes).

Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
---
Testing:
- bmap -v output is byte-identical before and after on the contiguous and
  scattered layouts.
- xfstests reflink/clone/getbmap pass; parallel unshare/re-reflink and
  crash/recovery x3 clean.
- Full xfstests -g auto: 1166 tests, 29 failures - the exact environmental
  set that reproduces on the unpatched base kernel (re-ran the 29 on base:
  identical); no regression.
---
 fs/xfs/xfs_bmap_util.c |   9 +-
 fs/xfs/xfs_iomap.c     |   3 +-
 fs/xfs/xfs_reflink.c   | 228 ++++++++++++++++++++++++++++++++++++++---
 fs/xfs/xfs_reflink.h   |  18 +++-
 4 files changed, 239 insertions(+), 19 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 865aec3ae5a..0e45bc82df1 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -147,13 +147,14 @@ xfs_getbmap_report_one(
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
+	error = xfs_reflink_trim_around_shared(ip, got, &shared, cache);
 	if (error)
 		return error;
 
@@ -260,6 +261,7 @@ xfs_getbmap(
 	struct xfs_bmbt_irec	got, rec;
 	xfs_filblks_t		len;
 	struct xfs_iext_cursor	icur;
+	struct xfs_reflink_shared_cache cache = {};
 
 	if (bmv->bmv_iflags & ~BMV_IF_VALID)
 		return -EINVAL;
@@ -395,7 +397,7 @@ xfs_getbmap(
 		rec = got;
 		do {
 			error = xfs_getbmap_report_one(ip, bmv, out, bmv_end,
-					&rec);
+					&rec, &cache);
 			if (error || xfs_getbmap_full(bmv))
 				goto out_unlock_ilock;
 		} while (xfs_getbmap_next_rec(&rec, bno));
@@ -420,6 +422,7 @@ xfs_getbmap(
 	}
 
 out_unlock_ilock:
+	xfs_reflink_shared_cache_put(&cache, NULL, error);
 	xfs_iunlock(ip, lock);
 out_unlock_iolock:
 	xfs_iunlock(ip, XFS_IOLOCK_SHARED);
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 7c6238fed61..4499e6bb2ef 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -2211,7 +2211,8 @@ xfs_read_iomap_begin(
 	error = xfs_bmapi_read(ip, offset_fsb, end_fsb - offset_fsb, &imap,
 			       &nimaps, 0);
 	if (!error && ((flags & IOMAP_REPORT) || IS_DAX(inode)))
-		error = xfs_reflink_trim_around_shared(ip, &imap, &shared);
+		error = xfs_reflink_trim_around_shared(ip, &imap,
+				&shared, NULL);
 	seq = xfs_iomap_inode_sequence(ip, shared ? IOMAP_F_SHARED : 0);
 	xfs_iunlock(ip, lockmode);
 
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 48013613663..d333e98b242 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -29,6 +29,7 @@
 #include "xfs_iomap.h"
 #include "xfs_ag.h"
 #include "xfs_ag_resv.h"
+#include "xfs_error.h"
 #include "xfs_health.h"
 #include "xfs_rtrefcount_btree.h"
 #include "xfs_rtalloc.h"
@@ -132,6 +133,183 @@
  * blocks.  If there are no shared extents, shared_offset and shared_len will be
  * set to 0;
  */
+void
+xfs_reflink_shared_cache_put(
+	struct xfs_reflink_shared_cache *cache,
+	struct xfs_trans	*tp,
+	int			error)
+{
+	if (cache->cur) {
+		xfs_btree_del_cursor(cache->cur, error < 0 ?
+				XFS_BTREE_ERROR : XFS_BTREE_NOERROR);
+		cache->cur = NULL;
+	}
+	if (cache->agf_bp) {
+		xfs_trans_brelse(tp, cache->agf_bp);
+		cache->agf_bp = NULL;
+	}
+	cache->pag = NULL;
+	cache->positioned = false;
+	cache->eof_shared = false;
+	cache->consumed_end = 0;
+}
+
+/*
+ * Maximum forward distance (in fsblocks) we advance the cached refcount cursor
+ * incrementally before re-descending from the root.  Bounds the per-query scan
+ * so a far forward jump on a scattered layout cannot degenerate to O(N).
+ */
+#define XFS_REFLINK_SHARED_ADVANCE	8
+
+/*
+ * Incremental variant of xfs_refcount_find_shared() for the getbmap shared
+ * cache.  The getbmap extent walk visits extents in file offset order, which
+ * for freshly written or reflinked files is also increasing physical order,
+ * so the refcount cursor mostly advances forward.  Cache the record under the
+ * cursor and the end of the consumed shared range (consumed_end): every
+ * SHARED record before the cursor ends at or below consumed_end, so a query
+ * at or beyond consumed_end is answered by advancing with xfs_btree_increment
+ * instead of re-descending the btree from the root.  A backward jump, or a
+ * forward jump more than XFS_REFLINK_SHARED_ADVANCE fsblocks ahead of the
+ * cached record, repositions with one full lookup; this matches the per-extent
+ * lookup cost and bounds the advance so a scattered layout cannot degenerate
+ * to an O(N) scan per query.
+ *
+ * The refcount btree sorts SHARED records before COW records (the COW domain
+ * is a high flag bit in the startblock key), so reaching a COW record or the
+ * end of the btree means no SHARED records remain in the forward direction.
+ */
+static int
+xfs_reflink_find_shared_inc(
+	struct xfs_reflink_shared_cache	*cache,
+	xfs_agblock_t			agbno,
+	xfs_extlen_t			aglen,
+	xfs_agblock_t			*fbno,
+	xfs_extlen_t			*flen,
+	bool				find_end_of_shared)
+{
+	struct xfs_btree_cur	*cur = cache->cur;
+	struct xfs_refcount_irec *rc = &cache->rc_cur;
+	int			i, have, error;
+
+	trace_xfs_refcount_find_shared(cur, agbno, aglen);
+
+	*fbno = NULLAGBLOCK;
+	*flen = 0;
+
+	if (cache->eof_shared && agbno >= cache->consumed_end)
+		goto done;
+
+	/*
+	 * Reposition with a full lookup on the first query and on backward
+	 * jumps.  The lookup lands on the greatest SHARED start <= agbno and
+	 * records do not overlap, so all records before the cursor end at or
+	 * below agbno.
+	 */
+	if (!cache->positioned || agbno < cache->consumed_end ||
+	    (agbno > rc->rc_startblock &&
+	     agbno - rc->rc_startblock > XFS_REFLINK_SHARED_ADVANCE)) {
+		error = xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED,
+				agbno, &have);
+		if (error)
+			goto out_error;
+		if (!have) {
+			error = xfs_btree_increment(cur, 0, &have);
+			if (error)
+				goto out_error;
+			if (!have) {
+				cache->eof_shared = true;
+				goto done;
+			}
+		}
+		error = xfs_refcount_get_rec(cur, rc, &i);
+		if (error)
+			goto out_error;
+		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
+			xfs_btree_mark_sick(cur);
+			error = -EFSCORRUPTED;
+			goto out_error;
+		}
+		cache->positioned = true;
+		cache->eof_shared = false;
+		cache->consumed_end = agbno;
+	}
+
+	/* Advance to the first SHARED record that ends after agbno. */
+	while (rc->rc_domain == XFS_REFC_DOMAIN_SHARED &&
+	       rc->rc_startblock + rc->rc_blockcount <= agbno) {
+		error = xfs_btree_increment(cur, 0, &have);
+		if (error)
+			goto out_error;
+		if (!have) {
+			cache->eof_shared = true;
+			goto done;
+		}
+		error = xfs_refcount_get_rec(cur, rc, &i);
+		if (error)
+			goto out_error;
+		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
+			xfs_btree_mark_sick(cur);
+			error = -EFSCORRUPTED;
+			goto out_error;
+		}
+	}
+	if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED) {
+		cache->eof_shared = true;
+		goto done;
+	}
+
+	/* If the extent starts after the range we want, bail out */
+	if (rc->rc_startblock >= agbno + aglen)
+		goto done;
+
+	/* We found the start of a shared extent! */
+	*fbno = max(rc->rc_startblock, agbno);
+	*flen = min(rc->rc_blockcount - (*fbno - rc->rc_startblock),
+			agbno + aglen - *fbno);
+	if (!find_end_of_shared)
+		goto done;
+
+	/* Otherwise, find the end of this shared extent */
+	while (*fbno + *flen < agbno + aglen) {
+		error = xfs_btree_increment(cur, 0, &have);
+		if (error)
+			goto out_error;
+		if (!have) {
+			cache->eof_shared = true;
+			break;
+		}
+		error = xfs_refcount_get_rec(cur, rc, &i);
+		if (error)
+			goto out_error;
+		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
+			xfs_btree_mark_sick(cur);
+			error = -EFSCORRUPTED;
+			goto out_error;
+		}
+		if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED ||
+		    rc->rc_startblock >= agbno + aglen ||
+		    rc->rc_startblock != *fbno + *flen) {
+			if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED)
+				cache->eof_shared = true;
+			break;
+		}
+		*flen = min(*flen + rc->rc_blockcount, agbno + aglen - *fbno);
+	}
+
+done:
+	if (*flen)
+		cache->consumed_end = *fbno + *flen;
+	else if (cache->consumed_end < agbno)
+		cache->consumed_end = agbno;
+	trace_xfs_refcount_find_shared_result(cur, *fbno, *flen);
+	return 0;
+
+out_error:
+	trace_xfs_refcount_find_shared_error(cur, error, _RET_IP_);
+	return error;
+}
+
 static int
 xfs_reflink_find_shared(
 	struct xfs_mount	*mp,
@@ -139,7 +317,8 @@ xfs_reflink_find_shared(
 	const struct xfs_bmbt_irec *irec,
 	xfs_extlen_t		*shared_offset,
 	xfs_extlen_t		*shared_len,
-	bool			find_end_of_shared)
+	bool			find_end_of_shared,
+	struct xfs_reflink_shared_cache *cache)
 {
 	struct xfs_buf		*agbp;
 	struct xfs_perag	*pag;
@@ -150,15 +329,34 @@ xfs_reflink_find_shared(
 	pag = xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
 	orig_bno = XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
 
-	error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
-	if (error)
-		goto out;
-
-	cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
-	error = xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
-			&found_bno, shared_len, find_end_of_shared);
-	xfs_btree_del_cursor(cur, error);
-	xfs_trans_brelse(tp, agbp);
+	if (cache) {
+		/* Reuse the cached cursor while the extent stays in this AG. */
+		if (cache->pag != pag) {
+			xfs_reflink_shared_cache_put(cache, tp, 0);
+			error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
+			if (error)
+				goto out;
+			cache->cur = xfs_refcountbt_init_cursor(mp, tp,
+					agbp, pag);
+			cache->agf_bp = agbp;
+			cache->pag = pag;
+		}
+		error = xfs_reflink_find_shared_inc(cache, orig_bno,
+				irec->br_blockcount, &found_bno, shared_len,
+				find_end_of_shared);
+		if (error)
+			xfs_reflink_shared_cache_put(cache, tp, error);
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
@@ -228,7 +426,8 @@ int
 xfs_reflink_trim_around_shared(
 	struct xfs_inode	*ip,
 	struct xfs_bmbt_irec	*irec,
-	bool			*shared)
+	bool			*shared,
+	struct xfs_reflink_shared_cache *cache)
 {
 	struct xfs_mount	*mp = ip->i_mount;
 	xfs_extlen_t		shared_offset, shared_len;
@@ -247,7 +446,7 @@ xfs_reflink_trim_around_shared(
 				&shared_offset, &shared_len, true);
 	else
 		error = xfs_reflink_find_shared(mp, NULL, irec,
-				&shared_offset, &shared_len, true);
+				&shared_offset, &shared_len, true, cache);
 	if (error)
 		return error;
 
@@ -290,7 +489,7 @@ xfs_bmap_trim_cow(
 	}
 
 	/* Trim the mapping to the nearest shared extent boundary. */
-	return xfs_reflink_trim_around_shared(ip, imap, shared);
+	return xfs_reflink_trim_around_shared(ip, imap, shared, NULL);
 }
 
 int
@@ -1798,7 +1997,8 @@ xfs_reflink_inode_has_shared_extents(
 					&shared_offset, &shared_len, false);
 		else
 			error = xfs_reflink_find_shared(mp, tp, &got,
-					&shared_offset, &shared_len, false);
+					&shared_offset, &shared_len,
+					false, NULL);
 		if (error)
 			return error;
 
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 683c1841e64..cf31a8b1f31 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -6,6 +6,8 @@
 #ifndef __XFS_REFLINK_H
 #define __XFS_REFLINK_H 1
 
+#include "xfs_types.h"
+
 /*
  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
@@ -25,8 +27,22 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
 	return true;
 }
 
+/* Cached refcount btree cursor for repeated shared-extent queries. */
+struct xfs_reflink_shared_cache {
+	struct xfs_btree_cur	*cur;
+	struct xfs_buf		*agf_bp;
+	struct xfs_perag	*pag;
+	struct xfs_refcount_irec rc_cur;	/* record under the cursor */
+	xfs_agblock_t		consumed_end;	/* end of consumed SHARED */
+	bool			positioned;	/* cursor has been positioned */
+	bool			eof_shared;	/* no SHARED records ahead */
+};
+
+void xfs_reflink_shared_cache_put(struct xfs_reflink_shared_cache *cache,
+		struct xfs_trans *tp, int error);
 int xfs_reflink_trim_around_shared(struct xfs_inode *ip,
-		struct xfs_bmbt_irec *irec, bool *shared);
+		struct xfs_bmbt_irec *irec, bool *shared,
+		struct xfs_reflink_shared_cache *cache);
 int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
 		bool *shared);
 
-- 
2.34.1

