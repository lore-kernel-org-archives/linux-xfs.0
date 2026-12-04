Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372955;
	b=XSxb7F2EqQMpgKeMeWRlJjCPmlBBZFXg+co7d+bxUKBajXSSOlDlqNm4YrBNrPu8+57U
	 /Ouym7HCurAsz7XAhz22AuXSfU7uK4RoQihzGkvE6YO5C6BtUIaEj5bJJbi9oXmm5dMsJ
	 Wk3ZkE3nTqaoLjiuCyL4xCkFbCWJFriSvTIPpgcpfIzt9waYAZfUTyStuoKW6BFPFkHd6
	 c6tnuVZVaDM9/MMdTcaA/xOByJZwXLjqtYtM0M8/lUTkgxBkpvrOSY6cz2wQd2gdkC0Sw
	 qILO9XEpFlrM71OfdDSbnZnyOvixGc0CZ8Le7mUXyMWTz2dv30//pQIXtz+vJ+QYi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372955;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=g4/jDbzMCeyS292KNqVnudZCHxRkmq2a+E68r89Y7ECKVbly9KKjxb6mai7Gvlu6Ad1B
	 85IPgqkeKUNajPxet6ctaSkgcrBJvr5eNqMx1k3rNaFG9C9hqjXzzsMlJOihnGAtI05s9
	 iAliWLUo95XT69vq//tfW9GQHWFk7UZRuojtogMQlV8Q92NMXKsyRx1EvtNNQMtv84WP+
	 ehAHA8SAN30OKfmyO3H4bXZ3UPCxp2/8J7E6Y/ys1icYDKadQ6viHsFV3MxYp2Y8xr7e/
	 hZ4n01BP5HFB1PTuJJLd/c6+rHKNAi79Xci8Iqua9NlZHgsakgsdra/FSrf6bbRdEVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XnlielYU;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB19606A32C;
	Fri,  4 Dec 2026 08:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB19606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XnlielYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=XnlielYUvBX6dSI39IbepHX4vy
	vPDGpHE9Zb4j0Rb4oHX3uOl+TB4OkRDkKQ5LwqyYn7nZn19xO6+PYyCWt9zmcPDuXPiHWKdiT0OQL
	16M/Ykmmg1WHkblkPGj6jmKMujuwSHSgwE0lfTeYFsBxLcjDLdafSamPG+4UDRSyjnhdltfJiQ9s8
	RvW5UqV5xoa2KRzkArRXFQc/Lcc4xOUxxBt5923RyaCVvYz6mD8NivZ4yn8LPcfPDE/FsQs4NnpVW
	d2xmluiY0yLdr4GcpwU2d1n3WhhhZKWqDtwJM6c6gzuuuU0cXyo+/fEbAYN78vgRF799ablhFweJ0
	XVxRYA2A==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOfK-0000000H7vv-0ve4;
	Fri, 04 Dec 2026 08:29:14 +0000
Date: Fri, 4 Dec 2026 00:29:14 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Zorro Lang <zlang@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	fstests@vger.kernel.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] xfs/177: let bulkstat finish before reclaim runs
Message-ID: <axJ52mROPdDtEQvD@infradead.org>
References: <20261203-b4-xfs177-bulkstat-reclaim-v1-1-8cf1191a97e4@bacik.io>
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
In-Reply-To: <20261203-b4-xfs177-bulkstat-reclaim-v1-1-8cf1191a97e4@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

