Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372922;
	b=zUTJ7QFUPM1zinx+KDaWU7kBf5YicYEMaGnyZZkgvzHfCGOb8JGe9Ju+rB/c4l9DM9Qz
	 hcXYlEE+54Jp/pJw+gb6jYSHXXcqSchsgT9I1gxsFgMGZSmMpLQgxvmh8FvFwmRckCXAU
	 AZHe2r0hH6isj6c0kU8l1/GDR7Gjj+4BehJdpyBq9yiUQG9wN4wu1eFlHnJKpeVj/9lgm
	 9woJCMZeXpU6GJ3gRdTNIuOEI1RVZJw8cIrZvf2kc2Zch7RuIuEMcuOokfqO6Pi6XZwmH
	 pM9Z/uyOlGd7lnRkDQSTY/+a033dgzomtDRUyWJ53f65pb9ib/U5KPcI6ngCPDdfRUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372922;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=CZyE9BRcmh2rXyF3MtIvvPs1zunl++mj7n1dAEMjpuI=;
	b=mTy9yNZBOlVos0nbXTOGOTPDX2gC38sLhCOo1ZDf3euiGX5sBsBqo8pDuGJmmgdjtgCe
	 J680TsaUefj6D7AIw3wIAsYiviJnF/8hT3boonIMlNT5cGOMpjUpkJnEAo37pU30V2ROM
	 dxncRLu8wRskP+BoDFlqrBzDAqVxwyGi7wXnZXXOQI5aoRzzCoeqjW848xZaelJ6TLit8
	 dMUEifxOb5T6cTgumgr5jv1tTIx22jTqO6X7qQzgF5w+Xh6GXTPGd09Le2KTggCm/8NDc
	 U9rNF/Ovhu3V2VyTr5oLNF9yUQ616qNHV4AoaASqms0vwgjYgrzXug6FUeTyOj08r4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DQYX8RuH;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588F4606A322;
	Fri,  4 Dec 2026 08:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 588F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DQYX8RuH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=CZyE9BRcmh2rXyF3MtIvvPs1zunl++mj7n1dAEMjpuI=; b=DQYX8RuHATfFmGXWBGX7WBFkqf
	2qC7tHF2C/XPoBPEy60p58xdgBPBYxrmx112EZ3Y8EQXz2T3BvaXPQW3rrtopsWmEVUlcPaIrKASF
	mCJqDnLhHm0Nv63aO2J+BwRQUeq/ZO7wEQbWDRZeqIipPFSRI9pJ9En8vwLFKJraU4Fqn6AGn0uD8
	xTGlU/c008m1bTPEEdRUxvZEQDG9rfHbV47N9RTUZhE97Di/nSiYOaYfIs4LiGahvxwyEe1UuMGP/
	6N0j+PoWZgm35d9ug9kKZLZCAYvIw9410Vs/9ga6PSo7RWiLP8azR9tYVpMtnrW7AtjXEup8O6Kf1
	N6cc1C6Q==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOel-0000000H7pq-3IBi;
	Fri, 04 Dec 2026 08:28:39 +0000
Date: Fri, 4 Dec 2026 00:28:39 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: fstests@vger.kernel.org, linux-xfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>, Dave Chinner <dgc@kernel.org>,
	Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH] xfs: test a hole in a remote xattr value
Message-ID: <axJ5t6HPOL_0xlyD@infradead.org>
References: <179633873703.536110.13271681085581155391@skku.edu>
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
In-Reply-To: <179633873703.536110.13271681085581155391@skku.edu>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks sane, but I think the sashiko comments are sensible, and
this needs a bit tweaking for the selinux context and  formatting
with a given blocksize.

