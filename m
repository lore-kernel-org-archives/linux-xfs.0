Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723483;
	b=fvwMQC4laJ3uGopla82rxiMerMCANw6lKD0rk3GBkwaolaDMFMwIev37GnwZ/ieFGgur
	 xSQ1r45ABsl0+jWgy9UfKjGPpGC++xxATBfR1G7bgYWXzPDGR0RU29I/IoFH5H8NkLzlK
	 1LeSxzBjo3LDFTHke0y2lJVwbR8EPUV8L8WPYMsFteUNJl7Z92qhEFDeieFZ41wV4ZHqz
	 1o5WyOGzjsOXDE9D8W4UJ8uXZ6vYmbIYI46eLKSbvv7gRyzcIfq49s2UIV3MVSUlmusuU
	 CkBCnSJj6w35KQzBOr+eZIpJvbu/8s8Xb732iKuhUt0+XgJhiFVNqov2KPi0uxR5JFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723483;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=wUipza5RIO0GmnCQZyXJlStTSTZNoo0juNe3cWCjj57JyVfEYsgHbzhM2FhKEEIj62qH
	 WHo7Y8y4JyoIxiToSTqUKnpLzXVNRE7FSlhh4GhIBjCHIWObYZhuJmkrqMeYxNn28Nl0Q
	 dzNgPTvtYvt9XpQ/jIAFe0V2wVByPJ60dRSDikXe4IWrmPfCUYTU7rexKIxb28o2BfSj3
	 SgInX2mUtdfGQKssqopjSeUpDg30Z+ZCcsP1iAOInU0fzm4BFxtsZ5A5xUdfClprRbjo3
	 4U+oDPZvPdvvuNyAdqwc9hZV4iPP/R/XXaR/3tztzvBMNdrEv4YOES9W/pGLBU+kILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EhnqH95q;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E34F606A32D;
	Tue,  8 Dec 2026 09:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E34F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EhnqH95q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=EhnqH95q3EOlbf+tBwhvXcpVPC
	lbp1WST5yuKUR63HxN96i7jkvgMRI4kXS2PDx0CtmD8g1IP/aJzcoPfQ8LZ4UYLppYqrX9J2Rbfxc
	VqKQMAQ6/srLbDepxkBDFq71RCjwy9RSo5aymh1XAvynhqvnMzkd7alASAj6oo0Z6J+ir7MpiQZp4
	IRO65WhZZT2E1zXlqyDacroe3AEnNyUj+KZHBbBydG9STEBAcmSjbLWqbd545mFNPh5IK7bPI7aKD
	cul6WNZdiqrHH3pfyyE6/rOgy0gTMEwJZoWCtFv3ubH+3sWZ0MtcozjK3gPJX1E/8kIorZA0iIpoE
	OGZbRn5A==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarqz-00000008fji-3fit;
	Tue, 08 Dec 2026 09:51:21 +0000
Date: Tue, 8 Dec 2026 01:51:21 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dchinner@redhat.com>,
	Christoph Hellwig <hch@infradead.org>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xfs: reject same-inode exchanges to EOF
Message-ID: <axfTGdsDBgtRRNAh@infradead.org>
References: <179672126876.633877.14352750820609325278@skku.edu>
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
In-Reply-To: <179672126876.633877.14352750820609325278@skku.edu>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

