Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425993;
	b=RGZY+TA3pl/br/x/lUYmuc12BjnyFRWH2Xz10oPrf3tGOblgcAjLYaySbF9raAGtAxg9
	 EgyxO9cz48VKoRPY5BL0m6qLaybf0ZuJnYNrWIKVtpkBDI9x7q+wsekivAfzn7hSnDzlA
	 ND15KFh7Fn7tCfUit30X3wgswLjUEWSGVfeWJphQMkr29sWLPxyMD9M3UQahGUxSB+oUU
	 3nYBREUh/odje+w4j3SJSPTUfjk216hv+UWcyaa9wASz5WAhqgaaOaQtwJqOa8ozj7qtl
	 /wC/gpauUK55I40EfNlu0n0KYEFGj2ylQ4sbh855XB74BC1grHaRFkAmuZh50JOg+Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425993;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=AgjOWhK14zukVmGdbromRgWd6F3arEpkap4IpcfGBkM=;
	b=VrCMolOKwfNcB+RHQkpUvBcLfsst4a9Pe0dOan22/jz+y8fbga/hWemKv9maXAisYOvG
	 TFHDoKCwhGrlV9d89MF4HP3BlNL2Kvv0rSTIZ06BXKkAD0nVd7CSPbrwAmw/OAms5K/wd
	 ZYlWTUiDw9KpAPoDGoQR1FYH2586fWM63K9rviOYC8jtGWmLJAo8xfek9pj7+XavJ+Pqi
	 TmEOkl8dkgWmvAkHV9tgRZBOASWmnd6Xp95hXkKHup9rc0/ZfZug6Vt6/VYuCNknUftT9
	 SNKt3hSiA8MARQKaWcy2GqmyuNXme5ohqTusN8Apgnf9iST5O97plz0D7vKvcBDPxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q2E+RniU;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5E7606A31D;
	Wed, 16 Dec 2026 12:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E5E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q2E+RniU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=AgjOWhK14zukVmGdbromRgWd6F3arEpkap4IpcfGBkM=; b=Q2E+RniU9a8BtLUavSlCY1EOze
	QOmgpimXgLwdO/icPZpRL9P6DsQqL+R12tHxnRNsG5yveDfpJdVH8qRWs/i2kFCNYmfCS8Vxl1GY8
	loYS52Ku8t/T2vMdQysF5Jm+JV3xC9AzWD5FO+kz8c2ofz+kbMX8U7ECpq0MBRbvLitBeHF8ShwX7
	7a1b5PuRaPZPGlOL5PTv4ZGFyh+jw/vSGkZ78dMGyMWOEc1fU4MR8pNMNhuKLkLRrWinEOax3MpS3
	GSQsS3CW5sF1GAoLk/hi7DZfLYtFChTHko5EVEKRQK/VaNaZk2C1JKCTr0JLJahpcfeLwBtfZHbzb
	xb3ibeHg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdobl-0000000DnS0-1Ior;
	Wed, 16 Dec 2026 12:59:49 +0000
Date: Wed, 16 Dec 2026 04:59:49 -0800
From: Christoph Hellwig <hch@infradead.org>
To: shao.mingyin@zte.com.cn
Cc: cem@kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] xfs: clamp XFS_IOC_FSCOUNTS freedata to zero
Message-ID: <ayKLRbbR-WkBauwG@infradead.org>
References: <20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn>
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
In-Reply-To: <20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Tue, Dec 15, 2026 at 08:23:21PM +0800, shao.mingyin@zte.com.cn wrote:
> -				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS),
> +		.freedata = max_t(int64_t, 0,
> +				xfs_estimate_freecounter(mp, XC_FREE_BLOCKS) -
> +				xfs_freecounter_unavailable(mp, XC_FREE_BLOCKS)),

Overly long line.  But I think it would be good to factor this into a
single helper that also brings over the comments from the statfs side.

Also can you wire up your reproducer for xfstests?

