Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431743;
	b=1Qqoisdip8fROmM9Q7Id1hq4jASyQ2Okcp3drxGh3MRqCxgz/xGlQRRzSuUNlT9urCE+
	 xpjmzOw3KkmKihehOvhauV/CU4v4v7A1cqaLoFir1gblSTkS/RXxALKDQ91yWid6KaooZ
	 J/DQQw8mt4nkaY6f3ztYtgOUDs2OAUNe9lgJuOvZvZOa9jxnG4IcTCbH7lsn29ZbLAHTc
	 W2KQvSi5SeFC19GkaRnlQMvsyi+W4JHwbHepUNK5RW0ZhDYYGbDL5JnmIukFsTd863Jic
	 GFTYA16C2h/myEcb0ZPyY4Cwi8N3olGtjM7LyxcxAJui6wqzuXH5C9Fp2t57Em8nhqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMRZcLREjblBl8u8VdTaySAoWv5BghpUnWKp1k9CAdg=;
	b=HUHQZF21HZ3iqA561kkitgvjD2Ngq4ucM0K1FmNG0gzcqk4J0OnR0uwnnvrdiqoGJHg7
	 gNToo8C2M9hH2eIJ/B6BqUIiCnr6cngrOSaLpj6IaBswXTJCnpTcBhpOCbc3B1XGaQJdO
	 KeE+wrdC6LKX08nUyObqQLoX3fpqwrB8s/Vdb9ZgDNb8KlaTrj580XFQM97Dx29HQQCls
	 ZGKh0Byw3Efl+9koOOYtG1JEwG8SpKc8uNwVDE9sVRwTtJs6OjIsghsdJSQq7ebG6HuU7
	 tqCjuJULupURtjRBm26ewWwO/3HBNRrdWvNEM3nS8sVCuTXXUlzP8nqoWm0Ib7NVISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWp2Kmuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954CA606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 14:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWp2Kmuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BB141F00936;
	Wed, 16 Dec 2026 14:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431743;
	bh=PMRZcLREjblBl8u8VdTaySAoWv5BghpUnWKp1k9CAdg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KWp2KmucR57s6L1DAF195Vfac0dYRDHPJgF5fmPZSCrQdINgx2UcZAniAonJm194E
	 GyIL7Tqx1rdN38mdC2Cl5wE7CwzxbqPoVlu3RoI+8O+Odm6yehWUPzoaSAQSUcwBLl
	 Q9onnqBBQUiEkJnqhkZKW6d7Mkw8KZFp7VsABwy77HOAgMQeikpD1jhc1n3FYzKApN
	 KWdvKjxgIKkT2mrdm7mM8bWQLaOrk31dHSxQDsHu7a+l6zgeL2Ny6XTDdaJgBp9NUW
	 OmZl2KQyTCncPDPevBR64kf4+trVkNXjp2HXLmALOgqvBd0K+t0zVR8yM0ZFjtFoNA
	 5FBasY9iaDYaw==
Message-ID: <sashiko-outbox-273231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] xfs: reuse the refcount cursor in getbmap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shida Zhang" <zhangshida@kylinos.cn>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261216141454.1903868-2-zhangshida@kylinos.cn>
References: <20261216141454.1903868-1-zhangshida@kylinos.cn>
 <20261216141454.1903868-2-zhangshida@kylinos.cn>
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
Date: Wed, 16 Dec 2026 14:35:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs: out-of-bounds read on reused refcount cursor in
  xfs_reflink_find_shared()
- [Medium] xfs: use_cache gate in xfs_getbmap() defeats caching on
  single-extent reflinks
- [Low] xfs: xfs_getbmap() allocates unused empty transaction on
  non-cached paths
--

commit 8e2057b3af92beee4c652e4e4835d7c537c5a81a
Author: Shida Zhang <zhangshida@kylinos.cn>

xfs: reuse the refcount cursor in getbmap

This commit caches the refcount btree cursor, AGF buffer, and an empty
transaction across extents in xfs_getbmap() to avoid per-extent cursor
setup on reflinked files.

> diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
> index 4808bb728a95c..613ee2e044c18 100644
> --- a/fs/xfs/xfs_bmap_util.c
> +++ b/fs/xfs/xfs_bmap_util.c

[ ... ]

> @@ -329,6 +336,14 @@ xfs_getbmap(
>  		else
>  			max_len =3D XFS_ISIZE(ip);
> =20
> +		/*
> +		 * Allocate the empty transaction before taking ILOCK: the
> +		 * transaction alloc is GFP_KERNEL without __GFP_NOLOCKDEP,
> +		 * unlike the btree cursor alloc, and would otherwise record
> +		 * an ILOCK -> fs_reclaim dependency under lockdep.
> +		 */
> +		cache.tp =3D xfs_trans_alloc_empty(mp);
> +
>  		lock =3D xfs_ilock_data_map_shared(ip);
>  		break;
>  	}

[Severity: Low]
Does this allocate and cancel cache.tp on every data-fork getbmap call even
when cursor caching cannot be used?

xfs_trans_alloc_empty() allocates from xfs_trans_cache and activates
PF_MEMALLOC_NOFS across xfs_iread_extents() and the entire walk, then runs
xfs_trans_cancel() on exit.  That work is wasted on non-reflink filesystems,
non-reflinked inodes, realtime inodes (which bypass the cache in
__xfs_reflink_trim_around_shared()), and single-entry queries where
bmv->bmv_count =3D=3D 2.

Under XFS_IOLOCK_SHARED, guarding this with xfs_has_reflink(mp) &&
xfs_is_reflink_inode(ip) && !XFS_IS_REALTIME_INODE(ip) && bmv->bmv_count > 2
and gating use_cache on cache.tp !=3D NULL would avoid the unused transacti=
on.

> @@ -347,6 +362,13 @@ xfs_getbmap(
>  		goto out_unlock_ilock;
>  	}
> =20
> +	/*
> +	 * Only the data fork of a reflinked inode can have shared extents, and
> +	 * a walk with a single extent has nothing to amortize the cached
> +	 * cursor over.
> +	 */
> +	use_cache =3D (whichfork =3D=3D XFS_DATA_FORK && ifp->if_nextents > 1);
> +
>  	if (bmv->bmv_length =3D=3D -1) {
>  		max_len =3D XFS_FSB_TO_BB(mp, XFS_B_TO_FSB(mp, max_len));
>  		bmv->bmv_length =3D max(0LL, max_len - bmv->bmv_offset);

[Severity: Medium]
Does gating use_cache on ifp->if_nextents > 1 defeat cursor caching on
single-extent reflinked files?

The inner xfs_getbmap_next_rec() loop calls xfs_getbmap_report_one() once
per shared/unshared boundary within a single data-fork extent.  When a large
single-extent file is cloned and the clone takes random CoW writes, the
original inode keeps ifp->if_nextents =3D=3D 1 while its refcount btree spl=
its
that extent into thousands of alternating shared and unshared runs in the
same AG, so this check disables caching on a workload that would otherwise
benefit most.

Conversely, when bmv->bmv_count =3D=3D 2, xfs_getbmap_full() stops after one
entry, so enabling use_cache on a multi-extent file adds transaction buffer
overhead with no possible reuse.  Gating on bmv->bmv_count > 2 instead of
ifp->if_nextents > 1 would handle both cases.

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec1c..10e28fafbc0d5 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c

[ ... ]

> @@ -152,15 +174,37 @@ xfs_reflink_find_shared(
>  	pag =3D xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
>  	orig_bno =3D XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
> =20
> -	error =3D xfs_alloc_read_agf(pag, tp, 0, &agbp);
> -	if (error)
> -		goto out;
> +	if (cache) {
> +		/* Reuse the cached cursor while the extent stays in this AG. */
> +		if (cache->pag !=3D pag) {
> +			xfs_reflink_shared_cache_done(cache, 0);
> +			error =3D xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
> +			if (error)
> +				goto out;
> +			cache->cur =3D xfs_refcountbt_init_cursor(mp, cache->tp,
> +					agbp, pag);
> +			cache->agf_bp =3D agbp;
> +			cache->pag =3D pag;
> +		}
> =20
> -	cur =3D xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> -	error =3D xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
> -			&found_bno, shared_len, find_end_of_shared);
> -	xfs_btree_del_cursor(cur, error);
> -	xfs_trans_brelse(tp, agbp);
> +		error =3D xfs_refcount_find_shared(cache->cur, orig_bno,
> +				irec->br_blockcount, &found_bno, shared_len,
> +				find_end_of_shared);
> +		if (error)
> +			xfs_reflink_shared_cache_done(cache, error);
> +		else if (++cache->nr_queries >=3D XFS_REFLINK_SHARED_BATCH)
> +			xfs_reflink_shared_cache_done(cache, 0);

[Severity: Medium]
Can reusing cache->cur with cache->tp cause an out-of-bounds read on a
corrupt refcount btree instead of returning -EFSCORRUPTED?

When xfs_refcount_find_shared() calls xfs_btree_increment(), the descent
installs the child block into cur->bc_levels[0].bp without checking
be16_to_cpu(block->bb_level) =3D=3D lev.  Because cache->tp is non-NULL, a
level-1 node pointing to itself (or to another level-1 node) succeeds via
recursive buffer locking and remains cached in cache->cur->bc_levels[0].bp
if its first 12 bytes pass xfs_refcount_check_irec() and do not overlap the
queried range.

On the next query in the same AG, xfs_btree_lookup_get_block() hits its
cached-daddr fast path before validating bb_level:

fs/xfs/libxfs/xfs_btree.c:xfs_btree_lookup_get_block() {
	...
	if (bp && xfs_buf_daddr(bp) =3D=3D daddr) {
		*blkp =3D XFS_BUF_TO_BLOCK(bp);
		return 0;
	}
	...
	if (be16_to_cpu((*blkp)->bb_level) !=3D level)
		goto out_bad;
}

xfs_btree_lookup() then binary-searches that level-1 node as a leaf using
bb_numrecs.  On a 4 KB block, a level-1 node can hold up to 505 8-byte
entries while a leaf holds at most 336 12-byte records, so
xfs_btree_rec_addr() reads past the end of the btree block buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216141454.1903=
868-1-zhangshida@kylinos.cn?part=3D1
