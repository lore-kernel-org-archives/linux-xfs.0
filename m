Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914676;
	b=QumdAkNu/HxR6ilStkbhXgc5RQpMJYcCYHiJNBBJzvxbymhdeqZJJoDv3nJZ7ZeG13IS
	 7zX/ezI6uWOzM/yuZeoml5SZLaOcCV7INtDP58pK2vxIjYQS7yfemKjElDaYuOw8j5VPE
	 OseKpbJpgjCxwJ34kTGjHXhTn09ZlYmkwlDLK0FA7eiJFCj/x1FRqrVBAG1oEPfrfRecJ
	 hU6+d6u1Jf54aBm5rLHKmaXojLuhHUoBq3nyqxRBJroMgxkjg4PHneDCcwSsJR9VGskYd
	 Nwu4s+vhVKY4eBerWJLiCg2QCRSeOiWv7emwRTtWdkbJc1cgd6IQJ8Q8adzRqqmliHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914676;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=FbeW9+oK1B9RIOCiOvRKiIeLVjxRiqiQwPokeVt5j1M=;
	b=MtQVPpyWSTwfrvSUen8ZInGLj8u7jqqLOgNdVhKxp2dVJwvvitBAPL0YXDyaa0hhxwd/
	 71w1bWUAD1zxeb0bbshCda91kU/CzU3LCznyQPed2DtqCPgtXg+n2/zPzHQ/7ln0SFOTr
	 iOX4kH2QoWrGLtwCwijaAvwrm6mgJ29zjalNuxHlabpEbFl4/z8IN3RYOj3wbmRN8p30M
	 3hhSEBLZ9jAE6JX/ryx6ltQixb0AJTaEr0woz9GauOPXNVfkGFmunPSQgHeZKBIlW+JmR
	 S0Dd4ntMbKELHtcCRZprtCeL+w4qzXW77p8RhBCYJNPkqQiRAG2Ffl/bmLOPCDLnJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E9E606A335
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 14:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E9E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C678F68D0E; Thu, 10 Dec 2026 15:57:52 +0100 (CET)
Date: Thu, 10 Dec 2026 15:57:52 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: hch@lst.de, linux-xfs@vger.kernel.org
Subject: Re: [PATCH 3/3] xfs: constify xfs_refcount_extent_class record
 argument
Message-ID: <20261210145752.GC6812@lst.de>
References: <20261209141256.327679-1-cem@kernel.org> <20261209141256.327679-4-cem@kernel.org>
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
In-Reply-To: <20261209141256.327679-4-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 09, 2026 at 03:09:00PM +0100, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> The tracepoint won't change it and in places where we also have a const
> record pointer we'd need to cast it down to a writable pointer which
> gets ugly.
> Change the pointer to a const so we don't need to cast the parameter
> being passed to the tracepoint.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> ---
> Note this has little use right now, it's just sitting my queue of prep
> patches related to other work which I think Christoph thought might be
> useful to send now together with the other tracepoint changes.

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

In general it might make sense to look over the trace evens to see which
pointer arguments we can constify.  Tracepoints should never change
state, so const is the right thing conceptually everywhere.   In a few
case we might be calling helpers that require non-const arguments,
so we can't do that, though.
