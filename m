Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914454;
	b=ZNleaPik1n/W9SIOs/a3n+DlMNSy55fGWDY3crx49M/9j3vwhr7xGWecxrmd91DcQSmS
	 E29+nvUxMFFMnv0s2X1oMiyKV6rwLW22z4DBe7RIUxZcF7AR3NnBCW/Lj1cfSAc50jrDL
	 VMFRQfSdALuaL3EjM9J1rfpGnyLEENbSKnnGToZDAucnJQjnb782x9l1e6W5+/T6uoVXS
	 JmGNqHOZaINMq4+TVe4K7tPjRAcJE0scUpHV4wYJwDmSnhGXUTrsP+LPHvuB8HAs/qx3+
	 eHmYo84/0DPabhjsn7yC0F+61GaoiO+cOQ5LgWcAiYGLj/sp7dWlmWzAofiwowl654A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914454;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=AadcoyiM6FdmVytOxTG4rNquQmLXI3Av3af/UWCuf+M=;
	b=yvZpzM8YbZt84MKtfgw6qiYKgO0hUjFX/n3lso+/O3rk7rVWSdgTeV1wTpAIbxx+s5Yj
	 uvfZUhCXXeBfgDebwCEqFMLq0zeLAPFt6liOy3si3MT9hhFPHxwkbzlMg11Le7cRlkbqy
	 9/8DG8MFLnjvJcYYlXiFOgg4YDuzZW47a89ad7bAt0rNcdJsJMDbyV/ShZmN3XBAZfkmU
	 u+dZLbpXIeAZAJjaxR/wU4eSRDTfEuo0cH8UyxmC7atXXbr/r6u4THjxGoPJKjLHDqsNt
	 omO4OtfqxJeZYbSX1FcBwkpB9KZfeKTHxYPIOFsz1azJB9KZ+isVjRcHA69rI5Op0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48238606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 14:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48238606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id F3FFD68D0E; Thu, 10 Dec 2026 15:54:10 +0100 (CET)
Date: Thu, 10 Dec 2026 15:54:10 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org, hans.holmberg@wdc.com, dlemoal@kernel.org
Subject: Re: [PATCH 1/3] xfs: add a tracepoint to track records in a zoned
 GC victim
Message-ID: <20261210145410.GA6812@lst.de>
References: <20261209141256.327679-1-cem@kernel.org> <20261209141256.327679-2-cem@kernel.org>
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
In-Reply-To: <20261209141256.327679-2-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 09, 2026 at 03:08:58PM +0100, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> During the zoned GC operation, it's useful to find out what records have
> been found in the current GC's victim RTG so we know what should be
> relocated before we can reset the zone.

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> ---
>  fs/xfs/xfs_trace.h   | 1 +
>  fs/xfs/xfs_zone_gc.c | 4 ++++
>  2 files changed, 5 insertions(+)
> 
> diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
> index 28d49f158b22..33c0c9452a09 100644
> --- a/fs/xfs/xfs_trace.h
> +++ b/fs/xfs/xfs_trace.h
> @@ -3429,6 +3429,7 @@ DEFINE_RMAPBT_EVENT(xfs_rmap_lookup_le_range);
>  DEFINE_RMAPBT_EVENT(xfs_rmap_lookup_le_range_result);
>  DEFINE_RMAPBT_EVENT(xfs_rmap_find_right_neighbor_result);
>  DEFINE_RMAPBT_EVENT(xfs_rmap_find_left_neighbor_result);
> +DEFINE_RMAPBT_EVENT(xfs_rmap_zoned_gc_record);
>  
>  /* deferred bmbt updates */
>  TRACE_DEFINE_ENUM(XFS_BMAP_MAP);
> diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
> index 00644d997963..e6d8ba701546 100644
> --- a/fs/xfs/xfs_zone_gc.c
> +++ b/fs/xfs/xfs_zone_gc.c
> @@ -297,6 +297,10 @@ xfs_zone_gc_query_cb(
>  	ASSERT(!xfs_is_sb_inum(cur->bc_mp, irec->rm_owner));
>  	ASSERT(!(irec->rm_flags & (XFS_RMAP_ATTR_FORK | XFS_RMAP_BMBT_BLOCK)));
>  
> +	trace_xfs_rmap_zoned_gc_record(cur, irec->rm_startblock,
> +				       irec->rm_blockcount, irec->rm_owner,
> +				       irec->rm_offset, irec->rm_flags);
> +
>  	iter->recs[iter->rec_count] = *irec;
>  	if (++iter->rec_count == XFS_ZONE_GC_RECS) {
>  		iter->next_startblock =
> -- 
> 2.56.1
---end quoted text---
