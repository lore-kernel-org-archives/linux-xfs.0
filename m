Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361008;
	b=1wkWTEy9rel904NpD6BVCJaP9vEpr97YTLCDv9EPjc8ZXE8r9uhfT4f5H7dEfu3BKKm2
	 jkx6gLXhGC7MB5FlvnIdZ+FAEwzkhyjmsmgqFyrepGWRLVnX7zx6MP3xfdG7uR0qOV7AM
	 t2rhOB2WrsK3FZ48WRjW4ZsRUe2QIXYnAy96X7Zw/lEjrKluxRw0tWT3NJlQF8deHSGbX
	 y9pspldYCNl5WOU4wtbf5pTYGAJxyDo62xIUMOgQxV9fkKt3+uV6ZOhh1eE+wNgkcfMSn
	 B4E+BPzf05Hyfg7Dn7OsnD5tSVIO+d7dPnVPmDiUpBdWCmScZNafXtHhj7Eg4ahN83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361008;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=iepLTNSRg8eioJQTOdyBQ9+V5JqXaRLNMYuUJY/yMg4=;
	b=T8nQ5n4alL3x3QsOpekDBPq6MaZrL/sziSJV/amyHX05vY/wjVbcgwYS4YiT/REzD8uQ
	 mgn9Lvq4yZTejBS6Kw42TNavt4TmmS50nn0MeUHYCf3vPJOc5lBD2Df8ifgKGelTl4WPl
	 HX5r6LZiJd5CPPK92g0uD/TGfXLRsrLvcHToM6yfOMdQUXjEI9wTaE8Z2WrW2EhYz42nR
	 cRIAMFphXgvNz6/R4oeAHQe+7vS0DUQF/5k9BMFBfTXS1Y3F5R7JPbpFLlbkwmX+uCfNX
	 btopT2DkmAKqOZXUJXcYNwVCXYUFRlwAEizh9vd9en7o/9cuXnTXAHCxm3+RZL/tBUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ykk6Cwmi;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7241D606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 18:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7241D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ykk6Cwmi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797361006;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=iepLTNSRg8eioJQTOdyBQ9+V5JqXaRLNMYuUJY/yMg4=;
	b=Ykk6CwmiWRk16WjQqR+tIncfjN+mB3Xq3A7IUTWoVTTuTDt6JvUWVmy9mXRa/Im1FDtv4a
	JdHRrqX+/QpM2N1QMV6/KwrmOekbBU717BLApzGzUsiaMxPPMf8tBZNq1LHIjF0mI1Jqjt
	0YIK01RTFJO4OXoVZ9feAut2HFI2qXc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-144-HzSqtSLdM0uTDmnzck8krw-1; Tue,
 15 Dec 2026 18:56:41 +0000
X-MC-Unique: HzSqtSLdM0uTDmnzck8krw-1
X-Mimecast-MFC-AGG-ID: HzSqtSLdM0uTDmnzck8krw_1797360999
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E0AE719560AD;
	Tue, 15 Dec 2026 18:56:38 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 223091800BFA;
	Tue, 15 Dec 2026 18:56:36 +0000 (UTC)
Date: Tue, 15 Dec 2026 13:56:34 -0500
From: Brian Foster <bfoster@redhat.com>
To: Shida Zhang <zhangshida@kylinos.cn>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>, zhangshida2026@163.com
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Message-ID: <ayGNYmsX3G9hVrOQ@bfoster>
References: <20261215140236.1182707-1-zhangshida@kylinos.cn>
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
In-Reply-To: <20261215140236.1182707-1-zhangshida@kylinos.cn>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Tue, Dec 15, 2026 at 10:02:36PM +0800, Shida Zhang wrote:
> GETBMAPX reports a file's extent map: filefrag, xfs_fsr defrag and
> imaging/backup tools call it, and on a reflinked file it must mark which
> extents are shared.
> 
> Every written extent pays two costs.  xfs_getbmap_report_one() calls
> xfs_reflink_trim_around_shared(), which allocates and frees a refcount
> btree cursor, and xfs_refcount_find_shared() searches the refcount btree
> from the root via xfs_btree_lookup().  A fresh cursor re-reads the AGF
> and root block each time; the search re-descends root to leaf even when
> the answer is the next slot.
> 
> Keep one cursor per AG and use its position: look up once, cache the
> record, then step forward with xfs_btree_increment() instead of
> re-searching from the root.  This gives the same answer as
> xfs_refcount_find_shared(), with O(1) memory.  The cursor is dropped
> when the AG changes, before the AGF buffer is released, and at least
> every XFS_REFLINK_SHARED_BATCH (128) extents so a long walk cannot hold
> the AGF buffer and cursor lock indefinitely.  The cached cursor uses an
> empty transaction (as xfs_ioc_getfsmap does) so btree reads take the
> recursive buffer-lock path and a corrupt refcount btree cycle is reported
> as -EFSCORRUPTED instead of self-deadlocking the walk.
> 
> One GETBMAPX call asks trim_around_shared() once per written extent:
> thousands of questions per walk, all about the file's physical blocks.
> 
> Small example: a reflinked file with three written extents:
> 
>   extent      answer      old code        new code
>   10-19       shared      alloc + lookup  lookup once, cache
>   20-29       shared      alloc + lookup  one step, cache hit
>   30-39       not shared  alloc + lookup  one step, no overlap
> 
> The forward pattern is the common case: the allocator places a file's
> blocks near the previous extent and mostly increasing
> (xfs_bmap_adjacent), and a reflinked file's shared extents are the
> source file's own blocks.
> 
> The real workload: a 10000-written-extent reflinked file.  Old code:
> ~10000 cursor allocs and ~10000 root-to-leaf descents per walk.  New
> code: one cursor per AG and a cache hit or single forward step per extent.
> 
> Measured with a kernel-isolated GETBMAPX loop (mkfs -m rmapbt=1,reflink=1
> -d agcount=4, v7.4-rc6, Kunpeng 920 + NVMe), mean of three interleaved A/B
> runs, srcversion verified per leg:
> 
>                       original    this patch
>   walk time           12911 us    2393 us  (5.4x)
> 
> The batch size trades lock-hold length against re-acquire cost.  A sweep
> of sizes, same method:
> 
>   batch extents    8     16    32    64    128   1024
>   speedup          3.0x  4.0x  4.9x  5.2x  5.5x  5.6x
> 

Interesting optimization.. is the motivation purely fiemap performance
or is there a higher level use case?

> 128 is the lowest size that keeps most of the win: ~97% of the peak
> here and ~98% on the scattered file below, while 64 drops to ~91%.
> 
...
> ---
>  fs/xfs/xfs_bmap_util.c |  15 ++-
>  fs/xfs/xfs_iomap.c     |   3 +-
>  fs/xfs/xfs_reflink.c   | 239 ++++++++++++++++++++++++++++++++++++++---
>  fs/xfs/xfs_reflink.h   |  22 +++-
>  4 files changed, 260 insertions(+), 19 deletions(-)
> 
...
> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec..c18279c2ad4 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c
> @@ -134,6 +134,189 @@
...
> +/*
> + * Incremental variant of xfs_refcount_find_shared() for the getbmap shared
> + * cache.  The getbmap extent walk visits extents in file offset order, which
> + * for freshly written or reflinked files is also increasing physical order,
> + * so the refcount cursor mostly advances forward.  Cache the record under the
> + * cursor and the end of the consumed shared range (consumed_end): every
> + * SHARED record before the cursor ends at or below consumed_end, so a query
> + * at or beyond consumed_end is answered by advancing with xfs_btree_increment
> + * instead of re-descending the btree from the root.  A backward jump, or a
> + * forward jump more than XFS_REFLINK_SHARED_ADVANCE fsblocks ahead of the
> + * cached record, repositions with one full lookup; this matches the per-extent
> + * lookup cost and bounds the advance so a scattered layout cannot degenerate
> + * to an O(N) scan per query.
> + *
> + * The refcount btree sorts SHARED records before COW records (the COW domain
> + * is a high flag bit in the startblock key), so reaching a COW record or the
> + * end of the btree means no SHARED records remain in the forward direction.
> + */
> +static int
> +xfs_reflink_find_shared_inc(
> +	struct xfs_reflink_shared_cache	*cache,
> +	xfs_agblock_t			agbno,
> +	xfs_extlen_t			aglen,
> +	xfs_agblock_t			*fbno,
> +	xfs_extlen_t			*flen,
> +	bool				find_end_of_shared)
> +{

One thing that stands out to me on a first pass is how much high level
logic this function seems to duplicate from xfs_refcount_find_shared().
That makes me wonder whether it's worth having two such implementations,
or whether we instead could have this as a core implementation and let
the oneshot use case wrap it. Hm?

Brian

> +	struct xfs_btree_cur	*cur = cache->cur;
> +	struct xfs_refcount_irec *rc = &cache->rc_cur;
> +	int			i, have, error;
> +
> +	trace_xfs_refcount_find_shared(cur, agbno, aglen);
> +
> +	*fbno = NULLAGBLOCK;
> +	*flen = 0;
> +
> +	if (cache->eof_shared && agbno >= cache->consumed_end)
> +		goto done;
> +
> +	/*
> +	 * Reposition with a full lookup on the first query and on backward
> +	 * jumps.  The lookup lands on the greatest SHARED start <= agbno and
> +	 * records do not overlap, so all records before the cursor end at or
> +	 * below agbno.
> +	 */
> +	if (!cache->positioned || agbno < cache->consumed_end ||
> +	    (agbno > rc->rc_startblock + rc->rc_blockcount &&
> +	     agbno - (rc->rc_startblock + rc->rc_blockcount) >
> +	     XFS_REFLINK_SHARED_ADVANCE)) {
> +		error = xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED,
> +				agbno, &have);
> +		if (error)
> +			goto out_error;
> +		if (!have) {
> +			error = xfs_btree_increment(cur, 0, &have);
> +			if (error)
> +				goto out_error;
> +			if (!have) {
> +				cache->eof_shared = true;
> +				goto done;
> +			}
> +		}
> +		error = xfs_refcount_get_rec(cur, rc, &i);
> +		if (error)
> +			goto out_error;
> +		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
> +			xfs_btree_mark_sick(cur);
> +			error = -EFSCORRUPTED;
> +			goto out_error;
> +		}
> +		cache->positioned = true;
> +		cache->eof_shared = false;
> +		cache->consumed_end = agbno;
> +	}
> +
> +	/* Advance to the first SHARED record that ends after agbno. */
> +	while (rc->rc_domain == XFS_REFC_DOMAIN_SHARED &&
> +	       rc->rc_startblock + rc->rc_blockcount <= agbno) {
> +		error = xfs_btree_increment(cur, 0, &have);
> +		if (error)
> +			goto out_error;
> +		if (!have) {
> +			cache->eof_shared = true;
> +			goto done;
> +		}
> +		error = xfs_refcount_get_rec(cur, rc, &i);
> +		if (error)
> +			goto out_error;
> +		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
> +			xfs_btree_mark_sick(cur);
> +			error = -EFSCORRUPTED;
> +			goto out_error;
> +		}
> +	}
> +	if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED) {
> +		cache->eof_shared = true;
> +		goto done;
> +	}
> +
> +	/* If the extent starts after the range we want, bail out */
> +	if (rc->rc_startblock >= agbno + aglen)
> +		goto done;
> +
> +	/* We found the start of a shared extent! */
> +	*fbno = max(rc->rc_startblock, agbno);
> +	*flen = min(rc->rc_blockcount - (*fbno - rc->rc_startblock),
> +			agbno + aglen - *fbno);
> +	if (!find_end_of_shared || *fbno > agbno)
> +		goto done;
> +
> +	/* Otherwise, find the end of this shared extent */
> +	while (*fbno + *flen < agbno + aglen) {
> +		error = xfs_btree_increment(cur, 0, &have);
> +		if (error)
> +			goto out_error;
> +		if (!have) {
> +			cache->eof_shared = true;
> +			break;
> +		}
> +		error = xfs_refcount_get_rec(cur, rc, &i);
> +		if (error)
> +			goto out_error;
> +		if (XFS_IS_CORRUPT(cur->bc_mp, i != 1)) {
> +			xfs_btree_mark_sick(cur);
> +			error = -EFSCORRUPTED;
> +			goto out_error;
> +		}
> +		if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED ||
> +		    rc->rc_startblock >= agbno + aglen ||
> +		    rc->rc_startblock != *fbno + *flen) {
> +			if (rc->rc_domain != XFS_REFC_DOMAIN_SHARED)
> +				cache->eof_shared = true;
> +			break;
> +		}
> +		*flen = min(*flen + rc->rc_blockcount, agbno + aglen - *fbno);
> +	}
> +
> +done:
> +	if (*flen && *fbno > agbno)
> +		cache->consumed_end = *fbno;
> +	else if (*flen)
> +		cache->consumed_end = *fbno + *flen;
> +	else if (cache->consumed_end < agbno)
> +		cache->consumed_end = agbno;
> +	trace_xfs_refcount_find_shared_result(cur, *fbno, *flen);
> +	return 0;
> +
> +out_error:
> +	trace_xfs_refcount_find_shared_error(cur, error, _RET_IP_);
> +	return error;
> +}
> +
>  static int
>  xfs_reflink_find_shared(
>  	struct xfs_mount	*mp,
> @@ -141,7 +324,8 @@ xfs_reflink_find_shared(
>  	const struct xfs_bmbt_irec *irec,
>  	xfs_extlen_t		*shared_offset,
>  	xfs_extlen_t		*shared_len,
> -	bool			find_end_of_shared)
> +	bool			find_end_of_shared,
> +	struct xfs_reflink_shared_cache *cache)
>  {
>  	struct xfs_buf		*agbp;
>  	struct xfs_perag	*pag;
> @@ -152,15 +336,40 @@ xfs_reflink_find_shared(
>  	pag = xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
>  	orig_bno = XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
>  
> -	error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
> -	if (error)
> -		goto out;
> -
> -	cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> -	error = xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
> -			&found_bno, shared_len, find_end_of_shared);
> -	xfs_btree_del_cursor(cur, error);
> -	xfs_trans_brelse(tp, agbp);
> +	if (cache) {
> +		/* Reuse the cached cursor while the extent stays in this AG. */
> +		if (cache->pag != pag) {
> +			xfs_reflink_shared_cache_put(cache, 0);
> +			/*
> +			 * Empty transaction so btree reads use recursive buffer
> +			 * locking and detect a corrupt cycle instead of
> +			 * self-deadlocking (as xfs_ioc_getfsmap does).
> +			 */
> +			cache->tp = xfs_trans_alloc_empty(mp);
> +			error = xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
> +			if (error)
> +				goto out;
> +			cache->cur = xfs_refcountbt_init_cursor(mp, cache->tp,
> +					agbp, pag);
> +			cache->agf_bp = agbp;
> +			cache->pag = pag;
> +		}
> +		error = xfs_reflink_find_shared_inc(cache, orig_bno,
> +				irec->br_blockcount, &found_bno, shared_len,
> +				find_end_of_shared);
> +		if (error)
> +			xfs_reflink_shared_cache_put(cache, error);
> +	} else {
> +		error = xfs_alloc_read_agf(pag, tp, 0, &agbp);
> +		if (error)
> +			goto out;
> +		cur = xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> +		error = xfs_refcount_find_shared(cur, orig_bno,
> +				irec->br_blockcount, &found_bno,
> +				shared_len, find_end_of_shared);
> +		xfs_btree_del_cursor(cur, error);
> +		xfs_trans_brelse(tp, agbp);
> +	}
>  
>  	if (!error && *shared_len)
>  		*shared_offset = found_bno - orig_bno;
> @@ -230,7 +439,8 @@ int
>  xfs_reflink_trim_around_shared(
>  	struct xfs_inode	*ip,
>  	struct xfs_bmbt_irec	*irec,
> -	bool			*shared)
> +	bool			*shared,
> +	struct xfs_reflink_shared_cache *cache)
>  {
>  	struct xfs_mount	*mp = ip->i_mount;
>  	xfs_extlen_t		shared_offset, shared_len;
> @@ -249,7 +459,7 @@ xfs_reflink_trim_around_shared(
>  				&shared_offset, &shared_len, true);
>  	else
>  		error = xfs_reflink_find_shared(mp, NULL, irec,
> -				&shared_offset, &shared_len, true);
> +				&shared_offset, &shared_len, true, cache);
>  	if (error)
>  		return error;
>  
> @@ -292,7 +502,7 @@ xfs_bmap_trim_cow(
>  	}
>  
>  	/* Trim the mapping to the nearest shared extent boundary. */
> -	return xfs_reflink_trim_around_shared(ip, imap, shared);
> +	return xfs_reflink_trim_around_shared(ip, imap, shared, NULL);
>  }
>  
>  int
> @@ -1803,7 +2013,8 @@ xfs_reflink_inode_has_shared_extents(
>  					&shared_offset, &shared_len, false);
>  		else
>  			error = xfs_reflink_find_shared(mp, tp, &got,
> -					&shared_offset, &shared_len, false);
> +					&shared_offset, &shared_len,
> +					false, NULL);
>  		if (error)
>  			return error;
>  
> diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
> index 683c1841e64..872b7ba5d01 100644
> --- a/fs/xfs/xfs_reflink.h
> +++ b/fs/xfs/xfs_reflink.h
> @@ -6,6 +6,8 @@
>  #ifndef __XFS_REFLINK_H
>  #define __XFS_REFLINK_H 1
>  
> +#include "xfs_types.h"
> +
>  /*
>   * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
>   * to do so when an inode has dirty cache or I/O in-flight, even if no shared
> @@ -25,8 +27,26 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)
>  	return true;
>  }
>  
> +/* Release the cached AGF/cursor after this many extents to bound lock hold. */
> +#define XFS_REFLINK_SHARED_BATCH	128
> +
> +/* Cached refcount btree cursor for repeated shared-extent queries. */
> +struct xfs_reflink_shared_cache {
> +	struct xfs_btree_cur	*cur;
> +	struct xfs_buf		*agf_bp;
> +	struct xfs_perag	*pag;
> +	struct xfs_trans	*tp;		/* empty trans for cycles */
> +	struct xfs_refcount_irec rc_cur;	/* record under the cursor */
> +	xfs_agblock_t		consumed_end;	/* end of consumed SHARED */
> +	bool			positioned;	/* cursor has been positioned */
> +	bool			eof_shared;	/* no SHARED records ahead */
> +};
> +
> +void xfs_reflink_shared_cache_put(struct xfs_reflink_shared_cache *cache,
> +		int error);
>  int xfs_reflink_trim_around_shared(struct xfs_inode *ip,
> -		struct xfs_bmbt_irec *irec, bool *shared);
> +		struct xfs_bmbt_irec *irec, bool *shared,
> +		struct xfs_reflink_shared_cache *cache);
>  int xfs_bmap_trim_cow(struct xfs_inode *ip, struct xfs_bmbt_irec *imap,
>  		bool *shared);
>  
> -- 
> 2.34.1
> 
> 

