Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583237;
	b=MOk29TvpNnztuvl8RC4fUwgD6WddDhyHbktfxLJKImrGFuIY2mJ+XqMLQKrJGkjmcey1
	 MNfSEmxFQLfV11TuXF522KVmTNJER6Cq6nVwT2HilAkNFXf0KFjc4ZZWxwUG/+TKpsM0M
	 8O1lr/mNQfK+JALTkagjbORM2e4KqeUmfLmeWJBhHTP7mzMW+TN7bTK2//o2CrqbV6Hfv
	 n08s9eudCNlrvaOxovFUr0z0xsnMxDOdFXZRELh4vqY1TcBzjtn1ZG1LqVsAELD75LIZq
	 y54qdIkveH3wPdchYmw5sMC9cWnzZ0bn/rSkAQShUSj+2+N6R8x6XgGElpcDiSHUpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583237;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=EXRq9Nig6UlOFTUTloWCyanzGaJX0tmJZv6mnVXX4mY=;
	b=HBcgAdbPqFU1tVI5neBB+f5qfA7rWJ1hhFriEPOk6OLJiP/mQDCdjIBInpckERtu7Bn9
	 IKfT53qMtUiMcsFN2F5CAc8QhQ1k6INOgWnuPwtU6VWr39EhXXqcFLW9hs+J2BXr60Osh
	 gceLxpOlvcBQ2rVfDkuD/6JWN29YDh4yA8VK5QbQdvyOLMd3HyLxwENc05F51e/8ZYHmF
	 BkJXsRhu3ZDdcpuxBpAxz7Zs5auGY3PhrJRuAw05rNTJQ5/8k152HXBopbkW7OaPXbery
	 PLjufOpkHR8R9qsb54FeTPtgk21jx2WzBjaRiK7IjlQmu8ZGLHcmzuWzfHIpe8AqKig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADFE606A684;
	Fri, 18 Dec 2026 08:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADFE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A99DF68D1C; Fri, 18 Dec 2026 09:40:30 +0100 (CET)
Date: Fri, 18 Dec 2026 09:40:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, Christoph Hellwig <hch@lst.de>,
	linux-xfs@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] iomap, xfs: don't retry unaligned direct writes
 on -EAGAIN
Message-ID: <20261218084030.GC12640@lst.de>
References: <20261216185153.1450-1-mason@kernel.org> <20261216185153.1450-3-mason@kernel.org>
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
In-Reply-To: <20261216185153.1450-3-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 03:49:54PM -0500, Chris Mason wrote:
> XFS also overloads -EAGAIN for unaligned direct writes. If a lower layer
> fails a blocking one with that errno, XFS corrupts file data, livelocks
> or loses the error.

Starting a sentence with "X also" reads really weird.  And the rest
of the paragraph doesn't read any better.  Having a human try to describe
what they try to make their tools do is usually very benefical, and this
is no exeption.

> The fix used here is to ask for this retry by returning 0 bytes written
> as well, so that -EAGAIN goes back to the caller like any other error.
> 
> xfs_direct_write_iomap_begin() can't return a byte count, so it asks
> with -ENOTBLK. iomap already turns that into a byte count, so XFS
> doesn't fall back to buffered I/O. IOCB_NOWAIT writes still get -EAGAIN.
> 
> iomap also returns 0 now for a blocking IOMAP_DIO_OVERWRITE_ONLY write
> past EOF. Only XFS sets that flag in mainline so far.

This is a lot of describing the mechanics in rather weird way.  Stating
what is fixed and the rational for the way how would be a lot more
useful.

> index 1326cb0af0d32..f12b07e003e8e 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -754,7 +754,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
>  		dio->flags |= IOMAP_DIO_WRITE;
>  
>  		if (dio_flags & IOMAP_DIO_OVERWRITE_ONLY) {
> -			ret = -EAGAIN;
> +			ret = (iocb->ki_flags & IOCB_NOWAIT) ? -EAGAIN : 0;

Again I don't really see a downside and a lot of upside for removing
the IOCB_NOWAIT special casing here.

>  	/*
>  	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
> -	 * layer rejected it for mapping or locking reasons. If we are doing
> -	 * nonblocking user I/O, propagate the error.
> +	 * layer rejected it without writing anything.  Nonblocking user I/O
> +	 * fails with -EAGAIN instead.
>  	 */
> -	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT)) {
> -		ASSERT(flags & IOMAP_DIO_OVERWRITE_ONLY);
> +	if (!ret && (flags & IOMAP_DIO_OVERWRITE_ONLY)) {

Because we could still retry this non-blocking easily.

>  	 * when it is subsequently mapped and aborting the I/O.
>  	 */
>  	if (flags & (IOMAP_NOWAIT | IOMAP_OVERWRITE_ONLY)) {
> -		error = -EAGAIN;
>  		if (!imap_spans_range(&imap, offset_fsb, end_fsb))
> -			goto out_unlock;
> +			goto out_reject;
>  	}
>  
>  	/*
>  	 * For overwrite only I/O, we cannot convert unwritten extents without
>  	 * requiring sub-block zeroing.  This can only be done under an
> -	 * exclusive IOLOCK, hence return -EAGAIN if this is not a written
> +	 * exclusive IOLOCK, hence reject the I/O if this is not a written
>  	 * extent to tell the caller to try again.
>  	 */
>  	if (flags & IOMAP_OVERWRITE_ONLY) {
> -		error = -EAGAIN;
>  		if (imap.br_state != XFS_EXT_NORM &&
>  	            ((offset | length) & mp->m_blockmask))
> -			goto out_unlock;
> +			goto out_reject;
>  	}

Similarly here, although the fix is a bit more complex and would
either need duplicate imap_spans_range or a local variable as the
!span needs to be a -EAGAIN one IOMAP_NOWAIT is specificed to avoid
superflous work that would fail the NOWAIT write later anyway.

