Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514760;
	b=SnJiudhdjk2C6UhjYkVNJ0xiD2+ZGr1n++JfFg/E5jNU2pCIe43ykqr19eoGwYChMdi7
	 DikSF0w6AztRItJBd/Q6lfGdLD1s5NBnUQBz/yMFds9JSxFcg+lX3h3SmIW+dWoGHRZAe
	 aehpKOqjbzGkbBcMLBduy0YDD3fjxJ5oOM+9hQ+8YcHUQQMfTTJjaGXc+I2oyLU1BtqM2
	 kmWRASJmjlgsXVMgqKL0G1lycUO+qS4dS3tMleMUnnb7ZbOt5u+ySd0estRfBK5maPDLJ
	 5kF0VtHjabZbzLPp+0wXL+9clli4EDNiCNM0ug2bF2fuoJY3Th+vjGlUbM+tUQ76efQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514760;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=Am+nNl12QUkXTJ9bhlVZY+MEdnENfIz395FdwuaxzWc=;
	b=iX2mLY7dxUooV4gwSiLEC1zi2yMXVf1IJsblJxGrzAPSZLygyNIAf6i9RAxi/3QkL7hh
	 XqnW6Lpyayfq5YqeriqSwe+gqCGzbGNFz3KTRZHHU8gcdYCJ4ceC/jEgy0akrIHz+sI3d
	 0bYABneBwSY+bBt5vx9aFFJyJQzbtcCX0ghDc4XbLPYkmhQox4baCBu5pclIP5pwvz4cU
	 yyApR7dDdRM1ih8rPLK9EepIAhba+7UUW9TRaEMgMqJ5fTvVkbsBR9qfa3MtczBSdpZog
	 TUxEI8dmsEWwYO9Bvv54It3MD/Ovs0qG0b58d1feQ5r1kM2qCgjfLV5jU50cAVIR+TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Awbgtijs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9531606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 13:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9531606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Awbgtijs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797514758;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Am+nNl12QUkXTJ9bhlVZY+MEdnENfIz395FdwuaxzWc=;
	b=Awbgtijs3Img3QZxJ8iAFvK+xfqLZuF5BV1wI1fkX5QbhXsU73KEEYNuEZPjhBObpD4XyH
	XLxW003S80IJhu4VRsNkf8LZunA51gUD6edQAgw9hM9QwxhUV8OYI0XNl8j9yu0tyG46ta
	6YvNU8WNl+QWUqygyouJCscqmc2cDnA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-507-MjJLO9c8M9CixuKF5Dxz5g-1; Thu,
 17 Dec 2026 13:39:14 +0000
X-MC-Unique: MjJLO9c8M9CixuKF5Dxz5g-1
X-Mimecast-MFC-AGG-ID: MjJLO9c8M9CixuKF5Dxz5g_1797514753
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6DC761956054;
	Thu, 17 Dec 2026 13:39:13 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6574018001FD;
	Thu, 17 Dec 2026 13:39:12 +0000 (UTC)
Date: Thu, 17 Dec 2026 08:39:10 -0500
From: Brian Foster <bfoster@redhat.com>
To: Dave Chinner <dgc@kernel.org>
Cc: Patrick Boettcher <p@yai.se>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	=?iso-8859-1?B?Suly9G1l?= Bertorelle <jerome.bertorelle@vsora.com>
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <ayPl_mEI2KP8j_qr@bfoster>
References: <20261215231734.1290225-1-p@yai.se>
 <ayImjmQbNGW_TE0R@dread>
 <ayKc0uAH_-p9Tvy2@bfoster>
 <ayMGQ9x3vqOwCWbO@dread>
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
In-Reply-To: <ayMGQ9x3vqOwCWbO@dread>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Thu, Dec 17, 2026 at 08:44:35AM +1100, Dave Chinner wrote:
> On Wed, Dec 16, 2026 at 09:14:42AM -0500, Brian Foster wrote:
> > On Wed, Dec 16, 2026 at 04:50:06PM +1100, Dave Chinner wrote:
> > > On Wed, Dec 16, 2026 at 12:17:34AM +0100, Patrick Boettcher wrote:
> > > > xfs_trans_alloc_inode() takes the ILOCK, joins the inode to the new
> > > > transaction and only then calls xfs_qm_dqattach_locked().  On a dquot
> > > > cache miss, xfs_qm_dqget_inode() drops the ILOCK around
> > > > xfs_qm_dqread().  In that window another thread can take the ILOCK and
> > > > join the same inode to its own transaction.
> > > 
> > > Well, that's the general bug that needs to be addressed. Joining the
> > > same inode to two different transactions at the same time will never
> > > end well.
> > > 
> > > This needs to be addressed regardless of the cause - likely we need
> > > debug guards in xfs_trans_ijoin() that catches this situation, so
> > > that we know when it occurs during dev/test cycles....
> > > 
> > 
> > Agreed.. but I wonder if we could be more aggressive and for example,
> > also warn if we ever unlock an inode with an associated ili present in a
> > transaction..? If so, I suspect that would have detected the problematic
> > condition much sooner than the particular race that produces functional
> > problems.
> >
> > That needs more thought/analysis I suspect, but a quick LLM check
> > suggests it's at least functionally valid.
> 
> Possibly, though my initial concern with adding checks to the unlock
> path is that it is pure overhead for the vast majority of inode
> unlock operations. Maybe that's not an issue for a debug kernel
> build...
> 

I figured at minimum a DEBUG only ASSERT() would be beneficial.

> That said, this is a general log item problem and not just an inode
> log item issue. It is worth noting that xfs_trans_bjoin() has:
> 
> 	ASSERT(bp->b_transp == NULL);
> 
> so if we try to join a buffer to a second transaction it will
> immediately throw an ASSERT failure. That's kind of guard I was
> thinking for xfs_trans_ijoin() as well.
> 
> However, looking further into xfs_trans_add_item() I found this:
> 
> 	ASSERT(list_empty(&lip->li_trans));
> 
> which means we already have a generic debug-kernel log item guard
> that will catch adding any log item to multiple transactions. That
> means a debug kernel would have caught the reported bug in
> xfs_trans_add_item(). Perhaps we need to turn that into a
> corrupt-incore shutdown error so runtime fails a little more
> gracefully on such a code bug.
> 

Agreed. Even a shutdown is probably more graceful than borking the
system.

> I also suspect we lack is a test case that exercises the dquot
> attachment paths that exposes this specific inode log item related
> issue. Hence I'm now curious as to how this was reproduced...
> 

I'm going to assume this was via an LLM scan and subsequently LLM
generated reproducer (top of thread says "reproducer sent to maintainer
separately").

It would be good to see if that's something that can be incorporated
into fstests. I'm also interested to see if unlock assert(s) would
uncover the problematic code pattern with our existing tests...

Brian

> -Dave.
> -- 
> Dave Chinner
> dgc@kernel.org
> 

