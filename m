Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833433;
	b=fW41ti1osjpK9mjO1JXtLvysWymXh7HN0Qf1owi9eWY0g2hHY83vcF/QIaksOOMr72sN
	 DVhszab/13Qs9JvX1oMzF0Y3JIPvu+xkdoj4ry/F2hgpvskEog/6hO6sMKmJH/Hk3t3pF
	 Ch2jhwPDf1XfsqLbBdGximUzCKoEzclxooDauD7uRGU0p687JV0PTGIvvwFMy2FkNKimu
	 H6GZop7QjinGAAhomjLI8zl98tsb/UOIr5olItkRmClAfi5b8dqKpo+DJ0WaMBYZe5m4b
	 GCvD4sywT+2vXWQD0CSzFCPT9wcELWq138vq94WCmOzDwZG7UdbddAKHhrz9YGgAY5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833433;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=I+qZvkzKLf3qgiR7/yEACR0ITWHUBTvKZDukFop5oYc=;
	b=2VurLUcSaVsXNlVpCf3Yz50cwDgHaQyePnWrTSH3xx9OYNYLO+XU8gElV0ealG3ejnJD
	 UF5oxo1GCnCmFYeYngU5W0Wzg8g8xwQFp8KiJyaAhUtu4Qznb+X5QzQmw4ex+Y4Rps6o4
	 p+vaw/1HjZKg0hR7yMCv9uRCTwA6cEfgLppkDAUQklo0nHQnFoACOutGDm27RGxs4mnBf
	 YqIpEfwPLq82qyUxUTvBczrGuZt/7f7hUkOQEA/MGjsCkXrN5OnarysEuBFmmJD/ghGa5
	 /IlwmucnURA5r0uJYjZiTVHyiMNLntDsAozU5fpae43EEA810vXhIPS9olu4TsI/Phw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="MaZ/nhGZ";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD9D0606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 06:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD9D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MaZ/nhGZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=I+qZvkzKLf3qgiR7/yEACR0ITWHUBTvKZDukFop5oYc=; b=MaZ/nhGZs0QgvaEH0GOqATfvpe
	2P+BzuV3cfbI76uWAEnMkpNuC+Yr3K8OuScXHsSYl2dN4ABhEk8LAlDQhBkPUdl0ebvSjJr+ny5/J
	crKmCSmLVTKAOdkLJwVV6TyMVeLsF0a5yTkvCAtYqIn5ueFHogKYJMnsryIxFtk8LPGv4NU5Ervc5
	xb+bFQZm17nZVW2s9ziEpavHe8y6UUiFfm1phvDmcdwmCj8NKsMB0YtAn56oHY/Ye1VX9P/65+M3S
	0XHkP1WtCrqCIRRV3PYxWgMTuP+c2niOqsIRkfypv/33vs49vEYhDyKqyBUyy67fbD19DQpE1fZdA
	6ZxdfdGQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWbQ-00000007FTR-0SdQ;
	Mon, 21 Dec 2026 06:10:32 +0000
Date: Sun, 20 Dec 2026 22:10:32 -0800
From: Christoph Hellwig <hch@infradead.org>
To: moha-bekh <moha.bekh.pro@gmail.com>
Cc: linux-xfs@vger.kernel.org, Andrey Albershteyn <aalbersh@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: Re: [PATCH] xfs_db: fix rdump of remote xattr values
Message-ID: <ayjC2KJZ7yMZ7MfQ@infradead.org>
References: <20261218140217.1182904-1-moha.bekh.pro@gmail.com>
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
In-Reply-To: <20261218140217.1182904-1-moha.bekh.pro@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 18, 2026 at 03:02:17PM +0100, moha-bekh wrote:
> Tested on xfsprogs master e02d0a8efd81 and for-next 29ec67f10fc0 with
> 4k and 1k block sizes: before the patch, remote xattr values (5000 and
> 65536 bytes) come back as NUL bytes; after it, the restored values are
> byte-identical to the source. Leaf (local) values are unchanged.
> 
> Reproducer (no mount, no root; a filesystem that accepts 64k user
> xattrs, e.g. tmpfs on Linux >= 6.6):

Can you wire this up for xfstests, please?

> @@ -384,7 +382,12 @@ rdump_xattr(
>  			.valuelen	= valuelen,
>  		};
>  
> -		ret = -libxfs_attr_rmtval_get(&args);
> +		/*
> +		 * The xattr walk does not give us the location of the remote
> +		 * value blocks, so look the attr up by name to fill out
> +		 * rmtblkno/rmtblkcnt/rmtvaluelen before reading the value.
> +		 */
> +		ret = -libxfs_attr_get(&args);
>  		if (ret) {
>  			dbprintf(_("%s: reading xattr \"%s\" value %s\n"),
>  					cx->pbuf->path, cx->name,

I'm a bit worried as we might be called with a locked buffer here, which
will deadlock if use_xfs_buf_lock is set.  Currently only repair does
this, but this leaves a bit of a landmine.

I'm not entirely sure how to fix this properly, so maybe just leaving a
comment in might be enough.  Any other opinions from the xfsprogs
regulars?

