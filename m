Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973986;
	b=idiI9G3+UCBLzjK2fFhminDhp1PcuuQpMvaiG+wkfM0tNpZdfCy1MFWoWuYoqbW6iRFY
	 CfWLFI1VJOr4Nzb+ArZnnaAUlbOhujBZIty+RqzpRvjMBElgQMAdBzhd2GPB1FaKI7ha5
	 7oY0wLBOw99Xo62Q1UPdn1Ag+YAZp5cYc5WQ7Wm/h5mg9EUvEYVTlmp7gongLBf1lesaI
	 elW0csrCZjICaIyOpBUuLx+RkbYFMHhKdgoUzHMd1OS54wzgDk7FklFgCscVWvt6CiV1Z
	 fFudWkdSuS0M9ihOUfYlbC1MuSU+JTiL++HyQih3FrDJOExEtKORhfNEGP4vpBcEaGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973986;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=LldXrq4LtKFq7u5JPZB8WUvHznlAPVe32wqtC1fWxuxN6yUVS4hP6I3i2XJLD55j81Cv
	 8oOVPoOkY9iUYD7XwjQ6vPFAy4GlexdsfJp+Gjw082SSr5zU0cTRRHaL+1Ovbj42SAzzR
	 jNCq81YPmLEMyqxPBf522XMsNmTcfFt0lKqcMd9u2FM+rxJY6RV8GxLzDH8ufsH+ioq9f
	 94IDYVZSK9IrnyjdORqi5rBKA68vhacP+pBp3OBBZRn6ZDRF3apUZnQFfwRt6qDOQ6BtQ
	 c91TjU1/mqsSJRZQJwTtV+f5GEuUtAsvqV+g3trzeW403LrwMArXGrPPgiVoEl1uomg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m1pRoAUl;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 466EE606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 466EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m1pRoAUl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=m1pRoAUl9aMZFEPK3/evJXJDPu
	hSzTGxScD6yLn6zNOwsooUY5TTL2wjhDbq35MGTEg3ZJS3r577xiysNEo0MfKFR3hSkJSXLaTOYAW
	nOqsEE9QBwO1XPMNTUMly97DYjb+WE9mBrcHdMaAUKcXKAahxwo9+N2KUCMd+a/bX+JTUCOJNr0vP
	bbFc4y5OxktSU7FKQ9g7oF7mQbX/EzV/XOraEplx56tvICF0g2hIyyyn6+nf7nxZncbd5gVFexFEY
	qY6NX4xuoR6Xcz2Rej0IfL64t6yADtWG0tzdr6QnkLLjO0R4afpnjgBtJlzMzhtCvXpNZnQNFuqmt
	w/UMgAXw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbv1N-0000000HXbE-3ns0;
	Fri, 11 Dec 2026 07:26:25 +0000
Date: Thu, 10 Dec 2026 23:26:25 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Stewart Smith <trawets@amazon.com>
Cc: linux-xfs@vger.kernel.org, aalbersh@kernel.org, sandeen@redhat.com,
	bodonnel@redhat.com, djwong@kernel.org
Subject: Re: [PATCH] xfs_repair: count "." once after rebuilding a directory
 into shortform
Message-ID: <axulofSbIYJUVC-p@infradead.org>
References: <20261209030942.3668388-1-trawets@amazon.com>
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
In-Reply-To: <20261209030942.3668388-1-trawets@amazon.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

