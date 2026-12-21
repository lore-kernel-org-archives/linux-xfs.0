Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832232;
	b=iYQG+pH8ywN+MgHAkE9N7ySzKabg6bpjAnLHKGTHtIOnvyKaZnO3DkAIixTUaJVUa/9O
	 /46ee61gMxJ+vDQe/MIGX2KnHWaPWs0lb1hUhSPot0ynUSfJPyHkl2armcXgeIt5PQ5ZG
	 61sBis7kTfR4tPmhK6cF3AdOF9Cm/HOwh2coPrlqZjSBzBjdQxJKCXrw2+DRGP5ZFiOYc
	 1XwCtIDImGqV8kIAfBDjUFqyRs8U/91kNFkB0pe7LQIP8vZw98N4gupQ/4Qvlo1Iqq+fp
	 rP7gp3IWK8itffJZurzC2Kp4F4GRQWJABwxCWmNrzXPb5yWxViSvob8b4osFff4QBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832232;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=mcvXy4ktBPyIUMxskwef2+Fd+gK3A8eytVkC3tnQzyOGDN0t6KrVFOZfhDBPBtTzI4Q8
	 /zzVvP6NWuSe+t1gEiQUDsPKarJSYAeBrQ0IKaWRHAqUDSa7U7IdaqhPsIBErw71Qo+jk
	 frl4o6EeCXqPgafljk98WdzTNJvAKlRDFZlR9wpItgifchB2Fk+01IoQR8MxbPSxrlTI6
	 hpAyv0IOy2Q1vzsKPPFH3rxIjESgE5ti+A45Y9O5M/uzPnx36K/pzr81TELchsbkQTQtB
	 rYyoyUopnXimqSAkxfYmDfH8UypX/mbE+ybTcHYLnLHa8ujeI64lftToZpgl2TgYSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PUE5Ii4f;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF60606A31A;
	Mon, 21 Dec 2026 05:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PUE5Ii4f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=PUE5Ii4fklCmATxkFB0t5aD1zy
	cva6UyynrBJ3piNBsyIVuWGFCts51/4mI15rzQFoaS0+ME6tCQxMDtg2BR6XexXdmYH56VMd8vtmP
	FH0uBqCdoity5rrwHikSBCv6x2+s8+87Gq485AXsOlT5WQ6cwvWw2MrQeD7ocQGtHWE09SZGUNAXW
	ZHUGNZP+fpA6O3vQBp4tsyFAxD25d3P+8hD4wt2KsgwhnTQsMufcqtnPolfc9fMbykhJpwpflT7gG
	vE4qI3iFu0HMEfb55rFAzf0KoT8O/v5QGASkUHrsqTeIHVC4Ul6FwLhFh3Ua/1UhhilXSRSAF+2PT
	UU9UcYjg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfWI2-00000007E59-3QUI;
	Mon, 21 Dec 2026 05:50:30 +0000
Date: Sun, 20 Dec 2026 21:50:30 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca,
	jack@suse.cz, yi.zhang@huawei.com, brauner@kernel.org,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH 1/3] iomap: check ret < 0 before comparing with rlen in
 iomap_writeback_range()
Message-ID: <ayi-JsO3hqq6OEsE@infradead.org>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
 <20261218102353.2641547-2-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218102353.2641547-2-sunjunchao@bytedance.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

