Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867713;
	b=wD93j4tAF2FigeWuU+HWDsde/9jWB8WFSdL0AECrwTnr4fY1zGwZJy5F0PBoFuk0N5+2
	 H49NdArB/lV3vn/te86KrVtwb/kEV6segkPgOmo+P9cp4wRmxT1PqTfmxrL9sahXO+Rz3
	 hTQpgnNGfyVkoHSZ1nhNDjyokvurG6TSoJ2ojUQDYV1rU1Jux/L0v0Ckm4sfHahLKmKUP
	 bJG1EN2I7byyEIZ8rp9VdAMUrvgdFS4z7+e4QXXXafEQpJooEGGSfEnnUaTC2fIlpypII
	 1DZkxB06O4PRkg/YZOjA1oMxCiRV1B/p6ikNsWAtlVtdP22e7H6dI4hszDG2PzEdzjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iPQy2guh/y/oaWMstLrCwXvfXPJICY83ckf9qJpo7a4=;
	b=yPIOpo8/SBJaHha/RVYIuA+6pOGbS3Lkf7UCJtjeFxi3G5xsVsgIlT0C9s6rh2isQrUo
	 XIhQVOAQbqqnO5hspRasKW3lNZhB1PKzWUviyx35oP+hHHxAl4Fj1L3eSAUNIQiSrIN9A
	 LSvh/D4wujdoanWMyaea9xRF79lSJiUVe49gkE7aH/Df+I/3ciSeJSp/62PgZ0BwBLnrv
	 fQH8wYGceYuzovWM79MZ7WUvNuS8r2RJivi/Inxjk40GKFKA8Xdo3ey0mq2JVYMMN6FF1
	 SXq1Sgpvnk66WK9YLtieV/MLIjyGuwPvKOy8iOt+6mLPw2FnN9Lg+F+XcOb/AiNEJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2jCrMYp;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C728606A683
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C728606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2jCrMYp
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5602618c178so111381241cf.1
        for <linux-xfs@vger.kernel.org>; Fri, 01 Jan 2027 21:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798867712; x=1799472512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iPQy2guh/y/oaWMstLrCwXvfXPJICY83ckf9qJpo7a4=;
        b=W2jCrMYpuptS8Sga/Qok4Q9pISa04bjkImlANbn4fey1WBEvtVmc7PRfZ4gfGJ1yXn
         SoU6Zxd7TDb9f454rLajnZ3oOxL0wGMmJk9A0AEPpOYjv0LwSbFytCcSTLEFauJ0MsRV
         QrtNqVvzJ6ko1r91aobicHnZg1WlkNLLfZDu+F/okg0SNjSSjG0LcJG4Py2XWJzozz1X
         scST4L0SlxY9opyN3G9b7CDxtU/Zgq52Hlc3WbIjQjW86TpUxJ/pMA0TWUQqWhwHuZZA
         KJgSEKsv2Jm+WfIlSNYNyXvDmI9Z+C0myayoMxQ9DjJuSUWOImNidz4NHwTpxfiOtzHe
         z7dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867712; x=1799472512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPQy2guh/y/oaWMstLrCwXvfXPJICY83ckf9qJpo7a4=;
        b=lYbXDN1euYjDnTRgneYMaNLgZk+/4HKPo47LQaOtfx2wLWdpPAeAdHG9I9CcoawOSR
         fP6jmtDaeyRoJ8jdC8aZZ9kgnGuE84rHIJyj/Tqf8MtzRLDp0QJCcq+HLxtnifmPwwzn
         g8VAY2OYda/X1R1HQtTHF0OQMdYM05NT57ynws/dq/TVPx5ISVRl96yGB5eUq38t5L46
         mmD5DJtlURA0O7LqvfvZI+N6SXbeJuCcsXgPYPOuJ9ec8pX1EVRt7akopwz5/Am890th
         hbOIy61YMwv8C9qPn2+B9Wx1hO1rJ705NREeocmxINAyoYEuZ7qPXG+Ff6hTO07jZaBW
         +PEg==
X-Gm-Message-State: AB4q+uEXyVJUOw5lRujR0sQ8/pUITb2Lx2spJcVAFGGKqeinC9IWP4c4
	9/2AkThfpARjPxXGhKSNfaOvuwDx9xK8KCNqc9zXH62M8N+lrr8h1rd3
X-Gm-Gg: AZFdTZfk+xUhAvC8bFp3aVCO5LU7rwMzR/4uf0HA5qWAODShhsB3VhAsDHuPraJ6syv
	enSX1NOxyClFcw/xVb0HzIL9+yYYhwLIfN9esAJ1wYBKRArFtljvgqoTYlhswxw+Rl0K85H+cs7
	+enFYUWC+k5eNwnvpx2Kg0MZmjCCfG8uQvl4CwkqvYnB+LERoipkpjEIja8C+TfHjgRNlOU1VeZ
	4kP37qc7MpTNfqH9/m5MFQ2ao0C6c7enBZZ2JhIB9bhZf2DMWpyazrPKFHaT73VSoG+Bw57ohQs
	56a+V8Hhx7GJuSyisV8IzbnhvfXYwSvhnhbNXaiinH8l6IjX8SXxwKvilnS/1EAl09wPAiinje8
	CMX+F20YbewPkl6jHuhS0k84h9pnyfxbpB7RZk9NnpOG//XNJH6X7VjD6Hj1kqLs7NBWX0MO4C3
	45RPCIWy6zyEZJZrQfbTk+FB9pZiEZ5vuETeJ1Z/hBif2u7HsNF+LsypfCJULg0vqPunBbwF81Z
	6zgSj7EyYwAp1+I7l5nxBXmXmGrcPSrZ0/Jgs4qVX+jMSeBPGhhBMlUBrNARcb3ALZI+Y9sYm1g
	eOKVzVfrAJYBx07SJdcfGTov8C+/db0HFXmqzFESku6iqb1ucduUMnNMjruJY4HCcOqnDm9y10a
	5yhYWxYDnz1duCTY6wWLTQSV+2xCa7PTSiYMC1rNnQr716OWZqwAg3HGw6+Bp1JW5x4wQeEPL1s
	lxSsTJJAZUsQ==
X-Received: by 2002:a05:622a:408:b0:560:7853:9471 with SMTP id d75a77b69052e-5608f4fcf36mr596019841cf.41.1798867712174;
        Fri, 01 Jan 2027 21:28:32 -0800 (PST)
Received: from desktop.myastound.com (216-164-35-7.s7685.c3-0.snb-ubr1.chi-snb.il.cable.rcncustomer.com. [216.164.35.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm251424851cf.11.2027.01.01.21.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:28:31 -0800 (PST)
From: Eddie Susalla <ejsusalla@gmail.com>
To: cem@kernel.org,
	brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 2/3] iomap: let filesystems protect the mappings used by direct I/O
Date: Sat,  2 Jan 2027 00:27:38 -0500
Message-ID: <20270102052739.343755-3-ejsusalla@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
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

A filesystem may have to keep the blocks of a mapping allocated until
direct I/O to them has finished, while the completion of other I/O wants
to replace that mapping. That completion can't use inode_dio_wait(),
because it can belong to a direct I/O itself.

Add ->begin_mapping and ->end_mapping. They cover the time from before
the first mapping lookup until submission and all data bios have
finished. ->end_mapping is called before ->end_io is called or queued.

The filesystem can make page cache writeback wait for ->end_mapping.
Nothing in between may depend on that writeback, but three things can:

 - Pinning user pages can fault, and a fault on a file mapping can wait
   for writeback. Pinning with nofault does not avoid that, because
   get_user_pages() still takes mmap_lock if a page is not present. The
   holder of mmap_lock can be waiting for such a fault.

 - bio_set_pages_dirty() locks the folios that a read writes to. The
   holder of a folio lock can be waiting for writeback.

 - Polled I/O completes only once the submitter polls for it. The
   submitter can be waiting for a request that waits for ->end_mapping.

Pin all user pages before ->begin_mapping, and dirty read destinations
there. Use a bvec iterator afterward, and disable polling for such I/O.
Use NOFS allocation semantics during submission, because reclaim can
wait for writeback as well.

The pages of the whole request now stay pinned until it completes,
rather than those of each bio. If a part of the buffer is not
accessible, the request still fails with -EFAULT, but now before any
data is transferred. Leave unpinning to process context if it could
sleep or if there are many pages.

Validate the DMA alignment of every owned user bvec used by a bio.
Allow the pinned request to contain different P2PDMA page types, and
split bios at DMA-compatible boundaries. Set REQ_NOMERGE from each
bio's first page, and reject a shortened atomic bio before submission.

Direct I/O without these methods works as before.

AI tools assisted with the discovery, code, and testing.

Cc: stable@kernel.org
Signed-off-by: Eddie Susalla <ejsusalla@gmail.com>
---
 fs/iomap/direct-io.c  | 224 +++++++++++++++++++++++++++++++++++++++++-
 include/linux/iomap.h |  23 +++++
 2 files changed, 242 insertions(+), 5 deletions(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index a6229be2c19df77c9ab281f341d47e5caaaccc1e..5a0ba0ba3072d209946c1568c3e79e70b05d47ac 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -7,6 +7,7 @@
 #include <linux/blk-crypto.h>
 #include <linux/fscrypt.h>
 #include <linux/pagemap.h>
+#include <linux/sched/mm.h>
 #include <linux/iomap.h>
 #include <linux/task_io_accounting_ops.h>
 #include <linux/fserror.h>
@@ -38,6 +39,10 @@ struct iomap_dio {
 	size_t			done_before;
 	bool			wait_for_completion;
 
+	/* user pages pinned before ->begin_mapping */
+	struct bio_vec		*bvecs;
+	unsigned int		nr_bvecs;
+
 	union {
 		/* used during submission and for synchronous completion: */
 		struct {
@@ -111,6 +116,145 @@ static inline bool should_report_dio_fserror(int error)
 	}
 }
 
+static void iomap_dio_unpin_buffer(struct iomap_dio *dio, bool mark_dirty)
+{
+	unsigned int i;
+
+	for (i = 0; i < dio->nr_bvecs; i++) {
+		struct bio_vec *bv = &dio->bvecs[i];
+
+		unpin_user_page_range_dirty_lock(bv->bv_page,
+				DIV_ROUND_UP(bv->bv_offset + bv->bv_len,
+					     PAGE_SIZE),
+				mark_dirty);
+	}
+	kvfree(dio->bvecs);
+	dio->bvecs = NULL;
+}
+
+/*
+ * Pin the user pages for the first @len bytes of @iter, and set up @pinned to
+ * use them instead.  Advances @iter on success, and leaves it alone on failure.
+ */
+static int iomap_dio_pin_buffer(struct iomap_dio *dio, struct iov_iter *iter,
+		size_t len, struct iov_iter *pinned)
+{
+	struct inode *inode = file_inode(dio->iocb->ki_filp);
+	struct block_device *bdev = dio->dops->data_bdev(inode);
+	size_t count = iov_iter_count(iter), done = 0;
+	iov_iter_extraction_t flags = 0;
+	unsigned int max_bvecs, i;
+	ssize_t ret;
+
+	if (blk_queue_pci_p2pdma(bdev_get_queue(bdev)))
+		flags |= ITER_ALLOW_P2PDMA;
+
+	iov_iter_truncate(iter, len);
+	max_bvecs = iov_iter_npages(iter, INT_MAX);
+	dio->nr_bvecs = 0;
+	dio->bvecs = kvmalloc_array(max_bvecs, sizeof(*dio->bvecs),
+				    GFP_KERNEL_ACCOUNT);
+	if (!dio->bvecs) {
+		ret = -ENOMEM;
+		goto out_restore_iter;
+	}
+
+	while (done < len) {
+		unsigned short nr = 0;
+
+		ret = iov_iter_extract_bvecs(iter,
+				dio->bvecs + dio->nr_bvecs, len - done,
+				&nr,
+				min(max_bvecs - dio->nr_bvecs, BIO_MAX_VECS),
+				0, flags);
+		if (!ret)
+			ret = -EINVAL;
+		if (ret < 0)
+			goto out_unpin;
+		dio->nr_bvecs += nr;
+		done += ret;
+	}
+
+	/* See bio_set_pages_dirty(). */
+	if (!(dio->flags & IOMAP_DIO_WRITE)) {
+		for (i = 0; i < dio->nr_bvecs; i++) {
+			struct folio *folio = bvec_folio(&dio->bvecs[i]);
+
+			folio_lock(folio);
+			folio_mark_dirty(folio);
+			folio_unlock(folio);
+		}
+	}
+
+	iov_iter_bvec(pinned, iov_iter_rw(iter), dio->bvecs,
+		      dio->nr_bvecs, len);
+	iov_iter_reexpand(iter, count - len);
+	dio->flags &= ~IOMAP_DIO_USER_BACKED;
+	dio->submit.iter = pinned;
+	return 0;
+
+out_unpin:
+	iomap_dio_unpin_buffer(dio, false);
+	iov_iter_revert(iter, done);
+out_restore_iter:
+	iov_iter_reexpand(iter, count);
+	return ret;
+}
+
+/*
+ * The pinned array can contain arbitrary user vectors and P2PDMA boundaries.
+ * Validate the vectors used for DMA and keep each bio within one compatible
+ * range.  Hole reads and bounce writes do not need DMA-aligned user buffers.
+ */
+static ssize_t iomap_dio_bvec_length(const struct iov_iter *iter,
+		unsigned int maxsize, unsigned int mem_align_mask,
+		unsigned int alignment)
+{
+	struct bvec_iter start = {
+		.bi_size = min_t(size_t, iov_iter_count(iter), maxsize),
+		.bi_offset = iter->iov_offset,
+	};
+	struct bvec_iter cursor;
+	struct bio_vec bv;
+	struct page *first;
+	unsigned int length = 0;
+
+	if (!start.bi_size)
+		return -EINVAL;
+	first = iter->bvec->bv_page;
+	for_each_mp_bvec(bv, iter->bvec, cursor, start) {
+		if (!zone_device_pages_dma_compatible(first, bv.bv_page))
+			break;
+		if ((bv.bv_offset | bv.bv_len) & mem_align_mask)
+			return -EINVAL;
+		length += bv.bv_len;
+	}
+	length = round_down(length, alignment);
+	if (!length)
+		return -EINVAL;
+	return length;
+}
+
+/*
+ * The completion handler can run in interrupt context.  Leave unpinning to
+ * process context if it could sleep or take long there.  It sleeps if pages
+ * were cleaned during the read and have to be dirtied again, see
+ * bio_check_pages_dirty().
+ */
+static bool iomap_dio_unpin_needs_work(struct iomap_dio *dio)
+{
+	unsigned int i;
+
+	if (dio->nr_bvecs > BIO_MAX_VECS || is_vmalloc_addr(dio->bvecs))
+		return true;
+	if (dio->flags & IOMAP_DIO_WRITE)
+		return false;
+	for (i = 0; i < dio->nr_bvecs; i++)
+		if (!folio_test_dirty(bvec_folio(&dio->bvecs[i])))
+			return true;
+	return false;
+}
+
 ssize_t iomap_dio_complete(struct iomap_dio *dio)
 {
 	const struct iomap_dio_ops *dops = dio->dops;
@@ -118,6 +262,9 @@ ssize_t iomap_dio_complete(struct iomap_dio *dio)
 	loff_t offset = iocb->ki_pos;
 	ssize_t ret = dio->error;
 
+	if (dio->bvecs)
+		iomap_dio_unpin_buffer(dio, !(dio->flags & IOMAP_DIO_WRITE));
+
 	if (dops && dops->end_io)
 		ret = dops->end_io(iocb, dio->size, ret, dio->flags);
 	if (should_report_dio_fserror(dio->error))
@@ -194,6 +341,9 @@ static void iomap_dio_done(struct iomap_dio *dio)
 {
 	struct kiocb *iocb = dio->iocb;
 
+	if (dio->dops && dio->dops->end_mapping)
+		dio->dops->end_mapping(iocb);
+
 	if (dio->wait_for_completion) {
 		/*
 		 * Synchronous I/O, task itself will handle any completion work
@@ -214,6 +364,13 @@ static void iomap_dio_done(struct iomap_dio *dio)
 	if (dio->error)
 		dio->flags |= IOMAP_DIO_COMP_WORK;
 
+	if (dio->bvecs) {
+		if (iomap_dio_unpin_needs_work(dio))
+			dio->flags |= IOMAP_DIO_COMP_WORK;
+		else
+			iomap_dio_unpin_buffer(dio, false);
+	}
+
 	/*
 	 * Never invalidate pages from this context to avoid deadlocks with
 	 * buffered I/O completions when called from the ioend workqueue,
@@ -343,15 +500,29 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 		blk_opf_t op)
 {
 	struct kiocb *iocb = dio->iocb;
+	struct iov_iter *data = dio->submit.iter, limited;
 	unsigned int maxsize = iomap_max_bio_size(&iter->iomap);
 	unsigned int nr_vecs;
 	struct bio *bio;
 	ssize_t ret;
 
+	if (dio->bvecs && !(dio->flags & IOMAP_DIO_BOUNCE)) {
+		ret = iomap_dio_bvec_length(data, maxsize,
+				bdev_dma_alignment(iter->iomap.bdev),
+				alignment);
+		if (ret < 0)
+			return ret;
+		if ((op & REQ_ATOMIC) && ret != iov_iter_count(data))
+			return -EINVAL;
+		limited = *data;
+		iov_iter_truncate(&limited, ret);
+		data = &limited;
+	}
+
 	if (dio->flags & IOMAP_DIO_BOUNCE)
-		nr_vecs = bio_iov_bounce_nr_vecs(dio->submit.iter, op);
+		nr_vecs = bio_iov_bounce_nr_vecs(data, op);
 	else
-		nr_vecs = bio_iov_vecs_to_alloc(dio->submit.iter, BIO_MAX_VECS);
+		nr_vecs = bio_iov_vecs_to_alloc(data, BIO_MAX_VECS);
 
 	bio = iomap_dio_alloc_bio(iter, dio, nr_vecs, op);
 	fscrypt_set_bio_crypt_ctx(bio, iter->inode, pos, GFP_KERNEL);
@@ -362,10 +533,10 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 	bio->bi_end_io = iomap_dio_bio_end_io;
 
 	if (dio->flags & IOMAP_DIO_BOUNCE)
-		ret = bio_iov_iter_bounce_write(bio, dio->submit.iter, maxsize,
+		ret = bio_iov_iter_bounce_write(bio, data, maxsize,
 				alignment);
 	else
-		ret = bio_iov_iter_get_pages(bio, dio->submit.iter, maxsize,
+		ret = bio_iov_iter_get_pages(bio, data, maxsize,
 				bdev_dma_alignment(bio->bi_bdev), alignment - 1);
 	if (unlikely(ret))
 		goto out_put_bio;
@@ -380,6 +551,11 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 		goto out_bio_release_pages;
 	}
 
+	if (data == &limited)
+		iov_iter_advance(dio->submit.iter, ret);
+	if (dio->bvecs && is_pci_p2pdma_page(bio_page(bio)))
+		bio->bi_opf |= REQ_NOMERGE;
+
 	if (dio->flags & IOMAP_DIO_WRITE)
 		task_io_account_write(ret);
 	else if ((dio->flags & IOMAP_DIO_USER_BACKED) &&
@@ -720,6 +896,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	};
 	bool wait_for_completion =
 		is_sync_kiocb(iocb) || (dio_flags & IOMAP_DIO_FORCE_WAIT);
+	bool protect_mapping = dops && dops->begin_mapping;
+	unsigned int nofs_flag;
+	struct iov_iter pinned;
 	struct blk_plug plug;
 	struct iomap_dio *dio;
 	loff_t ret = 0;
@@ -742,11 +921,16 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->flags = dio_flags & (IOMAP_DIO_FSBLOCK_ALIGNED | IOMAP_DIO_BOUNCE);
 	dio->done_before = done_before;
 	dio->wait_for_completion = wait_for_completion;
+	dio->bvecs = NULL;
 
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
 
-	if (wait_for_completion)
+	/*
+	 * Polled I/O completes only once the submitter polls for it, and the
+	 * submitter could be waiting for someone who waits for ->end_mapping.
+	 */
+	if (wait_for_completion || protect_mapping)
 		iocb->ki_flags &= ~IOCB_HIPRI;
 
 	if (iocb->ki_flags & IOCB_NOWAIT)
@@ -842,6 +1026,22 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 			goto out_free_dio;
 	}
 
+	if (protect_mapping) {
+		if (user_backed_iter(iter)) {
+			ret = iomap_dio_pin_buffer(dio, iter, iomi.len,
+						   &pinned);
+			if (ret)
+				goto out_free_dio;
+		}
+
+		ret = dops->begin_mapping(iocb);
+		if (ret)
+			goto out_unpin_buffer;
+
+		/* Reclaim could wait for writeback that waits for us. */
+		nofs_flag = memalloc_nofs_save();
+	}
+
 	inode_dio_begin(inode);
 
 	blk_start_plug(&plug);
@@ -850,6 +1050,13 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 
 	blk_finish_plug(&plug);
 
+	if (protect_mapping)
+		memalloc_nofs_restore(nofs_flag);
+
+	/* Hand back the part of the buffer that wasn't used. */
+	if (dio->bvecs)
+		iov_iter_revert(iter, iov_iter_count(&pinned));
+
 	/*
 	 * We only report that we've read data up to i_size.
 	 * Revert iter to a state corresponding to that as some callers (such
@@ -915,10 +1122,17 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 			blk_io_schedule();
 		}
 		__set_current_state(TASK_RUNNING);
+	} else if (protect_mapping) {
+		dops->end_mapping(iocb);
 	}
 
 	return dio;
 
+out_unpin_buffer:
+	if (dio->bvecs) {
+		iomap_dio_unpin_buffer(dio, false);
+		iov_iter_revert(iter, iomi.len);
+	}
 out_free_dio:
 	kfree(dio);
 	if (ret)
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index a11b20519a304c10e263b14424c1fd9ebba5baba..252e2b0560586d78654b0cbce06e52d7d981c45e 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -684,6 +684,29 @@ struct iomap_read_ops {
 #define IOMAP_DIO_COW		(1 << 1)	/* covers COW extent(s) */
 
 struct iomap_dio_ops {
+	/*
+	 * Protect the mappings used by this I/O.  ->begin_mapping is called
+	 * after cache writeback and invalidation, and before the first mapping
+	 * lookup.  ->end_mapping is called once submission and all data bios
+	 * have completed, before ->end_io is called or queued.  It can run in
+	 * interrupt context and must not sleep.  It is not called if
+	 * ->begin_mapping failed.
+	 *
+	 * The file system can make page cache writeback wait for ->end_mapping.
+	 * Page faults, mmap_lock holders and folio lock holders can all wait
+	 * for that writeback, so the I/O must not touch user memory in between.
+	 * All of the user pages are pinned before ->begin_mapping for that
+	 * reason.  The I/O is not polled either, as ->end_mapping would then
+	 * depend on what the submitter does next.  ->data_bdev returns the
+	 * device that the data of the inode is on, to find out which kinds of
+	 * pages can be used.
+	 *
+	 * Either all three methods or none of them must be provided.
+	 */
+	int (*begin_mapping)(struct kiocb *iocb);
+	void (*end_mapping)(struct kiocb *iocb);
+	struct block_device *(*data_bdev)(struct inode *inode);
+
 	int (*end_io)(struct kiocb *iocb, ssize_t size, int error,
 		      unsigned flags);
 	void (*submit_io)(const struct iomap_iter *iter, struct bio *bio,
