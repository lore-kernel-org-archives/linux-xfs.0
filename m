Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974452;
	b=Eq6m4jbc08hBDOQbKo38gwyYZk75DkGBdioUtX8TnsKAFPvkJellLNKUKCTrVZL4TziF
	 akTM4Ktz6+TVFC/wwH1GTFREZQ5BZahdhrhEmalkSwpiWWJKofpjnqRxgJOl+dSKPRaJb
	 vn1PW15QgZZYDCW4gQ5VwjtWB4dtawbjGCGX5BuqXUDQJDMQpf5sfXRyaWNAXXUV2AtfN
	 Sj3N7fTQcrk3aLVTd9/wl5JvunUk0QK91DMqd66sJXuPnS5gKIphks3BePwRnRNNBqCHY
	 xiberq/Fm6Xtu6va585uNifRNriNrBEGDnsBS+W+ofhsqGM6jGJ+/rFCAIpMqFSonkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974452;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=NX85TzcqZLzwEEJ/epA3/T1kFSQW/TIw4UobWkVZ/1U=;
	b=NLfjOcSEGDar7Jm2d5jCcFLoEribCrtN/QEVC+OR19kacANabp96TEsLK1V+cZNxUqAW
	 NoNsHUlNSET9Swna7PUMiWmX+WSO8cbDK0yBhx5qRZv2+9xggqpe0EyPdrqadXCUbob8z
	 kdZr62Q72khINAEPEz1B4Quh7Z1KWK/SlI24VJwBO1pj08uBXngx+ahu7fvQYUf0hOBMl
	 xLRBmtwTET8q16vSkgtpByuYIj+RWc0GKt/rGwi2bRyPLNSwDYojT7XsAfm16KvGuhshC
	 /siyZqvfKLl6A0nkAgxXvhtKIwJNKEM6iiFFRnN4K7vjVVrYCyhI3mBzD2gpKDkJltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1NhsoLt;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E073606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E073606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1NhsoLt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=NX85TzcqZLzwEEJ/epA3/T1kFSQW/TIw4UobWkVZ/1U=; b=h1NhsoLtXm320A2VeI1eTu4iVY
	qiUiOqZs7UJOhgDX2MVpFs7Wn5/yOZzIm9d55eqLNAapC6NczmO46tnB7sjLtoJtLWi6LytrS8ot+
	Tg4MzjT/4LmcSSljUAyZijMIhsOnQhWwvsNvCsCBrhcCGHejinU9qTrQ2w5lAc2DlvsgDlwYMgt8t
	EaEZFmNYsF4Y6yhjo1clYuhgTZISagCpgErGWn4odE1iLbMbGGrHw2pQLo/nIo04wTbjgy1dRot88
	Y8BxwdOGTJGyx4dfepG3w6mad2wlIiUcsHvaaQ1P/JLbP5VbuxHFZK8kFaIAkNt62Th1KUrnTVvUz
	Rbca9uPA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv8t-0000000HYTM-2uNb;
	Fri, 11 Dec 2026 07:34:11 +0000
Date: Thu, 10 Dec 2026 23:34:11 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Stewart Smith <trawets@amazon.com>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org, djwong@kernel.org,
	dgc@kernel.org
Subject: Re: [RFC PATCH 1/5] xfs: factor out the largest attr fork offset
Message-ID: <axunc5KyltRttIPW@infradead.org>
References: <20261209035241.272946-1-trawets@amazon.com>
 <20261209035241.272946-2-trawets@amazon.com>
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
In-Reply-To: <20261209035241.272946-2-trawets@amazon.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 09, 2026 at 03:52:37AM +0000, Stewart Smith wrote:
> xfs_attr_shortform_bytesfit() never puts the fork offset higher than the
> point that leaves the attr fork room for a two-record bmbt root.  Move that
> limit into a helper so that code moving the fork offset for the data fork
> can use the same limit, and use it for the default attr fork offset of
> 256-byte inodes, which open-codes the same value.

This looks overall fine, but I'd be tempted to return the byte
offset to try to reduce the weird forkoff encoding to as close to
the on-disk format where it matters, and otherwise use byte offsets
as much as possible.

