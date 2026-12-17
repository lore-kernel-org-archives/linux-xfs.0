Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497355;
	b=i3MhoQucTV7lCIbDRxpoiZol8jp9btBPdZkaA4MuWUMN1ekS2CzYU+BNCRi015mQGvHr
	 6+UJdVYPK5T7VmOJIa6ikPcAAoNY/l8HeVqeJraaeDqtWW03KeViKcK1X7hgrrrZX4ywy
	 sO6GEC2KQH70xI5kWieb+e6fFOfLxqzbE34bEF1TN9DyfXzQASVfTRjV7EneTIE22lL/f
	 rZihnNDtgobDycOE3GugO4ObnWlPVdw9CHTQ7O4O+dEdbRutovGeU7qYPItE3k1YxPPky
	 HC3x7MoG5t3O+QY2WNp/HTOrhL80Y5kmVPXRnuhHfvl/NcfWgyxC3rnX2xmZfVtBbIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U55LwRaPH/BbQZCaPqQHmW8WP2k0EIq58yLrL50NWy0=;
	b=u74DTXhlij3eCbRbU8x/fxA/GlSrM2DZuMLNBROMPllqyesgKVJlukbyyPo3fwKlQkG/
	 FO6WNxU0dfhv4qVAJkCHuQrpYvYYHpiK+PugjYgxvDdoI03PVX11V1bfYNycPGYKfs6a/
	 JBqtspKhLkv1/E/ZCCX/oJ6PrL+rfPSAzR67B66NnfSrcSjGR1hm3mbPoAvo8fOWWz3UD
	 swQCGvKSNTV5+LrwvJSoMO3yHD44saCB0NVvL6AdT5jBh7s+M+y249qFLj7olLygCdWwo
	 2ZUXHgFcOeV0HWywgqS87/7Hw/ywhNjZoWMVZAWJwZ7gVPV+dGpO62ZAmxnrHZc7i6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pl3bOcS3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84322606A680
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 08:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pl3bOcS3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A3C1F00936;
	Thu, 17 Dec 2026 08:49:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497355;
	bh=U55LwRaPH/BbQZCaPqQHmW8WP2k0EIq58yLrL50NWy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pl3bOcS3kJVDbzISmR3X9lStxrgBewsdGoU7FiCmJdJpS/0JlyHiH8ACnNKHFwcz9
	 XuiJCyx8Fa+XA29TPYhU2lPyjL2aM/AYWSomRXkI02In0ji4i8MK0CJGr3mXMgYGR6
	 TnDVpoaKEtWEwSnjcT72oY5ogiGaQr068IC+r8mkU72ClnE+Hdj2xq3iizfBRYhYUa
	 vIQRgnEF8gyLojneCrI2H8XPB7EeB3GNTuTB+VjQc5VaVF4XKSCmmXWJ72Yxo1efZl
	 v+IKnDOersn7PfewXDx373wnW1nzqP3zHbFYhUc95EurbKNMYPwvQeDTeVxIo66r9b
	 PFlcZYWA3eiHQ==
Message-ID: <sashiko-outbox-274818@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] xfs: reuse the refcount cursor in getbmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shida Zhang" <zhangshida@kylinos.cn>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261217083311.2455975-2-zhangshida@kylinos.cn>
References: <20261217083311.2455975-1-zhangshida@kylinos.cn>
 <20261217083311.2455975-2-zhangshida@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:49:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: unbounded AGF lock hold across holes and cold batches in
  xfs_getbmap()
- [Medium] xfs: out-of-bounds read on reused refcount cursor in
  xfs_reflink_find_shared()
- [Low] xfs: per-buffer xfs_buf_log_item overhead on AG switches in
  getbmap
- [Low] xfs: contradictory caller-owned comment for
  xfs_reflink_shared_cache::tp
--

commit 91052dd50c704de8fdc50048d54dc65a628a695b
Author: Shida Zhang <zhangshida@kylinos.cn>

xfs: reuse the refcount cursor in getbmap

This commit adds a per-AG refcount btree cursor cache to xfs_getbmap() so
multi-entry data-fork walks on reflinked non-realtime inodes reuse the
cursor, AGF buffer, and an empty transaction across up to 128 queries.

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec1c..da5024fcd4e50 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c

[ ... ]

> @@ -152,15 +188,37 @@ xfs_reflink_find_shared(
>  	pag =3D xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
>  	orig_bno =3D XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
> =20
> -	error =3D xfs_alloc_read_agf(pag, tp, 0, &agbp);
> -	if (error)
> -		goto out;
> +	if (cache) {
> +		/* Reuse the cached cursor while the extent stays in this AG. */
> +		if (cache->pag !=3D pag) {
> +			xfs_reflink_shared_cache_drop(cache, 0);
> +			error =3D xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
> +			if (error)
> +				goto out;
> +			cache->cur =3D xfs_refcountbt_init_cursor(mp, cache->tp,
> +					agbp, pag);
> +			cache->agf_bp =3D agbp;
> +			cache->pag =3D pag;
> +		}

[Severity: Low]
Does passing a non-NULL cache->tp regress CPU overhead when a file's extents
alternate across different AGs?

Previously, xfs_reflink_find_shared() ran with tp =3D=3D NULL, so
xfs_trans_read_buf_map() and xfs_trans_brelse() bypassed buffer log items.
With cache->tp non-NULL, every AG switch drops the cached buffers and reads
(1 + tree_height) clean buffers via _xfs_trans_bjoin(), allocating and
freeing an xfs_buf_log_item from xfs_buf_item_cache for each buffer with no
cursor reuse.

> =20
> -	cur =3D xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> -	error =3D xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
> -			&found_bno, shared_len, find_end_of_shared);
> -	xfs_btree_del_cursor(cur, error);
> -	xfs_trans_brelse(tp, agbp);
> +		error =3D xfs_refcount_find_shared(cache->cur, orig_bno,
> +				irec->br_blockcount, &found_bno, shared_len,
> +				find_end_of_shared);

[Severity: Medium]
Can reusing cache->cur with cache->tp cause an out-of-bounds read on a
corrupt refcount btree instead of returning -EFSCORRUPTED?

Because cache->tp is non-NULL, reading a level-1 node pointed to as a
level-0 child (including a self-cycle) succeeds via recursive transaction
matching.  In xfs_btree_increment(), the downward walk installs child
buffers into cur->bc_levels[lev].bp without verifying bb_level =3D=3D lev. =
 If
the first 12 bytes of that level-1 node pass xfs_refcount_check_irec() and
do not overlap the queried range, xfs_refcount_find_shared() returns 0 with
the level-1 node cached at bc_levels[0].bp.

On the next query in the same AG, xfs_btree_lookup_get_block() hits its
cached-daddr fast path (bp && xfs_buf_daddr(bp) =3D=3D daddr) and returns t=
hat
level-1 node before checking bb_level !=3D level.  xfs_btree_lookup() then
binary-searches it as a leaf using bb_numrecs (up to 505 on a 4K level-1
node vs. 336 for a leaf), reading past the end of the 4K buffer via
xfs_btree_rec_addr().

> +		if (error)
> +			xfs_reflink_shared_cache_drop(cache, error);
> +		else if (++cache->nr_queries >=3D XFS_REFLINK_SHARED_BATCH)
> +			xfs_reflink_shared_cache_drop(cache, 0);

[Severity: Medium]
As reported by Eric Sandeen on v2 [1], can holding the exclusive AGF buffer
lock across up to XFS_REFLINK_SHARED_BATCH (128) queries stall concurrent
AG work?

Any unprivileged user with a read-only fd can invoke XFS_IOC_GETBMAPX with a
large bmv_count.  On a fragmented file with a cold refcount btree, 128
arbitrary-address lookups can trigger hundreds of synchronous metadata reads
under one continuous AGF lock hold with no fatal_signal_pending() check,
blocking allocations, frees, unlinks, and FIFREEZE in that AG.

In addition, holes in xfs_getbmap() and unwritten or delalloc extents
returning early in __xfs_reflink_trim_around_shared() never increment
cache->nr_queries or drop the cache.  One written extent followed by a long
run of holes or unwritten extents keeps the AGF buffer locked for the entire
walk and across xfs_iunlock() until xfs_reflink_shared_cache_destroy().

[ ... ]

> diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
> index 1310cc9fe8293..12a9de710dd13 100644
> --- a/fs/xfs/xfs_reflink.h
> +++ b/fs/xfs/xfs_reflink.h
> @@ -24,8 +24,30 @@ xfs_can_free_cowblocks(struct xfs_inode *ip)

[ ... ]

> +	struct xfs_trans	*tp;		/* empty trans, caller-owned */

[Severity: Low]
Is "caller-owned" accurate here?  xfs_reflink_shared_cache_destroy() calls
xfs_trans_cancel(cache->tp) and clears cache->tp, so a future caller
trusting this comment could double-cancel or reuse tp after destroy.

[1] https://lore.kernel.org/r/9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.c=
om

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217083311.2455=
975-1-zhangshida@kylinos.cn?part=3D1
