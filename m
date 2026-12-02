Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196417;
	b=H58GkW60FZwySuEInYpxzgj6NozQOlOz4ZyOXUVReJ0/I5guuIxRSLGXz+1a/oBDJT60
	 7vkFRjiO+KdJm2XdpsqSUwTLm5GYd1186OZRnJ2jS6oeS9sq2thIDD3oBNYRMLDNF92mf
	 4Tp7k6gCXzh1iQRl48ba2XKhBY5eFvDni4/uOcdi3r8KDak33vKVyczaDK0E1kGDa3BMF
	 l0nnCb9NzacEGz4LfnjZj3Zf7qUGCGASDVcQpzoUBfHoKjUN22MyFdnPri0ST5bJY2Sz8
	 /hq8l5YN/6snCw5Owua9yf48Xlv8oNSINJwjRABl24BkPr6v6jN79CVrMFYHq6FhJKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196417;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=FLGylEbr159/nSqZXtPbtnW8Sx72/fArso/nBTgBw9k3mo5Vk0i+m3MT4DUCEAvU1Xu7
	 YG+ybOOEu/YY+ZDGkRRssb3IqI57Sm1Xeft7W9+nsrMn58LlPEAMTWVDLi6yDhooQFeA+
	 QtbBQFdTNCx+4f+eHmbZHuUcWHyHWMR+8wR2HI/y9HR/5M+au4zXHbqmYrdBehrS/UUQH
	 zc9SvW/7Uxd5NNIs6rIqC+QOqDIHCxx2bgJLyhhVnjsnh+Nnr/9ehOLWZPfjeZ9uq7ZLZ
	 gBjSN8C72f8f7s3Nnux4Ka5DXMr5/iP6txd4sG60NjJh51WQosSurhm6l99VNW0R/lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="HT4RANA/";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE38C606A32A;
	Wed,  2 Dec 2026 07:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE38C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HT4RANA/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=HT4RANA/AOt3rybpkaz2zkF3Nz
	QRopg5WCtD7w8RkU9fp/AaQAsxbLLsBXqlIelC9kvIAGgV8yfJ8jTGr3x3w1JOwnLnEVa6SV8jpvI
	WKYkQbO9JzVGP6X6TfQ/uU4K49G6DK/l7VgYQCnAt2xt9c4CSIgc8aMpZeJ4BIRbN7dL3m3kR01sp
	9eo7utSNihkgtzdBw7Zb4Z61+0MkaVJILdxB8q8GkEjJXZbM441FmNH5yjeg0OQYkABQG64mfbs9S
	GdfYNUIgiOJH1f1m/OXhU4DVOxYPHssQo+u238naqx+rgITur5anpA/5nAhR81TA3sJiXPTxBdLvl
	Y27yajtg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYejr-0000000AVJ4-3m23;
	Wed, 02 Dec 2026 07:26:51 +0000
Date: Tue, 1 Dec 2026 23:26:51 -0800
From: Christoph Hellwig <hch@infradead.org>
To: zhangshida2026@163.com
Cc: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org, Shida Zhang <zhangshida@kylinos.cn>
Subject: Re: [PATCH v4 2/2] xfs: optimize getfsmap by reusing and advancing
 the refcount cursor
Message-ID: <aw_IO8bRMFUpqsBr@infradead.org>
References: <20261202012152.3846288-1-zhangshida2026@163.com>
 <20261202012152.3846288-3-zhangshida2026@163.com>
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
In-Reply-To: <20261202012152.3846288-3-zhangshida2026@163.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

