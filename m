Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457484;
	b=neCDCL3g7U6CjJwQuprw8BOK3S3oxYSgSvkatTI1+hZQESMtrm+P6QQ0SgCbZj6ZuDUC
	 n2/+eCi2nDrlXTGDuFNDg5cXAiHCMIGixLRTDQ8mrvzwY1ItEUGMS8UAfKfphgWe9xYDE
	 N2w5IB8Ax7edknmYc1wWhglgucXzwpfUyPJwx047gshTnrnY3Gf2HRnsVZCx8kp+mH8Ai
	 qDOIMiNkSyUKXz9+DYpkM2Z244MCDvvka+P8c+AX2C4XbnYnSibZNPs52EPdYPMD+7lv3
	 sKK6YJWa6qcgYwckSRpDDyuAQs8NG2YQ4x6Ga0DiCxUMtpKQOrG06fBTzjgiw5/z4uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457484;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E9aE7X1VYa7bgLsnou3j3DilsxMrvSvzOdW2xL1sOyM=;
	b=euAEYCNh5OwVIKBENcKO5N5svqyLNqFFl/mG78GvndReinU0H2vDqvDNhiMDSbBb6mXS
	 kHbO0y6iuXfnTWL3qbSPTqThqb+HUwNf+jqXQhnEQSo53lVYSvH5YswKFCVfe9JqDD/Wb
	 q3NX0J3J8Csq7nd3kDeQ1Kn5wFajKx3cLEJBf14wW/npD9Jt5YbEcgRQ9+7O3CDvWFkSz
	 HEO0JJ+ZgmCl2oKFdC2DM1objZJT0v00rkuFY8oM2ooTkXSUA/qU9NegDUsCYVixPucWa
	 UM48VCvQIYkcuFcfyN65UurO5BrYDEorqoq4jk6xke893lR8cIRUOIry3jVcAOeBVTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIz00n7v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD47606A329
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 21:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MIz00n7v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E26A1F00936;
	Wed, 16 Dec 2026 21:44:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457483;
	bh=E9aE7X1VYa7bgLsnou3j3DilsxMrvSvzOdW2xL1sOyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MIz00n7vbrNGFUCLby5hdlqM7rH48lSiQ8jsq7UwlV97EflzQidjHQXdbwlJQ40qY
	 aiOZtmtt+2F/bErG/GQfraIC+dDcN2HGjLkrCFBip0pS5YHN9jltTXjCNnmT4yqQ2X
	 qTQjPBNu+KhLaz3W7voNHNbodY7EB8UzijYz4NOQk6+K7vVeVjFiuba/MQQMOv03Ms
	 OdeymnxfJ3hIevQeKQ692dIn1alZFvFbrbapgDD+NH91Mfz68Qhz9HWNq4WdXuMhK6
	 yFjovE8pp55pGCn9+5DNVf5tqtmvXX5wS1feXOtAWMu50y7sCnsOuHCH/RRQsI+KPj
	 03kOoodED2KoA==
Date: Thu, 17 Dec 2026 08:44:35 +1100
From: Dave Chinner <dgc@kernel.org>
To: Brian Foster <bfoster@redhat.com>
Cc: Patrick Boettcher <p@yai.se>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	=?iso-8859-1?B?Suly9G1l?= Bertorelle <jerome.bertorelle@vsora.com>
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <ayMGQ9x3vqOwCWbO@dread>
References: <20261215231734.1290225-1-p@yai.se>
 <ayImjmQbNGW_TE0R@dread>
 <ayKc0uAH_-p9Tvy2@bfoster>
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
In-Reply-To: <ayKc0uAH_-p9Tvy2@bfoster>

On Wed, Dec 16, 2026 at 09:14:42AM -0500, Brian Foster wrote:
> On Wed, Dec 16, 2026 at 04:50:06PM +1100, Dave Chinner wrote:
> > On Wed, Dec 16, 2026 at 12:17:34AM +0100, Patrick Boettcher wrote:
> > > xfs_trans_alloc_inode() takes the ILOCK, joins the inode to the new
> > > transaction and only then calls xfs_qm_dqattach_locked().  On a dquot
> > > cache miss, xfs_qm_dqget_inode() drops the ILOCK around
> > > xfs_qm_dqread().  In that window another thread can take the ILOCK and
> > > join the same inode to its own transaction.
> > 
> > Well, that's the general bug that needs to be addressed. Joining the
> > same inode to two different transactions at the same time will never
> > end well.
> > 
> > This needs to be addressed regardless of the cause - likely we need
> > debug guards in xfs_trans_ijoin() that catches this situation, so
> > that we know when it occurs during dev/test cycles....
> > 
> 
> Agreed.. but I wonder if we could be more aggressive and for example,
> also warn if we ever unlock an inode with an associated ili present in a
> transaction..? If so, I suspect that would have detected the problematic
> condition much sooner than the particular race that produces functional
> problems.
>
> That needs more thought/analysis I suspect, but a quick LLM check
> suggests it's at least functionally valid.

Possibly, though my initial concern with adding checks to the unlock
path is that it is pure overhead for the vast majority of inode
unlock operations. Maybe that's not an issue for a debug kernel
build...

That said, this is a general log item problem and not just an inode
log item issue. It is worth noting that xfs_trans_bjoin() has:

	ASSERT(bp->b_transp == NULL);

so if we try to join a buffer to a second transaction it will
immediately throw an ASSERT failure. That's kind of guard I was
thinking for xfs_trans_ijoin() as well.

However, looking further into xfs_trans_add_item() I found this:

	ASSERT(list_empty(&lip->li_trans));

which means we already have a generic debug-kernel log item guard
that will catch adding any log item to multiple transactions. That
means a debug kernel would have caught the reported bug in
xfs_trans_add_item(). Perhaps we need to turn that into a
corrupt-incore shutdown error so runtime fails a little more
gracefully on such a code bug.

I also suspect we lack is a test case that exercises the dquot
attachment paths that exposes this specific inode log item related
issue. Hence I'm now curious as to how this was reproduced...

-Dave.
-- 
Dave Chinner
dgc@kernel.org
