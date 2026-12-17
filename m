Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496436;
	b=ewFkOmmPJVoYys6YVhN7jfNNyEQ6GuBkmf+0DOCvyhfhn5wbWfr86TPvU8IduPZyBw6w
	 3zuaAMlfFeJ9JEal70y/9VKLue6kZa7FsYnRL6/qy17LkEC6zWhVStYyWpPOQV2G9iBds
	 ilFgvVvC+uNp5loBtrQr1EiLOSaK3zXnd7rqHyIctelQsXYGX4Wzh1iReC3ciR28Zf6m2
	 wivIrBy4J3ABDbO6pqnsVg6vVO7lo3vQcabgmpxV0GLAmXu9XmRsVgUx3+0ltciTPLa1c
	 8buxpRmtPTOlpEriRrejAtpcCYZ7a4OZ0v9UKgJbUtw8GFmZoBxN8ikBj4MqT/H33Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496436;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=OgsazAUr4fmby8+rxYdkmnS3VHjN9SBu1cv2lxfuzM0=;
	b=GZxkl8wiCqXeTS8F8qYOZWNmbFK6p5NYbtfRKgQ38Sx2V7FNwtkRmeJaTzLCd/REs7lS
	 UsEuH49rgkur1jBp/tD4DqtMEfGp0XRBMXZy698MhW9ctOtm6qTLpMzKIA/L36xLNUSVK
	 j+quON0uIEBhUVgrcLwxTLBJs0rgDtdnu7iSYaAGY6kMrQieDFUyW+FA8lnFKH8mUUvSK
	 C3+YVPn/aKBVRnaAT9ATrDh6BJsAaEz34tGhNI7T9QAOojkWWNBk5DguHWoP/JrAC6EkV
	 GdFu591fgLXwJyW9Vr1pO8DoJj1oTJxP0JLA+w+nv2mTHfff2d2oRH6kZmo5r39QjzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bGdnKV1j;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20F8606A31D;
	Thu, 17 Dec 2026 08:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D20F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bGdnKV1j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Og
	sazAUr4fmby8+rxYdkmnS3VHjN9SBu1cv2lxfuzM0=; b=bGdnKV1j/94BS+M5yS
	R/wx2LDXajnw++xkXBi3ULbSWEqbOWBwQgTs3hplOCPpS7uu8US9+DggkFpAbiVy
	mCPABBwubMxhv0nrVwRVxB9DH7VWEg49UzGg6LS3UrHvCH6Wuv4DKR9HGr1/0mf3
	A2npeKyYUtcEdtTDLneX9oIqI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBHTpdHniNrRWDdOQ--.34552S4;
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
Subject: [PATCH v4 2/2] xfs: step the getbmap refcount cursor forward
Date: Thu, 17 Dec 2026 16:33:11 +0800
Message-Id: <20261217083311.2455975-3-zhangshida@kylinos.cn>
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
X-CM-TRANSID:_____wBHTpdHniNrRWDdOQ--.34552S4
X-Coremail-Antispam: 1Uf129KBjvAXoWfJry5JF1fCFyftw13CF1Utrb_yoW8Wr47Go
	WIkwn8tw40gw17Cr45KF9xJ3yUuFs0gFs7Gr4Ygr1Yv3Z3Ar15uw1qqa45X3y5XrsYkr1r
	A34xX3yFqan7Z3yfn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUsoGHUUUUU
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5wldaWsjnkk-VwAA3t

The getbmap shared-extent walk now reuses one refcount btree cursor per
AG, but every query still re-descends from the root via
xfs_refcount_lookup_le() even when the answer is the next record.

Use the cursor's position instead: look up once, cache the record, then
step forward with xfs_btree_increment() instead of re-searching from the
root.  The walk visits extents in file offset order, which for freshly
written or reflinked files is mostly increasing physical order, so the
cursor mostly advances forward.

The walk is implemented once, as xfs_refcount_find_shared_walk(): a
small state struct holds the cursor, the record under it and the
consumed/eof position, and xfs_refcount_find_shared() becomes a one-shot
wrapper that passes a fresh state, so its callers keep their behavior.
The getbmap policy (the advance bound, when to reposition) stays in
xfs_reflink.c.

The forward advance is bounded by XFS_REFLINK_SHARED_ADVANCE (8
fsblocks), measured from the end of the cached record so a shared record
longer than the bound still advances.  On a fragmented file with a
shared record per block, cursor cached on the record [102, 110):

  next query   gap from end(110)   action
  106          within the record   cache hit, no step
  114          4  (<= 8)           step forward
  200          90 (> 8)            one lookup_le(), not 90 increments
  50           backward            one lookup_le()

Records are non-overlapping and at least one fsblock long, so the bound
is at most 8 in-leaf steps - cheaper than one root-to-leaf descent.  An
unbounded version regressed 7.2x on a scattered file.

When the extent starts unshared and the shared record begins later
inside it, trim_around_shared() only reports the unshared prefix and
re-queries at the shared start, so the find-end walk is skipped and the
consumed watermark is set to the shared start; the next query then
advances from the cached cursor instead of re-descending.  *flen is then
the first record's overlap, not the merged run; the only caller that
finds the end discards *flen in that case.

Backward jumps always reposition: a symmetric variant that also steps
backward within the bound measured ~4% slower on contiguous and equal on
scattered - near-backward jumps are too rare to pay for the per-query
direction logic.

Worst case: every extent a backward or far-forward jump.  Every query
then repositions with one descent and the advance never fires; the win
comes from the cursor hoist alone.  Total work stays O(N log N), the
same class as the original.

Measured with the same kernel-isolated GETBMAPX loop, mean of three
interleaved A/B runs, srcversion verified per leg:

                      original    series tip
  contiguous 10000    13010 us    2314 us  (5.6x)
  scattered 3000       3804 us    2286 us  (1.7x, no regression)

On scattered layouts the advance rarely fires (backward and far jumps
reposition), so that speedup comes from the hoist (patch 1); the
advance's gain is on the forward, mostly-increasing pattern.

The batch size trades lock-hold length against re-acquire cost.  A sweep
of XFS_REFLINK_SHARED_BATCH sizes on the contiguous file, same method:

  batch extents    8     16    32    64    128   1024
  % of peak        54    71    86    91    97    100

128 is the lowest size that keeps most of the win: ~97% of the peak
here and ~98% on the scattered file, while 64 drops to ~91%.  It also
bounds the AGF hold to 128 extent queries per release, whose effect on
a concurrent writer was measured to be below the workload's own noise
(previous patch).

Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
---
 fs/xfs/libxfs/xfs_refcount.c | 192 ++++++++++++++++++++++++-----------
 fs/xfs/libxfs/xfs_refcount.h |  19 ++++
 fs/xfs/xfs_reflink.c         |  34 +++++--
 fs/xfs/xfs_reflink.h         |   4 +-
 4 files changed, 184 insertions(+), 65 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_refcount.c b/fs/xfs/libxfs/xfs_refcount.c
index 6b67308fa59..ad5be8018b3 100644
--- a/fs/xfs/libxfs/xfs_refcount.c
+++ b/fs/xfs/libxfs/xfs_refcount.c
@@ -1626,23 +1626,46 @@ xfs_refcount_decrease_extent(
 }
 
 /*
- * Given an AG extent, find the lowest-numbered run of shared blocks
- * within that range and return the range in fbno/flen.  If
- * find_end_of_shared is set, return the longest contiguous extent of
- * shared blocks; if not, just return the first extent we find.  If no
- * shared blocks are found, fbno and flen will be set to NULLAGBLOCK
- * and 0, respectively.
+ * Check a btree record returned by xfs_refcount_get_rec() and mark the btree
+ * sick if it is malformed.
  */
-int
-xfs_refcount_find_shared(
+static int
+xfs_refcount_check_rec(
 	struct xfs_btree_cur		*cur,
+	int				stat)
+{
+	if (XFS_IS_CORRUPT(cur->bc_mp, stat != 1)) {
+		xfs_btree_mark_sick(cur);
+		return -EFSCORRUPTED;
+	}
+	return 0;
+}
+
+/*
+ * Given an AG extent, find the lowest-numbered run of shared blocks within
+ * that range, starting from the walk state's cursor position.  The state
+ * caches the record under the cursor and the end of the consumed shared range
+ * between calls, so a caller that walks a file's extents can step forward
+ * instead of re-descending from the root every time.
+ *
+ * A zeroed state (positioned == false) performs one full lookup, which is
+ * exactly the one-shot xfs_refcount_find_shared() behavior.
+ *
+ * If the shared region starts after agbno, the find-end walk is skipped and
+ * *flen is only the first record's overlap, not the merged run: the caller
+ * discards *flen when *fbno > agbno and re-queries at the shared start.
+ */
+int
+xfs_refcount_find_shared_walk(
+	struct xfs_refcount_walk	*walk,
 	xfs_agblock_t			agbno,
 	xfs_extlen_t			aglen,
 	xfs_agblock_t			*fbno,
 	xfs_extlen_t			*flen,
 	bool				find_end_of_shared)
 {
-	struct xfs_refcount_irec	tmp;
+	struct xfs_btree_cur		*cur = walk->cur;
+	struct xfs_refcount_irec	*rc = &walk->rc_cur;
 	int				i;
 	int				have;
 	int				error;
@@ -1653,62 +1676,80 @@ xfs_refcount_find_shared(
 	*fbno = NULLAGBLOCK;
 	*flen = 0;
 
-	/* Try to find a refcount extent that crosses the start */
-	error = xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED, agbno,
-			&have);
-	if (error)
-		goto out_error;
-	if (!have) {
-		/* No left extent, look at the next one */
-		error = xfs_btree_increment(cur, 0, &have);
+	if (walk->eof_shared && agbno >= walk->consumed_end)
+		goto done;
+
+	/*
+	 * Reposition with a full lookup on the first query and whenever the
+	 * caller cleared ->positioned (a backward or far-forward jump).  The
+	 * lookup lands on the greatest SHARED start <= agbno and records do
+	 * not overlap, so every record before the cursor ends at or below
+	 * agbno.
+	 */
+	if (!walk->positioned) {
+		error = xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED,
+				agbno, &have);
 		if (error)
 			goto out_error;
-		if (!have)
-			goto done;
-	}
-	error = xfs_refcount_get_rec(cur, &tmp, &i);
-	if (error)
-		goto out_error;
-	if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
-		xfs_btree_mark_sick(cur);
-		error = -EFSCORRUPTED;
-		goto out_error;
+		if (!have) {
+			/* No left extent, look at the next one */
+			error = xfs_btree_increment(cur, 0, &have);
+			if (error)
+				goto out_error;
+			if (!have) {
+				walk->eof_shared = true;
+				goto done;
+			}
+		}
+		error = xfs_refcount_get_rec(cur, rc, &i);
+		if (error)
+			goto out_error;
+		error = xfs_refcount_check_rec(cur, i);
+		if (error)
+			goto out_error;
+		walk->positioned = true;
+		walk->eof_shared = false;
+		walk->consumed_end = agbno;
 	}
-	if (tmp.rc_domain != XFS_REFC_DOMAIN_SHARED)
-		goto done;
 
-	/* If the extent ends before the start, look at the next one */
-	if (tmp.rc_startblock + tmp.rc_blockcount <= agbno) {
+	/* Advance to the first SHARED record that ends after agbno. */
+	while (rc->rc_domain == XFS_REFC_DOMAIN_SHARED &&
+	       rc->rc_startblock + rc->rc_blockcount <= agbno) {
 		error = xfs_btree_increment(cur, 0, &have);
 		if (error)
 			goto out_error;
-		if (!have)
+		if (!have) {
+			walk->eof_shared = true;
 			goto done;
-		error = xfs_refcount_get_rec(cur, &tmp, &i);
+		}
+		error = xfs_refcount_get_rec(cur, rc, &i);
 		if (error)
 			goto out_error;
-		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
-			xfs_btree_mark_sick(cur);
-			error = -EFSCORRUPTED;
+		error = xfs_refcount_check_rec(cur, i);
+		if (error)
 			goto out_error;
-		}
-		if (tmp.rc_domain != XFS_REFC_DOMAIN_SHARED)
-			goto done;
+	}
+	if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED) {
+		walk->eof_shared = true;
+		goto done;
 	}
 
 	/* If the extent starts after the range we want, bail out */
-	if (tmp.rc_startblock >= agbno + aglen)
+	if (rc->rc_startblock >= agbno + aglen)
 		goto done;
 
 	/* We found the start of a shared extent! */
-	if (tmp.rc_startblock < agbno) {
-		tmp.rc_blockcount -= (agbno - tmp.rc_startblock);
-		tmp.rc_startblock = agbno;
-	}
-
-	*fbno = tmp.rc_startblock;
-	*flen = min(tmp.rc_blockcount, agbno + aglen - *fbno);
-	if (!find_end_of_shared)
+	*fbno = max(rc->rc_startblock, agbno);
+	*flen = min(rc->rc_blockcount - (*fbno - rc->rc_startblock),
+			agbno + aglen - *fbno);
+	/*
+	 * When the shared region starts inside the queried range, stop at its
+	 * start instead of merging the run: the only caller that finds the end
+	 * (trim_around_shared) discards *flen whenever *fbno > agbno, and
+	 * consuming the run here would force the follow-up query to reposition.
+	 * *flen is then the first record's overlap, not the merged run.
+	 */
+	if (!find_end_of_shared || *fbno > agbno)
 		goto done;
 
 	/* Otherwise, find the end of this shared extent */
@@ -1716,25 +1757,35 @@ xfs_refcount_find_shared(
 		error = xfs_btree_increment(cur, 0, &have);
 		if (error)
 			goto out_error;
-		if (!have)
+		if (!have) {
+			walk->eof_shared = true;
 			break;
-		error = xfs_refcount_get_rec(cur, &tmp, &i);
+		}
+		error = xfs_refcount_get_rec(cur, rc, &i);
 		if (error)
 			goto out_error;
-		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
-			xfs_btree_mark_sick(cur);
-			error = -EFSCORRUPTED;
+		error = xfs_refcount_check_rec(cur, i);
+		if (error)
 			goto out_error;
-		}
-		if (tmp.rc_domain != XFS_REFC_DOMAIN_SHARED ||
-		    tmp.rc_startblock >= agbno + aglen ||
-		    tmp.rc_startblock != *fbno + *flen)
+		if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED ||
+		    rc->rc_startblock >= agbno + aglen ||
+		    rc->rc_startblock != *fbno + *flen) {
+			if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED)
+				walk->eof_shared = true;
 			break;
-		*flen = min(*flen + tmp.rc_blockcount, agbno + aglen - *fbno);
+		}
+		*flen = min(*flen + rc->rc_blockcount, agbno + aglen - *fbno);
 	}
 
 done:
+	if (*flen && *fbno > agbno)
+		walk->consumed_end = *fbno;
+	else if (*flen)
+		walk->consumed_end = *fbno + *flen;
+	else if (walk->consumed_end < agbno)
+		walk->consumed_end = agbno;
 	trace_xfs_refcount_find_shared_result(cur, *fbno, *flen);
+	return 0;
 
 out_error:
 	if (error)
@@ -1742,6 +1793,31 @@ xfs_refcount_find_shared(
 	return error;
 }
 
+/*
+ * Given an AG extent, find the lowest-numbered run of shared blocks
+ * within that range and return the range in fbno/flen.  If
+ * find_end_of_shared is set, return the longest contiguous extent of
+ * shared blocks; if not, just return the first extent we find.  If no
+ * shared blocks are found, fbno and flen will be set to NULLAGBLOCK
+ * and 0, respectively.
+ */
+int
+xfs_refcount_find_shared(
+	struct xfs_btree_cur		*cur,
+	xfs_agblock_t			agbno,
+	xfs_extlen_t			aglen,
+	xfs_agblock_t			*fbno,
+	xfs_extlen_t			*flen,
+	bool				find_end_of_shared)
+{
+	struct xfs_refcount_walk	walk = {
+		.cur			= cur,
+	};
+
+	return xfs_refcount_find_shared_walk(&walk, agbno, aglen, fbno,
+			flen, find_end_of_shared);
+}
+
 /*
  * Recovering CoW Blocks After a Crash
  *
diff --git a/fs/xfs/libxfs/xfs_refcount.h b/fs/xfs/libxfs/xfs_refcount.h
index f2e299a716a..c17d66bb522 100644
--- a/fs/xfs/libxfs/xfs_refcount.h
+++ b/fs/xfs/libxfs/xfs_refcount.h
@@ -6,6 +6,8 @@
 #ifndef __XFS_REFCOUNT_H__
 #define __XFS_REFCOUNT_H__
 
+#include "xfs_types.h"
+
 struct xfs_trans;
 struct xfs_mount;
 struct xfs_perag;
@@ -90,6 +92,23 @@ extern int xfs_refcount_find_shared(struct xfs_btree_cur *cur,
 		xfs_agblock_t agbno, xfs_extlen_t aglen, xfs_agblock_t *fbno,
 		xfs_extlen_t *flen, bool find_end_of_shared);
 
+/*
+ * Cached position for a sequence of shared-extent queries on one refcount
+ * cursor.  A zeroed state makes xfs_refcount_find_shared_walk() behave like a
+ * single one-shot lookup; a caller that walks a range keeps it between calls.
+ */
+struct xfs_refcount_walk {
+	struct xfs_btree_cur		*cur;
+	struct xfs_refcount_irec	rc_cur;
+	xfs_agblock_t			consumed_end;
+	bool				positioned;
+	bool				eof_shared;
+};
+
+int xfs_refcount_find_shared_walk(struct xfs_refcount_walk *walk,
+		xfs_agblock_t agbno, xfs_extlen_t aglen, xfs_agblock_t *fbno,
+		xfs_extlen_t *flen, bool find_end_of_shared);
+
 void xfs_refcount_alloc_cow_extent(struct xfs_trans *tp, bool isrt,
 		xfs_fsblock_t fsb, xfs_extlen_t len);
 void xfs_refcount_free_cow_extent(struct xfs_trans *tp, bool isrt,
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index da5024fcd4e..4e111a06825 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -133,15 +133,16 @@ xfs_reflink_shared_cache_drop(
 	struct xfs_reflink_shared_cache *cache,
 	int			error)
 {
-	if (cache->cur) {
-		xfs_btree_del_cursor(cache->cur, error);
-		cache->cur = NULL;
+	if (cache->walk.cur) {
+		xfs_btree_del_cursor(cache->walk.cur, error);
+		cache->walk.cur = NULL;
 	}
 	if (cache->agf_bp) {
 		xfs_trans_brelse(cache->tp, cache->agf_bp);
 		cache->agf_bp = NULL;
 	}
 	cache->pag = NULL;
+	memset(&cache->walk, 0, sizeof(cache->walk));
 	cache->nr_queries = 0;
 }
 
@@ -160,6 +161,13 @@ xfs_reflink_shared_cache_destroy(
 	}
 }
 
+/*
+ * Maximum forward distance (in fsblocks) we advance the cached refcount cursor
+ * incrementally before re-descending from the root.  Bounds the per-query scan
+ * so a far forward jump on a scattered layout cannot degenerate to O(N).
+ */
+#define XFS_REFLINK_SHARED_ADVANCE	8
+
 /*
  * Given a file mapping for the data device, find the lowest-numbered run of
  * shared blocks within that mapping and return it in shared_offset/shared_len.
@@ -195,13 +203,27 @@ xfs_reflink_find_shared(
 			error = xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
 			if (error)
 				goto out;
-			cache->cur = xfs_refcountbt_init_cursor(mp, cache->tp,
-					agbp, pag);
+			cache->walk.cur = xfs_refcountbt_init_cursor(mp,
+					cache->tp, agbp, pag);
 			cache->agf_bp = agbp;
 			cache->pag = pag;
 		}
 
-		error = xfs_refcount_find_shared(cache->cur, orig_bno,
+		/*
+		 * Reposition on a backward or far-forward jump; otherwise the
+		 * walk advances from the cached record.  The advance bound
+		 * keeps a scattered layout from degenerating to O(N) steps.
+		 */
+		if (cache->walk.positioned &&
+		    (orig_bno < cache->walk.consumed_end ||
+		     (orig_bno > cache->walk.rc_cur.rc_startblock +
+					cache->walk.rc_cur.rc_blockcount &&
+		      orig_bno - (cache->walk.rc_cur.rc_startblock +
+					cache->walk.rc_cur.rc_blockcount) >
+					XFS_REFLINK_SHARED_ADVANCE)))
+			cache->walk.positioned = false;
+
+		error = xfs_refcount_find_shared_walk(&cache->walk, orig_bno,
 				irec->br_blockcount, &found_bno, shared_len,
 				find_end_of_shared);
 		if (error)
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 0c56db42dc1..93461531bc9 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -6,6 +6,8 @@
 #ifndef __XFS_REFLINK_H
 #define __XFS_REFLINK_H 1
 
+#include "xfs_refcount.h"
+
 /*
  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
@@ -30,7 +32,7 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
 
 /* Cached refcount btree cursor for repeated shared-extent queries. */
 struct xfs_reflink_shared_cache {
-	struct xfs_btree_cur	*cur;		/* cached cursor */
+	struct xfs_refcount_walk walk;	/* libxfs walk position */
 	/*
 	 * AGF buffer and AG.  agf_bp is the reference this cache owns (the
 	 * cursor only points at it); pag is borrowed from the cursor, which
-- 
2.34.1

