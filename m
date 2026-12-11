Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974864;
	b=tsYL5nO2gBQl1CB57N8jvfopIsGzu+Kces/Zh71hRbcBxcUGFUhOs3Akc3unzPxKwFj5
	 phrcyxHSDV/MlCniFC28DjJ49WfKGrI6Z9d4fbiJY7V53ZEW685qoW0Is6/bVzSZfLLeD
	 2Uhp7iRMj2o5Cb4EaZgVHwH0DL2pcz1lv6AVmRNsZdsDJCR0VVAJvSMVibHB5k5kfQHyy
	 wpmw8Mv6EQUEBakSYhBM9ZoMpKVy483BJLcXhJ16x0M6GkylVvX5den9AH0Z51SQjKzC4
	 jQVEhwzOCmBfEI4DDW1r2F8EPtbrv317UHlEIa2u+rfOz9LWib/rsK4WwFLDuc85mdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974864;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=tG1+nEZF0cIKffXGADcNuHjF9cuWueAzNiNu/r4GfsA=;
	b=Ku3Hl7BCSlYXV9BSSVlpK1OaA0bsA3mCZvVZb80M0CdK47OdPvCvr+NrUGQzf0z4dfyh
	 h5s0uN9Tp321i/JuGjee/AASnZSbMToCQNrg/fnipozXZ8YWpcjAo2DyF/L7HWPfODBrb
	 g+6xpdmZlAspBnLl01d0hRKC11fL2NPm193NgvBojdhuk67ahDHmx0PccSXwF1Az9IFT1
	 gsph371n9HZAagsLGavlnHkgx4eYGUFsWHJjblX94Arws+oYfYjpYmsw95H0zABMl5E6b
	 9lrTnmPN17QJWE+akJmENL57qIGzk/flwEymCNFkEa/yXWqgUIheVrGKjpemYqL9nJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QViUxTiv;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB855606A695
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB855606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QViUxTiv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=tG1+nEZF0cIKffXGADcNuHjF9cuWueAzNiNu/r4GfsA=; b=QViUxTivnRbD/Aa+oRt+1RD12m
	NreK6Oy8WPkhECZwg48HDiYIhmAUGBQMwdKYXtxivRiX/5ZLGO8FIetO3dpM38rwaSZScp0fpsyRB
	WmEvfTw1jAGSH6TuNVhrtE09hDw5FIeDxialh4CvHy/5YFbL03TCAgnnapJd+uUlqxlEpe/librWZ
	EdIJqjv1ZLU+u6ofmjlh5jm6g5r4Tr1k4oPliKMvWg7+nostJ6q2q0EPayrXLHBiQVbjLzq/w11Ry
	E3LTnfTL3uu5MW4OsN9p8IcPcY3OtH9Jvj6n4mBoKWCAhbbAiwmajeVnXmR/D1CMQmzMCVZftN44e
	eiN+Utrg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvFX-0000000HZ8o-1JlB;
	Fri, 11 Dec 2026 07:41:03 +0000
Date: Thu, 10 Dec 2026 23:41:03 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Stewart Smith <trawets@amazon.com>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org, djwong@kernel.org,
	dgc@kernel.org
Subject: Re: [RFC PATCH 3/5] xfs: grow shortform directories into unused attr
 fork space
Message-ID: <axupD1F5Eev_0Zr4@infradead.org>
References: <20261209035241.272946-1-trawets@amazon.com>
 <20261209035241.272946-4-trawets@amazon.com>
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
In-Reply-To: <20261209035241.272946-4-trawets@amazon.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

> +	 * Won't fit as shortform any more (due to size, even after taking
> +	 * unused attr fork space), or the pick routine says it won't (due to
> +	 * offset values).
>  	 */
> -	if (new_isize > xfs_inode_data_fork_size(dp) ||
> +	if (!xfs_inode_data_fork_fits(dp, new_isize) ||
>  	    (pick =
>  	     xfs_dir2_sf_addname_pick(args, objchange, &sfep, &offset)) == 0) {

Let's use the chance to unwind this already quite horrible code.

Add a goto label for the block sf_to_block conversion code section,
and the jump to it from clear conditionals:

	if (!xfs_inode_data_fork_fits(dp, new_isize))
		goto convert_to_block;
	pick = xfs_dir2_sf_addname_pick(args, objchange, &sfep, &offset);
	if (!pick)
		goto convert_to_block;

