Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231271;
	b=0feg6Ln2Q3nqksC7CJUYj/kZs99QF+d4FgyVtz02XWs509oyf0Ov4FJr21SZs1Jv7rND
	 dTvpQvm++JixRe7rljI3Ns6RMgugBjmmT4kmJ5jb6/EfWiPw/4QpCQrHwFIueGt+I9AIt
	 pIWWl4gZDUeb8/Ime5O4Zc7oOwRBIpS5RrYGd9j5ym0fxy1gc8FdyOImbWUo/OokarQaf
	 iPMz23FcCU/mCsxKvgBtnz/B8i/sxSmMdcGTRA6FuZuO71x8kUXbsA8J0zPKNRbKeNdtf
	 6cGqbEIaYXHSQ1y3ArC1F4cC48YcnM4VJmnvXUdsSMM8GUriGvW5CrKjtpV7XhefYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231271;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=y6ovvD2ikwfGdEfxmuN3ulbEJvvT1bX0XTPhhUPNk5U=;
	b=pORldKUY5ph0q16vwJ0ysR9JkwciPIo8NigOePephaXPf11R/szY4IPNqwn9ACCbXQwA
	 pegXTZ7T9V6jKDd2N6NPKOjh8xFq4GjEUFLnFwogcg2NXLlNJ7oCa2y07ADlD55glqkGn
	 d1TjLuw1WU65L9gHjY3hzhHvgn95ZXryTXxMwxVg4+W+zxsCwNMWMFuIUcBT42xeoFQy6
	 ilQSgDA6BuFkLPCEo+3TgVPB57DWitj1e0s/lxsXAnNFkEjJkWuBTYaLRoBM3+RG2u89H
	 byaY9ffT6ZrRvcnuoSCWhR5H+yppE815FHgGZP3dDmgWW8AkKsK1UuOG4WxcQUeyCPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABCD606A31D;
	Mon, 14 Dec 2026 06:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5AC5E68BEB; Mon, 14 Dec 2026 07:54:27 +0100 (CET)
Date: Mon, 14 Dec 2026 07:54:27 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: John Hubbard <jhubbard@nvidia.com>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Message-ID: <20261214065427.GB7743@lst.de>
References: <20261210190441.31702-1-mason@kernel.org> <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de> <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com> <1797043635.1.22966.0@kernel.org>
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
In-Reply-To: <1797043635.1.22966.0@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 07:57:11AM -0500, Chris Mason wrote:
> On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
> > Thinking about this, I agree: it seems to me that using -EAGAIN, instead
> > of letting the -EINTR flow back organically and naturally, was in fact a
> > design mistake. Because it introduces an inconsistent, and I think wrong
> > return value for killed tasks.
> >
> > In other words, something like this seems like the right thing to do:
> 
> [ ... ]
> 
> Thanks John.  The bots tested returning -EINTR there, and it keeps a
> killed writer from spinning in XFS.

Cool!

> XFS still needs its own fix, since
> a ublk server can return -EAGAIN too.

You mean a BLK_STS_AGAIN return on bio completion?  That's actually
not valid - the block layer only allows that when REQ_NOWAIT is set,
and xfs only sets this through the iomap simple read path which
should handle that fine.

> There's one side effect.  iomap_dio_complete() ignores -EAGAIN, but it
> already reports -EINTR to fanotify as a filesystem error.  So a task
> that's killed while waiting for the mmap_lock now raises a false error
> event.  This fixes it in should_report_dio_fserror():
> 
>  	switch (error) {
>  	case 0:
>  	case -EAGAIN:
> +	case -EINTR:
>  	case -ENOTBLK:

Yes.  Can you send that as a separate patch?

