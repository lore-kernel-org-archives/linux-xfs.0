Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843373;
	b=twk3JUN/ZAacA12LMHIHlQEWvXQrnmfunIESE7aVrwjJSzN2VqG0VbZsjH/A4+Azva+O
	 2fbBRfdikdjSoZ9VZlYkTbL6+3Fw8cZSwmwS95QlEnAJgIQ9OqQZRzU3Ix7AZULIjGtl6
	 eaxkl5sKG1g7YQuO5gb6YlO6WF1aPOfRGjtiDBEwZoibtGfvySNYP5OgOIB4w3Du6GOpF
	 dhU9GW0g2XhbYsqmCSSTh7U3NelJIBoNcmvEfb3YUXwsuYSucNGEpq7T9Kt4kn56Ds0ik
	 cbk5PriX99z3nfnXX4IchCsnK/Os138yDoYfO0p2ui0CyxTDLGYMLFBjAIREu434IZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843373;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cktp6svJuZl2EeBTiiE+9WapD7tDlaQdx6/6T0FyE04=;
	b=iwW+CrAc7hwFEfB1l2ImMfUs/dR2opsUJT4ogp90X2w2g7R+jRuQVaqQtJ+1OAR7L5dp
	 HURPL3LDSAwpt73A/btCjsxKmUAE20B5Kf6CPXt3pw7lm6ql+ZCGazBq1RnCcUUEUcN8I
	 gV9HqruwA2iYwsbjag3fF40NZ373p2b5MV06MjKhn9IOalbqjaUOK/BBqRH4I2kZ2Yowb
	 ar5Jr0KOjU7h+blDMaCwhfjAj94VhN7+wYA2EGk4i4vOqI+wAiENmVF5NdoOCJZo5Jeiu
	 chgO3nRt5JfZy82gmb9L+uf+DHZl0zax7EvCvVk1ounHwqW9hA0fVZf0zchaw7W+zKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FP6Nol+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF0E606A33A;
	Mon, 21 Dec 2026 08:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FP6Nol+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601D01F000DA;
	Mon, 21 Dec 2026 08:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843373;
	bh=Cktp6svJuZl2EeBTiiE+9WapD7tDlaQdx6/6T0FyE04=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FP6Nol+hsyTSuK6+N6EWG8rBkh/j6g8cg3bEcfNaSq6NvRTNY8wo9uk06bCHt4o6r
	 6yUqGDDu2ZebeSkYstyEVq3uOA5JjmVC7fT6ZIaqeYD4Mj3ZB5iEb7zT7k4QosTV0p
	 iy5jVKP8Sb1AXUjC+x0QW9nPZexkEprAwQrFpCOCNFBuu3zWoS2ZqlLcjbmshSi+6K
	 vxpfKdk5PYwnCfbURi6jqXxbHtiI3KReIAtPI40mOm5UlCohhkfCsXMYcemIHk5Uam
	 P6wsQFPW5vgX9lvItuqwO1ysFdAxrHj2hTkwbxZOF1dUiJkFWhes6zFBul2wcisNiO
	 2zq5LnlUePbGw==
Message-ID: <sashiko-outbox-281285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 14/21] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-14-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-14-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:56:13 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ntfs: unsynchronized 64-bit size reads in writeback can tear
  on 32-bit
- [Medium] ntfs: unconditional per-folio size_lock in
  ntfs_iomap_put_folio_non_resident()
- [Medium] ntfs: per-page xa_get_mark() walks and 16 MiB rescans during
  writeback
- [Medium] ntfs: synchronous blkdev_issue_zeroout() under exclusive
  locks in writeback
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
- [Low] ntfs: redundant runlist and size_lock locking on writeback
  mapping misses
--

commit 6f22d1b982b40967086326631a6b3f53938f9e7c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit limits writeback delalloc cluster allocation to ranges covered
by dirty folios and outside an in-progress buffered write's uncopied range,
zeroing partially dirty clusters on disk before exposing them in the runlis=
t.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 95806b76316e0..a56fa31b703a9 100644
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
Can this check whether an uncopied range is active before taking
ni->size_lock?

ntfs_file_buffered_write() routes all non-resident buffered writes through
ntfs_iomap_put_copied_folio(), so overwrites of already-allocated
IOMAP_MAPPED extents still take write_lock_irqsave(&ni->size_lock) on every
4 KiB folio even though uncopied_start =3D=3D uncopied_end =3D=3D 0.

Because size_lock shares cacheline 0 of struct big_ntfs_inode with
read-mostly fields (state, flags, vol), this bounces the cacheline on every
page and contends with readers.  Since inode_lock serializes writers,
checking uncopied_start < uncopied_end first avoids locking on overwrites.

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
Does returning true here without refreshing the validated sequence permanen=
tly
defeat the validity_cookie fast path for the rest of the delalloc mapping?

Once writeback allocates any already-copied prefix cluster of a large write,
ntfs_attr_map_cluster() bumps ni->alloc_seq.  Since validity_cookie is never
updated, every remaining 4 KiB folio falls back to size_lock and
down_read(&ni->runlist.lock) under folio lock.

Each remaining page can then stall behind writeback holding
down_write(&ni->runlist.lock) across cluster allocation and MFT updates.
Skipping the alloc_seq bump for allocations strictly before uncopied_start,
or caching the validated sequence on ntfs_inode, would preserve the fast pa=
th.

[ ... ]

> @@ -654,9 +767,22 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  	 * of a cluster that the folio does not cover has to be zeroed on disk
>  	 * before other readers can map the cluster.
>  	 */
> -	zero_new =3D ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> -		   (offset | length) & vol->cluster_size_mask;
> +	zero_new =3D (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> +		    (offset | length) & vol->cluster_size_mask) ||
> +		   ntfs_iomap_flags & NTFS_IOMAP_FLAGS_ZERO_NEW;
>  	down_write(&ni->runlist.lock);
> +	/*
> +	 * ntfs_writeback_range() checked the uncopied range under an earlier
> +	 * hold of this lock.  A write may have started since and made clusters
> +	 * of this run delalloc again, after a truncate or a hole punch.  Check
> +	 * it again now.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK) {
> +		length =3D ntfs_uncopied_limit(ni, offset, 0, offset + length,
> +					     &zero_new) - offset;
> +		max_clu_count =3D ntfs_bytes_to_cluster(vol, length +
> +						      vol->cluster_size - 1);
> +	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
>  			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);

[Severity: Medium]
Is it acceptable to perform synchronous blkdev_issue_zeroout() while holding
mrec_lock, down_write(&ni->runlist.lock), and the folio lock during writeba=
ck?

When writeback catches up to a cluster below initialized_size that a buffer=
ed
write is still copying into (on any volume with cluster_size > i_blocksize,
including 4 KiB clusters on 512-byte sectors), ntfs_uncopied_limit() sets
zero_new and ntfs_attr_map_cluster() calls ntfs_dio_zero_range().

That issues a synchronous blkdev_issue_zeroout() under exclusive mrec_lock
and runlist.lock, stalling concurrent readers, buffered writers, and sibling
named streams on the same base inode for the full storage round trip while
writing the cluster twice.

[ ... ]

> @@ -1082,17 +1211,152 @@ static int ntfs_dio_iomap_begin(struct inode *in=
ode, loff_t offset,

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
> +	ctx->dirty_index =3D folio->index;
> +	ctx->dirty_end =3D index;
> +	/* At s_maxbytes the end of the last folio does not fit in a loff_t. */
> +	return index < last ? (loff_t)index << PAGE_SHIFT : end;
> +}

[Severity: Medium]
Why walk mapping->i_pages page by page with xa_get_mark() here (and in
ntfs_writeback_cluster_end()), and scan up to 16 MiB ahead regardless of
wpc->wbc?

Each xa_get_mark() enters rcu_read_lock() and walks from the XArray root to
the leaf (up to 4,096 full descents per 16 MiB mapping), instead of using a
single XA_STATE cursor under one rcu_read_lock().

In addition, ntfs_writeback_ctx is stack-allocated per ntfs_writepages() ca=
ll
and ntfs_writeback_range() does not bound the scan by wpc->wbc->range_end or
nr_to_write, so flusher batches or narrow sync_file_range() calls on
fragmented delalloc files repeatedly rescan up to 16 MiB ahead.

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
Can these unlocked 64-bit reads of ni->initialized_size (here and in
ntfs_uncopied_limit()) and ni->allocated_size (in ntfs_writeback_range())
tear on 32-bit kernels?

ntfs_writeback_cluster_end() reads 64-bit ni->initialized_size without any
lock or READ_ONCE(), and ntfs_uncopied_limit() holds only size_lock and
runlist.lock, whereas writers such as ntfs_attr_set_initialized_size() and
ntfs_non_resident_attr_shrink() update ni->initialized_size without size_lo=
ck.

On a 32-bit kernel, a torn read across a 4 GiB boundary can observe a small=
er
initialized_size (for example 0), causing end < min(cend, init) or
cstart < ni->initialized_size to evaluate false and skipping required on-di=
sk
zeroing of a partly dirty cluster, exposing stale deleted-file data.

Similarly, ntfs_writeback_range() reads 64-bit ni->allocated_size unlocked
before computing min_t(u64, end - offset, NTFS_WRITEBACK_MAP_MAX), where a
torn value below offset wraps end - offset to a large u64 or passes a negat=
ive
length to __ntfs_write_iomap_begin().

[ ... ]

>  static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
>  		struct folio *folio, u64 offset, unsigned int len, u64 end_pos)
>  {
>  	if (offset < wpc->iomap.offset ||
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length) {
> +		struct ntfs_writeback_ctx *ctx =3D
> +			container_of(wpc, struct ntfs_writeback_ctx, wpc);
> +		struct inode *inode =3D wpc->inode;
> +		loff_t end =3D NTFS_I(inode)->allocated_size;
> +		int ntfs_iomap_flags =3D NTFS_IOMAP_FLAGS_WRITEBACK;
> +		bool zero =3D false, zero_partial, allocated;
>  		int error;
> =20
> -		error =3D __ntfs_write_iomap_begin(wpc->inode, offset,
> -				NTFS_I(wpc->inode)->allocated_size - offset,
> -				IOMAP_WRITE, &wpc->iomap,
> -				NTFS_IOMAP_FLAGS_WRITEBACK);
> +		end =3D ntfs_writeback_run_end(inode, folio, offset, len, end,
> +					     &zero_partial, &allocated);
> +		/* an allocated run is mapped whole, nothing gets allocated */
> +		if (!allocated) {
> +			end =3D offset + min_t(u64, end - offset,
> +					     NTFS_WRITEBACK_MAP_MAX);
> +			end =3D ntfs_dirty_range_end(ctx, folio, end);
> +			end =3D ntfs_writeback_cluster_end(inode, folio, offset,
> +							 end, &zero);
> +		}
> +		if (zero || zero_partial)
> +			ntfs_iomap_flags |=3D NTFS_IOMAP_FLAGS_ZERO_NEW;
> +		error =3D __ntfs_write_iomap_begin(inode, offset, end - offset,
> +						 IOMAP_WRITE, &wpc->iomap,
> +						 ntfs_iomap_flags);
>  		if (error)
>  			return error;
>  	}

[Severity: Low]
Could ntfs_writeback_run_end() populate wpc->iomap directly when the run is
already allocated (rl->lcn >=3D 0) rather than calling
__ntfs_write_iomap_begin()?

Right now every writeback mapping miss takes down_read(&ni->runlist.lock) a=
nd
searches the runlist, then unconditionally enters __ntfs_write_iomap_begin(=
),
which takes mrec_lock, down_write(&ni->runlist.lock), and
read_lock_irqsave(&ni->size_lock) even when no allocation occurs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D14
