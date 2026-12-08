Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739210;
	b=xqJWK4Ju/bzuVG8i6+rbTkrnwurDnc3YEdJ49EBLTLxeD0FPwARvkUV4Qd855JL45AAI
	 MopQdL9l+E3zGd/KJ+rxmWSDwkYlq1aJFA9APNBKQhYXnh0c3g8gzX5AIvjl7KV34F+ln
	 SO47+hIjxfegHlwKeLoBuZdjGVSvV2DjzAWxCNgdw1qzX6N/EXM8Fmm0XnXgjUjUQj+ta
	 OsgyDhBcaGSqo4SgLfEu3eJt8rGu87IkJaEmVxSUoFs5eRFatYQ2Xj9dAZRGxkZxVu8tH
	 UXqffWU2n8w23uZfUeOUTJo/80C9WRTpcoxQkI56IwIzw7Z9VGO3UmlVHvhFXvnarhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/NZahl21KYyHANj2iXg07FsRUpwB+FyZWVKcvQHtD+Q=;
	b=m4qQBs/apbIlMd0JrNDHSkAlPiQS29UlkYswGkuYCapS3cbExsxPiC7Gy0hgVefvOwza
	 UIbK/ogvVE8b1GMaeVV6ZRVZ7XaKMJ3eT/NlnjbBQ4UXDVh3aaPza2+BHuo91v9E0YuP+
	 Cyh0U4JajeWP9UgwcWPrNNuE3fs8aSgLdimyjcCM9v1j2kYbYnU3CsbZV6ddxSr+hTX0w
	 xVC0cb1V3c7hTmQp3fkEVx2e9En+lPAWwNqiDrpawUeO8jgnuBvJdeOznMoFIf5vreG5k
	 j+X7d2hKCYKaaZKC84ax7aQi2d8w5la8qdwV6rLAbnWBEwfkLm8ugoZoKPdhVL75x3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNFjfaSr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A265606A33F
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 14:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNFjfaSr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BDE01F00936;
	Tue,  8 Dec 2026 14:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739210;
	bh=/NZahl21KYyHANj2iXg07FsRUpwB+FyZWVKcvQHtD+Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NNFjfaSrWOy4RsA5hvBumYQ5KObxsOckEMoOwn2yB3Uwz5XAkJzWw+3DGYePYdkRf
	 ubQRiFpZNrfkX8D4ODaAi71y3lgeI/8upFtxVySXgyZ2BDCPisHaQHBW/nRL5YtbJm
	 agPPhA85H2FVdlemdaz3cF5apy422YhFe4Io0TNSHlASZZy//Xd12/nXADsA5x3X4u
	 YPyVWVbaZUDLoCWfuuu6YIZFAHOcg2a9hmA+oJH4Ms1Y4VQRq/Z0WcJlrafPl8KFP1
	 f4iqd9stt0wXpBjMeAjomlYALqCKD1jyheva+0Km/Uw4cDOAJwEP9Uoozxz6YCT449
	 72uGpe9QuoTjQ==
Date: Tue, 8 Dec 2026 15:13:26 +0100
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org
Cc: hch@lst.de
Subject: Re: [PATCH] xfs: define a xfs_gc_chunk_event_class
Message-ID: <axgQhgYQm4nRb57m@cronus.toxiclabs.cc>
References: <20261208104843.247752-1-cem@kernel.org>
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
In-Reply-To: <20261208104843.247752-1-cem@kernel.org>

On Tue, Dec 08, 2026 at 11:48:36AM +0100, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> With this class we can create tracepoints to trace different periods in
> the lifetime of xfs_gc_bio chunks during garbage collection processing.
> 
> Start by adding a start_chunk event triggered right before
> submitting a chunk for reading.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>

Sashiko pointed a few things worth fixing (and others worth ignoring),
I'll send a V2

> ---
>  fs/xfs/xfs_trace.h   | 35 +++++++++++++++++++++++++++++++++++
>  fs/xfs/xfs_zone_gc.c |  5 +++++
>  2 files changed, 40 insertions(+)
> 
> diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
> index 28d49f158b22..75fd75baeb80 100644
> --- a/fs/xfs/xfs_trace.h
> +++ b/fs/xfs/xfs_trace.h
> @@ -507,6 +507,41 @@ TRACE_EVENT(xfs_zones_mount,
>  		__entry->blocks,
>  		__entry->max_open_zones)
>  );
> +
> +DECLARE_EVENT_CLASS(xfs_zone_gc_chunk_class,
> +	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,
> +		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,
> +		 struct xfs_rtgroup *rtg),
> +	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg),
> +	TP_STRUCT__entry(
> +		__field(xfs_ino_t, ino)
> +		__field(loff_t, offset)
> +		__field(unsigned int, length)
> +		__field(xfs_fsblock_t, old_startblock)
> +		__field(xfs_daddr_t, new_daddr)
> +		__field(uint32_t, rgno)
> +	),
> +	TP_fast_assign(
> +		__entry->ino = I_INO(ip);
> +		__entry->offset = offset;
> +		__entry->length = len;
> +		__entry->old_startblock = old_startblock;
> +		__entry->new_daddr = new_daddr;
> +		__entry->rgno = rtg_rgno(rtg);
> +	),
> +	TP_printk("ip: 0x%llx off: %llu len: %u oldb: %llu daddr: %lld, rtg: %u",
> +		  __entry->ino, __entry->offset, __entry->length,
> +		  __entry->old_startblock, __entry->new_daddr, __entry->rgno)
> +);
> +
> +#define DEFINE_ZONE_CHUNK_EVENT(name)				\
> +DEFINE_EVENT(xfs_zone_gc_chunk_class, name,			\
> +	TP_PROTO(struct xfs_inode *ip, loff_t offset, unsigned int len,	\
> +		 xfs_fsblock_t old_startblock, xfs_daddr_t new_daddr,	\
> +		 struct xfs_rtgroup *rtg),			\
> +	TP_ARGS(ip, offset, len, old_startblock, new_daddr, rtg))
> +DEFINE_ZONE_CHUNK_EVENT(xfs_zone_gc_start_chunk);
> +
>  #endif /* CONFIG_XFS_RT */
>  
>  TRACE_EVENT(xfs_inodegc_worker,
> diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
> index 00644d997963..193a2326b34c 100644
> --- a/fs/xfs/xfs_zone_gc.c
> +++ b/fs/xfs/xfs_zone_gc.c
> @@ -761,6 +761,11 @@ xfs_zone_gc_start_chunk(
>  
>  	WRITE_ONCE(chunk->state, XFS_GC_BIO_NEW);
>  	list_add_tail(&chunk->entry, &data->reading);
> +
> +	trace_xfs_zone_gc_start_chunk(chunk->ip, chunk->offset, chunk->len,
> +				      chunk->old_startblock, chunk->new_daddr,
> +				      chunk->victim_rtg);
> +
>  	xfs_zone_gc_iter_advance(iter, irec.rm_blockcount);
>  
>  	submit_bio(bio);
> -- 
> 2.56.1
> 
> 
