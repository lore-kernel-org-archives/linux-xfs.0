Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975458;
	b=Y/H7cal8GtTYvaQRm7VEW/J2DTkevKOrKhIIUy00uW5qpHnMfD+BKH/mDxOYSC5dXv4G
	 FRqxiSqT1rIv04ZvOFW7nAp/fHcwnF/2Hy4jSoC1yY1gQX2Q8ubMJD4ZziSAvnYwZOpKO
	 eWreqlhKpnqUP7SYks5yrMiRrRF4oJd+9LsaQPX3Ws/zsNltl+YWWaGNBohmILprJgL+I
	 7/bzfXMKDa0Eh+8wmTkA89AUWwhk3Lf3nmOHV2zn96eD2icb525iPNi9ZHEzx0xxmMUGW
	 yL3iRAREU6MqIq1iavYVT+5GZcH3WDRg/ZZLzlU7ksfxufIeE8AD8JNISOlj9avKjdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=4AuBG6QcP07bmpUNDekgMHC8pCpwjjXZzdz7KHNsUfc=;
	b=4SakacFGG84GC89n8AtZnKhVmNhOKvxp/ROQ7yclKM/YzwJmvSnKhqoRbjdCH7stIfbC
	 IfNCcUEChrSLFWHs8QIeSKbesk5rere4OGQ/JBAAuYgZBYtFs7My76DE/HhPfEbUjS46N
	 6Lwp4COhOJmAF3gUtlZYxnBbWvmi4vyQaiCRKvV5W8h0HLI6gBEJ2/Gis3WjE2/f7YkzC
	 i9aaXS3WXRE/S2CYGnATDzCOFheN7F5PyWkgJ+sfXyHe5reZaVVU8wr8mKL1OF/8Ml1kn
	 UynXX8b6gRqqM8qzRQ/jfwswJuSz62XZ2ZiJLlxgSn/4Q9YWsXbS4/syZISSpVmEoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2nrSsh0A;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8317A606A31D;
	Fri, 11 Dec 2026 07:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8317A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2nrSsh0A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=4AuBG6QcP07bmpUNDekgMHC8pCpwjjXZzdz7KHNsUfc=; b=2nrSsh0A5k548ZQA+cHmMBM40a
	vjhiqEflFRH9YM/b14V7p4QDc5j24rLF4elVUYdIALB6XpmlfxDljXUBZsSnyQTfedryzYmA6aztI
	lHA98pU8bjHqnhEA89KOnxKU9LR/ZmA5D4ZOJ5+vRyppyLERTx5lGvjDUMxxE40YtM0I9SY0MHElQ
	enu40wX7KYectzvxLqD6VFrX5uIky6c/iO6J63sg4FYjc8cnHsJMcEDNvHYwQsWibGc7W84WXHzI+
	IMt96rFgn35m/ujCKraPE18Q4Rba/bOC5Wp8RVf5cKC4RGd0DOo/aaK0GV19MlLHpLvJCPsGAWVrP
	hqYDYV9A==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvP6-0000000HZys-3Ovj;
	Fri, 11 Dec 2026 07:50:57 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Fengnan Chang <changfengnan@bytedance.com>,
	Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Carlos Maiolino <cmaiolino@redhat.com>
Subject: [PATCH 2/2] iomap: don't use struct iomap_iter for simple dio reads
Date: Fri, 11 Dec 2026 08:50:35 +0100
Message-ID: <20261211075044.4000714-3-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211075044.4000714-1-hch@lst.de>
References: <20261211075044.4000714-1-hch@lst.de>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Simple dio reads do not use the iter model, but instead always map
kust a single extent without calling back into the file system at
completion time.

Given that cacheline usage and zeroing costs where one of the main
motivations behind the simple dio read code, try to optimize it by
not using the relativly large struct iomap_iter, but only a plain
undecored iomap and a hand-crafted callback.

The downside of this is a bit of code duplication for the file system
callbacks, although even that has the upside of only inlining the
smaller special-purpose version compared to the generic one.

Fengnan Chang tested this with the workloads that originally motived
the simple dio read code, and the results are encouraging:

Single-core performance improves significantly:

  ext4 / IOPOLL:	+4.77% to +6.86%
  ext4 / IRQ:		+3.51% to +7.73%
  XFS / IOPOLL:		+4.77% to +12.03%
  XFS / IRQ:		+8.74% to +9.30%

perf stat reports a reduction by ~201 insns/IO on ext4 (5155.6 -> 4954.2)
and by ~365 +insns/IO on XFS (5501.7 -> 5136.7).

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>
Tested-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/ext4/file.c        | 35 +++++++++++++++++++++++++++++++-
 fs/ext4/inode.c       |  1 -
 fs/iomap/direct-io.c  | 26 +++++++++++++-----------
 fs/xfs/xfs_file.c     | 47 ++++++++++++++++++++++++++++++++++++++++++-
 fs/xfs/xfs_iomap.c    |  2 +-
 fs/xfs/xfs_iomap.h    |  4 ----
 include/linux/iomap.h | 41 +++++++++++++++++--------------------
 7 files changed, 113 insertions(+), 43 deletions(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index cfb22d0d5728..ea2f23d5c679 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -66,6 +66,39 @@ static bool ext4_should_use_dio(struct kiocb *iocb, struct iov_iter *iter)
 	return IS_ALIGNED(iocb->ki_pos | iov_iter_alignment(iter), dio_align);
 }
 
+static int ext4_simple_begin(struct kiocb *iocb, loff_t length,
+		struct iomap *iomap)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+	loff_t end = iocb->ki_pos + length - 1;
+	u8 blkbits = inode->i_blkbits;
+	struct ext4_map_blocks map;
+	int ret;
+
+	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
+		return -ERANGE;
+
+	if ((iocb->ki_pos >> blkbits) > EXT4_MAX_LOGICAL_BLOCK)
+		return -EINVAL;
+	map.m_lblk = iocb->ki_pos >> blkbits;
+	map.m_len = min_t(loff_t, end >> blkbits, EXT4_MAX_LOGICAL_BLOCK) -
+			  map.m_lblk + 1;
+	ret = ext4_map_blocks(NULL, inode, &map, 0);
+	if (ret < 0)
+		return ret;
+
+	if ((map.m_flags & EXT4_MAP_UNWRITTEN) ||
+	    !(map.m_flags & EXT4_MAP_MAPPED))
+		return -ENOTBLK;
+	iomap->flags = 0;
+	iomap->type = IOMAP_MAPPED;
+	iomap->bdev = inode->i_sb->s_bdev;
+	iomap->addr = (u64)map.m_pblk << blkbits;
+	iomap->offset = EXT4_LBLK_TO_B(inode, map.m_lblk);
+	iomap->length = EXT4_LBLK_TO_B(inode, map.m_len);
+	return 0;
+}
+
 static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	ssize_t ret;
@@ -91,7 +124,7 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		return generic_file_read_iter(iocb, to);
 	}
 
-	ret = iomap_dio_read_simple(iocb, to, ext4_iomap_begin);
+	ret = iomap_dio_read_simple(iocb, to, ext4_simple_begin);
 	if (ret == -ENOTBLK)
 		ret = iomap_dio_rw(iocb, to, ext4_iomap_next, NULL, 0, NULL, 0);
 	inode_unlock_shared(inode);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..e15b4b001e57 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4012,7 +4012,6 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
 	return ret;
 }
 
-
 int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned flags, struct iomap *iomap, struct iomap *srcmap)
 {
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 0d6ce1a30b2c..65f2928ef217 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -980,30 +980,32 @@ static void iomap_dio_simple_end_io(struct bio *bio)
 }
 
 ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
-		struct iomap_iter *iomi)
+		struct iomap *iomap)
 {
-	gfp_t gfp = (iomi->flags & IOMAP_NOWAIT) ? GFP_NOWAIT : GFP_KERNEL;
+	gfp_t gfp = (iocb->ki_flags & IOCB_NOWAIT) ? GFP_NOWAIT : GFP_KERNEL;
+	struct inode *inode = file_inode(iocb->ki_filp);
+	size_t count = iov_iter_count(iter);
 	struct iomap_dio_simple *sr;
 	unsigned int alignment;
 	struct bio *bio;
 	ssize_t ret;
 
-	if (iomi->iomap.type != IOMAP_MAPPED ||
-	    iomi->iomap.offset + iomi->iomap.length < iomi->pos + iomi->len ||
-	    (iomi->iomap.flags & IOMAP_F_INTEGRITY)) {
+	if (iomap->type != IOMAP_MAPPED ||
+	    iomap->offset + iomap->length < iocb->ki_pos + count ||
+	    (iomap->flags & IOMAP_F_INTEGRITY)) {
 		ret = -ENOTBLK;
 		goto out_dio_end;
 	}
 
-	alignment = iomap_dio_alignment(iomi->inode, iomi->iomap.bdev, 0);
-	if ((iomi->pos | iomi->len) & (alignment - 1)) {
+	alignment = iomap_dio_alignment(inode, iomap->bdev, 0);
+	if ((iocb->ki_pos | count) & (alignment - 1)) {
 		ret = -EINVAL;
 		goto out_dio_end;
 	}
 
 	trace_iomap_dio_rw_begin(iocb, iter, 0, 0);
 
-	bio = bio_alloc_bioset(iomi->iomap.bdev,
+	bio = bio_alloc_bioset(iomap->bdev,
 			       bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS),
 			       REQ_OP_READ, gfp, &iomap_dio_simple_pool);
 	if (!bio) {
@@ -1014,7 +1016,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 	sr->iocb = iocb;
 	sr->dio_flags = 0;
 
-	bio->bi_iter.bi_sector = iomap_sector(&iomi->iomap, iomi->pos);
+	bio->bi_iter.bi_sector = iomap_sector(iomap, iocb->ki_pos);
 	bio->bi_ioprio = iocb->ki_ioprio;
 
 	ret = bio_iov_iter_get_pages(bio, iter, BIO_MAX_SIZE,
@@ -1023,7 +1025,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 	if (unlikely(ret))
 		goto out_bio_put;
 
-	if (bio->bi_iter.bi_size != iomi->len) {
+	if (bio->bi_iter.bi_size != count) {
 		iov_iter_revert(iter, bio->bi_iter.bi_size);
 		ret = -ENOTBLK;
 		goto out_bio_release_pages;
@@ -1049,7 +1051,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	bio->bi_end_io = iomap_dio_simple_end_io;
 	submit_bio(bio);
-	trace_iomap_dio_rw_queued(iomi->inode, iocb->ki_pos, iomi->len);
+	trace_iomap_dio_rw_queued(inode, iocb->ki_pos, count);
 	return -EIOCBQUEUED;
 
 out_bio_release_pages:
@@ -1057,7 +1059,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 out_bio_put:
 	bio_put(bio);
 out_dio_end:
-	inode_dio_end(iomi->inode);
+	inode_dio_end(inode);
 	return ret;
 }
 EXPORT_SYMBOL_GPL(__iomap_dio_read_simple);
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index ad1ce4f99ad8..80408663b990 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -189,6 +189,51 @@ static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
 	.bio_set	= &iomap_ioend_bioset,
 };
 
+static int
+xfs_read_simple_begin(
+	struct kiocb		*iocb,
+	loff_t			length,
+	struct iomap		*iomap)
+{
+	struct xfs_inode	*ip = XFS_I(file_inode(iocb->ki_filp));
+	struct xfs_mount	*mp = ip->i_mount;
+	xfs_fileoff_t		offset_fsb = XFS_B_TO_FSBT(mp, iocb->ki_pos);
+	struct xfs_bmbt_irec	imap;
+	struct xfs_iext_cursor	icur;
+
+	if (xfs_is_shutdown(mp))
+		return -EIO;
+
+	if (iocb->ki_flags & IOCB_NOWAIT) {
+		if (xfs_need_iread_extents(&ip->i_df))
+			return -EAGAIN;
+		if (!xfs_ilock_nowait(ip, XFS_ILOCK_SHARED))
+			return -EAGAIN;
+	} else {
+		if (xfs_need_iread_extents(&ip->i_df))
+			return -ENOTBLK;
+		xfs_ilock(ip, XFS_ILOCK_SHARED);
+	}
+
+	/* Hole, unwritten or dealloc? Pass. */
+	if (!xfs_iext_lookup_extent(ip, &ip->i_df, offset_fsb, &icur, &imap) ||
+	    imap.br_startoff > offset_fsb ||
+	    imap.br_state == XFS_EXT_UNWRITTEN ||
+	    isnullstartblock(imap.br_startblock)) {
+		xfs_iunlock(ip, XFS_ILOCK_SHARED);
+		return -ENOTBLK;
+	}
+	xfs_iunlock(ip, XFS_ILOCK_SHARED);
+
+	iomap->flags = 0;
+	iomap->type = IOMAP_MAPPED;
+	iomap->addr = BBTOB(xfs_fsb_to_db(ip, imap.br_startblock));
+	iomap->offset = XFS_FSB_TO_B(mp, imap.br_startoff);
+	iomap->length = XFS_FSB_TO_B(mp, imap.br_blockcount);
+	iomap->bdev = xfs_inode_buftarg(ip)->bt_bdev;
+	return 0;
+}
+
 STATIC ssize_t
 xfs_file_dio_read(
 	struct kiocb		*iocb,
@@ -211,7 +256,7 @@ xfs_file_dio_read(
 		ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next,
 				&xfs_dio_read_bounce_ops, 0, NULL, 0);
 	} else {
-		ret = iomap_dio_read_simple(iocb, to, xfs_read_iomap_begin);
+		ret = iomap_dio_read_simple(iocb, to, xfs_read_simple_begin);
 		if (ret == -ENOTBLK)
 			ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next, NULL,
 					0, NULL, 0);
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff6145..08bd39294ebf 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -2201,7 +2201,7 @@ xfs_buffered_write_iomap_end(
 DEFINE_IOMAP_ITER_NEXT_END(xfs_buffered_write_iomap_next,
 		xfs_buffered_write_iomap_begin, xfs_buffered_write_iomap_end);
 
-int
+static int
 xfs_read_iomap_begin(
 	struct inode		*inode,
 	loff_t			offset,
diff --git a/fs/xfs/xfs_iomap.h b/fs/xfs/xfs_iomap.h
index 071fff666507..975201b7aad0 100644
--- a/fs/xfs/xfs_iomap.h
+++ b/fs/xfs/xfs_iomap.h
@@ -66,10 +66,6 @@ xfs_aligned_fsb_count(
 	return count_fsb;
 }
 
-int xfs_read_iomap_begin(struct inode *inode, loff_t offset,
-		loff_t length, unsigned flags, struct iomap *iomap,
-		struct iomap *srcmap);
-
 DECLARE_IOMAP_ITER_NEXT(xfs_buffered_write_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(xfs_direct_write_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(xfs_zoned_direct_write_iomap_next);
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index f23e0a4eef73..6c2172249bcd 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -750,23 +750,22 @@ void iomap_dio_bio_end_io(struct bio *bio);
  * Any other errno is a real result and is propagated as-is, in particular
  * -EAGAIN for IOCB_NOWAIT must reach the caller.
  *
- * The caller can only provide an iomap begin handler, and the iterator
- * is never advanced.
+ * There is no iomap_iter that can be advanced - the begin callback must map the
+ * entire I/O and fully initialize @iomap which is not pre-zeroed.
  */
+typedef int (*iomap_simple_begin_fn)(struct kiocb *iocb, loff_t length,
+		struct iomap *iomap);
 ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
-		struct iomap_iter *iomi);
+		struct iomap *iomap);
 static __always_inline ssize_t iomap_dio_read_simple(struct kiocb *iocb,
-		struct iov_iter *iter, iomap_iter_begin_fn begin)
+		struct iov_iter *iter, iomap_simple_begin_fn begin)
 {
-	struct iomap_iter iomi = {
-		.inode		= file_inode(iocb->ki_filp),
-		.pos		= iocb->ki_pos,
-		.len		= iov_iter_count(iter),
-		.flags		= IOMAP_DIRECT,
-	};
+	struct inode *inode = file_inode(iocb->ki_filp);
+	size_t count = iov_iter_count(iter);
+	struct iomap iomap;
 	ssize_t ret;
 
-	if (!iomi.len)
+	if (!count)
 		return 0;
 
 	/*
@@ -774,29 +773,25 @@ static __always_inline ssize_t iomap_dio_read_simple(struct kiocb *iocb,
 	 * early as it's the most common case to fail for typical direct IO
 	 * workloads.
 	 */
-	if (iomi.len > iomi.inode->i_sb->s_blocksize)
+	if (count > inode->i_sb->s_blocksize)
 		return -ENOTBLK;
-	if (iocb->ki_pos + iomi.len > i_size_read(iomi.inode))
+	if (iocb->ki_pos + count > i_size_read(inode))
 		return -ENOTBLK;
-	if (IS_ENCRYPTED(iomi.inode))
+	if (IS_ENCRYPTED(inode))
 		return -ENOTBLK;
 
-	ret = kiocb_write_and_wait(iocb, iomi.len);
+	ret = kiocb_write_and_wait(iocb, count);
 	if (ret)
 		return ret;
 
-	if (iocb->ki_flags & IOCB_NOWAIT)
-		iomi.flags |= IOMAP_NOWAIT;
-
-	inode_dio_begin(iomi.inode);
-	ret = begin(iomi.inode, iomi.pos, iomi.len, iomi.flags, &iomi.iomap,
-			&iomi.srcmap);
+	inode_dio_begin(inode);
+	ret = begin(iocb, count, &iomap);
 	if (ret) {
-		inode_dio_end(iomi.inode);
+		inode_dio_end(inode);
 		return ret;
 	}
 
-	return __iomap_dio_read_simple(iocb, iter, &iomi);
+	return __iomap_dio_read_simple(iocb, iter, &iomap);
 }
 
 #ifdef CONFIG_SWAP
-- 
2.53.0

