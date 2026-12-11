Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969289;
	b=DGXIFGMhGKdEwExuRnQvnj2K6cPMShzZo2tHOM1YJucyntwtqWjJRxxC37FsCgBYGDUR
	 4JGEVaA6nORgIrF0pZCifRiCYsE/lEMOhITFezdKV/vdVGP0YrA4l/VDhYMZOovwGAVhM
	 oXAPuyBZgkRxJI3MFuP1dkdxbGkzCzPBRTIO0KqqVqKoDBATcbYOFDVDwnbvQ524clygN
	 WQkhNq0xUbT/RiCfqE9EDiv7gkQJ62wIwa86MkSUwsGcj9liFHTiqaiO1zvw4Mzjq1uMo
	 z1qe0DpsBflKLSItqd+qHjLpFBEDqdPzt5u0elJc9EFfiE5YVmOLJav0YlgrC/67ZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969289;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=XEMWp+jUQ0CcUeFzI7s9XWF7+XZKOiVuMH9QSKXs0DBa8c9qvIhUVJRmc2vd8+9+q3M9
	 Igxxm9zkn0lmLCVtetzKN/VmeYjp4pmQ+OLpRNaatyc/Ea/ATK5qxB0XSXNUeHKqjasOq
	 UGUgWrzucIag0xLtqcjo5mk8CzPcPCd+wNcNFnGerePciRqIMCgcC4B0hUvRVqq3UbGf4
	 /lOVWZrLUnkMj4B3mEXLYfSr4W7UzQbCVgHezgQ3pL9XvpyzfnlDZ1P5f8gThWPD+e6OR
	 zp1mLBADP2lAlgfRtil3bNxmlsCB+7p7vcwK2y5JZHXGZo26P2d8XPJ6BET2/kI7H5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NQcfetPj;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B639606A335;
	Fri, 11 Dec 2026 06:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B639606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NQcfetPj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=NQcfetPj777qn6jRCxu24x72LU
	Yv1Scr6AyveFdjo9WCXmAcHKEfrhnJ4gximHKaqKp/J8yvc8cNyLPfsMmJpdnrKZDuOt7BStky+ma
	3FmLtXDf5M4BNXgOBtXKhrzgAvhURLsOXe1hf8rhUwI2c2DJ1X5UhwEpQMAPxcIsH6plyYLuOcNEe
	/874m4CcXO+1seLlgr1J4IIRq155yATBPbylN/RqGzEYXk5ffZavWsJQWRcdy7Htz01xn2ntPQ3HX
	Eg2bEqDSVTDQSb+LbgHaoPBcZ9fiFI/uEstDO8LncbUDyMNLxvCWkTQCkVkOCz/AtVVmjwjvtb1b+
	DHJggyPA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtnb-0000000HNJx-28sL;
	Fri, 11 Dec 2026 06:08:07 +0000
Date: Thu, 10 Dec 2026 22:08:07 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: fstests@vger.kernel.org, linux-xfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>, Dave Chinner <dgc@kernel.org>
Subject: Re: [PATCH] xfs: test same-inode exchange range to EOF
Message-ID: <axuTR4yvQBiDXFlW@infradead.org>
References: <179633873703.536110.12372687196121393658@skku.edu>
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
In-Reply-To: <179633873703.536110.12372687196121393658@skku.edu>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

