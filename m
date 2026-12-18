Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580921;
	b=oH7O8Nmgnrp5OsEwTSRGMCURnQuapiWUU6zORpZSOH0bmDo1rDYpCP6n/mGKt8DftNVO
	 VH4eAk3YszIlG1YSuKdJQ0CZGUIQmMxRnpxWzXAEQxddDuTMTEj/+Rs1TkZtgzOTExb/2
	 vZDwmyKqAuuVbqJ7UcWfw3LBZVjFbL2olkuoqd3lWpIRsGcMrAjtL7LnvcLUfWn7RPZUp
	 RgeOJt2GHO5DYLR89Y9fMgESdsiqcPBurjuwKEd7yXFZSz0fIl/yrPUrcbMB8+Fsum3p+
	 lnyMC/pQTx6jY/cNcproPSiVa9YMlBCm1EzRsz6NZDqCc/nGfR0s3dPjGuPzDfMiRfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580921;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=pB3gbxzRVdUG4/q8jUknG+n6omWtCRbXbaw9XkRMGNSbZfX+IhxhJYdAxksuB2VsgnE3
	 G10e9LiJzxANmn+XBoLd+X0BkhU9Y9rU5CGqJPpk3kxckVSp7xNpdtrG2j0a6PAHg5wvb
	 nA3dSIsY0ii+hufEhUTaps/Sq2hUaKC39aTnYBMXUqtMBwkEVf4Xh8+vmVxnxBzEoBND5
	 CU529lZpALKh+6HsdX2HAgMHpMnamnCSgWCZqVLfUVRU/k7B02cx6HWTyPGhfBB6jOAqc
	 JUnj7SwvrMdZtYCywoPgYTJzuFCp5wFZG2POGusdmvPjks0xD6qVno6OJinAPkH8pRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE50606A32D;
	Fri, 18 Dec 2026 08:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AE50606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0B3FD68D1C; Fri, 18 Dec 2026 09:01:55 +0100 (CET)
Date: Fri, 18 Dec 2026 09:01:54 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Jason Gunthorpe <jgg@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Mike Rapoport <rppt@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Message-ID: <20261218080154.GA12238@lst.de>
References: <20261216185153.1391-1-mason@kernel.org>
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
In-Reply-To: <20261216185153.1391-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

