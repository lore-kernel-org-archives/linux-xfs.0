Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335536;
	b=rTf6nVsziy4xzIChmCmPkOTr5S93P0oQEna/Ta2/epOUNfaja9rpQUpqYeb1LEGhBYlN
	 pWrAX7cPK2ykcvYfl2X94lsWPFchGbB+t/ZQiG0dm8sE/PAk0kRbmOr2L0o+b+bO3TW4K
	 WlX7hNq5TAYAEXYTk1NmNKY/nRdklEtfnx3sZtpRHObMVlEODSbLgRXmIjsisK61rHKl7
	 0YTHc6BmEfY7gaFvYVrJeaeGDjpw6vf9XCt+j/1XLX49xCIbxj4mVIKJTpZoX1Itjm7vo
	 DstFNe7h80fk/qd6yCVrja4ms0y0ieC9pbtv+55FSYAR11R3nWGXDBfR0bkDyG9TGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335536;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CYJosfxzXS/bTPACOb0C7yTpfogRtFIVlC/1sGE/t4Y=;
	b=bvI94zZK3efjvSjxIugKJXTP/B8hroAiQ5E2L7UhVhi7+PywOyk8xJdZU6l++FK4PslY
	 JFNoKLb746vwz0IM+hegVfDYUWmiy2G7cQg8O+0G8Fz+Ev8RmIB5hXdeMtNVuVcphEIqr
	 KRAcEJbJNE4JjqXrtArHnENPYqyo8Aedqe7eYKIC93swcTFtoXBCgqqcjc+20E0EFtSkL
	 l/4eWg14qyi4K0c8iADMRtoNqwQg9JPetLPJYtvBJxJdUn6JRxQ8K1PuKSOYaJ83axh97
	 3EEiX9eL+dGqc4JyiVy+zZHkJmzacpdxMlcYQ84xB8iqLwhOu/zSqTa8Qr1hGoOeM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNzbSVUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99660606A335
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 22:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNzbSVUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF0C61F000CE;
	Thu,  3 Dec 2026 22:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796335536;
	bh=CYJosfxzXS/bTPACOb0C7yTpfogRtFIVlC/1sGE/t4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QNzbSVUza2ivdZmbxmsAbXvcqwrmwR6fgEhhT4+V7dESr8GkEywhOBBdsa6xOPftv
	 1ZNX36wz+rjaQKgIJW5ock1ELzQQ5i+Znqkrz85jZtu9ejuLCenxCuX/MKMhl7MHRS
	 t7j6Pu3bbKwu2WivGOoSR7gdC9+XTYkWIF1p8ZFrHncYuK5cqatong1pEEvQ8j1N1d
	 ceAIEKttRC6RWt4jmYCbkoAGNFyHRhO2EdKc7R+sV1yRwiBvK/+xagBheuUJZTc8YL
	 hiDRcwhX7Hx00nWwJhK5I3EdsDPPdT0CTbH6gJR0ONodIS1KB/D3g7DdoIVOMtxhod
	 pobZIlONbqzhQ==
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfauth.ams.internal (Postfix) with ESMTP id 77441198003A;
	Thu,  3 Dec 2026 17:05:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 17:05:33 -0500
X-ME-Sender: <xms:p-cRa76DK51MAWKqUG9N_qHJz8uPMcKx3EE0VUtY7EP7YDNKcgL8_A>
    <xme:p-cRa2HODxfkI4T_rrMbhD5MaDCkiP0_kh9UJYjf1Vs2PyEVM_Vw7HLKNpyKW6kA_
    7HVnXUc6kmRwiB0xPqaGjJFN1ZYSutGfL2OXJMrfa6wEF7rbaePYPzogA>
X-ME-Received: <xmr:p-cRay2QWadDJlFZ2H7rmcoMjNGlfY3MU9McU73HdrLSu4ovmRZG0qK3qjI>
X-ME-Proxy-Cause: dmFkZTEE6/L/FrJvnTQI+lqdmizkAo2UYmsbMOPa9Cd5DeGohrQbjq//md289iGoU4lc8b
    eHuJtnbwee5oztI3eTvnpJpOvYxUf79+8y/23BQQOY6X6R40jopygnK3Lyol3NDUVXVTXU
    Z+Td9wtipZgO8VnxFU1FrblnZyzQy/5Nwrp5WjYnkDTBmDBk/4freRPKtaCJz+f0K8QEcp
    t4TAcLd+SxxGTCzzbIh5/7J/DoQcYJk/GQRQJJnxLMOPZ9jFGCwKfRr7pcIWzNt+k6V7Jt
    PPf3G9neV89cr0HaiyfP5Guf3fUnKTDXkJwv4xOlMDKMpgqd7kicwJzquO0738Y8e+pGSA
    n/s4WecRcYMBbqGuGV6VvxRwYpljkqQnzxIFQCwQd5rfjV1Cwi4xOd1v/sHKan9wHgAio3
    2Pc+IY2vNC7RMJ+iH6nfXd2tfM+XGB6gi1GEVHs/WzS8EVFsAbZqUEtjAOCV/WiO+d11hL
    O2uHb73K1hbx9Pomc88c8b4gxPnbfk138F0fRLxSz86lwbDSidH4wIMUJfGVsWSJpBgUZn
    xCUxZYQiLgfvxHAIXQKGjJCBhdnqXqxp8G3axtuCUVWCiiN5ZIGOR1FJ3mXpNxBPArwvMS
    +95E5LMMViSA9YetQ8Qyo2Wkgx9+kv1J3j3ikBJvXqp945uP9iCfdI5RZDrA
X-ME-Proxy: <xmx:p-cRa1MgSQsTaEce062aiaK5Y2PMCdh5MfMRrosyVNypUt8i5wH9oQ>
    <xmx:p-cRa_AhQ8lTB6_X89YyBFIK8TAsEYGvPoMZ1PVg78JA1jdpf_H_-g>
    <xmx:p-cRa8RbiLrwu8Kz-kBxSctmvgKW8Sw1Rkspk7Gm5xXUFbWo7Jp-Zg>
    <xmx:p-cRazY3kf8p3GDEI5cPvJMjbyR7Io3NKesGtRoCcV32VAcfxKQN2Q>
    <xmx:qOcRa2czuGXUccBQoov2lkbt7eSXHOnh_C9L43WiV-VP1qwQ3WQ4Ye3l>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 17:05:25 -0500 (EST)
Date: Thu, 3 Dec 2026 14:05:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Salvatore Dipietro <dipiets@amazon.it>, linux-kernel@vger.kernel.org, 
	hch@infradead.org, abuehaze@amazon.com, akpm@linux-foundation.org, 
	alisaidi@amazon.com, blakgeof@amazon.com, brauner@kernel.org, dgc@kernel.org, 
	dipietro.salvatore@gmail.com, djwong@kernel.org, hannes@cmpxchg.org, jackmanb@google.com, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, linux-xfs@vger.kernel.org, mhocko@suse.com, 
	ritesh.list@gmail.com, rvvandan@amazon.com, stable@vger.kernel.org, surenb@google.com, 
	vbabka@kernel.org, willy@infradead.org, ziy@nvidia.com, 
	David Hildenbrand <david@redhat.com>, Christoph Hellwig <hch@lst.de>, Dmitry Ilvokhin <d@ilvokhin.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, usama.arif@linux.dev
Subject: Re: [PATCH v6] mm/page_alloc: avoid direct reclaim and compaction
 for costly __GFP_NORETRY allocations
Message-ID: <axHjfsDZpq0Oj3-W@shutemov.name>
References: <20261001082152.2879289-1-dipiets@amazon.it>
 <aw12ZA6QugnWNSnX@thinkstation>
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
In-Reply-To: <aw12ZA6QugnWNSnX@thinkstation>

On Mon, Nov 30, 2026 at 01:27:02PM +0000, Harry Yoo wrote:
> > @@ -4802,6 +4802,18 @@ __alloc_pages_slowpath(gfp_t gfp_mask, unsigned int order,
> >  	bool can_retry_reserves = true;
> >  	unsigned long alloc_start_time = jiffies;
> >  
> > +	/*
> > +	 * Costly __GFP_NORETRY callers have a cheap fallback, so don't stall
> > +	 * them in reclaim or compaction. __GFP_THISNODE callers are exempt.
> > +	 */
> > +	if (costly_order && (gfp_mask & __GFP_NORETRY) &&
> > +	    !(gfp_mask & __GFP_THISNODE))
> > +		gfp_mask &= ~__GFP_DIRECT_RECLAIM;
> 
> Does this apply when the order is not costly but reclaim_compact_order
> is promoted to a costly order by defrag_mode?

No, the check uses the request order and the promotion happens later.

I think the question is whether, under defrag_mode, a __GFP_NORETRY
request whose reclaim and compaction get promoted to pageblock_order
should skip direct reclaim like a costly one does.

Such a request of order 1-3 currently compacts at pageblock_order,
reclaims at pageblock_order and compacts again, then fails without
dropping ALLOC_NOFRAGMENT.

Buffered writes to a block device look like they hit this: the bdev
mapping is GFP_USER, so its large folios are unmovable, and
__filemap_get_folio_mpol() steps down through orders 3, 2 and 1 with
__GFP_NORETRY. With this patch the costly orders fail fast, but each of
the three small ones still pays for a pageblock_order pass.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
