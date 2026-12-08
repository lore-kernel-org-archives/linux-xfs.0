Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768407;
	b=rAv0aUX2MbS2IJyQRq4ZGCCi50Ye8cHqU0JLoW27xIFd2hb5UMlfwUa4CmiGcvHuVDPJ
	 mu6AhambLT9FyQHzT2+U/0LoyJVk2aB6RX8HutUdIogJPXQdsdn/3naUsUExQGNTqJdET
	 kI0sNSwCH6MdWReGyfIWpFRl/A1M0MLezgOTWX3nUc5AUCDr23CfQVdRmLasxg7gPUzef
	 JZGRaujSOA4SLRuTzdVFxnpfCH34kVtohrqIdlJrRkROzDnvAnCR4hUJ4sYpEtIN99IEW
	 R8rLqGMnRtQ3PVcdyly9MbPUDbDHFtxW48G57wHg0vqnK3Oe79LvPT7fVjeS0Ol6ROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768407;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=GgNHei4liOmMtQbIinHiOp0tKP0Eej6omaoVb2whqCo=;
	b=QwGkvq+FNPa7FgsHvu8UvRb55wzdIAUl+zcEQgfp81mShWOVnr4Dex4gcuP95sd+l7dK
	 +eAkC5ucWQHeD9tsbCgY4VDd6vuMmRtmvDZ0DiDVaY3CsbEp9y0+NQIj1OfcwIjXisO4O
	 mcXdbTjlTLQcUDzYHE/GhDyHzxpVCRledX37o7FDj10c/m+Fsl01YJumUVJrxLswGduUb
	 hayd/oztH3JGrfgn1laJxEKYDldyX2i+JC/yvGBDnKg57J5ByX+w4+5yiGNyIWAD/5hAf
	 Hnbn6vCYp1slv7Yu79yUqduMLvcNZ+WuFO5GuBy6HfnycVnVy7D54MXngyXimdtAokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=as6ewYaZ;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=as6ewYaZ;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248D6606A338;
	Tue,  8 Dec 2026 22:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 248D6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=as6ewYaZ;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=as6ewYaZ
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4FB57203B1;
	Tue,  8 Dec 2026 22:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796768405; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GgNHei4liOmMtQbIinHiOp0tKP0Eej6omaoVb2whqCo=;
	b=as6ewYaZ/K0Toqh8GmKrUoilTQt3hGsYfhusIgG10eRD8twPnMHYkQ8kGkKQrTEp/jVJdn
	PN5kWUwdoV/+h4zZY0Hxt5j4BB9qilGmy5G6D+rzRH2joECsQSDR/Vq9EmvSQReMRPaEwg
	xpyIveqegU2BH19EIivWBtB+E2jY6H4=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=as6ewYaZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796768405; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GgNHei4liOmMtQbIinHiOp0tKP0Eej6omaoVb2whqCo=;
	b=as6ewYaZ/K0Toqh8GmKrUoilTQt3hGsYfhusIgG10eRD8twPnMHYkQ8kGkKQrTEp/jVJdn
	PN5kWUwdoV/+h4zZY0Hxt5j4BB9qilGmy5G6D+rzRH2joECsQSDR/Vq9EmvSQReMRPaEwg
	xpyIveqegU2BH19EIivWBtB+E2jY6H4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3C30F136A9;
	Tue,  8 Dec 2026 22:20:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mBw/KI+CGGstOQAAD6G6ig:T2
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 22:20:02 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v2 1/2] iomap: don't rely on bi_vcnt when copying back bounced reads
Date: Wed,  9 Dec 2026 08:49:40 +1030
Message-ID: <45854fd8dd8058373ff1ec22e2167a0e4456c5c6.1796766946.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796766946.git.wqu@suse.com>
References: <cover.1796766946.git.wqu@suse.com>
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
X-Rspamd-Queue-Id: 4FB57203B1
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	ARC_NA(0.00)[];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim,suse.com:email,sashiko.dev:url];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,sashiko.dev:url,suse.com:dkim,suse.com:email]
X-Spam-Score: -12.01

After commit 641864314866 ("block: don't initialize bi_vcnt for cloned
bio in bio_iov_bvec_set()"), we can have a bio with bi_vcnt as 0, if a
bvec iov_iter is passed in for dio read:

 iomap_dio_bio_iter_one()
 |-bio_iov_vecs_to_alloc()
 | Returns 0 for a bvec iov_iter
 |
 \-bio_iov_iter_get_pages()
   \-bio_iov_iter_set()
     Only points bi_io_vec to iter->bvec, bi_vcnt is still 0.

Then we need to bounce the read (e.g. real data csum mismatch).

If the bounced read is split into multiple parts, e.g. the original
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

This is exposed by Sashiko when reviewing a btrfs patch, where I was
implementing something similar to iomap_ioend_unbounce(), with exactly
the same iteration code.

Link: https://sashiko.dev/#/map/288515
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/iomap/ioend.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/fs/iomap/ioend.c b/fs/iomap/ioend.c
index 4da248ff99f8..b75c2f0718dc 100644
--- a/fs/iomap/ioend.c
+++ b/fs/iomap/ioend.c
@@ -529,23 +529,33 @@ static void iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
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
 		WARN_ON_ONCE(ioend->io_offset < orig_ioend->io_offset);
-		iov_iter_advance(&to, ioend->io_offset - orig_ioend->io_offset);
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
+			struct bio_vec dst = bio_iter_iovec(orig_bio, iter);
+			u32 len = min(bv->bv_len - copied, dst.bv_len);
+
+			dst.bv_len = len;
+			memcpy_to_bvec(&dst, bvec_virt(bv) + copied);
+			bio_advance_iter_single(orig_bio, &iter, len);
+			copied += len;
+		}
+	}
 }
 
 void iomap_bounce_read_end_io(struct iomap_ioend *ioend, struct bio *orig_bio,
-- 
2.56.1

