Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972289;
	b=NFlflsHtPRZ48bNlEJRLQ+D6PhowcVeLMIUUQ1Gl5LL8WMk8wbScoLe0B4793L/LxXXP
	 EKdfPVuT++1AywVjtNZj/nZQhof+QMgGYX7Ex8x0t4RcHY6J/M2tJMgWoKUawiZXeW7x0
	 3L09/nvIXOQT5YhA0R3uQBiNcq00z1wKJTLEapVuHahFdOkctVnDCACS8PiWAYkzqZ8T/
	 J6VrGqSCNmdDkoj5IfQDEfnPK8eWWoVY/LUJg8P/9AyhSevPdr50RqUzK2iiIsDJmO9Hl
	 jjByhxedeS3INTDFsuC8pbqVV90YfgZ7P2/o7DK7x8XAKy2TwXmkeBnz2frMvY/s+gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972289;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=PDS+BDAvVONwN1iOzvMFpy0ia/7w1KnwT1YtmIKVcDQ=;
	b=hnjzg6Gsvn0SOONe08DYaYVXb6QvsfPu4eMsP8AYof2vsrCD7U7gnhck1bCDc9L4DlNC
	 k8wdp+G11SPC5Nf3W7yyvBGz5+q0lyNCE2p1MLIffY/T2vO9MQkmXHWKxYVQARG3XmWBc
	 ZuoQOSLIJRqrOxlOFz8Jaiyujaq7ZIDafcub13kQSsuzz2GhcUF1TgIm5PEseMp3mTksT
	 CQBdhZ6y1h0boTeKvUZn8rBLF/A9SwkWtcc/nyKlnet5weJcCvh1TVcIeag4owapAysCL
	 EEGay6FBMwPyNkRCA1rXUJS4wRjPD6F3oBOQ5IzPc8ksUPI21OSEMwyBNnQpb2SIAQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAE1606A31A;
	Fri, 11 Dec 2026 06:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 212BC68BEB; Fri, 11 Dec 2026 07:58:04 +0100 (CET)
Date: Fri, 11 Dec 2026 07:58:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Message-ID: <20261211065803.GA27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org> <20261210190441.31702-2-mason@kernel.org>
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
In-Reply-To: <20261210190441.31702-2-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f7e474161c224..1f30aa923d4a4 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -920,19 +920,31 @@ xfs_file_dio_write_unaligned(
>  	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
>  		flags |= IOMAP_DIO_BOUNCE;
>  
> +	/* xfs_file_write_checks() can shorten the write. */
> +	count = iov_iter_count(from);
> +
>  	trace_xfs_file_direct_write(iocb, from);
>  	ret = iomap_dio_rw(iocb, from, xfs_direct_write_iomap_next,
>  			   &xfs_dio_write_ops, flags, NULL, 0);
>  
>  	/*
>  	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
> -	 * layer rejected it for mapping or locking reasons. If we are doing
> +	 * layer rejected it for mapping or locking reasons.  It only rejects
> +	 * IOMAP_DIO_OVERWRITE_ONLY I/O, and that can only start over if it has
> +	 * not used any data yet.
> +	 *
> +	 * Any other -EAGAIN is an error.  For example, GUP can return it if the
> +	 * task is being killed.  Return -EIO instead, because io_uring can
> +	 * repeat a write for as long as it gets -EAGAIN.  If we are doing
>  	 * nonblocking user I/O, propagate the error.

The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
but gup randomly returning -EGAIN and propagating it up looks like
a real problem.  A killed task should not cause -EAGAIN and this probably
create problems for tons of callers.

Can we please revisit that design decision in the core gup code?

AFAICS the real issue here is:

b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")

not that commit touches the unaligned xfs direct I/O code.
