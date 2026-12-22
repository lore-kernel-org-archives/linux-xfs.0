Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924725;
	b=ikjZeE7Qu3FOj2OM8E07PRl43uLxiNEb3IiynFUbo7j/yKHSq6BHvfiRH4xro1hphN3S
	 j9FIGbb//po99JzKCamRo/DS/8enpEnL1ajvnxG7oNnyvQ3jf25BlKj1tc9QurhyQ8pdp
	 dPHRX5V7eIsCcCrr6PzgdctUmoZx4B/+5qDkb+ICN2ri12A9lF4B+NYyML66v72GcsLU+
	 DIxgRyfjcrh2a36pxQEKudNTvgDJbsqkL2W0ZxjyoSDqfm5i3eWEYYfTu7EEQUVIAJ7Vd
	 WccKVSsVzI710Mx9IQNA6Rs4aDDO1gLPNK6gb5agNa9PrIetSCS1Fwdd1wuzGSmy4ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924725;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-SRS-Rewrite;
	bh=FL9YhWAdK0BAh8mjjhrFeeXT921xj6ZklJfIRJT6djE=;
	b=hN8aQ4ou6KMmka/xO0dUQ2x8l8yQ/3eLRxNTnUZscgak6rlm7vN4sUY6XNuq1Gj/R72W
	 U2k+vorDcHoFyuvdBGuZr4GFUEjp7YJNmyMYWecw+4EIuXZzHNFUV0WIzTKd6Ijo+vsPt
	 d1o68D2LhwiMO1Yx4buh7/zl1xYW+0Bh5Zs5xXuW8YdQLdXh2jGufHqmyeZ70UNHvkvGz
	 tcCSlOv8kcH9T1cyDo+uP/yKUy5rLpFLX5sGlEFBobmlJPCLlzEaC76nZnIUIp1XkmBw0
	 v0I5fkIGkwt6do0ELQNyVjm2NmcWiAueqs+nclrcUs9+0PYs+lrZMIxI2CyAd1CAqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nflrYeqh;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BB9606A31A;
	Tue, 22 Dec 2026 07:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nflrYeqh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:To:From:Date:Sender:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=FL9YhWAdK0BAh8mjjhrFeeXT921xj6ZklJfIRJT6djE=; b=nflrYeqhxH3xGhbcAwCxqEdxD4
	pVBXk8NnS67HGflECiejtg7SRf9ADjyNdXx/rwzDd659SzBBhb5i0PHYKBs71pYxpFsgC6V6nKEhS
	FtIVMby4cFMw4LbsnksTeYRHSmTNLCoYUw/PFdlA3l4Qxr9Wnq0qXGoSa7XMNwptktkuSGzc1qBcD
	bAsiI8OhpcpjOxMq/9IMXobGdHg5O2qpF4gmpBtKNWBm77d7XCmviMR/YH++rH7HOCrFIhuFGSbxq
	cj0/uJQa8TgD2HthAUHYpOFSGtRMSg8RR0mBxFMnQzfhc/xb5ACHtZxQEgiDTQdmu5aCjxAzoiaNG
	3tlxYERA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuLl-00000009xQ9-32B0;
	Tue, 22 Dec 2026 07:31:57 +0000
Date: Mon, 21 Dec 2026 23:31:57 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Christoph Hellwig <hch@infradead.org>, clusk@northecho.dev,
	fstests@vger.kernel.org, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, Zhang Yi <yi.zhang@huawei.com>
Subject: Re: [PATCH] generic: kill a truncate just before it zeroes the EOF
 block
Message-ID: <ayonbVTT11bBHPxk@infradead.org>
References: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
 <ax-dfyQpJSoXOJGA@infradead.org>
 <ayVjrX2GwUX0FuTb@zlang-mailbox>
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
In-Reply-To: <ayVjrX2GwUX0FuTb@zlang-mailbox>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sat, Dec 19, 2026 at 12:49:49AM +0800, Zorro Lang wrote:
> On Sun, Dec 13, 2026 at 11:40:47PM -0800, Christoph Hellwig wrote:
> > Looks good modulo the sashiko nitpicks.
> 
> Hi Christoph, do you mean you're giving this patch an RVB, or do you
> want another revision?

I want another reivision, but the high-level test looks good.

