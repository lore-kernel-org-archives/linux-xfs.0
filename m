Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925098;
	b=UQmP/VMCQW7eij0DuJDPTgOL3gxrSc5zW7qDO6j4B9qzf/ttmBqKLp1NFtQv3lpO/R1I
	 VTs4aWsA4WSTvC0dgdlT30n9zzb3rUK1kv2ndS4kKgCnmbauAmx2hUlSql725FXARR5vL
	 9agziueFPNxUwIgkbZgbZLIQnz0IdJJAwYluFmayXcWB0wRVg3XR3d3S6TV+euXHbwXh2
	 ffAYgNLz5BYxlGyu4yBMMX0iLwAlRP1OWd/qH2663Vsj/tvIkqieO6o4jdwc+SEMrX3PK
	 21j7LmgACHPPZk9+mEjSyUo7u7bYyScNhet1ML/oWcd8WRzVbgsD2kw5ZOg6x8LkY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925098;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=soeO7+gc3bCUngVW7VThotUT4q9+tq0zx/IzRikMTeqH4ggQlAiGIp90rOpNr3Ugkyji
	 y/GYMR6JF449HrZ6PbxGyq8dHFgqN0ClJWxduI4IGOquNFP21XifdvQv+/GVfNJXMlk08
	 XatypE+nNc964xYkajLDRww8c9wjk4bt5UPM0hYt7NP1u4MaA7ID1Kxnlg+niofzkMj2v
	 0R83PXy7LNK646OTYzN8YjU0tH4BsMNKQbWhOObjFN8+0C48Y3GnZ2WvSlYbu4KBLMLon
	 sWP09+D7ewBxWahcVqCo8+nKPpSNnYuLy+ShOHvCqnaJ98DVbgv/O2BTAvwzhe4VoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nVK0GpjM;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F230606A333;
	Tue, 22 Dec 2026 07:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F230606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nVK0GpjM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=nVK0GpjMyeNxa1cJ6bgFzE4Unm
	Q+xDwcEdyT0uSIzvEDwiD+mF3lNk3Hc4OvzQn+wbiFpjvcq2x/57XloJuNSPkUSs3oaHepECLN4Jh
	MdIWVsXhrxjTcJ+zja1kCS2Ufp2yAn8MugdbK9C/Rm0PntQYjb9enOHvApJqgkxqPzZULt0fCwXIt
	7yKdsE9dXlr6h3DRK6r2xUxENdmcfIYbLGpmK7aQqVbPgFNexkzv3dzkH0KuBISwNBqms1no2ULxT
	208ru4CwCAc9Xsu9uB0y36auYqAGomUGxf8DT4PYzKmLktudxOPEXxeq3TSSoktmv86QJaIPjsI7c
	CuvJ/bXw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfuRt-00000009xre-43ll;
	Tue, 22 Dec 2026 07:38:17 +0000
Date: Mon, 21 Dec 2026 23:38:17 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Mohamed Bekheira <moha.bekh.pro@gmail.com>
Cc: fstests@vger.kernel.org, linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH] xfs/633: check that rdump restores xattr values
Message-ID: <ayoo6Z_Q8bNqFdgt@infradead.org>
References: <20261221121043.219794-1-moha.bekh.pro@gmail.com>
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
In-Reply-To: <20261221121043.219794-1-moha.bekh.pro@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

