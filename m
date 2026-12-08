Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772738;
	b=h1sm+U1AdADlpb36eGdzkvvGQtkhD/201usTFtklawaJpGZbSjQMC8M2BPI9uBlwnUsV
	 TnzSwMdq8voIVlh0GKntKkmfCWDSRJpDSbS1mspPTXvH4LsMmZuz5n+gWvj7ph95Z7yCw
	 W6Xd2ybnLtmL3L3mPVgARmlbWUQ0dMi2AlN83MRZibEKzESjMwh1bsGxoaiRJ17dRjKno
	 v0WBKVrN6VMosTTux9UJfWYnpa0f7ISi/cOSQaVQ2NCAcUjCbZg/DoKW+l3wKUB3+S9wg
	 gOaQHNhv8JFKTK9ieFWPcgFtExKSj7/wxFkIG9jjX+SqkV/CDNgTRJw7YZMB/qxA8Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772738;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=ED/C/ApDe5at6Q5kDvTUrI3O09ei/irt619q8Mt2foU=;
	b=hQJcXj8RASsMJ9k3cqr2AMF24y1NOANnpF47A7RFX+rMHmzISaFSn+ZGl9uqVKfdGCLn
	 3JiFuqNqh2MQOZcZsn1iRE2xgNzUbn7L1htsrge6eQeOPehHu8B7Lc6BklSdwjySQSUIc
	 8ukMFvHWuGE493QLtNYj5N8RdDx+XrIfL47K4NBupzchg9NjLrYx2kJraVzmBCwSObLqn
	 NSuiGELCzu5ZakUL2dttYHgc2uUqFdZKETgTojJ2JrSJkdMjs3M17bzjuYS9MyKT5Pqni
	 ADBBK6yBw1xNlAtaZryJSCJGjQkauHfswi/tOcpRYbcpZTxEnNiAnoaSqn+T3n6zuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tEVj+Her;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tEVj+Her;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72863606A33C;
	Tue,  8 Dec 2026 23:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72863606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tEVj+Her;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=tEVj+Her
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B16E21FEFD;
	Tue,  8 Dec 2026 23:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796772735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ED/C/ApDe5at6Q5kDvTUrI3O09ei/irt619q8Mt2foU=;
	b=tEVj+HerMQhxLhlHIrHOWAIaZJWT0Y1eGacNbX50NzueCrgDjAtQg0hlSu635ee54HgMnL
	QjrXtR9xMyf7fQrZPPouNxyalAc1rBvG9rDqYZ8728Nx27gJI7/2Cp2qirUld0Am7kId3t
	YH6gtzejkxa0QkzqO5pwLsTW0Ip3NBw=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796772735; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ED/C/ApDe5at6Q5kDvTUrI3O09ei/irt619q8Mt2foU=;
	b=tEVj+HerMQhxLhlHIrHOWAIaZJWT0Y1eGacNbX50NzueCrgDjAtQg0hlSu635ee54HgMnL
	QjrXtR9xMyf7fQrZPPouNxyalAc1rBvG9rDqYZ8728Nx27gJI7/2Cp2qirUld0Am7kId3t
	YH6gtzejkxa0QkzqO5pwLsTW0Ip3NBw=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id EFEF41339F;
	Tue,  8 Dec 2026 23:32:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8vE+AnuTGGvrfwAAD6G6ig:T2
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 23:32:13 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 1/2] iomap: don't rely on bi_vcnt when copying back bounced reads
Date: Wed,  9 Dec 2026 10:01:52 +1030
Message-ID: <5106ca7b00ca37b9b9f2db15a142d346598a9631.1796772463.git.wqu@suse.com>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.999];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email,sashiko.dev:url];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

After commit 641864314866 ("block: don't initialize bi_vcnt for cloned
bio in bio_iov_bvec_set()"), we can have a bio with bi_vcnt as 0, if a
bvec iov_iter is passed in for dio:

 iomap_dio_bio_iter_one()
 |-bio_iov_vecs_to_alloc()
 | Returns 0 for a bvec iov_iter
 |
 \-bio_iov_iter_get_pages()
   \-bio_iov_iter_set()
     Only points bi_io_vec to iter->bvec, bi_vcnt is still 0.

Then if the bounced read is split into multiple parts, e.g. the original
read is 128K, but split into two 64K ioends due to memory allocation
pressure and bvec size limits.

Now we are ending the second 64K ioend, which is backed by 16 bvecs,
each contains only a single page (caused by memory pressure where we can
not allocate large enough folios):

 iomap_bounce_read_end_io()
 \-iomap_ioend_unbounce()
   |-iov_iter_bvec()
   | nr_segs = bi_vcnt = 0
   |
   |-iov_iter_advance(size = 64K)
   | \- iov_iter_bvec_advance(size = 64K)
   |    Never go beyond nr_segs bvecs, so it never leaves bi_io_vec[0].
   | Now iov_offset is 64K, but bv_len is 4K.
   |
   \-copy_to_iter()
     \-_copy_to_iter()
       \-iterate_bvec()
         |-p = bi_io_vec[0]
         | p->bv_len is only 4K
         |
         |-offset = p->bv_offset + skip
         | Now @offset is 64K
         |
         \-kmap_local_page(p->bv_page + offset / PAGE_SIZE)
           Now we are mapping the a page that is 16 pages after
	   the bv_page, out of the bvec boundary.

Fix it by walking the original bio with a bvec_iter built from the
ioend (BVEC_ITER_IOEND()), which does not depend on bi_vcnt, and copy
into each single-page bvec with memcpy_to_bvec().

Also enhance the error handling so that unexpected cases are hit, e.g.
the bounced read is before the original bio range, error out and mark
the original bio as error.

This is exposed by Sashiko when reviewing a btrfs patch, where I was
implementing something similar to iomap_ioend_unbounce(), with exactly
the same iteration code.

Link: https://sashiko.dev/#/map/288515
Fixes: df7ed21685d5 ("iomap: better read bounce buffering support")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/iomap/ioend.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/fs/iomap/ioend.c b/fs/iomap/ioend.c
index 4da248ff99f8..b50fc89f5d66 100644
--- a/fs/iomap/ioend.c
+++ b/fs/iomap/ioend.c
@@ -525,36 +525,52 @@ void iomap_bounce_read(struct iomap_ioend *orig_ioend, unsigned int minsize,
 }
 EXPORT_SYMBOL_GPL(iomap_bounce_read);
 
-static void iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
+static int iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
 		struct iomap_ioend *ioend)
 {
 	struct bio *orig_bio = &orig_ioend->io_bio;
-	struct iov_iter to;
+	struct bvec_iter iter = BVEC_ITER_IOEND(orig_ioend);
 	struct bio_vec *bv;
 	int i;
 
-	iov_iter_bvec(&to, ITER_DEST, orig_bio->bi_io_vec, orig_bio->bi_vcnt,
-			orig_ioend->io_size);
-	to.iov_offset = orig_ioend->io_bvec_offset;
-
 	if (ioend->io_offset != orig_ioend->io_offset) {
-		WARN_ON_ONCE(ioend->io_offset < orig_ioend->io_offset);
-		iov_iter_advance(&to, ioend->io_offset - orig_ioend->io_offset);
+		if (WARN_ON_ONCE(ioend->io_offset < orig_ioend->io_offset))
+			return -EIO;
+		bio_advance_iter(orig_bio, &iter,
+				 ioend->io_offset - orig_ioend->io_offset);
 	}
 
-	/* copying to pinned pages should always work */
-	bio_for_each_bvec_all(bv, &ioend->io_bio, i)
-		WARN_ON_ONCE(copy_to_iter(bvec_virt(bv), bv->bv_len, &to) !=
-				bv->bv_len);
+	/*
+	 * Walk the original bio with a bvec_iter instead of relying on bi_vcnt,
+	 * which is not set for bio_vecs borrowed from a bvec iov_iter.
+	 */
+	bio_for_each_bvec_all(bv, &ioend->io_bio, i) {
+		u32 copied = 0;
+
+		while (copied < bv->bv_len) {
+			struct bio_vec dst;
+			u32 len;
+
+			if (WARN_ON_ONCE(!iter.bi_size))
+				return -EIO;
+			dst = bio_iter_iovec(orig_bio, iter);
+			len = min(bv->bv_len - copied, dst.bv_len);
+			dst.bv_len = len;
+			memcpy_to_bvec(&dst, bvec_virt(bv) + copied);
+			bio_advance_iter_single(orig_bio, &iter, len);
+			copied += len;
+		}
+	}
+	return 0;
 }
 
 void iomap_bounce_read_end_io(struct iomap_ioend *ioend, struct bio *orig_bio,
 		int error)
 {
+	if (!error)
+		error = iomap_ioend_unbounce(iomap_ioend_from_bio(orig_bio), ioend);
 	if (error)
 		orig_bio->bi_status = errno_to_blk_status(error);
-	else
-		iomap_ioend_unbounce(iomap_ioend_from_bio(orig_bio), ioend);
 
 	bio_free_folios(&ioend->io_bio);
 	if (bio_integrity(&ioend->io_bio))
-- 
2.56.1

