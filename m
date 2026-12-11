Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975689;
	b=ZbN6un0mKo6Jui/A36b1QK1KowxCza1MUahXsYj1R8/79xlYW99br4aoYFjxOqbOhOYX
	 IyTbz1JaqTJb+OA//pU1OcT8vknkcrm9kqbDyq91xVf0ySNZj83yaD4AcThTJz+zhHnFz
	 f+jwNMP6cfb8h32XDZqfM075IqvUg+wsxTwsL881xfzJP/M1faEStQ8jInLuVSez7TzSK
	 fh0vXJPKjIp5TOVhEHanxB7irRScGQWu9TeSBsKyTU/UvLx2QhYJ6gVejZpjX5fxuzteu
	 GnY7VuOj6M4MUQsvW3sBpg/sJfmGh5a0QmlTy4fw1TSKGkydo3Z1bZZAs+pwJhpuKmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975689;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=hkZ003fR8Q+OWLRNkSuKJqwYwC4GXnwIeCiMhKpcb5OJ2kvOnF8biDObbRJKh7rYGqfv
	 YfC1jrijulbp0jOjC1IdFFID9tZUmKQiWSdSWyCgqvGvHWHZP67cyZgru1xZx53MveMjA
	 J72oXdqBo1guBlKAYV2zbRttofx5vXd2Rd6e9tf934DnxffZDZhraTnfUhuK9AV7IGovf
	 5kn3Rny4SbWT3qy9w4ZI8+FqcjzqucEScZnuVZYHAD4EjxZR+LGcVLBm0HocWsItK0Vii
	 4Xvdxt9XH/X3+Ppp43cT5AW6Ey4JvDWJDSAbVkTZFWb6ECkHPH3uvDFJg0gJAr5/+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="A/JaGEp/";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B13606A31A;
	Fri, 11 Dec 2026 07:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A/JaGEp/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=A/JaGEp/HpFHbcadp1iaVCqaCq
	uVTjQvaPuqtekQHanPf93sVPETuahbLi5/zktqk58IvRxMA2OoOuy5YDLn03ciubHdh+PbAgllzQD
	GnQFgeodYpnwcZDlVUQ+VcsYpQ1mmeyhQTDSeRlaKGbDQdLCf/oqJjUlqNhiW8k+Wet0m/rCORwKA
	pHPOvfQadsh1AZqtYTbvuGdyGqOdJx+pvh9pGDWpO3UbBgBLTdL7M3IjDLPDIjIBoYIK04aSahFcV
	j85Zuxi6oCDSW8x91FQZnYpamaeqOQ2XTkW6A7AzyO5fcduVRS7uft1SAtX6W8cnWtTspCwyNBoJm
	OuNnTtKg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSq-0000000Hb5x-2MjZ;
	Fri, 11 Dec 2026 07:54:48 +0000
Date: Thu, 10 Dec 2026 23:54:48 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Kelvin Zhang <zhangkelvin@google.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: Re: [PATCH] iomap: mark iomap_folio_state allocations as
 __GFP_RECLAIMABLE
Message-ID: <axusSMYZ7RxswkZG@infradead.org>
References: <20261210213222.490217-1-zhangkelvin@google.com>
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
In-Reply-To: <20261210213222.490217-1-zhangkelvin@google.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

