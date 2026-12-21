Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831721;
	b=qh3ztKts64nmz3mNGSna+xh5WBXz8jrFfCvrGOLui+amALIrsZQKMxjOaU7VWCofTDXT
	 /rV+iYRy0+t3nBPZ4C9DA397K8D7EzfBFlOdzX6MumV2Dp8ehCk4GGLJgokW0JGmIQHQE
	 fToMO3yBuR2Q4i8qxAYvXIqNnmqmcvG5AhrsitP0C+1IgOaU0Z1yvm4Y3g+PQXFg32EkH
	 5ENHQ6Ch77c+rFZJOogqWJ51aWwCq05PKHclEGCj9u7jjEii9ZSRHe5bhQymKA7lRexa/
	 ImPKAuwaPkFgznsqzD/IE4Iww/DnZZsAF7jTrrPjIj3zaTCLJ6e6RCC9Ix0CcBwc6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831721;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=LRhqUFbMvgTit+sJJ3ecli7ga0c5m2VCeaZ2ewLqpMBXJbTyZekxcqge2TipJub6tjPa
	 sy5ZX6YW+iD4n+M9Loo4AwuS/i/ndHjlOm4NEpqUyyn4Pc8UXb+Fr/3xIXcqASt0ugMi0
	 iM1GEtlSKaDThNEpEw/dR577AtRkqpOCa87V5N/oE7RMNCk1F84q266mCIIXlkaxdm4lu
	 3e5g2UrlEkqRKs9fYWpO/YEt0LiPgqDTuWTaEsl+pDzJozPm/RL6Z1fQcWslIflsGn4tt
	 8+P4Ztuk2/bT64iIDBS/sfp3C1FymN+GNK+bmbhw5twfJPnNfR+NNo9VSYvl6MLj9Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9EcBk4i;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E99606A31A;
	Mon, 21 Dec 2026 05:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u9EcBk4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=u9EcBk4i4/eaVHkgp6g9gcN2Wd
	kxupUi2VTO5SA4IN/1ZHaRZk3PmEeb7hfC0OkvJNpKeofwIlFXjySe+zqpbFEOOcV5v/mBReeadUG
	pxepjAUjH84fqr6EJBhNgZkEOoQ4mH2JJdEswGLVyoOWEF4qyxhJ7aMa7k9ByX0fh9nVFTp/yV+9i
	ciMYgTrtXd00/g6+GBZN71snJQ7DmUkSRQk9KVqG8ueO6itLDCs8jmT2ztfOJV6AjHNVE2wO5pzkL
	RmZX0e4IUWv0/35qxlT0ElpJWsJZNGZ97fvAcPDQ7hAqOm7jVz9jjO2R5jMGazzDDcc6SmOHnxwci
	KrKkTEpw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW9l-00000007Dm8-0BkC;
	Mon, 21 Dec 2026 05:41:57 +0000
Date: Sun, 20 Dec 2026 21:41:57 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Zhang Yi <yi.zhang@huaweicloud.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	agruenba@redhat.com, tytso@mit.edu, adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com,
	ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org,
	yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com,
	yangerkun@huawei.com, yukuai@fnnas.com
Subject: Re: [PATCH 1/3] iomap: materialize ifs when partially invalidating a
 dirty folio
Message-ID: <ayi8JVfDPWUxU1oE@infradead.org>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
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
In-Reply-To: <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

