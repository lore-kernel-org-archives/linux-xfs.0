Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260705;
	b=CR3KVI9Lawrx2j2vjADDm5dajciuhCkDAVD9/V0XMU9noaCfvwWtI5O7NQyTr4IhWVMt
	 a5CV3FUAkd8ZcNioxO0n+87blXsZzbbFXNC49Mf4vyUkjHX5o4hCXvmfR94M+WUsSFEVl
	 BJTUhZYlOOcM3fX0AEWPLahNodgZWA8LrtxrRSvtzwU830XTgLVR7Hk4JFsq/Lqn+OzHm
	 eBNqEnJPBVmCkefVWD0sKmIw+owf8H0iVgSsVVdW7ApMv+lcQqOBGIL7bOR47l3DJSqFG
	 2jWf1wjMnRZ43w6bD1I7T/fcI7gfPeJPaZYTbPHp5EnTdwlfQTm9lJts5gjz+iP8wXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260705;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=NmHDzd6+Qpj1JCN9oL8/X61wR9W69WzHBrp2p+7Od+M=;
	b=5pgssesmD0r2uoDc1eUL5aRnEVFlsWboCbTfSM6KKe05MrQ15W6rKGP3OTkN05+kIMbz
	 L00qikLxMyEBgfE7GIQshFGLGfFcqCVQXkiDFMsKltWAkoF5OYLMhm7AEVplPYbYIZwK/
	 lCT3Ke3t7+ptaB3rZKlSk8fIFjcKwHhBQn+FFHReMs7kKGlYCN8MOUZ8skfBZiEwEX7xL
	 LWmfZsGNN67Fv+Xkuobb0n7kOKPxheOOJ7NJbOwTjfBIE1W5PJpnBWmTzORGn0Mkqpr1+
	 oZ9KDiwlAs9blnSUwi+sUpSWHPete3jvXMsicBaXl9Qc3jemFE/EQ2on4okWHh0lfcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF09606A31D;
	Mon, 14 Dec 2026 15:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEF09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 18F1468C7B; Mon, 14 Dec 2026 16:05:01 +0100 (CET)
Date: Mon, 14 Dec 2026 16:05:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	John Hubbard <jhubbard@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Message-ID: <20261214150500.GC2911@lst.de>
References: <20261214091555.2661-1-mason@kernel.org>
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
In-Reply-To: <20261214091555.2661-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Thanks!

Acked-by: Christoph Hellwig <hch@lst.de>

