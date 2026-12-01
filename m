Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111425;
	b=a74k1xiEZ9ZIeDxYxtSFiN0OPSnF5x8BMWtj94LeQ6AbkbxsaWghtdyft8y1bfwnNEls
	 X+lmhOGun9fK68ck8AzrxE315GCdMSXK75fPDSWY/V/p9FkpKjm2sM1h9ChuUw2omYUrT
	 +pXETh9+62gsGDXGJrjBqFs5nVLKAyVnUekjwT4NVuSzBzy8zD0E4IFCytpmKR3Q80lGa
	 WSkTJs3669JJ4BjYBlt9Q21vVvljViNeZY3JaZ3xh6hgEDbzo0g6JGUN25w8wEbnVmd53
	 1wtRQzUUtQf8Ft6Ohf4rAwr0jrRj1LvfrdhDZmFWSwoiaEhhJCAYSLjNPn8vFhOCVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=O3t5WGSApRYDsLNLfW0YDyHCW5ZU8nxAMkMtMtgnatM=;
	b=b6XpyuQY5OlXtB7IZrOIaatTmHjUD8EagM+H8z4E0gPvRI0sRU8UFzADQnNGOO+8Reqt
	 cywtt+JRy3NQQs9VUR0CCfmkTQBrTKnUisjuUx+cDBfB5OWVavOAsItbQeWvmYLh1DSof
	 YzbW4QvMZWTsG0PzXwKA4yW6bGfKSQyC1+m+okmQC1F9SVlrnRM1VY0hcHNYBee5xJ505
	 fts9IxH/bv3geOzSWP5TLh7FkzxVwQ063T/p5YD/+kwBJb3HWP9hc6ECw0KDD3fysTuig
	 022sN4YlGAm/UEpTMXu2034ScNeP894fvUoeQEX32jYleqB9exiabcA/PnHrqWJ++NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=npElJs6P;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE3A606A31A;
	Tue,  1 Dec 2026 07:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=npElJs6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=O3
	t5WGSApRYDsLNLfW0YDyHCW5ZU8nxAMkMtMtgnatM=; b=npElJs6PP4nuI7MVgR
	MsQpPvobvxvz90gykN15/o7TPy7PrkfDr6bqkg/OXpqfFlDK4AeGDKELeYnMTEEL
	cV/JBjNgv+WlY9DC6PGRYAykJzvpeOLePMKvKeDSxFvzB8rdBFAbTk2F6CFn7zSd
	z5VBrS1I2m5dSt4Mrke9GBPdA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_7cbfA5rZzUfLQ--.2952S4;
	Tue, 01 Dec 2026 15:49:48 +0800 (CST)
From: zhangshida2026@163.com
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangshida2026@163.com,
	Shida Zhang <zhangshida@kylinos.cn>
Subject: [PATCH v3 2/2] xfs: optimize getfsmap by reusing and advancing the refcount cursor
Date: Tue,  1 Dec 2026 15:49:47 +0800
Message-Id: <20261201074947.3338021-3-zhangshida2026@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201074947.3338021-1-zhangshida2026@163.com>
References: <20261201074947.3338021-1-zhangshida2026@163.com>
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
X-CM-TRANSID:_____wD3_7cbfA5rZzUfLQ--.2952S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ww15WF1xKrWxAw43try7Wrg_yoW3urWxpF
	ZrtasxKw4ktF97Krn7J34jvF4fXw1Fyw48Jr9xGasav347tr13Xwn5KFyF9FZrCrWfArZF
	qFy5Cw1rK34F9aDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRIdgtUUUUU=
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5xyEkGsOfBx9PAAA3r

From: Shida Zhang <zhangshida@kylinos.cn>

GETFSMAP walks the rmap btree in increasing startblock order and asks
the refcount btree whether each record's blocks are shared.  For every
record, xfs_getfsmap_is_shared() allocates a refcount cursor and calls
xfs_refcount_find_shared(), which searches the btree from the root.
Both costs are paid per record even though the next query is almost
always the next refcount record.

Keep the refcount cursor in xfs_getfsmap_info for the whole group walk.
Position it once with xfs_refcount_lookup_le(), cache the record it
points at, and advance with xfs_btree_increment() as the rmap walk
moves forward.  Advance past records that end before the current block;
the first record ending after it decides: shared iff it is a SHARED
record that overlaps the query range, not shared if it is a COW record.
This gives the same answer as xfs_refcount_find_shared().  The cursor
is dropped when the walk leaves the group, before the AGF buffer is
released.

For example, with foo at blocks 10-19, bar a reflink copy of foo, and
baz alone at 20-29, one GETFSMAP call walks three rmap records:

  rmap record     shared?  old code        new code
  10-19 -> foo    yes      alloc + lookup  lookup once, cache
  10-19 -> bar    yes      alloc + lookup  cache hit
  20-29 -> baz    no       alloc + lookup  one step, EOF

A walk over 3000 reflinked files asks the question ~6000 times; the old
code does ~6000 cursor allocs and ~6000 root-to-leaf descents, the new
code one cursor and one descent per group.

Measured with a kernel-isolated FS_IOC_GETFSMAP loop over the whole data
device (3000 reflinked 256KB files, mkfs -m rmapbt=1,reflink=1 -d
agcount=4, Kunpeng 920 + NVMe), mean of three interleaved A/B runs:

                      original    this patch
  walk time           3016 us     330 us   (9.1x)
  xfs_btree_lookup    10.9%       ~0%      (% of cycles)

The cursor alloc/free and root-block get/put are gone too:
_raw_spin_unlock_irqrestore 13.2% -> 0.8%, kmem_cache_alloc 5.8% -> 0.4%.
The full fsmap output is byte-identical before and after (6421 records).

Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
---
 fs/xfs/xfs_fsmap.c | 138 ++++++++++++++++++++++++++++++++++++---------
 1 file changed, 112 insertions(+), 26 deletions(-)

diff --git a/fs/xfs/xfs_fsmap.c b/fs/xfs/xfs_fsmap.c
index fe9093c0987..bcd1b95aa66 100644
--- a/fs/xfs/xfs_fsmap.c
+++ b/fs/xfs/xfs_fsmap.c
@@ -13,6 +13,8 @@
 #include "xfs_inode.h"
 #include "xfs_trans.h"
 #include "xfs_btree.h"
+#include "xfs_error.h"
+#include "xfs_health.h"
 #include "xfs_rmap_btree.h"
 #include "xfs_trace.h"
 #include "xfs_rmap.h"
@@ -161,6 +163,9 @@ struct xfs_getfsmap_info {
 	struct xfs_fsmap_head	*head;
 	struct fsmap		*fsmap_recs;	/* mapping records */
 	struct xfs_buf		*agf_bp;	/* AGF, for refcount queries */
+	struct xfs_btree_cur	*refcount_cur;	/* cached refcountbt cursor */
+	struct xfs_refcount_irec rc_cur;	/* current refcount record */
+	bool			rc_done;	/* no more shared records to find */
 	struct xfs_group	*group;		/* group info, if applicable */
 	xfs_daddr_t		next_daddr;	/* next daddr we expect */
 	/* daddr of low fsmap key when we're using the rtbitmap */
@@ -205,15 +210,75 @@ xfs_getfsmap_dev_compare(
 /* Delete the btree cursors used by a getfsmap group walk. */
 static void
 xfs_getfsmap_del_cursors(
-	struct xfs_btree_cur	*bt_cur,
-	int			error)
+	struct xfs_getfsmap_info	*info,
+	struct xfs_btree_cur		*bt_cur,
+	int				error)
 {
+	int				derror;
+
+	derror = error < 0 ? XFS_BTREE_ERROR : XFS_BTREE_NOERROR;
+	if (info->refcount_cur) {
+		xfs_btree_del_cursor(info->refcount_cur, derror);
+		info->refcount_cur = NULL;
+		info->rc_done = false;
+	}
 	if (bt_cur)
-		xfs_btree_del_cursor(bt_cur, error < 0 ?
-				XFS_BTREE_ERROR : XFS_BTREE_NOERROR);
+		xfs_btree_del_cursor(bt_cur, derror);
 }
 
-/* Decide if this mapping is shared. */
+static int
+xfs_getfsmap_refcount_init(
+	struct xfs_trans		*tp,
+	struct xfs_getfsmap_info	*info,
+	xfs_agblock_t			agbno)
+{
+	struct xfs_mount		*mp = tp->t_mountp;
+	struct xfs_btree_cur		*cur;
+	int				have, i, error;
+
+	if (info->group->xg_type == XG_TYPE_RTG)
+		cur = xfs_rtrefcountbt_init_cursor(tp, to_rtg(info->group));
+	else
+		cur = xfs_refcountbt_init_cursor(mp, tp, info->agf_bp,
+				to_perag(info->group));
+	info->refcount_cur = cur;
+
+	error = xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED, agbno,
+			&have);
+	if (error)
+		goto out_error;
+	if (!have) {
+		error = xfs_btree_increment(cur, 0, &have);
+		if (error)
+			goto out_error;
+		if (!have) {
+			info->rc_done = true;
+			return 0;
+		}
+	}
+	error = xfs_refcount_get_rec(cur, &info->rc_cur, &i);
+	if (error)
+		goto out_error;
+	if (XFS_IS_CORRUPT(mp, i != 1)) {
+		xfs_btree_mark_sick(cur);
+		error = -EFSCORRUPTED;
+		goto out_error;
+	}
+	return 0;
+
+out_error:
+	xfs_getfsmap_del_cursors(info, NULL, error);
+	return error;
+}
+
+/*
+ * Decide if this mapping is shared.
+ *
+ * The rmapbt walk visits records in increasing startblock order, so the
+ * refcount cursor cached in @info only ever advances forward: position it
+ * once per group, then step with xfs_btree_increment() instead of
+ * re-searching from the root for every record.
+ */
 STATIC int
 xfs_getfsmap_is_shared(
 	struct xfs_trans		*tp,
@@ -222,32 +287,53 @@ xfs_getfsmap_is_shared(
 	bool				*stat)
 {
 	struct xfs_mount		*mp = tp->t_mountp;
-	struct xfs_btree_cur		*cur;
-	xfs_agblock_t			fbno;
-	xfs_extlen_t			flen = 0;
-	int				error;
+	struct xfs_refcount_irec	*rc = &info->rc_cur;
+	xfs_agblock_t			agbno = frec->rec_key;
+	int				have, i, error;
 
 	*stat = false;
 	if (!xfs_has_reflink(mp) || !info->group)
 		return 0;
 
-	if (info->group->xg_type == XG_TYPE_RTG)
-		cur = xfs_rtrefcountbt_init_cursor(tp, to_rtg(info->group));
-	else
-		cur = xfs_refcountbt_init_cursor(mp, tp, info->agf_bp,
-				to_perag(info->group));
+	if (info->rc_done)
+		return 0;
 
-	/* Are there any shared blocks here? */
-	error = xfs_refcount_find_shared(cur, frec->rec_key,
-			XFS_BB_TO_FSBT(mp, frec->len_daddr), &fbno, &flen,
-			false);
+	if (!info->refcount_cur) {
+		error = xfs_getfsmap_refcount_init(tp, info, agbno);
+		if (error)
+			return error;
+		if (info->rc_done)
+			return 0;
+	}
 
-	xfs_btree_del_cursor(cur, error);
-	if (error)
-		return error;
+	/* Advance to the first record that ends after agbno. */
+	while (rc->rc_startblock + rc->rc_blockcount <= agbno) {
+		error = xfs_btree_increment(info->refcount_cur, 0, &have);
+		if (error)
+			goto out_error;
+		if (!have) {
+			info->rc_done = true;
+			return 0;
+		}
+		error = xfs_refcount_get_rec(info->refcount_cur, &info->rc_cur, &i);
+		if (error)
+			goto out_error;
+		if (XFS_IS_CORRUPT(mp, i != 1)) {
+			xfs_btree_mark_sick(info->refcount_cur);
+			error = -EFSCORRUPTED;
+			goto out_error;
+		}
+	}
 
-	*stat = flen > 0;
+	/* Shared iff this SHARED record overlaps the query range. */
+	if (rc->rc_domain == XFS_REFC_DOMAIN_SHARED &&
+	    rc->rc_startblock < agbno + XFS_BB_TO_FSBT(mp, frec->len_daddr))
+		*stat = true;
 	return 0;
+
+out_error:
+	xfs_getfsmap_del_cursors(info, NULL, error);
+	return error;
 }
 
 static inline void
@@ -556,7 +642,7 @@ __xfs_getfsmap_datadev(
 		}
 
 		if (bt_cur) {
-			xfs_getfsmap_del_cursors(bt_cur, 0);
+			xfs_getfsmap_del_cursors(info, bt_cur, 0);
 			bt_cur = NULL;
 			xfs_trans_brelse(tp, info->agf_bp);
 			info->agf_bp = NULL;
@@ -596,7 +682,7 @@ __xfs_getfsmap_datadev(
 		info->group = NULL;
 	}
 
-	xfs_getfsmap_del_cursors(bt_cur, error);
+	xfs_getfsmap_del_cursors(info, bt_cur, error);
 	if (info->agf_bp) {
 		xfs_trans_brelse(tp, info->agf_bp);
 		info->agf_bp = NULL;
@@ -998,7 +1084,7 @@ xfs_getfsmap_rtdev_rmapbt(
 			xfs_rtgroup_unlock(to_rtg(bt_cur->bc_group),
 					XFS_RTGLOCK_RMAP |
 					XFS_RTGLOCK_REFCOUNT);
-			xfs_getfsmap_del_cursors(bt_cur, 0);
+			xfs_getfsmap_del_cursors(info, bt_cur, 0);
 			bt_cur = NULL;
 		}
 
@@ -1036,7 +1122,7 @@ xfs_getfsmap_rtdev_rmapbt(
 	if (bt_cur) {
 		xfs_rtgroup_unlock(to_rtg(bt_cur->bc_group),
 				XFS_RTGLOCK_RMAP | XFS_RTGLOCK_REFCOUNT);
-		xfs_getfsmap_del_cursors(bt_cur, error);
+		xfs_getfsmap_del_cursors(info, bt_cur, error);
 	}
 
 	/* loop termination case */
-- 
2.34.1

