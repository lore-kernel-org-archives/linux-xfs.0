Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254830;
	b=Bga40wfb2zoLLsWutnA9TkTmwJJBG49Rw7SYNLrBOw5SkvGhdxG+OyJuCWbZAZRaeSIk
	 /miIiifnXmLeK6uQD1SFxft4FUitCaiAIdw4ZtNqfoNXbW+rqu8iQAScUvctWZzwVuWdq
	 SdCCV52gBdqdPf0jA79LhAgNiwAmlZOJcEzchX15jy3NSka/QIdIxa813LVo8rQ09hg5g
	 CbgCtbWvZOI+HEy7IJX/GheL5ogacgf2LPQgJj4whTEC9FDUEhH5HgR0JNwKQWWcUwtyL
	 dlW2pVGVYDIlbFnqWTq3NPTDyn7RqpIxGXqHYQKZ0/qvket7AQ+momJZfqPmF2z/FxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254830;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6LJ5ecuUyM+D5ALeASR9SaUjT6tTeZdsK6atnLD57W8=;
	b=cddRYaGdFKyQcnhryv2HYK3mOrrIdewZON11rYPAteZM2HEU31PjWVYhFtKFMFpk+A7j
	 tiBWXDf9ggIxW7vpT19tY2eUHWofwfwvvdqTOBsIZFCZbzhZBtfqq4s0kIzwbmMzPtwbu
	 E4WqQfFlGcPJrvz31kYI1KmBCavMuR41wL6CbauE4955aToqp1+sj4I34sij0T2H7qILC
	 C8GScZSgiaIVPGmJAdKRejbJagtOMNlx5S1nIkUILogLN4UnueCfuKUSmU0MMP5nrMjFe
	 qOrOfBGbn+ShyLtcZMtbE4i3JrKd+J4CeaZ5fuJgMBkWXhj3isolkCnEDA0Co0bERWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csRlKu9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590E3606A32F;
	Mon, 14 Dec 2026 13:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csRlKu9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2881F00936;
	Mon, 14 Dec 2026 13:27:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254830;
	bh=6LJ5ecuUyM+D5ALeASR9SaUjT6tTeZdsK6atnLD57W8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=csRlKu9GuLyykm7GYZxns0bR62Ij5UhW5ufBfbiuOyfELBjWVHXZYeqqbfoDgfEfz
	 RA4VGEi5r/CZIg0cr48kTmKgmG5EgUpF1s5SYH6R4YoS+iZNuKLddvSHcTQrqVfvjz
	 YA+qh6RsFotFaDYm4tzImDvsYdklcRKmHkdFOaE5mzJx5vVf4jrxJYWXCRCh1JOdkU
	 YMlYxJcw6EE3PaDUyM1ct1n94mlrKjHTG0Pz0w9G9wwZ4c083oMaaMQKaKGqXXI96i
	 LpAFcOoDzFFoNI2mpNOmNmg/6JPkYpvz9wh9gdrbHR1BLWqjRcs7x1rtDSFDraUpi2
	 S01x1EhAc0AHA==
Date: Mon, 14 Dec 2026 14:27:05 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 1/2] iomap: factor out a iomap_read_submit helper
Message-ID: <ax_uqdcEAasqut91@cronus.toxiclabs.cc>
References: <20261210163016.3875630-1-hch@lst.de>
 <20261210163016.3875630-2-hch@lst.de>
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
In-Reply-To: <20261210163016.3875630-2-hch@lst.de>

On Thu, Dec 10, 2026 at 05:30:09PM +0100, Christoph Hellwig wrote:
> Prepare for adding more submit code by de-duplicating the logic around
> the method call.
> 
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>

> ---
>  fs/iomap/bio.c         |  3 +--
>  fs/iomap/buffered-io.c | 13 +++++++++----
>  fs/iomap/internal.h    |  3 +++
>  3 files changed, 13 insertions(+), 6 deletions(-)
> 
> diff --git a/fs/iomap/bio.c b/fs/iomap/bio.c
> index 659697406029..d6eb390d1e5a 100644
> --- a/fs/iomap/bio.c
> +++ b/fs/iomap/bio.c
> @@ -75,8 +75,7 @@ static void iomap_read_alloc_bio(const struct iomap_iter *iter,
>  	struct bio *bio;
>  
>  	/* Submit the existing range if there was one. */
> -	if (ctx->read_ctx)
> -		ctx->ops->submit_read(iter, ctx);
> +	iomap_read_submit(iter, ctx);
>  
>  	/* Same as readahead_gfp_mask: */
>  	if (ctx->rac)
> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 5d789655b860..dde832079c35 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -554,6 +554,13 @@ static void iomap_read_end(struct folio *folio, size_t bytes_submitted)
>  	}
>  }
>  
> +void iomap_read_submit(const struct iomap_iter *iter,
> +		struct iomap_read_folio_ctx *ctx)
> +{
> +	if (ctx->read_ctx && ctx->ops->submit_read)
> +		ctx->ops->submit_read(iter, ctx);
> +}
> +
>  static int iomap_read_folio_iter(struct iomap_iter *iter,
>  		struct iomap_read_folio_ctx *ctx, size_t *bytes_submitted)
>  {
> @@ -675,8 +682,7 @@ void iomap_read_folio(iomap_iter_next_fn next, struct iomap_read_folio_ctx *ctx,
>  	while ((ret = iomap_iter(&iter, next)) > 0) {
>  		iter.status = iomap_read_folio_iter(&iter, ctx,
>  				&bytes_submitted);
> -		if (ctx->read_ctx && ctx->ops->submit_read)
> -			ctx->ops->submit_read(&iter, ctx);
> +		iomap_read_submit(&iter, ctx);
>  	}
>  
>  	if (ctx->cur_folio)
> @@ -751,8 +757,7 @@ void iomap_readahead(iomap_iter_next_fn next, struct iomap_read_folio_ctx *ctx,
>  	while (iomap_iter(&iter, next) > 0) {
>  		iter.status = iomap_readahead_iter(&iter, ctx,
>  					&cur_bytes_submitted);
> -		if (ctx->read_ctx && ctx->ops->submit_read)
> -			ctx->ops->submit_read(&iter, ctx);
> +		iomap_read_submit(&iter, ctx);
>  	}
>  
>  	if (ctx->cur_folio)
> diff --git a/fs/iomap/internal.h b/fs/iomap/internal.h
> index 4c9a720e8e07..12036e3ecbe4 100644
> --- a/fs/iomap/internal.h
> +++ b/fs/iomap/internal.h
> @@ -29,4 +29,7 @@ static inline bool iomap_bio_has_room(const struct iomap *iomap,
>  u32 iomap_finish_ioend_buffered_read(struct iomap_ioend *ioend);
>  u32 iomap_finish_ioend_direct(struct iomap_ioend *ioend);
>  
> +void iomap_read_submit(const struct iomap_iter *iter,
> +		struct iomap_read_folio_ctx *ctx);
> +
>  #endif /* _IOMAP_INTERNAL_H */
> -- 
> 2.53.0
> 
