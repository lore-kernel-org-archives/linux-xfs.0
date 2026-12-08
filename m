Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772740;
	b=Pjy5uUqqJLqWhzi1hllDhmHkPabcycAOkUTuZJe5aTvyTf2VQcFn+wkRhcDZMXb308BY
	 LKzEzMxQdQVR1PMCRCE2sI0QOBJCPPpDg6xlj14ayyFeETBWrxi1OQ6VVL6lG+JzDjnac
	 sVElyJGRN3Gt6Vt6dP04ZGmfU70VnlZ9PQdnOPGnpytp5xGZO4lS1r3D9zak+EXK5yK2s
	 HnpECTvVsNs+UMa4m3eeSAB+pfp+Z2j9jg7EzCweBaARyX/IGAPXdgF4XI/s0z1TuNzNF
	 zr+rw/fB6tZw6hRyUClZ/Gth7Ki226Qbdlwn/PcxREkw7eAcB/Tlz6zG8tifbKIwSZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772740;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=WW04gbFlEi2hFET7vfaDBqotfHUwNpiZ4JppnFKniOQ=;
	b=SxqDd7YyNS+3uvUl2ycU2CFza5DJmqMHbISYUW3hJJvh1OgKLMowQrmVlKYvUqM8V7y0
	 7/X3e0EdX0erVJ6Py1fyWYj+lYXlBEIk9Y96oHG7P/rq3vTMUOHaywHrlBsxv9chr1frs
	 ejLRdP5Wkh0bdAW7r0pgntmA8EIZWxpUnrzbooTNDiGDAMUU/vOoEO49TK6u3AUeKDcCo
	 amfu9Q58S8Tpn6vJ0zMQK8pfvcuCHiVwUlzpZoAbMyAUTAd89tLugykRNt7YI5chuFU5v
	 GH9MW8wim80FauztQvAAO7xf31P55bqb3J9o5MR4Czcjm/YtmaQ73cSD25G9bt47ckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="DyKFuO/8";
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b="DyKFuO/8";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E124C606A32F;
	Tue,  8 Dec 2026 23:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E124C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DyKFuO/8;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=DyKFuO/8
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 04A1A228D5;
	Tue,  8 Dec 2026 23:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796772738; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WW04gbFlEi2hFET7vfaDBqotfHUwNpiZ4JppnFKniOQ=;
	b=DyKFuO/8/AQYxh4U/fwaTA/itYlsQKgkdODld+YteFl5HvXjBS4SDP+qD0QixmJUMStGUn
	bzcH80I8kCIK5ilX4sX5LhSQcf41Nr32wPNgdo5dcGEXuAh43t+jWqSr0czdcdSdZXdy0P
	53sSMkvRiLQ2cRQsB0egx7Q88HBOAWs=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b="DyKFuO/8"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796772738; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WW04gbFlEi2hFET7vfaDBqotfHUwNpiZ4JppnFKniOQ=;
	b=DyKFuO/8/AQYxh4U/fwaTA/itYlsQKgkdODld+YteFl5HvXjBS4SDP+qD0QixmJUMStGUn
	bzcH80I8kCIK5ilX4sX5LhSQcf41Nr32wPNgdo5dcGEXuAh43t+jWqSr0czdcdSdZXdy0P
	53sSMkvRiLQ2cRQsB0egx7Q88HBOAWs=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 41F251339F;
	Tue,  8 Dec 2026 23:32:15 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8vE+AnuTGGvrfwAAD6G6ig:T3
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 23:32:15 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with data checksum
Date: Wed,  9 Dec 2026 10:01:53 +1030
Message-ID: <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796772463.git.wqu@suse.com>
References: <cover.1796772463.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 04A1A228D5
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FROM_HAS_DN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Score: -12.01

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
index ca0311e352a5..565283cf42f8 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -371,6 +371,12 @@ static int btrfs_get_blocks_direct_write(struct extent_map **map,
 	return ret;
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
@@ -541,6 +547,14 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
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
@@ -821,12 +835,74 @@ static const struct iomap_dio_ops btrfs_dio_ops = {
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

