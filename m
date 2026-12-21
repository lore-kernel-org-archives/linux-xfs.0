Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832313;
	b=GNA8XNbJeZXB4ImHI6z2LRBGxZCl7ewTslsRIf8/rXU6mOPJmqnUH99xJTbqpHLxwi8u
	 tx4CUdvVoz5kuYa5xWBJv/xDzGx3Qj3HHNt0pZ1poMgiwLOsMbcv+PAbXTn8e4qltLzSQ
	 ulHkY5QsfNlJ+0VGx0qAkP5cN8t1a/faObWzslJEzfGz6fbb2zUdrNDbdl4/l4wuWpk10
	 1Pbc/J+sNTrwcB/MZp+04+t6j0LKx5PE78+f6wOUIdX5ah9PHA/3fjR2i/S2px3mUHDSW
	 nRIkZoJdm0/z2LkV/g6huAwzKv9Kq7DAX3o0VSZKUah1tm66petUSTx3UeUshHN1HCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832313;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-SRS-Rewrite;
	bh=Nj+wdV+rrdekolPfaR6MuAAUtOww0iutngKnDz8Wlp4=;
	b=yZtotorxCkL/kM1+stErcOUY6NWLzkZu9oUBZZwaGVDljXqShJLISJ1C6Laa2CohmFVj
	 aJfGtqDsIs5JOoi/YEQX2MVXYjzcz1OzV5WIMdeXiwFkSLpe3HdxOPFrBpN2ivae+H9iz
	 3N/i48UYMzMmt9iKxynqg3IIfFDSLx15XJmxDaUHoaPHjivgiSgA10waW1EyQtlQrhkmj
	 j2VT//7fgadKmYyX9CNyQfOCRm9FeRqrUSlnmYHKP7qJ7oRNJTVlRmOvK7xCTPl+JEKrx
	 xQVrm/hDpFXmEDnc7j2CoEi4tiYfUqBec6rQwAYhRWfWm1EQul4UE6PjO2RpnxloZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z69T0iGm;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46B0606A31A;
	Mon, 21 Dec 2026 05:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z69T0iGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Transfer-Encoding
	:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Nj+wdV+rrdekolPfaR6MuAAUtOww0iutngKnDz8Wlp4=; b=Z69T0iGmyco98nfxeqen+BdI7M
	VbpDBoCNFj6t55/CiEAVkS+UONmTgYt4xTh+vzbZNYytnPulK2/acXMl2Oyh6p38YYzRYHSoGSJmC
	hArbJCGOz4Q7UL6rvdTMLojazb73MWw/vRouEic7ylZI/hpVrxZedL0MPcHsTxJbek7Mvjx/tLBVN
	VdznNlCpbbDcS78PIthh+FQNgBizpl57H0ZUaWD+lod8/k1/fd5s1IUMDkPDUGflqVdlSdzcypXhD
	FbBAlItT6beTd0IjIKgG3oiKVF6grvzUW2GGeBuVXbrn1HQng1ZBqOPnTsSKv0QeSgsv9e5gHV5ms
	+aOXg9HQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWJM-00000007EEA-1c4K;
	Mon, 21 Dec 2026 05:51:52 +0000
Date: Sun, 20 Dec 2026 21:51:52 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] xfs: flush device caches in syncfs to avoid data
 loss
Message-ID: <ayi-eESOrbMR0Hjz@infradead.org>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
 <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
 <20261218080419.GB12238@lst.de>
 <1797603829.7f0571a8d39a528b@bacik.io>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1797603829.7f0571a8d39a528b@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 18, 2026 at 09:31:59AM -0500, Josef Bacik wrote:
> On Fri, Dec 18, 2026 at 09:04:19AM +0100, Christoph Hellwig wrote:
> > I'd much rather take the previous version of this to fix the missing cache
> > flush, and then do this policy change (which looks somewhat reasonable) as a
> > separate patch that includes fsync as well and stands out.
> 
> Yeah that's fair.  Carlos, can you take v2 then?  It has Christoph's reviews
> and still applies to for-next:
> 
> https://lore.kernel.org/all/20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io/
> 
> We haven't hit the case that I added the shutdown for, so I'm leaving that out.

I'd still like to address that, but it's a bit of a deeper issues that
probably has rather limited real life exposіure.

So if you could get back to that separately, I'd appreciate it!

