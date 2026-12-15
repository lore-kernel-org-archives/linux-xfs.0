Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344281;
	b=CHWGfAVr6hXZasN1TrfWH/i7duvKlTvXkG8iiRPChOnU0fvnpIiC1GTo/V+56SQ9Uq/I
	 d3SUfM59Zr1WdLAJUFFeSY6Izjr2awmJiPw7zGkZX1Jey7vWsxtcAbxkNsa31CQSHFHAU
	 BUg80REKEX7fkvdAFb0hfBF56spt6608W2OlfmvcEe8pzXGDY34jMUeJ8clXETJNtdexH
	 BUjKwUkuQCoLzOsgpNOpPzC//nuMmaWGfI6ynSXeysYfns6ocn/b5vlW2Baumd92vSMwU
	 D1k5J3Ju7dvz+w24wEnmMwmKvATK9ILI5fq7AsCnef+Em76pTxE65zj8keIvX4sdbnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BQ5VYdc29+WyC5T1tLaUWrArDms7GrGoy2BPQXr1k70=;
	b=XPdbvBIzsIiR4xLbR/Vpk2TQDaFTw+zsmlAiW36swwaLZpyGfice9TcgwGylKC8PMxT8
	 y6sl4nWuHoDUmO643b7BvAKXgkRaCpaLm7LW4ekZO5pjerSX9aw//8cuZp/1Md3JSjKk7
	 zIYXvlMSGwbDK8MYq1jN5gdk3GfQ93MZ3I/p/Tl6NJ0osPC+H+QaCc6UQINROYVc65sbm
	 hWUbUYfctM3a19Udo0yIGXIN7WHkX6tX718PSxvVNaI6Wv3B9ndhma4QxEZQ4WUq/RsAD
	 I/O1PtPmS9Bq8YQNY1qQGBYFKMtohHrEIW4kZ0CKyywomAuqNJH/N+gvwdPuypSeqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKV1tluz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3DF606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 14:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKV1tluz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83C841F01564;
	Tue, 15 Dec 2026 14:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344281;
	bh=BQ5VYdc29+WyC5T1tLaUWrArDms7GrGoy2BPQXr1k70=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PKV1tluz9T7sRsWZcU4l8tfs+cSRl9NuoDeVrMlHoFyCDh8K5J35z7YRwBB6ajdNt
	 ic/r6BkpLBM7HNUbqeFXnN0eSNQx5Y/tB72U13dkut01lCgie1zuHsaX4elpwPYVCX
	 CVKI87ZuErxqEyDCz6z8mbZGUE6aE3r9uyX0x9fdH6Ga1gLsV0ZV6Irlbn5oIIHww0
	 nGROpr2bTESJ66jxcuXP+oafkT4JwiWG/LHy61aX9QdgvNU5Lc1THlXjWnyTOUKbxf
	 1EnJpgaz5PWyDrqqz1n+QlERVyOE8xLDySq3I1BcezLBzi88TQvEsRjwDNhvR4eCTN
	 rUYno+0JkR/cg==
Message-ID: <sashiko-outbox-270786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shida Zhang" <zhangshida@kylinos.cn>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261215140236.1182707-1-zhangshida@kylinos.cn>
References: <20261215140236.1182707-1-zhangshida@kylinos.cn>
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
Date: Tue, 15 Dec 2026 14:18:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs: xfs_trans_alloc_empty() under XFS_ILOCK causes
  fs_reclaim lock inversion
- [Medium] xfs: empty trans and BLI overhead in
  xfs_reflink_find_shared()
- [Low] xfs: detached doc comment for xfs_reflink_find_shared()
--

commit 6afd4aba59ba5e688f5a6efbb68624f15bb9d683
Author: Shida Zhang <zhangshida@kylinos.cn>

xfs: optimize getbmap with a cached refcount cursor

This commit caches the refcount btree cursor, AGF buffer, and an empty
transaction across extents in xfs_getbmap() so sequential shared-extent
queries step forward instead of re-descending from the root.

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec1c..c18279c2ad485 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c
> @@ -134,6 +134,189 @@
>   * blocks.  If there are no shared extents, shared_offset and shared_len=
 will be
>   * set to 0;
>   */
> +void
> +xfs_reflink_shared_cache_put(

[Severity: Low]
This doc comment describes xfs_reflink_find_shared() rather than
xfs_reflink_shared_cache_put().  It should move down directly above
xfs_reflink_find_shared().

[ ... ]

> @@ -152,15 +336,40 @@ xfs_reflink_find_shared(
>  	pag =3D xfs_perag_get(mp, XFS_FSB_TO_AGNO(mp, irec->br_startblock));
>  	orig_bno =3D XFS_FSB_TO_AGBNO(mp, irec->br_startblock);
> =20
> -	error =3D xfs_alloc_read_agf(pag, tp, 0, &agbp);
> -	if (error)
> -		goto out;
> -
> -	cur =3D xfs_refcountbt_init_cursor(mp, tp, agbp, pag);
> -	error =3D xfs_refcount_find_shared(cur, orig_bno, irec->br_blockcount,
> -			&found_bno, shared_len, find_end_of_shared);
> -	xfs_btree_del_cursor(cur, error);
> -	xfs_trans_brelse(tp, agbp);
> +	if (cache) {
> +		/* Reuse the cached cursor while the extent stays in this AG. */
> +		if (cache->pag !=3D pag) {
> +			xfs_reflink_shared_cache_put(cache, 0);
> +			/*
> +			 * Empty transaction so btree reads use recursive buffer
> +			 * locking and detect a corrupt cycle instead of
> +			 * self-deadlocking (as xfs_ioc_getfsmap does).
> +			 */
> +			cache->tp =3D xfs_trans_alloc_empty(mp);

[Severity: Medium]
Can calling xfs_trans_alloc_empty() here trigger a lockdep fs_reclaim
inversion with XFS_ILOCK?

xfs_getbmap() holds XFS_ILOCK across the extent walk without
memalloc_nofs_save(), while __xfs_trans_alloc() allocates from
xfs_trans_cache with GFP_KERNEL | __GFP_NOFAIL before calling
memalloc_nofs_save().

On CONFIG_LOCKDEP kernels this records XFS_ILOCK -> fs_reclaim,
reversing fs_reclaim -> XFS_ILOCK_EXCL in xfs_fs_free_cached_objects()
-> xfs_reclaim_inode() and causing a lockdep splat on the first written
extent of a reflinked file.

Allocating the empty transaction in xfs_getbmap() before acquiring
XFS_ILOCK (and dropping only the cursor and AGF buffer at AG or batch
boundaries) would avoid this.

> +			error =3D xfs_alloc_read_agf(pag, cache->tp, 0, &agbp);
> +			if (error)
> +				goto out;
> +			cache->cur =3D xfs_refcountbt_init_cursor(mp, cache->tp,
> +					agbp, pag);

[Severity: Medium]
Does using an empty transaction unconditionally in xfs_getbmap() regress
workloads that cannot amortize cursor reuse?

With a non-NULL cache->tp, xfs_trans_read_buf_map() joins every clean
AGF and refcount btree buffer to the transaction via xfs_buf_item_init(),
allocating and freeing an xfs_buf_log_item per buffer in addition to the
xfs_trans itself on every AG switch and batch boundary.

On single-extent reflinked files or walks that alternate across AGs,
cursor reuse never pays this back: each extent pays 3 + bc_nlevels slab
alloc/free pairs instead of the single cursor alloc/free in the
tp =3D=3D NULL path.

Skipping the cached path when only one query can run, or reusing a
single empty transaction across AG switches and batches, would reduce
this overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215140236.1182=
707-1-zhangshida@kylinos.cn?part=3D1
