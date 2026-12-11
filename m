Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976433;
	b=upE/jkQcAlgNlQ9N3pYcDCjiWzSwu7nQhOCYEMQucdhFzP6ylNf+hbsQMxpFXVq2fBke
	 BqWHVLqcyS+nhTV6G7GB/d7CsVzUtG1K+XfBjniWss45v+maCdgkIPyWIZxI6YTn+enRM
	 GfnopHofszb6XZ2x+Nqm4KtlKg/9h7yAV3MYArN6SXIcuTlgRBoZOvcz9p/gr8PQV38pz
	 Ur82C5WGM9pvOL+G0zgXvN+1mM2kOuaTjHho47UiaLzos+OArttNcPPNo9h5HwGhojiIu
	 nqKJgd/SJJ9pvyLy4EXI/6OYo/zTlkjFPJJUgIzrjvRdo5/C/+YuQdh9gLwVVqyNXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976433;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=3/Egt0WRVt7I8a8e6/RaIslF03Lc3JPI9wxlFbTXEsk=;
	b=w0Wk20P15BBaSj0g7D6rvj9rvnYIvwnQ6IZicMCd4r8/+oBl1rt376S7sGqiVnHSeM78
	 6A9TrQeO9MVeDFQnGkSS7hCDggrr7pah+3B9GfrxfMVNrhUyTlNOR6kPkWI+pScqaJ2UC
	 n23aOKIUn90UTiDFPpfyHn0MfTOzUXYloIBJabcMLfbTrENIpSuVadw3vxa/J9c6CAPSi
	 wECSBG8RWbQIpq051Aw5FgR1jSGfivWymHum85OyoSYd3mgqMJmNhKxx8DJD1LbZOqP7N
	 sr7qVjwHvgilrBk6UgJB0egEifIuwr1cC0RGH8jJDpC9MiM+517/poAb/pvjv8bGe7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAJ6wiYy;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7BD606A31A;
	Fri, 11 Dec 2026 08:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aAJ6wiYy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=3/Egt0WRVt7I8a8e6/RaIslF03Lc3JPI9wxlFbTXEsk=; b=aAJ6wiYyQLeulCjgRrDrpxiwqe
	4/YXN+Ht8fPcIykEBJGD4ZfWNc6jR1sVjmO20Md5UGcBt14jweyclCyim+tnXYmCptimQYjpNuzvM
	u5U9RgfWp4XwHr+ok0U2V4G5OT6/KSulsd9hMzMG0qGxbjKYCv/VMD4X6oVztPp0eV1OhVtb+9zK4
	Awd43RezTXyulJVaJF0ddM8giUyP9aQll8/nT5SeMRrsUFdIXsap3zp7zPfYpO5KMcCoYugDdyj/r
	gpN8Qg3GdrtELQirFGO+ITc70j8Fm3XC1YNuEXraot2qSw6s9jOLaoyvEl8fYO35QgDFL9WLFlS8d
	qi6bE7BA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbveq-000000001gK-3rUw;
	Fri, 11 Dec 2026 08:07:12 +0000
Date: Fri, 11 Dec 2026 00:07:12 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: Re: [PATCH v3 1/2] iomap: don't rely on bi_vcnt when copying back
 bounced reads
Message-ID: <axuvMMZu-sO2pOd0@infradead.org>
References: <cover.1796772463.git.wqu@suse.com>
 <5106ca7b00ca37b9b9f2db15a142d346598a9631.1796772463.git.wqu@suse.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5106ca7b00ca37b9b9f2db15a142d346598a9631.1796772463.git.wqu@suse.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 09, 2026 at 10:01:52AM +1030, Qu Wenruo wrote:
> -static void iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
> +static int iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
>  		struct iomap_ioend *ioend)
>  {
>  	struct bio *orig_bio = &orig_ioend->io_bio;
> -	struct iov_iter to;
> +	struct bvec_iter iter = BVEC_ITER_IOEND(orig_ioend);

I'd keep the to naming here for clarity.

> +		while (copied < bv->bv_len) {
> +			struct bio_vec dst;
> +			u32 len;
> +
> +			if (WARN_ON_ONCE(!iter.bi_size))
> +				return -EIO;
> +			dst = bio_iter_iovec(orig_bio, iter);
> +			len = min(bv->bv_len - copied, dst.bv_len);
> +			dst.bv_len = len;
> +			memcpy_to_bvec(&dst, bvec_virt(bv) + copied);
> +			bio_advance_iter_single(orig_bio, &iter, len);
> +			copied += len;

This doesn't need the len variable separate from dst.bv_len and
can also be condensed a bit more.

>  void iomap_bounce_read_end_io(struct iomap_ioend *ioend, struct bio *orig_bio,
>  		int error)
>  {
> +	if (!error)
> +		error = iomap_ioend_unbounce(iomap_ioend_from_bio(orig_bio), ioend);

Overly long line.  But now that we'd actually using the orig_bio in
iomap_ioend_unbounce anyway (even before your patch), we can just switch
to the same calling convention as iomap_bounce_read_end_io to
make this more clear.

Incremental patch with my suggestions below:

diff --git a/fs/iomap/ioend.c b/fs/iomap/ioend.c
index b50fc89f5d66..1676415877f7 100644
--- a/fs/iomap/ioend.c
+++ b/fs/iomap/ioend.c
@@ -525,18 +525,18 @@ void iomap_bounce_read(struct iomap_ioend *orig_ioend, unsigned int minsize,
 }
 EXPORT_SYMBOL_GPL(iomap_bounce_read);
 
-static int iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
-		struct iomap_ioend *ioend)
+static int iomap_ioend_unbounce(struct iomap_ioend *ioend,
+		struct bio *orig_bio)
 {
-	struct bio *orig_bio = &orig_ioend->io_bio;
-	struct bvec_iter iter = BVEC_ITER_IOEND(orig_ioend);
+	struct iomap_ioend *orig_ioend = iomap_ioend_from_bio(orig_bio);
+	struct bvec_iter to = BVEC_ITER_IOEND(orig_ioend);
 	struct bio_vec *bv;
 	int i;
 
 	if (ioend->io_offset != orig_ioend->io_offset) {
 		if (WARN_ON_ONCE(ioend->io_offset < orig_ioend->io_offset))
 			return -EIO;
-		bio_advance_iter(orig_bio, &iter,
+		bio_advance_iter(orig_bio, &to,
 				 ioend->io_offset - orig_ioend->io_offset);
 	}
 
@@ -548,17 +548,14 @@ static int iomap_ioend_unbounce(struct iomap_ioend *orig_ioend,
 		u32 copied = 0;
 
 		while (copied < bv->bv_len) {
-			struct bio_vec dst;
-			u32 len;
+			struct bio_vec dst = bio_iter_iovec(orig_bio, to);
 
-			if (WARN_ON_ONCE(!iter.bi_size))
+			if (WARN_ON_ONCE(!dst.bv_len))
 				return -EIO;
-			dst = bio_iter_iovec(orig_bio, iter);
-			len = min(bv->bv_len - copied, dst.bv_len);
-			dst.bv_len = len;
+			dst.bv_len = min(bv->bv_len - copied, dst.bv_len);
 			memcpy_to_bvec(&dst, bvec_virt(bv) + copied);
-			bio_advance_iter_single(orig_bio, &iter, len);
-			copied += len;
+			bio_advance_iter_single(orig_bio, &to, dst.bv_len);
+			copied += dst.bv_len;
 		}
 	}
 	return 0;
@@ -568,7 +565,7 @@ void iomap_bounce_read_end_io(struct iomap_ioend *ioend, struct bio *orig_bio,
 		int error)
 {
 	if (!error)
-		error = iomap_ioend_unbounce(iomap_ioend_from_bio(orig_bio), ioend);
+		error = iomap_ioend_unbounce(ioend, orig_bio);
 	if (error)
 		orig_bio->bi_status = errno_to_blk_status(error);
 
