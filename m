Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974396;
	b=PDNlDU2891Yh/ShkAqCv7uni3uCV9WXhuR05T/O2xOX/zfl23xcWD6LJvy8uTlMedojs
	 08vV5VNT3iW5FTXMyXmVZmMY1NLVHQd3s4XChJtPLhTQUjCvIB1H0SdMkE6XZinVT2MyW
	 wSDZrxYC+0Igth6A9PbWBkhvMT8WjuyY/CdS+v9f532i7E/IAKjFtJRjqTTCJO++HVB0O
	 fHWlWNKYA3e9cR0V+q8A0LJKhg7GB2rQfGanr6NIljlCYXIraZ19qv0kpweXmKN9FCQZr
	 VfQpIU14kMIvevdQDA0Rue0CwqIwRD21Xm0qwDM7VoM/B/V0sXxSDz2U19WirXH6LEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974396;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=fI9D64UIRFY82dyR6fAq0FlI5WEmDVu2LJov/XKRg4Y=;
	b=zj5pd0HgFbsz1t4em7doc1PrS9712lRidMCtmZ/FH428/Lh5Ov+O905AHsM4JXnSn7MY
	 ac3YMm5kYttmkhc26u4kyqpvHwMD4ikSy2cNO6q7kbuc+17QKOyqhGF6W8cz4F4Am5FLY
	 Es3JqkmbSzENZ7iy1Fri5bO/LwAyuPIC3uutPSf7pCi86KX+1OLZ+G52dzJGRksdVXjhM
	 iCzOeAHltu38USF+dBjVAu+4ft8xLi3Vq72GBNSjWKS8v+1X1nPGg2NSYd2SMd1iG/8qQ
	 EnfR733AxjOl5lbyJ74F4SPl5lmyBwQ9q+2PPjG4LPhxXDFrTvA5KKgsF+/faY0+mVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZtFCHKRy;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B405606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B405606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZtFCHKRy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fI9D64UIRFY82dyR6fAq0FlI5WEmDVu2LJov/XKRg4Y=; b=ZtFCHKRyVPT73u97sZFMY+vv2j
	lSTYg1usLW0O/gN+MERWrfgj+w2Rsb2JomsppQza6ijFr1EVb+Erdr7/Axei4aB1XQoSJWnu86czC
	cu56pJNeudxiGAb9br2eLNkRCBYPMkOH34Kd15NI8jENz0m4nLUr3ofIUcTTtnEvuzWh7L+4zS0ug
	aU/u7cuq4W5fAOmmTQs7QA6uSNA3TfJ/X8Df7ZfT0e9AGri7by01+YBl/Bys4k8AZBD9aYTljiG3/
	E04nlnSzvyL4JWW0jokfzhA//iP/FG6+JLQHx7iqf67cTTzo3bJSuepYgSELarF/5MgtFuVQdKyG7
	rcFu48OQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv7x-0000000HYOY-1z9p;
	Fri, 11 Dec 2026 07:33:13 +0000
Date: Thu, 10 Dec 2026 23:33:13 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Stewart Smith <trawets@amazon.com>
Cc: linux-xfs@vger.kernel.org, cem@kernel.org, djwong@kernel.org,
	dgc@kernel.org
Subject: Re: [RFC PATCH 0/5] xfs: keep larger shortform directories in the
 inode
Message-ID: <axunOWING9IgRzMr@infradead.org>
References: <20261209035241.272946-1-trawets@amazon.com>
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
In-Reply-To: <20261209035241.272946-1-trawets@amazon.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

For the next round, please don't send tests in reply to the kernel
series.  In general creative threading is always a bad idea and
messes up lots of toolings - one series, one thread please.

