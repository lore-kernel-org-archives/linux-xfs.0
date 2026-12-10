Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918484;
	b=H7NHzrkVhwD6OyF48lFgZpeGzTnKhHukutYkRYVkpQAUfGFVd5t9Sa9ki8KWeMYvWyik
	 O0IJyJNx6HVkXu9drSQp49b561wFtUugx/fBeFhNHBcPzjuWHRDga55bhYPsNNMT5fLQs
	 IZrWIkppVaVdGaTEZGvt8QYI2rTGgFJvUv1p6yFFEBK/7DwI5InFNfnulRF9O5ZSfpKJv
	 rNt/MXyt0Xen11omLTckFe02mVZ/sSWmnHihLRME+ZtRJgSNVlAxVaNwAsINViIvv9Mur
	 AKWOuIZF2SoTEFCLOI2uRv/HCWO6X6tUHngAoNwRjoDWgJBbXCivtKfV2io8ZLu5/Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PhS5ZzWKpuv1OFKpu42uOhLg1pme8afQusAT69VrLS8=;
	b=UOKaqC5kChct609dNQqqKFBRZ7wHdue1kgtxryx8zn9jJ0IQsggqbrHfCmUgAg+KxXHQ
	 8Tuv8yTwz6MkPnTqdYrcWPnMEtk6c9l715R7fwKzs+54uV/Eo1L6kgH/aXl791IxXJ1rF
	 4NQLdngvIRIj5/ZTqDAYYll6amvxoK+dRCZBuR+igDJnJ/vUTDCu8UW/IhqG9dUFKTcyg
	 ecp6VjExhboYb6FfvB62GVApS9VBlto9d5rSELCyqVrz851m3FPZfuAe5UjQDrvpbIOwt
	 uOtnbzRmzuU7CKG7BQvCtjm6t3O2UGJtUkY/rcTeYhXGtgpvxKcu6H4mhQXYlAWGz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpWfIvIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDA7606A687
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpWfIvIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3772B1F00A04;
	Thu, 10 Dec 2026 16:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918484;
	bh=PhS5ZzWKpuv1OFKpu42uOhLg1pme8afQusAT69VrLS8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gpWfIvIS9181YahYmQg0T0IOByobkz2HLpYX6uhGIqEZs2Ze92BFY/N3xqZBDkECS
	 OsLdKaXSMUcurWBWNPWb00yc+tbdp8tWuhCIMEOqhAx8JXVInuCFqvvSkoi8isj0WG
	 mx3Q5bYThi7acsawMKDtXUqd8W1SQOp6qBB+FLak5lwIcT36bP7xczZ++oBI7GXkts
	 ttdzkp2CnlmoG6yAkG1OPW8VDcHHpqXQ5subY2yjCNdJPUn4D/jynSxSL1GUGtGYop
	 2ak2+Z5V1biYRE4fMl0AlFKIOkenHQHgNkv0CM0tLZGMUB/wBT61CAX48mPgJjPFaH
	 +ING71eYf92Pw==
Date: Thu, 10 Dec 2026 17:01:18 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-xfs@vger.kernel.org, hans.holmberg@wdc.com, dlemoal@kernel.org
Subject: Re: [PATCH V2 2/3] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <axrMzon7ERoPskpO@cronus.toxiclabs.cc>
References: <20261209141256.327679-1-cem@kernel.org>
 <20261209141256.327679-3-cem@kernel.org>
 <20261210145611.GB6812@lst.de>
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
In-Reply-To: <20261210145611.GB6812@lst.de>

On Thu, Dec 10, 2026 at 03:56:11PM +0100, Christoph Hellwig wrote:
> On Wed, Dec 09, 2026 at 03:08:59PM +0100, cem@kernel.org wrote:
> > quickly answerying Christoph's question, I opted for adding a new
> > class for this tracepoint as I couldn't find any other class that
> > would allow me to easily print specific fields of each GC chunk being
> > processed throughout the different steps.
> > I also thought would be useful to have a dedicated class for tracing
> > GC chunks.
> 
> You don't really need a class if you only have a single user.  Combine
> defining the class and instanciating them into a single TRACE_EVENT
> macro invocation if there's only a single user and you don't plan
> to add more very soon (i.e., later in the series).

So, well, if I understood you correctly, this is more or less of what I
want to achieve here with a new class.
The first user in this patch is just to not leave the definition without
an user at most.

I created a chunk class to avoid defining:

TRACE_EVENT(xfs_zone_gc_chunk_start, ...)
TRACE_EVENT(xfs_zone_gc_chunk_write, ...)
TRACE_EVENT(xfs_zone_gc_chunk_finish, ...)

and maybe (for each iteraction at xfs_zone_gc_reset_zones)

TRACE_EVENT(xfs_zone_gc_chunk_reset, ...)


Defining those 4 traces would add lot of code duplication that could be
fixed by a new class.

Perhaps my failure here was not actually just defining the rest of the
tracepoints in this very same patch? :)

I can also postopone it and leave this patch in my queue until I have
the remaining context to send it.
