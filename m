Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018026;
	b=Wqs9ukFB3GMWpqcyO2tJ6F/vVWADyE1siOd+o0qmt5PgLoUeGC5sP+5TzBQyvjFTCuz8
	 kZ7Qm2RCtoDiOqU8XnguwA+BSfNtb8bc7TgHvRRL9nhpYuefGx68QEZ5AS05cIihv8Oc1
	 uCaZsX6jbhsZlYyqSjHAJLyiyixE+KTjz3dvfOnjNmIZkbR/oxdFYNd3kk8kkDUnk5K1o
	 MkMChVStBShAwh8tTVPSEl7sUeWHkIarZlnPcgayIkExrjIBhZGaulx6n+SHVov7fmBs+
	 u0cULggflHtc/RnBrLZx79UK+B/UsqAlhG4WTKsaik5VrYJ7D7THIMPOPh1Uk6Ip2mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018026;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=slohvWu06bT4bLUzblkG1XuVhBDHXVHmtgSuYNOyp84=;
	b=1vqegfKQviDepFLzwgyD+ToOyX2aHcB3/2B82+v6S6/iVIgENZfED9jULD6dxyD4f837
	 SVnJYFl/W8Sqz0Ws+wdQx1MiZ95wC8q5gus4KqAxBlz8awtwwL0ernSX3Bg0aG9S4c1SQ
	 NdAmWt7VhJSQl4u9djGE+rl1E6XYghnXZThi5kfo+PWsMlXTp5cb9Z13lexQHN8N3Ajcw
	 nw/Nvzwis6HE1L2HfKviPPzQlBV/bOETTZ0NXebC6hvIKWVYGanyfCtWWFVvXlQoyKNmz
	 kW1jAHQL72pQfMLjzNLeDYPZ3RzvNpjY87AuHHqXNIsnYw5TiFxo4WOpDa8MPJDQHTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWkLYTnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA89D606A329;
	Fri, 11 Dec 2026 19:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWkLYTnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3FA1F01562;
	Fri, 11 Dec 2026 19:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797018026;
	bh=slohvWu06bT4bLUzblkG1XuVhBDHXVHmtgSuYNOyp84=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SWkLYTnurkCS+eB/DB30Eg+0SEj978rW/uVL7S2a01g8hXi2XViy5KwM7LY7T1+XW
	 IqOnLEGms8MEEPhAehK2RExXbOYQ/P8J37gvvaWDamTLvtyok/rqRNU3n/4oD/ZUNU
	 6FErZC84ByTlOIo5++iOCXfbHtoBIKKZFxBXVc8zygbsL31CLERrZaQZKUrHe+UJMD
	 uiQ5cLJiFvhdyYvVb4xM3OWFX8xPjCybw7MI0Z8oGDcFT6yUrA2EFLc1ws7v+5uWxs
	 uhSK6mNvRL4EuC1Rc955Wkb1WTt4evXadAYbjWyVwy6tExz8mf+eK1zik+1n/iuBlX
	 by7O1nODQoYnQ==
Date: Fri, 11 Dec 2026 19:40:24 +0000
From: Harry Yoo <harry@kernel.org>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, Andrew Morton <akpm@linux-foundation.org>, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, 
	Brendan Jackman <brendan.jackman@linux.dev>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	linux-xfs@vger.kernel.org, mhocko@suse.com, ritesh.list@gmail.com, rvvandan@amazon.com, 
	stable@vger.kernel.org, surenb@google.com, vbabka@kernel.org, willy@infradead.org, 
	ziy@nvidia.com, David Hildenbrand <david@kernel.org>, 
	Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axxBod5DSY2KjXoV@thinkstation>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
 <axHjfsDZpq0Oj3-W@shutemov.name>
 <axK6nSmiF7FYG4kM@thinkstation>
 <axNCXqd77MnUVhlO@shutemov.name>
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
In-Reply-To: <axNCXqd77MnUVhlO@shutemov.name>

On Fri, Dec 04, 2026 at 02:45:51PM -0800, Kiryl Shutsemau (Meta) wrote:
> On Fri, Dec 04, 2026 at 01:12:34PM +0000, Harry Yoo wrote:
> > On Thu, Dec 03, 2026 at 02:05:24PM -0800, Kiryl Shutsemau (Meta) wrote:
> > > On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > > > > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> > > > >  	bool can_retry_reserves = true;
> > > > >  	unsigned long alloc_start_time = jiffies;
> > > > >  
> > > > > +	/*
> > > > > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > > > > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > > > > +	 */
> > > > > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > > > > +	    !(gfp_mask & __GFP_THISNODE))
> > > > > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> > > > 
> > > > Does this apply when the order is not costly but reclaim_compact_order
> > > > is promoted to a costly order by defrag_mode?
> > > 
> > > No, the check uses the request order and the promotion happens later.
> > > 
> > > I think the question is whether, under defrag_mode, a __GFP_NORETRY
> > > request whose reclaim and compaction get promoted to pageblock_order
> > > should skip direct reclaim like a costly one does.
> > 
> > Yes, that's what I meant. Thanks.
> > 
> > > Such a request of order 1-3 currently compacts at pageblock_order,
> > > reclaims at pageblock_order and compacts again, then fails without
> > > dropping ALLOC_NOFRAGMENT.
> > 
> > which should be avoided given the purpose of this patch.

Hi Kiryl, sorry for the late response.

> I am not sure. I can see it both ways.
> 
> The request is not costly, but under defrag_mode the only way to serve
> it is costly work: reclaim and compaction at pageblock_order. That is
> what this patch spares costly __GFP_NORETRY requests.

Yup.

> On the other hand, non-costly requests are expected to reclaim and
> compact. If these skip it, block device writes get order-0 folios
> whenever no free unmovable chunk is around, even when one pass could
> have made a whole block for them.

Well, the downside is with defrag_mode non-costly unmovable allocation
will be stuck in compaction trying to create a free pageblock even when
there is a cheap fallback :(

-- 
Cheers,
Harry / Hyeonggon
