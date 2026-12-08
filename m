Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720568;
	b=2oswT1houY7NN2IeRembECkx3EmR+4XnGxiYRdb3VMd9xHtuR4LDZ9KRZqML2fsgyp7Y
	 DkWhcnEORgAg+L8Lwv5D7CtKnLufg/9QY5PUO4/ERGYr2Yhwm265kWcn5e6itUjSH+Z7c
	 yEhRQSff3HB1J1RkiKfS0DN5rL94jzr/HBQp9tOp98AU+nRF1gsUfpoNPv3uJe1FP9vgi
	 aOLydJloinTtAAbEDWj22NV9uN3A/Asos64d2Yj2otds6kf60MaTtixYB9Ono4n+LaNMt
	 TX6gMN6zvjiK0wF+KC69bi2biR6tJY5pALSB+bRpWtok4/VJotB/v6MFMIocziG6Nxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720568;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=XsDcQU6dBLVzgGD8lO6HHtR/hb2vFgzuCneT1tLh55k=;
	b=jqP+8A8RhpvRyG0Ns88zSwFAKNFNL94Kqh+HgsJBuNQYC11vXdDqyWiJ83HRpaqgDRHw
	 iAhyFXueS3F/SZ2HTn+3p0g3KEPGzp/DaikqWnoKyl6BU7Lvig8r2hmr6NyfktjMmcRlI
	 c4VUlg+h3mDwYVC/uwnOK35Drnw+1+sKDZEVp/dbMCAR9y5pu9+sRWnb4Y4NckbvNxJBQ
	 MGbPrXX/WMYEasnJKnVOI+IMdwqQdjOzfthw820W+/pfmVTt/GM8HeH4sF9QhZW5VAU9g
	 tazWd6VGs6SdaWJh0aVXWe8Wqvx/pjSZ/rL9xlwqsC6tMaabx5uPLMOcenYrphJYPaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pmX9xVLa;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BAB606A31D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 09:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pmX9xVLa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=XsDcQU6dBLVzgGD8lO6HHtR/hb2vFgzuCneT1tLh55k=; b=pmX9xVLaFhbC/TpMYQAF4IRKjO
	nOm8qdoJOM+qZKo4U/PjxNUWTZYT8bvu5hC/7LJ94EPUAMIdL3IKmfBgp/nSOlcN1cRQCPtt3DI4L
	9ptalMHsTxjZ1BSBV3xtM9/J3jZByCqj1Pva1vbkLevGRtUKU4jgzjXyo3dWzyq/P5mufLzZuJoL5
	mIP3WuUZjSVAZVoGxUT2rql4aqKXU9O6nhWeFjJWXxArf/eLC35vlnaAnc90l9GnaGiI/Z86IT/f3
	NMaMfeLGAmHvHBByUxKpJAH5uGXsstx6c8BzG4BvHQAgS3nvdhyXUQY0PlQll1FyWzt6lbyr9f7LJ
	rNKkCaKg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar5z-00000008Zcm-0Lmw;
	Tue, 08 Dec 2026 09:02:47 +0000
Date: Tue, 8 Dec 2026 01:02:47 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dchinner@redhat.com>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] xfs: reject same-inode exchanges to EOF
Message-ID: <axfHt8YcfSGi6qxN@infradead.org>
References: <179611520881.292090.11074751423649760368@skku.edu>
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
In-Reply-To: <179611520881.292090.11074751423649760368@skku.edu>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 04, 2026 at 01:53:55AM +0900, Kyuwon Cho wrote:
>  	if (IS_SWAPFILE(inode1) || IS_SWAPFILE(inode2))
>  		return -ETXTBSY;
> +	if (inode1 == inode2 &&
> +	    (fxr->flags & XFS_EXCHANGE_RANGE_TO_EOF))
> +		return -EINVAL;

Can you add a little comment here explaining why the case is not allowed
based on your commit log?

Otherwise looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

