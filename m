Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972415;
	b=raEo8irvyyjQtdfLjX8Ye7p/Xv0jTugBl7aq2qxS3G/cHPl7mQorlWltQdmTQ5xCXtVn
	 crEUkEVONvAOsnc68/nEaH1hJLvQKbY1Mn2TcjqRJch2ewKC01ozLrPhXkokZu8j8O/Qa
	 nWZzTXu7UT2ca3OzbWcET0tW7XrdwCUWTWmiG9yP9sujtl3pSu8xYD2TQnhyXtVJTd7XK
	 xq1GBcZsT6o6vhDeneqgnluaRZfWlL9Jb+gZZWfNRJCavVaaCqkaXbuV2FwQyg0O+g8VA
	 +71NIoaVIptAbEDdXKERceEOlwmrbTLJRUgvwU9a3pdLUKJ54jov2nqiqpQSOtihPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972415;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=OqiEYKsFz7qjhzyJtW83cqkhsGHwBpohGHeTacGcUIc=;
	b=rAGZKaw6DNmBrhELP78II9Unm30K5gLYgWu8INP+Dfla/LIy2xqYaN+Po87IpUxXVN3U
	 kYXbAWdVZoJWRgE3uQ6G5xG7aHZAfFIoOYAiswMDKWcXUZs3HYcV2O9/v3Q9k0AuSRDsP
	 tOn1LmzJwHMdJyIwfycGOGSotHAI0dn1NFjx+rkOvRAAjKTaXPGiaanzkrOqaJ00DwQjK
	 acaOxv9SoKgN3bF3PRDbK003jRCKuM674vudDm6/rBaHRkow42xofWamlKK8sjUQjLDqZ
	 fYAYRL1NVOc2jCe+6SjIxmmX+ZZR2fwcSg6tuDvMXF3d8+VOcXAahuc4nqfdL27WZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF68606A330;
	Fri, 11 Dec 2026 07:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF68606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B47F868D0E; Fri, 11 Dec 2026 08:00:01 +0100 (CET)
Date: Fri, 11 Dec 2026 08:00:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>, Mike Rapoport <rppt@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>,
	David Hildenbrand <david@kernel.org>, Peter Xu <peterx@redhat.com>,
	linux-mm@kvack.org
Subject: Re: [PATCH 2/2] xfs: don't retry aligned dio after submitting data
Message-ID: <20261211070000.GB27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org> <20261210190441.31702-3-mason@kernel.org>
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
In-Reply-To: <20261210190441.31702-3-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 10, 2026 at 02:19:23PM -0500, Chris Mason wrote:
> XFS writes data to the wrong offset if a block-aligned direct write
> hits -EAGAIN part way through.
> 
> xfs_file_dio_write_aligned() returns -EAGAIN if O_APPEND or RLIMIT_FSIZE
> made the write unaligned, so XFS retries a blocking write that fails
> with -EAGAIN. But -EAGAIN can also come from a ublk server, or from GUP
> if the writer is killed while waiting for the mmap_lock:

Same issue with the core GUP code as the last one.   Even if we can't
fix the core GUP code (which I think we really should), iomap needs
to take care of this and not return spurious -EAGAIN with a totally
different meaning to the callers.

> 
>     xfs_file_dio_write()
>       xfs_file_dio_write_aligned()
>         iomap_dio_rw()
>           submits part of the data
>           returns -EAGAIN
>       xfs_file_dio_write_unaligned()  /* iov_iter isn't reverted */
>         iomap_dio_rw()
>           submits the rest at the same ki_pos
> 
> If -EAGAIN comes after all data was submitted, the retry can return 0.
> 
> The fix used here is to treat -EAGAIN as an I/O error if any data was
> submitted.
> 
> Found via code inspection by an LLM, tested with a reproducer written
> by an LLM and also with fstests.
> 
> Fixes: 3779fe1637ab ("xfs: recheck direct write alignment after write checks")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  fs/xfs/xfs_file.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index 1f30aa923d4a4..8a6c7b8f04e0b 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -706,6 +706,7 @@ xfs_file_dio_write_aligned(
>  {
>  	unsigned int		iolock = XFS_IOLOCK_SHARED;
>  	unsigned int		dio_flags = 0;
> +	size_t			count;
>  	ssize_t			ret;
>  
>  	ret = xfs_ilock_iocb_for_write(iocb, &iolock);
> @@ -746,8 +747,18 @@ xfs_file_dio_write_aligned(
>  		dio_flags |= IOMAP_DIO_FSBLOCK_ALIGNED;
>  	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
>  		dio_flags |= IOMAP_DIO_BOUNCE;
> +
> +	count = iov_iter_count(from);
>  	trace_xfs_file_direct_write(iocb, from);
>  	ret = iomap_dio_rw(iocb, from, next, dops, dio_flags, ac, 0);
> +
> +	/*
> +	 * xfs_file_dio_write() starts a blocking write over on -EAGAIN.  That
> +	 * only works if no data has been used yet, so return -EIO otherwise.
> +	 */
> +	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT) &&
> +	    iov_iter_count(from) != count)
> +		ret = -EIO;
>  out_unlock:
>  	if (iolock)
>  		xfs_iunlock(ip, iolock);
---end quoted text---
