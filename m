Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920224;
	b=cziJowuXPPZkXoCRfDw4c09wLQPXUF20nsv/WtaZHVLNS6aMLabRLA3lkMmFaV/X+aAa
	 cVvD6k5PCIsUnbq+zTSSxXLEFZ0rCr7J2qW8yX/NrXeesiPkAFDNVEDp26ajwrhIwgji5
	 z9MmEGA/XTSk4vsKezLrKb9Q0YbuoSEI2Gr+Ioyr2ryR0RkdrxsUPJGVl9qr1GkySwQux
	 ANcal6ggXgw/Y6LfUhU/7DTX8WkeTGkclzQE6drtpAPAMFaZjfj6b38zowzBeitEfw6IE
	 SGZaE+9x9R2r2J4hCE1Atmhq+Ax9q4wjhyBfdRcUW/2YDgRKQHBZLuEeGmHQzsi9cyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920224;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=f2GNObGkvTWV7UGHgqkhDDHM2xlUtFfx2CrG+6rxu4c=;
	b=o2FClFyBiFNwaCxG9f83OcwbS8nTkWyRoC9w3mMm3LStQPefdCZlIc2CSot5sm9Okakd
	 AaZzRMUr6wJu9kbvalyYacIFCdtfsjUXIK7SF3wcpvgU3EFlYD1b/gtiT4SSeG0HAbg34
	 hsUL0wC32TV9trFLJPHnm31zRzwv5TSonLZH7uNrNQzLr4V/AtVp5cnsdJE9QVdvZZyI/
	 V9dnuk1KqKia9Di8wC31ih7wBe0fM3joNhYKCRxX3J+AiDpsjzMWCYwiYrlnzHuBnEnGP
	 hCgoCu8rpsP8AqwCQVn/7qycZrlU69GXfkErJe/itxKEIcZsi6TVHTsSBbXg6bEJg4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFY3CZUk;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07837606A31A;
	Thu, 10 Dec 2026 16:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07837606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sFY3CZUk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=f2GNObGkvTWV7UGHgqkhDDHM2xlUtFfx2CrG+6rxu4c=; b=sFY3CZUk6XLI8nJWCVLqCfmVYd
	4zeb6dXf1fgSA3d6j5ZQbUY+TEXoDgy8cy8jkhfHLH3IJo/3h9PppeS8v6NjQAKJrG0GDGxyZ1lX1
	5FFvk43qWVa1FElqe8OzhyA43e5P5xaIrzMTN2ipv93K+TyDMop2oBWFHYbyrvAV44apXTU7WtdPq
	kc1SXc4uS90V5LAYmpQqrI6mV2E4l1tsj09U9iGCC261E4vBH5VXa2ydyifjiOl6KLGt33vz+xD9r
	+Hrby0n6ItDra+b7ASe5pw8aYbah/YJVt+upQWcLVN48VDkINekpsAfm/h3uQa2pn8QJiRDElC96b
	m/J6N3TQ==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbh2F-0000000Fyll-0wRp;
	Thu, 10 Dec 2026 16:30:23 +0000
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 1/2] iomap: factor out a iomap_read_submit helper
Date: Thu, 10 Dec 2026 17:30:09 +0100
Message-ID: <20261210163016.3875630-2-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210163016.3875630-1-hch@lst.de>
References: <20261210163016.3875630-1-hch@lst.de>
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

Prepare for adding more submit code by de-duplicating the logic around
the method call.

Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 fs/iomap/bio.c         |  3 +--
 fs/iomap/buffered-io.c | 13 +++++++++----
 fs/iomap/internal.h    |  3 +++
 3 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/fs/iomap/bio.c b/fs/iomap/bio.c
index 659697406029..d6eb390d1e5a 100644
--- a/fs/iomap/bio.c
+++ b/fs/iomap/bio.c
@@ -75,8 +75,7 @@ static void iomap_read_alloc_bio(const struct iomap_iter *iter,
 	struct bio *bio;
 
 	/* Submit the existing range if there was one. */
-	if (ctx->read_ctx)
-		ctx->ops->submit_read(iter, ctx);
+	iomap_read_submit(iter, ctx);
 
 	/* Same as readahead_gfp_mask: */
 	if (ctx->rac)
diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..dde832079c35 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -554,6 +554,13 @@ static void iomap_read_end(struct folio *folio, size_t bytes_submitted)
 	}
 }
 
+void iomap_read_submit(const struct iomap_iter *iter,
+		struct iomap_read_folio_ctx *ctx)
+{
+	if (ctx->read_ctx && ctx->ops->submit_read)
+		ctx->ops->submit_read(iter, ctx);
+}
+
 static int iomap_read_folio_iter(struct iomap_iter *iter,
 		struct iomap_read_folio_ctx *ctx, size_t *bytes_submitted)
 {
@@ -675,8 +682,7 @@ void iomap_read_folio(iomap_iter_next_fn next, struct iomap_read_folio_ctx *ctx,
 	while ((ret = iomap_iter(&iter, next)) > 0) {
 		iter.status = iomap_read_folio_iter(&iter, ctx,
 				&bytes_submitted);
-		if (ctx->read_ctx && ctx->ops->submit_read)
-			ctx->ops->submit_read(&iter, ctx);
+		iomap_read_submit(&iter, ctx);
 	}
 
 	if (ctx->cur_folio)
@@ -751,8 +757,7 @@ void iomap_readahead(iomap_iter_next_fn next, struct iomap_read_folio_ctx *ctx,
 	while (iomap_iter(&iter, next) > 0) {
 		iter.status = iomap_readahead_iter(&iter, ctx,
 					&cur_bytes_submitted);
-		if (ctx->read_ctx && ctx->ops->submit_read)
-			ctx->ops->submit_read(&iter, ctx);
+		iomap_read_submit(&iter, ctx);
 	}
 
 	if (ctx->cur_folio)
diff --git a/fs/iomap/internal.h b/fs/iomap/internal.h
index 4c9a720e8e07..12036e3ecbe4 100644
--- a/fs/iomap/internal.h
+++ b/fs/iomap/internal.h
@@ -29,4 +29,7 @@ static inline bool iomap_bio_has_room(const struct iomap *iomap,
 u32 iomap_finish_ioend_buffered_read(struct iomap_ioend *ioend);
 u32 iomap_finish_ioend_direct(struct iomap_ioend *ioend);
 
+void iomap_read_submit(const struct iomap_iter *iter,
+		struct iomap_read_folio_ctx *ctx);
+
 #endif /* _IOMAP_INTERNAL_H */
-- 
2.53.0

