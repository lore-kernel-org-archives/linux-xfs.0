Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980534;
	b=KWp4jKRsK5b8/JG5OpwOc8MauXsz1/hs0qpN0vYmgOWBTwen/x7iCvBtUEuashGNPu39
	 fNTfhKi931usKaWSyadHKDIuvzLAZ+Ukaj+ozHLJG66TRv9sMzO+gs14EKfj0J54TqBAx
	 WjmuPAdXY7HNbeQJ6Sq2cde9h1IlSZEZD58RatvLn/3980ZKRvECJXXlPrBxfZvkwdvJ4
	 tJKrNNwarBGxuyIlo8bwH9sIEuW0T17MDwQ0+MTJQwdumEfaLdBu5KJ0VS3gy626THaES
	 PArj/aqcz3v+3tWquMcvSwKKY0WaK8dA4MgZftlnkjuhAeVdscEvR8U/5GeXbqOSy6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980534;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=E83fkasPp00VZeZTZUypzRhVroEbmkqbdyYOU+SIK+E=;
	b=3vBQmTFGTKlu6BpwdlYcX/mIRW5RKcieUqn7Qy1m7tJHwa0VrUtt/NKW6RcjnBenn+0g
	 Op3dxi4Pp21g+oOsid99kRppNPZvi+TQURe5GO3DyU/STojHeAfs5oU9nlZ7XVbJ/ZaZw
	 i1xJ50akvif0jroeaM3vjF588kpoDGss+KbSo6IagfiVr+3nCmCLoiIhMb/iIt0hjqyLK
	 5B3y043lpPJsHHfSNKTIhqIiEgULxsW5/IX8FMjrhJyMLbFSfi+McxxbSHaeTAhewDQq4
	 5D3D2M9kycwXfZrG/4644tQRLw0t4G47+KFM+JbeZpEFp9BtQrlGkA2ODrvOXUIqZfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Zn3sBAgT;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Zn3sBAgT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07DC606A31A;
	Fri, 11 Dec 2026 09:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Zn3sBAgT;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=Zn3sBAgT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7498F1FCCC;
	Fri, 11 Dec 2026 09:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796980531; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E83fkasPp00VZeZTZUypzRhVroEbmkqbdyYOU+SIK+E=;
	b=Zn3sBAgTtHTwuM0sdCLpRMxhySQ+AFbMi6SQ23AGK+G0jpk8PrqS2JDJ/3ZRVKI8/Kkbxi
	rvQMHA+GqtnS6HQ/aE/9B4BbrVXTsiVDnni3rRJkk8uZmJ+s3KlNiNRtXdikFs335bMbqM
	B4fchCePAVB8/9BDlwDVjx24auAlSlk=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=Zn3sBAgT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796980531; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=E83fkasPp00VZeZTZUypzRhVroEbmkqbdyYOU+SIK+E=;
	b=Zn3sBAgTtHTwuM0sdCLpRMxhySQ+AFbMi6SQ23AGK+G0jpk8PrqS2JDJ/3ZRVKI8/Kkbxi
	rvQMHA+GqtnS6HQ/aE/9B4BbrVXTsiVDnni3rRJkk8uZmJ+s3KlNiNRtXdikFs335bMbqM
	B4fchCePAVB8/9BDlwDVjx24auAlSlk=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A751213534;
	Fri, 11 Dec 2026 09:15:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UjGPKy6/G2vNLwAAD6G6ig:T2
	(envelope-from <wqu@suse.com>); Fri, 11 Dec 2026 09:15:29 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v4 1/2] iomap: don't rely on bi_vcnt when copying back bounced reads
Date: Fri, 11 Dec 2026 19:45:07 +1030
Message-ID: <9eb539b16166a7d18f4cf1e4bc282a7fa3deb564.1796980162.git.wqu@suse.com>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email,sashiko.dev:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[suse.com:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 7498F1FCCC
X-Spam-Flag: NO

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

Finally, since we're here, also update iomap_ioend_unbounce() to follow
the parameter list of iomap_bounce_read_end_io().

This is exposed by Sashiko when reviewing a btrfs patch, where I was
implementing something similar to iomap_ioend_unbounce(), with exactly
the same iteration code.

Link: https://sashiko.dev/#/map/288515
Fixes: df7ed21685d5 ("iomap: better read bounce buffering support")
Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/iomap/ioend.c | 47 +++++++++++++++++++++++++++++++----------------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/fs/iomap/ioend.c b/fs/iomap/ioend.c
index 4da248ff99f8..e66025e9fec1 100644
--- a/fs/iomap/ioend.c
+++ b/fs/iomap/ioend.c
@@ -525,36 +525,51 @@ void iomap_bounce_read(struct iomap_ioend *orig_ioend, unsigned int minsize,
 }
 EXPORT_SYMBOL_GPL(iomap_bounce_read);
 
-static void iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
-		struct iomap_ioend *ioend)
+static int iomap_ioend_unbounce(struct iomap_ioend *ioend,
+		struct bio *orig_bio)
 {
-	struct bio *orig_bio = &orig_ioend->io_bio;
-	struct iov_iter to;
+	struct iomap_ioend *orig_ioend = iomap_ioend_from_bio(orig_bio);
+	struct bvec_iter to = BVEC_ITER_IOEND(orig_ioend);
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
+		bio_advance_iter(orig_bio, &to,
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
+
+			if (WARN_ON_ONCE(!to.bi_size))
+				return -EIO;
+
+			dst = bio_iter_iovec(orig_bio, to);
+			dst.bv_len = min(bv->bv_len - copied, dst.bv_len);
+			memcpy_to_bvec(&dst, bvec_virt(bv) + copied);
+			bio_advance_iter_single(orig_bio, &to, dst.bv_len);
+			copied += dst.bv_len;
+		}
+	}
+	return 0;
 }
 
 void iomap_bounce_read_end_io(struct iomap_ioend *ioend, struct bio *orig_bio,
 		int error)
 {
+	if (!error)
+		error = iomap_ioend_unbounce(ioend, orig_bio);
 	if (error)
 		orig_bio->bi_status = errno_to_blk_status(error);
-	else
-		iomap_ioend_unbounce(iomap_ioend_from_bio(orig_bio), ioend);
 
 	bio_free_folios(&ioend->io_bio);
 	if (bio_integrity(&ioend->io_bio))
-- 
2.56.1

