Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287075;
	b=4wdad234bgbI1Ua6lrlZBwRUINyCulEVAY9lF88zfktpsULOfKBnsqBteXtT/iDGms4W
	 kOGQf/hgoRgm0VJ35+DtT9f0iOfWQqr9wlSHeJwF8/4/H+74nctid7RKQ0JD1DtrTyT89
	 WqmcRKoP5tKmwJp4BAD05XRBAwo1lXi5KDrFjl1B8t3lWzhSHxLCgYsl+w/NsD+w2A/fi
	 +MD9EHk/OmZ26z1P5efTdNrZe0RtyQhQ63VcvUQi8yudRVqF/Ph2Aw5mr72rC6ptiEhN6
	 HZGzIMH4Wti7PkvIFnl4pHsATJutDqzo6gqTRzY2M3+EmojHMW4vjYVS/NBGFODRvzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287075;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=gxEpii5jY98AEKydDPtvoD+EhnWyFHNCFHAdryjWeqY=;
	b=d5zoT5Q+0pdlW62TOc/XLQctIwwhvY31WOP/oQtU5Rcroy+vtkYiBit7HHO7zlSVjWnp
	 yoPwCVcW+P6qAjYuuytS9GW8IJ66eOdy6a4nSn18I9E7gZ8/9wnPU5xfSWY1A6ebJH6Xf
	 AeAAPoc+7cM+ET6C9eeYJmJVtyBNjilldxBJMXaTDWHYJkpKHt6E8FbKNF17AtGI4D0Hp
	 f6XomZhf+g8+LP7a3Y6nA8zafx64DeCtPjKXtqchKD8X8AZ5uSqREo0B87N0I6zXAvdfU
	 OZTzVs2uPhXXnWFAyRWTVBkVKM5qLI8VKQB4XgdNyeJ+zTkqy6Kc9iFPsu7VGKYjZXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9c+Y8ev;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E18606A322;
	Thu,  3 Dec 2026 08:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E18606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o9c+Y8ev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=gxEpii5jY98AEKydDPtvoD+EhnWyFHNCFHAdryjWeqY=; b=o9c+Y8evy5qj0j8iduph4O4ySK
	rzytJl9IlI1J+uZRoNhiiYm5DRbnw8HT/Gbv0rHyhz4uDpMwxrevOfFmlc8nwVb/l8FPgBYGiMw+G
	myDrPN07jt+4PR0sJZ3J29OiOoXhdk7yYLx+tSBNK1/sUKU08RHC8dukO7Osev6HpTI8nptZFgDva
	w6qD3Tmy2Je+xK+fz+g2Qc+cz42hn2ahjZfjaoeegteFIttFrrkh3TqhYapi1uR7so141CD728xd/
	T0i3WpoWzEtMIjVeYb78Zh/OPFrmRAc3wzJ0+gfI/P28IJV7kGHd8C465VmUlgTlpvqC4J9cAAGtM
	Wub2Ai4w==;
Received: from 2a02-8389-2301-9f00-1d8d-b225-bb4b-bd8f.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:1d8d:b225:bb4b:bd8f] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2K5-0000000Dsh2-0eLy;
	Thu, 03 Dec 2026 08:37:49 +0000
From: Christoph Hellwig <hch@lst.de>
To: brauner@kernel.org
Cc: cem@kernel.org,
	tytso@mit.edu,
	changfengnan@bytedance.com,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH] iomap: don't use iomap_iter for simple dio reads
Date: Thu,  3 Dec 2026 09:36:40 +0100
Message-ID: <20261203083744.2089627-1-hch@lst.de>
X-Mailer: git-send-email 2.53.0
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

Simple dio reads do not use the iter model, instead they only support
a one-time mapping.  Removing the relatively larger iomap_iter and
provide separate callbacks that directly do the read-only mapping.
The downside of this is a bit of code duplication for the file system
callbacks, although even that has the small upside of only inlining
the smaller special-purpose version compared to the generic one.

Fengnan Chang tested this with the workloads that originally motived
the simple dio read code, and the results are encouraging:

Single-core performance improves significantly:

  ext4 / IOPOLL:	+4.77% to +6.86%
  ext4 / IRQ:		+3.51% to +7.73%
  XFS / IOPOLL:		+4.77% to +12.03%
  XFS/ IRQ:		+8.74% to +9.30%

perf stat reports a reduction by ~201 insns/IO on ext4 (5155.6 -> 4954.2)
and by ~365 +insns/IO on XFS (5501.7 -> 5136.7).

Signed-off-by: Christoph Hellwig <hch@lst.de>
Tested-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/ext4/ext4.h        |  3 ---
 fs/ext4/file.c        | 39 +++++++++++++++++++++++++++++++++-
 fs/ext4/inode.c       |  3 +--
 fs/iomap/direct-io.c  | 26 ++++++++++++-----------
 fs/xfs/xfs_file.c     | 49 ++++++++++++++++++++++++++++++++++++++++++-
 fs/xfs/xfs_iomap.c    |  2 +-
 fs/xfs/xfs_iomap.h    |  4 ----
 include/linux/iomap.h | 37 ++++++++++++++++----------------
 8 files changed, 120 insertions(+), 43 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..128198ecf064 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -4371,9 +4371,6 @@ DECLARE_IOMAP_ITER_NEXT(ext4_iomap_buffered_da_write_next);
 
 extern const struct iomap_write_ops ext4_iomap_write_ops;
 
-int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
-		unsigned flags, struct iomap *iomap, struct iomap *srcmap);
-
 static inline int ext4_buffer_uptodate(struct buffer_head *bh)
 {
 	/*
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index cfb22d0d5728..856bfb2b5654 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -66,6 +66,43 @@ static bool ext4_should_use_dio(struct kiocb *iocb, struct iov_iter *iter)
 	return IS_ALIGNED(iocb->ki_pos | iov_iter_alignment(iter), dio_align);
 }
 
+static int ext4_simple_begin(struct inode *inode, loff_t offset, loff_t length,
+		unsigned flags, struct iomap *iomap)
+{
+	struct ext4_map_blocks map;
+	u8 blkbits = inode->i_blkbits;
+	int ret;
+
+	if ((offset >> blkbits) > EXT4_MAX_LOGICAL_BLOCK)
+		return -EINVAL;
+	if (WARN_ON_ONCE(ext4_has_inline_data(inode)))
+		return -ERANGE;
+
+	/*
+	 * Calculate the first and last logical blocks respectively.
+	 */
+	map.m_lblk = offset >> blkbits;
+	map.m_len = min_t(loff_t, (offset + length - 1) >> blkbits,
+			  EXT4_MAX_LOGICAL_BLOCK) - map.m_lblk + 1;
+
+	ASSERT(!(flags & IOMAP_WRITE));
+
+	ret = ext4_map_blocks(NULL, inode, &map, 0);
+	if (ret < 0)
+		return ret;
+	if ((map.m_flags & EXT4_MAP_UNWRITTEN) ||
+	    !(map.m_flags & EXT4_MAP_MAPPED))
+		return -ENOTBLK;
+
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
@@ -91,7 +128,7 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		return generic_file_read_iter(iocb, to);
 	}
 
-	ret = iomap_dio_read_simple(iocb, to, ext4_iomap_begin);
+	ret = iomap_dio_read_simple(iocb, to, ext4_simple_begin);
 	if (ret == -ENOTBLK)
 		ret = iomap_dio_rw(iocb, to, ext4_iomap_next, NULL, 0, NULL, 0);
 	inode_unlock_shared(inode);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..f987991b48c2 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4012,8 +4012,7 @@ static int ext4_iomap_alloc(struct inode *inode, struct ext4_map_blocks *map,
 	return ret;
 }
 
-
-int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
+static int ext4_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned flags, struct iomap *iomap, struct iomap *srcmap)
 {
 	int ret;
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 0d6ce1a30b2c..6fa1ca9c30b7 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -980,30 +980,32 @@ static void iomap_dio_simple_end_io(struct bio *bio)
 }
 
 ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
-		struct iomap_iter *iomi)
+		unsigned flags, struct iomap *iomap)
 {
-	gfp_t gfp = (iomi->flags & IOMAP_NOWAIT) ? GFP_NOWAIT : GFP_KERNEL;
+	struct inode *inode = file_inode(iocb->ki_filp);
+	size_t count = iov_iter_count(iter);
+	gfp_t gfp = (flags & IOMAP_NOWAIT) ? GFP_NOWAIT : GFP_KERNEL;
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
index ad1ce4f99ad8..ba46156128df 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -189,6 +189,53 @@ static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
 	.bio_set	= &iomap_ioend_bioset,
 };
 
+static int
+xfs_read_simple_begin(
+	struct inode		*inode,
+	loff_t			offset,
+	loff_t			length,
+	unsigned		flags,
+	struct iomap		*iomap)
+{
+	struct xfs_inode	*ip = XFS_I(inode);
+	struct xfs_mount	*mp = ip->i_mount;
+	xfs_fileoff_t		offset_fsb = XFS_B_TO_FSBT(mp, offset);
+	struct xfs_bmbt_irec	imap;
+	struct xfs_iext_cursor	icur;
+
+	ASSERT(!(flags & ~(IOMAP_DIRECT | IOMAP_NOWAIT)));
+
+	if (xfs_is_shutdown(mp))
+		return -EIO;
+	if (xfs_need_iread_extents(&ip->i_df))
+		return -ENOTBLK;
+
+	if (flags & IOMAP_NOWAIT) {
+		if (!xfs_ilock_nowait(ip, XFS_ILOCK_SHARED))
+			return -EAGAIN;
+	} else {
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
@@ -211,7 +258,7 @@ xfs_file_dio_read(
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
index 78a1b7603a4f..6db4f005fdfc 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -740,20 +740,20 @@ void iomap_dio_bio_end_io(struct bio *bio);
  * The caller can only provide an iomap begin handler, and the iterator
  * is never advanced.
  */
+typedef int (*iomap_simple_begin_fn)(struct inode *inode, loff_t pos,
+		loff_t length, unsigned flags, struct iomap *iomap);
 ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
-		struct iomap_iter *iomi);
+		unsigned flags, struct iomap *iomap);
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
+	unsigned flags = IOMAP_DIRECT;
+	struct iomap iomap;
 	ssize_t ret;
 
-	if (!iomi.len)
+	if (!count)
 		return 0;
 
 	/*
@@ -761,29 +761,28 @@ static __always_inline ssize_t iomap_dio_read_simple(struct kiocb *iocb,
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
 
 	if (iocb->ki_flags & IOCB_NOWAIT)
-		iomi.flags |= IOMAP_NOWAIT;
+		flags |= IOMAP_NOWAIT;
 
-	inode_dio_begin(iomi.inode);
-	ret = begin(iomi.inode, iomi.pos, iomi.len, iomi.flags, &iomi.iomap,
-			&iomi.srcmap);
+	inode_dio_begin(inode);
+	ret = begin(inode, iocb->ki_pos, count, flags, &iomap);
 	if (ret) {
-		inode_dio_end(iomi.inode);
+		inode_dio_end(inode);
 		return ret;
 	}
 
-	return __iomap_dio_read_simple(iocb, iter, &iomi);
+	return __iomap_dio_read_simple(iocb, iter, flags, &iomap);
 }
 
 #ifdef CONFIG_SWAP
-- 
2.53.0

