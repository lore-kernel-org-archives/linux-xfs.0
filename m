Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839027;
	b=P0uXIXpZxg9I7cJDUOeRfkCvi91Cfe2hfCaJawe6kn5mgu+ROGSdZ59aDy3Oecop9LKw
	 HFFoFCGTGcw5R7l9CJ/DWqfe1NVp/dhGznGnTVTYx0E4+J2r7LBV56ihyDA1B1Mv0rcHH
	 0S1GAcxQtAI1N6dxCwPLwOpJ9yPF8++vBLCXIQTtUY6O43oEkhGFZhLA14EltlIFDJLIM
	 VlEFidNzo1H0CCAUFI5JKG6MBb/k+ByWPNRMmDpCnGTONK6UFDoYFDesHKG7yEicB2jPD
	 6/uIroilEczNgJZz27cAb9HB+EBY1tVGe5+OoeoKAeEZUmVPP+VW2ZrM8V1mirzxWBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tzXeEIkWpMTPmfxvFj+fpPPLsObNb8uj63p/bBVyueQ=;
	b=oFnwsoiD9DtwfudIGgkDEUjxPb9ibQxpHGTVOkbehu0MQqzd8ofw3vIrACwjQ/Z6rIA1
	 +sk/hGYaRqro3Kd/siKuMpAqsNur4iuAQ6xM0MMVAPl2YlSs4uMVJY4a6nVCrpI/UY3Yw
	 C24TEyc8HJcVDrUOhyym4Ig6yb2XMWjrlpwFp2QC98iG0FwmsQkD3BQO6BDMjMJmvlSMi
	 hWS/JWXVBCm/xtc1oafHrUN6lB3e1zDTOiKYQqXm/dVrn0DI8cbp70BcYJ3cNw3gPoLRN
	 g+nr4b4fB6YDFdrwmwYXWC2ex7dagrHIMvevLKmhJz5j8g9T6gAfwDEERcpfjE1q6lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdT7uwXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EFE606A31A;
	Mon, 21 Dec 2026 07:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdT7uwXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ECAB1F000D9;
	Mon, 21 Dec 2026 07:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839026;
	bh=tzXeEIkWpMTPmfxvFj+fpPPLsObNb8uj63p/bBVyueQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdT7uwXlMNA1btj+cC7OXGe4yKlD8LWLdfA+vqMWmFRlr3MaUD54CGiYf2PbygxbP
	 +Xz5k0WIHQcl36ZPWzetLuMF3Qiv4aXIkznUFjKCbJshcLnLTO+zpZdc4Lxq/Yg2y3
	 aGqaQUyo6WTrUY7HCVNROyZHAIBkaU3Rs4t/EjslFeN42h34lKB1+14R7l1auh4VJO
	 kB6kiRpMar0FJ3RkKm7rR/Ph9ZOv2a1pwZMYlDb+qAQhcx+Pz74bAq73AFi1YIdfcP
	 AcctZ22dZZQNzSHbrdfS9Oxy8qbarICTlOtWrXs2ZMn6/SWaiUSMDBdNjxOXie1cR1
	 t5epdOVI84OPg==
Message-ID: <sashiko-outbox-281117@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 14/20] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-14-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-14-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:43:45 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: signed shift overflow in ntfs_dirty_range_end() near
  MAX_LFS_FILESIZE
- [Medium] ntfs: unsynchronized 64-bit initialized_size reads in
  writeback can tear
- [Medium] ntfs: unconditional per-folio size_lock in
  ntfs_iomap_put_folio_non_resident()
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
- [Medium] ntfs: per-page xa_get_mark() walks and 16 MiB rescans during
  writeback
--

commit 3a2a358be20281633381ae1f34333ac97acc80e9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit tracks the uncopied byte range of an in-progress buffered write
and limits writeback cluster allocation for delalloc runs to dirty folios
outside that range, zeroing partially dirty clusters on disk when needed.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 95806b76316e0..9c1a733ff11c3 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -61,6 +124,18 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  				    offset2,
>  				    folio_size(folio));
>  	}
> +	/*
> +	 * [pos, pos + len) is copied and dirty.  Only the copy moves the
> +	 * range: zeroing runs inside ->iomap_begin() of the write too, before
> +	 * the copy reaches the cluster it zeroes.
> +	 */
> +	if (copy && len) {
> +		write_lock_irqsave(&ni->size_lock, flags);
> +		if (ni->uncopied_start < ni->uncopied_end &&
> +		    pos <=3D ni->uncopied_start && ni->uncopied_start < pos + len)
> +			ni->uncopied_start =3D pos + len;
> +		write_unlock_irqrestore(&ni->size_lock, flags);
> +	}
>  	folio_unlock(folio);
>  	folio_put(folio);
>  }

[Severity: Medium]
Can this avoid taking write_lock_irqsave(&ni->size_lock) on every folio
when no delalloc uncopied range is active?

ntfs_file_buffered_write() uses ntfs_iomap_copy_ops for all non-resident
writes, including IOMAP_MAPPED overwrites where uncopied_start and
uncopied_end are both zero.  Because ntfs does not enable large folios,
this acquires an IRQ-disabling exclusive rwlock on every 4 KiB page,
dirtying the first cacheline of struct ntfs_inode (shared with state,
flags, and vol) and contending with size_lock readers.

Since the inode lock serializes all writers of uncopied_start and
uncopied_end, checking ni->uncopied_start < ni->uncopied_end before
locking avoids taking size_lock on mapped overwrites.

[ ... ]

> @@ -109,9 +199,21 @@ static bool ntfs_iomap_valid(struct inode *inode, co=
nst struct iomap *iomap)
>  	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
>  		return true;
> =20
> -	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	start =3D iomap->offset;
> +	/*
> +	 * Writeback may allocate the clusters this write has copied into
> +	 * already; only those from the one the copy is in on matter.
> +	 */
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	if (ni->uncopied_start < ni->uncopied_end &&
> +	    ni->uncopied_start > start)
> +		start =3D ni->uncopied_start;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	vcn =3D ntfs_bytes_to_cluster(vol, start);
>  	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
>  						  vol->cluster_size));
> +	if (vcn >=3D end)
> +		return true;
>  	down_read(&ni->runlist.lock);

[Severity: Medium]
Once concurrent writeback allocates an already-copied prefix cluster,
does ntfs_iomap_valid() permanently lose its lockless fast path for the
rest of the mapping?

ntfs_attr_map_cluster() unconditionally increments ni->alloc_seq, so
iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni) never matches again for
that delalloc mapping.  Every remaining 4 KiB folio then takes
size_lock and down_read(&ni->runlist.lock) under the folio lock, walking
the runlist and blocking behind writeback holding runlist.lock for
writing across allocation and disk zeroing.

Caching the last validated alloc_seq on ntfs_inode (or only bumping
alloc_seq when an allocation overlaps uncopied_start..uncopied_end)
would keep the fast path working.

[ ... ]

> +static loff_t ntfs_dirty_range_end(struct ntfs_writeback_ctx *ctx,
> +				   struct folio *folio, loff_t end)
> +{
> +	struct address_space *mapping =3D ctx->wpc.inode->i_mapping;
> +	pgoff_t index =3D folio_next_index(folio);
> +	pgoff_t last =3D min_t(u64, DIV_ROUND_UP(end, PAGE_SIZE), ULONG_MAX);
> +
> +	/*
> +	 * When the allocation of an earlier mapping came up short, writeback
> +	 * comes back here for a folio inside the range that was found dirty
> +	 * then.  Look only past that range, or a file written into fragmented
> +	 * free space is scanned once per extent.  A folio of the range that
> +	 * is clean by now was written back or truncated, and a buffered write
> +	 * that dirties it again is held off by ntfs_uncopied_limit().
> +	 */
> +	if (folio->index >=3D ctx->dirty_index && index < ctx->dirty_end)
> +		index =3D ctx->dirty_end;
> +	while (index < last &&
> +	       xa_get_mark(&mapping->i_pages, index, PAGECACHE_TAG_DIRTY))
> +		index++;

[Severity: Medium]
Can this use a single XA_STATE walk under one rcu_read_lock() instead of
calling xa_get_mark() per page?

Each xa_get_mark() call enters rcu_read_lock() and descends the XArray
from root to leaf, doing up to 4,096 full walks per 16 MiB mapping; the
loop in ntfs_writeback_cluster_end() has the same overhead for clusters
larger than PAGE_SIZE.

Also, because struct ntfs_writeback_ctx is stack-allocated per
ntfs_writepages() call and ntfs_writeback_range() does not bound
lookahead by wpc->wbc->range_end or wpc->wbc->nr_to_write, 4 MiB flusher
batches and narrow sync_file_range() calls repeatedly re-scan up to
16 MiB ahead.

> +	ctx->dirty_index =3D folio->index;
> +	ctx->dirty_end =3D index;
> +	return min_t(loff_t, (loff_t)index << PAGE_SHIFT, end);
> +}

[Severity: High]
Does (loff_t)index << PAGE_SHIFT overflow to LLONG_MIN on the final page
below MAX_LFS_FILESIZE?

When cluster_size < PAGE_SIZE (for example, 4 KiB clusters on 64 KiB
pages or 512-byte clusters on 4 KiB pages), a sparse file can extend
into the last page before LLONG_MAX.  During writeback of that folio,
index is 1ULL << (63 - PAGE_SHIFT), so (loff_t)index << PAGE_SHIFT
overflows to LLONG_MIN and min_t(loff_t, ...) returns LLONG_MIN instead
of end.

In ntfs_writeback_range(), end - offset then wraps to
PAGE_SIZE - offset_in_page(offset), and in
ntfs_write_da_iomap_begin_non_resident(), offset + length wraps back to
LLONG_MIN.  Because LLONG_MIN is less than every positive cstart,
ntfs_uncopied_limit() keeps LLONG_MIN and its protection is bypassed,
allowing writeback to allocate uncopied delalloc clusters without
zeroing them and expose deleted-file data to concurrent readers.

Comparing as u64 (min_t(u64, (u64)index << PAGE_SHIFT, end)) avoids the
signed shift overflow.

> +
> +/*
> + * With clusters larger than a page, a cluster can be only partly dirty =
while
> + * a buffered write is still copying into it.  Return where the mapping =
for
> + * the folio at @offset should end so that writeback does not allocate a
> + * partly dirty cluster other than the folio's own, and set @zero when t=
he
> + * folio's own cluster has folios below initialized_size that are not di=
rty:
> + * it then has to be zeroed on disk before it is mapped.
> + */
> +static loff_t ntfs_writeback_cluster_end(struct inode *inode,
> +					 struct folio *folio, loff_t offset,
> +					 loff_t end, bool *zero)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	u32 cs =3D ni->vol->cluster_size;
> +	loff_t cstart =3D round_down(offset, cs);
> +	loff_t cend =3D cstart + cs;
> +	loff_t init =3D round_up(ni->initialized_size, PAGE_SIZE);

[Severity: Medium]
Can this unlocked 64-bit read of ni->initialized_size race with
concurrent updates and tear on 32-bit kernels?

ntfs_writeback_cluster_end() reads ni->initialized_size without holding
size_lock or mrec_lock, and ntfs_uncopied_limit() reads it under
size_lock alone when called from ntfs_writeback_run_end().  Meanwhile,
ntfs_attr_set_initialized_size() and ntfs_non_resident_attr_shrink()
update ni->initialized_size without taking size_lock:

CPU0                                CPU1
ntfs_attr_set_initialized_size()    ntfs_writeback_range()
  /* mrec_lock only */                ntfs_writeback_cluster_end()
  ni->initialized_size =3D new_size       ... =3D ni->initialized_size
                                              <-- data race / 32-bit tear

On 32-bit kernels, crossing a 4 GiB boundary can produce a torn smaller
value (such as 0), causing the initialized_size check to evaluate false,
skipping on-disk zeroing of a partially dirty cluster, and exposing
stale disk data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D14
