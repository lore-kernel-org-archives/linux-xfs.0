Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582875;
	b=oXzRdcwcnNLQ41ltMPN2ICzrZmZaxdsfi4huV7UhnOQMA4tToB3BtG4lvipml8qd/EgP
	 FH+4pGuiEaS1mg84iyICnDup4xcAl1rOHIjV809hcpOma1LMQMbwquBHt2kbVL972ZcSX
	 wZsEWTau1LHXVV0khdGdYhA0pGQwHA2m24veKaes7NUpRb4FmqUCb30ueZhvuzTpZ34LN
	 G/sm8+omLRPONTX2pCiHWjHNWPieYF7DO3CcBxD3m7NCbHcN97xtZzQDUSo+EfNsxMDXy
	 CRGJ8gqnqUr7c60WB3A+gwGk3j54cDveZj61cUg5SuyJx7qszV4pN7alS9ugi+Ium9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582875;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ySSuDtb4395bw0RNHBvdzAQWFIVauHTfdI4b6VlG6hk=;
	b=0mAle7B6ZS7SnbcCl5XDrsFZZ0Sst16c/a6WNQsj/Z8/8rjWyAGIQkYcIE+BC846AlfW
	 omtK91P6KAZxTdj0ydI1Mdp6a15k9IJe48BVSVcS8azzEkol5cYmiZL/VriWzMt//3zOc
	 CNTTwA/SKt0xqfiGwKVs3pg9Cn3dCvGV/pOXzDz6TM2RygsMdF2Gd0u4tmYrkek3Me/Bn
	 U3udQ+C/XA1YyH5Q6kzgfQ0SDg2J6Mn4NmSPbz4/67JsQEfnpCC6ixeq/3Qon2KnHx1ha
	 dHpKpk7wtNOjy7t4oUOzLqpVMKKSd5t9a2pReOR32nuoBF/aO3hN793Vuq6MlZqW34A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97634606A332;
	Fri, 18 Dec 2026 08:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97634606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5040568D1C; Fri, 18 Dec 2026 09:34:30 +0100 (CET)
Date: Fri, 18 Dec 2026 09:34:30 +0100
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
Subject: Re: [PATCH v2 1/2] xfs: don't retry aligned direct writes on
 -EAGAIN
Message-ID: <20261218083430.GB12640@lst.de>
References: <20261216185153.1450-1-mason@kernel.org> <20261216185153.1450-2-mason@kernel.org>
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
In-Reply-To: <20261216185153.1450-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 16, 2026 at 03:49:51PM -0500, Chris Mason wrote:
> The fix used here is to ask for the retry by returning 0 bytes written,
> so that -EAGAIN goes back to the caller like any other error. Unlike an
> errno, 0 also means that the iov_iter hasn't advanced. IOCB_NOWAIT
> writes still get -EAGAIN.

I guess you're trying to model old behavior, but I don't think this is
actually a good idea.  xfs_file_dio_write_unaligned can still be done
without blocking if we're lucky, so we should do that if we can.

>  	/*
>  	 * O_APPEND moves the position and the file size limits shorten the
>  	 * write, so only now is the range final.  If it is not block aligned,
> -	 * this is the wrong path for it.  Return -EAGAIN to
> +	 * this is the wrong path for it.  For a blocking write, return 0 to
>  	 * xfs_file_dio_write(), which picks the path.
>  	 */
>  	if ((iocb->ki_pos | iov_iter_count(from)) & ip->i_mount->m_blockmask) {
> -		ret = -EAGAIN;
> +		ret = (iocb->ki_flags & IOCB_NOWAIT) ? -EAGAIN : 0;

So I think this should just unconditionally return 0.

> @@ -969,8 +969,8 @@ xfs_file_dio_write(
>  	/*
>  	 * O_APPEND and the file size limits can still change the range, in
>  	 * xfs_file_write_checks().  So a range that is block aligned here may
> -	 * not stay so, and the write then comes back with -EAGAIN.  If we are
> -	 * doing nonblocking user I/O, propagate the error.
> +	 * not stay so, and the write then comes back with nothing written.
> +	 * Nonblocking user I/O fails with -EAGAIN instead.
>  	 */
>  	if (!((iocb->ki_pos | count) & ip->i_mount->m_blockmask)) {
>  		if (xfs_is_zoned_inode(ip))
> @@ -979,7 +979,7 @@ xfs_file_dio_write(
>  			ret = xfs_file_dio_write_aligned(ip, iocb, from,
>  					&xfs_direct_write_iomap_next,
>  					&xfs_dio_write_ops, NULL);
> -		if (ret != -EAGAIN || (iocb->ki_flags & IOCB_NOWAIT))
> +		if (ret)
>  			return ret;

and modulo a comment update this would do the right thing even for
NOWAIT writes.

