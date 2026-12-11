Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980608;
	b=oz3d14y5xg+XNro+VZSPHPHy4pK+bpPGC11aorOC6kAta8p+qARFtJXA9bh/x+ft/YeR
	 0Tzlsu2kTavYT+8GOC83THFD0bZVyvDKBcfRv9ZuUh3PO7IkjxzXyFQ4kOUc6QB9FiMnL
	 FeaF9dDF3Y5ZHL0TL0yU044wwGa56hCGtEqfZttIxM6sd8g1uQE6Qb8MC2QWvVPsK15nl
	 mY8+3HdeerjrbvOHHeJ8YmObeo/dPdBQonBfJIMj6gVHlB/VIPBWN6i11496KoRhKuxNS
	 gYAYBP3WGRT+2aduaKwVqtJWQjpvXXJGwsKQwPcAtmjbfpMccQs4bFALSGH1CcV+4QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980608;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=of69Lh9Lv95N7yRfAgNrYK9mWzjT9KVq0PyFmljeWG4=;
	b=McpSJ2BGlUf5GvNEsDe+zhMCYE0Jlg5UKkaMb4xrWm3uG4WxeYEpgkW7+LD0Ow6lMXz1
	 lkaNF2ANnsnsX0XFEcfjAucE9pSy3Nyy32SK8Yo8dU6BYQieaDKMpT8TW/CkJfX4KX1Xo
	 j5d875dlTLh8/1CafrgZA6oO0wVe2DaesYbq9YLvsc7mnjEDT3Q5EFd7j8mrSwrNApBPw
	 bdusS261uzPdN2pqYrunO5hx7ghlntHd+pOVxwKKf5PPjU3TzmOB2H3peNJCIUZEWzAgo
	 NE79CoxaBhY21lAcf9yjei79lx3eSQ7JQX+wmO6GqAc1u3yxtQsmJY7qu5eswUkRtYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fcdI58ou;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fcdI58ou;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A56B606A31A;
	Fri, 11 Dec 2026 09:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A56B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fcdI58ou;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=fcdI58ou
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6C300220B4;
	Fri, 11 Dec 2026 09:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796980536; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=of69Lh9Lv95N7yRfAgNrYK9mWzjT9KVq0PyFmljeWG4=;
	b=fcdI58ouGYdMhyUQWtPO0yHeApPdPWP/mmB6Z3LHBrbcFRASKCXnQFJtfoNOtLuFpPmLIa
	7DVUirBa3w2md5j4rCGJtM9dGelTtFxkU0GGNGxOm6O44mUGfhdGn7Dv05Slc7wM/TgCXU
	f30I+dbT5/FQaY4M367BIrxRyAfsUaU=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796980536; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=of69Lh9Lv95N7yRfAgNrYK9mWzjT9KVq0PyFmljeWG4=;
	b=fcdI58ouGYdMhyUQWtPO0yHeApPdPWP/mmB6Z3LHBrbcFRASKCXnQFJtfoNOtLuFpPmLIa
	7DVUirBa3w2md5j4rCGJtM9dGelTtFxkU0GGNGxOm6O44mUGfhdGn7Dv05Slc7wM/TgCXU
	f30I+dbT5/FQaY4M367BIrxRyAfsUaU=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EEBDF13533;
	Fri, 11 Dec 2026 09:15:31 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UjGPKy6/G2vNLwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>); Fri, 11 Dec 2026 09:15:31 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with data checksum
Date: Fri, 11 Dec 2026 19:45:08 +1030
Message-ID: <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796980162.git.wqu@suse.com>
References: <cover.1796980162.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

Currently btrfs direct reads go directly into the user pages. If user
space modifies the buffer while the read is in flight (e.g. a Windows VM
with cache=none), the data checksum verification may fail even though
the on-disk data is fine.

A false csum mismatch does not only output warnings, but also increases
the device read error counter, which is persistent thus should be avoided.
The write side is already handled by IOMAP_DIO_BOUNCE.

Avoid such false alerts by:

- Always bounce direct reads for inodes with data csum
  Unlike the XFS lazy bounce, we can not afford a false alert to
  persistently increase the error counter.

  Reuse the iomap_bounce_read() helpers.  Their bounce bios are not
  btrfs_bio, so the submit_ioend callback clones the bounce bio into a
  btrfs_bio (sharing the same bio_vecs and folios) and submits it, which
  keeps the csum verification and repair in the regular btrfs bio path.

Some extra changes to support the bounce of direct reads:

- Reject NOWAIT direct read which needs bounce
  The same as bounce write path, as the bounce buffer allocation can
  block.  Reads which do not submit any bio (holes and preallocated
  extents) are not affected.

- Skip the bounce if data csum is not used
  Inodes with NODATASUM, or fs mounted with ignoredatacsums, have nothing
  to verify.

This will bring a small performance drop, around 7%.
Which is definitely observable on modern NVME SSDs, but the overhead is
still much smaller compared to data checksum:

 Fio command line:

 # fio --name=randread --filename $mnt/foobar --ioengine=libaio --size=4G \
    --rw=randread --bs=64k --iodepth=64 --runtime=60 --time_based --direct=1

 The VM setup:

 10 vCPUs (host-passthrough), 8G RAM, target storage has cache=none
 option, is backed by a cheap DRAM-less 1T mainstream PCIe4 SSD.

                                 | Bandwidth (MiB/s) |   Diff
 --------------------------------+-------------------+-----------
 Nodatasum, zero-copy (Baseline) | 988               |     0
 Datasum, zero-copy (unpatched)  | 853               | -13.7%
 Datasum, bounce (patched)       | 794               | -19.6%

The difference between data csum bounce and zero-copy is only 7%, which
is much more acceptable than falling back to buffered IO.

Meanwhile just enabling data checksum, even for the fastest CRC32C, the
read performance drops around 13.7%.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/bio.c       | 17 ++++++++++
 fs/btrfs/bio.h       |  3 ++
 fs/btrfs/direct-io.c | 78 +++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 97 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index afff5811c8fc..7ae53f29ed90 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -70,6 +70,23 @@ struct btrfs_bio *btrfs_bio_alloc(unsigned int nr_vecs, blk_opf_t opf,
 	return bbio;
 }
 
+/*
+ * Allocate a btrfs_bio which shares the bio_vecs of @src, the caller must keep
+ * the bio_vecs alive until the new bbio is freed.
+ */
+struct btrfs_bio *btrfs_bio_alloc_clone(struct bio *src, struct btrfs_inode *inode,
+					u64 file_offset, btrfs_bio_end_io_t end_io,
+					void *private)
+{
+	struct btrfs_bio *bbio;
+	struct bio *bio;
+
+	bio = bio_alloc_clone(NULL, src, GFP_NOFS, &btrfs_bioset);
+	bbio = btrfs_bio(bio);
+	btrfs_bio_init(bbio, inode, file_offset, end_io, private);
+	return bbio;
+}
+
 static struct btrfs_bio *btrfs_split_bio(struct btrfs_fs_info *fs_info,
 					 struct btrfs_bio *orig_bbio,
 					 u64 map_length)
diff --git a/fs/btrfs/bio.h b/fs/btrfs/bio.h
index bbf362b8668b..f3dc97863828 100644
--- a/fs/btrfs/bio.h
+++ b/fs/btrfs/bio.h
@@ -115,6 +115,9 @@ void btrfs_bio_init(struct btrfs_bio *bbio, struct btrfs_inode *inode, u64 file_
 struct btrfs_bio *btrfs_bio_alloc(unsigned int nr_vecs, blk_opf_t opf,
 				  struct btrfs_inode *inode, u64 file_offset,
 				  btrfs_bio_end_io_t end_io, void *private);
+struct btrfs_bio *btrfs_bio_alloc_clone(struct bio *src, struct btrfs_inode *inode,
+					u64 file_offset, btrfs_bio_end_io_t end_io,
+					void *private);
 void btrfs_bio_end_io(struct btrfs_bio *bbio, blk_status_t status);
 
 /* Submit using blkcg_punt_bio_submit. */
diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index 14fefb08a554..47bcc0845a31 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -433,6 +433,12 @@ static u64 btrfs_dio_cow_write_len(struct btrfs_inode *inode,
 	return min(cur, end) - start;
 }
 
+static bool need_read_bounce(const struct btrfs_inode *inode)
+{
+	return !(inode->flags & BTRFS_INODE_NODATASUM) &&
+	       !test_bit(BTRFS_FS_STATE_NO_DATA_CSUMS, &inode->root->fs_info->fs_state);
+}
+
 static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		loff_t length, unsigned int flags, struct iomap *iomap,
 		struct iomap *srcmap)
@@ -623,6 +629,14 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
 		goto unlock_err;
 	}
 
+	/* Bounce buffer allocation can block, only needed if we really read from disk. */
+	if (!write && (flags & IOMAP_NOWAIT) && need_read_bounce(BTRFS_I(inode)) &&
+	    em->disk_bytenr != EXTENT_MAP_HOLE && !(em->flags & EXTENT_FLAG_PREALLOC)) {
+		btrfs_free_extent_map(em);
+		ret = -EAGAIN;
+		goto unlock_err;
+	}
+
 	if (write) {
 		ret = btrfs_get_blocks_direct_write(&em, inode, dio_data,
 						    start, &len, flags);
@@ -903,12 +917,74 @@ static const struct iomap_dio_ops btrfs_dio_ops = {
 	.bio_set		= &btrfs_dio_bioset,
 };
 
+static void btrfs_bounce_end_io(struct btrfs_bio *bbio)
+{
+	struct iomap_ioend *ioend = bbio->private;
+	struct bio *orig_bio = ioend->io_bio.bi_private;
+	const int error = blk_status_to_errno(bbio->bio.bi_status);
+
+	bio_put(&bbio->bio);
+	iomap_bounce_read_end_io(ioend, orig_bio, error);
+}
+
+/*
+ * The bounce bio from iomap is not a btrfs_bio, so submit a btrfs_bio sharing
+ * the same folios for the csum verification and repair.
+ */
+static void btrfs_bounce_submit_ioend(struct iomap_ioend *ioend)
+{
+	struct btrfs_bio *bbio;
+
+	bbio = btrfs_bio_alloc_clone(&ioend->io_bio, BTRFS_I(ioend->io_inode),
+				     ioend->io_offset, btrfs_bounce_end_io, ioend);
+	btrfs_submit_bbio(bbio, 0);
+}
+
+static void btrfs_dio_read_bounce_end_io(struct bio *bio)
+{
+	struct iomap_ioend *ioend = iomap_ioend_from_bio(bio);
+	struct btrfs_inode *inode = BTRFS_I(ioend->io_inode);
+
+	if (bio->bi_status) {
+		btrfs_warn(inode->root->fs_info,
+		"direct IO failed ino %llu op 0x%0x offset %#llx len %zu err no %d",
+			   btrfs_ino(inode), bio->bi_opf, ioend->io_offset,
+			   ioend->io_size, bio->bi_status);
+	}
+	btrfs_unlock_dio_extent(&inode->io_tree, ioend->io_offset,
+				ioend->io_offset + ioend->io_size - 1, NULL);
+	iomap_dio_bio_end_io(bio);
+}
+
+static void btrfs_dio_read_bounce_submit_io(const struct iomap_iter *iter, struct bio *bio,
+					    loff_t file_offset)
+{
+	struct iomap_ioend *ioend = iomap_init_ioend(iter->inode, bio, file_offset,
+						     IOMAP_IOEND_DIRECT);
+	unsigned int nofs_flag;
+
+	bio->bi_end_io = btrfs_dio_read_bounce_end_io;
+	nofs_flag = memalloc_nofs_save();
+	iomap_bounce_read(ioend, inode_to_fs_info(iter->inode)->sectorsize,
+			  btrfs_bounce_submit_ioend);
+	memalloc_nofs_restore(nofs_flag);
+}
+
+static const struct iomap_dio_ops btrfs_dio_read_bounce_ops = {
+	.submit_io		= btrfs_dio_read_bounce_submit_io,
+	.bio_set		= &iomap_ioend_bioset,
+};
+
 static ssize_t btrfs_dio_read(struct kiocb *iocb, struct iov_iter *iter,
 			      size_t done_before)
 {
 	struct btrfs_dio_data data = { 0 };
+	const struct iomap_dio_ops *dops = &btrfs_dio_ops;
 
-	return iomap_dio_rw(iocb, iter, btrfs_dio_iomap_next, &btrfs_dio_ops,
+	if (need_read_bounce(BTRFS_I(file_inode(iocb->ki_filp))))
+		dops = &btrfs_dio_read_bounce_ops;
+
+	return iomap_dio_rw(iocb, iter, btrfs_dio_iomap_next, dops,
 			    IOMAP_DIO_PARTIAL | IOMAP_DIO_FSBLOCK_ALIGNED, &data, done_before);
 }
 
-- 
2.56.1

