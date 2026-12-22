Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901680;
	b=ZqLEYxkiOCR39c2074O76+wfoPJ3/yk85JRXybatXB1DEFyNPhRASpb5n+y5vm6xhe2G
	 NUbsXEm2VrPkq23ucj4mcJD6Y+mXb2dwTy44jZWB46IZde8BTiZd6HQ+wYdQ6zyeQTx/L
	 Ss7EXl102mQjDlGzqtAK+nLqA7fUd5NrCnda77t64szLowFZv1uPHry55pq19yr5wxBTE
	 uzUSfhy6Ubr525xI2XWdIwEgRtxfmuP+gSY9ZGPmtJJ6AMGAs8LFwgBOeja2J4BwLzjaG
	 6svLeIM9dS3QOBVKdDhDI5iD2dcQ4sh1hOIGl9RTIKyo249R4frjtlvDtYFgUFWWfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/HwC/p4qQDiIE/wNx1wswL4vb0pQ6V6lRMvXDJj9EEc=;
	b=SxBJLWk9JpfxmCIZ4vwu5u55T5VjJkoVWB6e8NRDHNL8pjHuFyHVmsvQDxb7ybd6O5Yy
	 +hEtIqovV7spXH4uIn8QXGcnop4FFYrTpVxYSsE6ya6P0a1N9R8wfvvyl0qb+wXgnanQ6
	 Ve3dM8ZQ7Zg5oCCs+FGEyIkiKz8Lzaig5vU9hvHHDky9Ug/mHvCcpO+fY0BcadBkYM8Es
	 paeyTN5D9KdWBB5UmSPmfo12yiDKvp9eTKVi0RhpmmyFCvdoe70oyAETpIyCQmDWKhwMF
	 1Y/GJiYeqz/uRewKE2G8T4EBHkySyO6FTb+A1dKtl9q9qp/52mC/ymkumz32hyOFgfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY+KL6DJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43A38606A31A;
	Tue, 22 Dec 2026 01:07:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY+KL6DJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC371F000D9;
	Tue, 22 Dec 2026 01:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797901679;
	bh=/HwC/p4qQDiIE/wNx1wswL4vb0pQ6V6lRMvXDJj9EEc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XY+KL6DJnFllHp0/CgM8mEvdg779ZheZyjIsk77+d/DfaU0y5qwXr5c8eUSl6WztF
	 dDlSS9sSXG748jS7SGCe91H9hp/+ovrdf0c8M3ZL5qavSrPau6bE7eLPgnd42M9GzA
	 RhrW53IP8Ib9HoGBA2W1TXam3W/uH4ZQM42Ju0tUgFL4g61ypnr9yLAKE8RroNT8+y
	 AJHlQ4SK5kX+BQkcusqb+B1yMr3wgvhyDXFPxOJ5ID60OLbZ5tMADYUzvu68EDStgR
	 aRCaBJ8k+tYd0D900IEXMKeN0Uf92OvUQpr9z65/ys+sH8y+kkoGi6YBi8FjYLGN/c
	 +KKGit6tbSI5A==
Message-ID: <sashiko-outbox-283592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 14/22] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-14-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-14-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 01:07:59 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] ntfs: 64-bit size data race in writeback with writers
  omitting size_lock
- [Medium] ntfs: unconditional per-folio size_lock in
  ntfs_iomap_put_folio_non_resident()
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
- [Medium] ntfs: per-page xa_get_mark() walks and 16 MiB rescans during
  writeback
- [Low] ntfs: 16 MiB writeback cap splits contiguous delalloc
  allocations
- [Low] ntfs: redundant runlist and size_lock locking on writeback
  mapping misses
--

commit 714dcaa4f7cdad8fcf23b247509f881fbff2e942
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit tracks the uncopied range of an in-progress buffered write on
ntfs_inode and bounds writeback mappings of delalloc runs to dirty folios
and copied clusters, zeroing partially dirty clusters on disk when needed.
It also skips already-copied clusters in ntfs_iomap_valid() so writeback
allocating them does not invalidate the rest of the buffered write mapping.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 95806b76316e0..adbc593f4cc02 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> +static loff_t ntfs_uncopied_limit(struct ntfs_inode *ni, loff_t offset,
> +				  loff_t dirty_end, loff_t end, bool *zero)
> +{
> +	u32 cs =3D ni->vol->cluster_size;
> +	unsigned long flags;
> +	loff_t cstart;
> +
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	if (ni->uncopied_start >=3D ni->uncopied_end ||
> +	    offset >=3D ni->uncopied_end)
> +		goto out;
> +	cstart =3D round_down(ni->uncopied_start, cs);
> +	if (offset < cstart) {
> +		end =3D min(end, cstart);
> +		goto out;
> +	}
> +	if (dirty_end)
> +		end =3D min(end, dirty_end);
> +	if (ni->uncopied_start !=3D cstart && offset < cstart + cs) {
> +		end =3D min(end, cstart + cs);
> +		if (cs > i_blocksize(VFS_I(ni)) &&
> +		    cstart < ni->initialized_size)
> +			*zero =3D true;
> +	}
> +out:
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	return end;
> +}

[Severity: Medium]
Does reading ni->initialized_size here (and ni->initialized_size and
ni->allocated_size in ntfs_writeback_cluster_end() and
ntfs_writeback_range()) race with writers that do not hold ni->size_lock?

Mutators such as ntfs_attr_set_initialized_size(),
ntfs_non_resident_attr_shrink(), ntfs_non_resident_attr_expand(), and
ntfs_trim_prealloc() update these 64-bit fields under mrec_lock without
acquiring ni->size_lock, while writeback holds size_lock without mrec_lock:

CPU0 (writeback)                  CPU1 (extend / shrink)
ntfs_writeback_run_end()          ntfs_attr_set_initialized_size()
  down_read(&ni->runlist.lock)      mutex_lock(&mrec_ni->mrec_lock)
  ntfs_uncopied_limit()
    read_lock_irqsave(&size_lock)
    cstart < ni->initialized_size   ni->initialized_size =3D new_size
      <-- data race / 32-bit tear

On 32-bit kernels, a torn 64-bit read across a 4 GiB boundary can observe a
smaller initialized_size and skip on-disk zeroing of a partially dirty
cluster, exposing stale data, or observe a torn allocated_size below offset
so end - offset wraps in ntfs_writeback_range().  Taking ni->size_lock
around those writer updates would close the race.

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
Can this skip taking ni->size_lock when no uncopied delalloc range is activ=
e?

Routing ntfs_file_buffered_write() through ntfs_iomap_copy_ops acquires and
releases the IRQ-disabling exclusive ni->size_lock on every 4 KiB folio
(262,144 times per GiB), including overwrites of already-allocated
IOMAP_MAPPED extents where uncopied_start =3D=3D uncopied_end =3D=3D 0.  Be=
cause
size_lock sits at byte 0 of struct ntfs_inode alongside hot read-mostly
fields, this dirties cacheline 0 on every written page and contends with
concurrent size_lock readers.  Since the exclusive inode lock serializes all
writers of uncopied_start and uncopied_end, checking
ni->uncopied_start < ni->uncopied_end before taking size_lock would avoid
locking on mapped overwrites.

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

[Severity: Medium]
Once concurrent writeback allocates an already-copied prefix cluster and
ntfs_attr_map_cluster() bumps ni->alloc_seq, does ntfs_iomap_valid()
permanently lose its validity_cookie fast path for the rest of the mapping?

Because ntfs_iomap_valid() returns true without updating any cached
validated sequence (and iomap is const), every remaining 4 KiB folio of a
large buffered write into a hole falls back to acquiring ni->size_lock and
down_read(&ni->runlist.lock) under folio lock and walking the runlist,
contending with writeback holding down_write(&ni->runlist.lock).  Skipping
the alloc_seq bump when writeback only allocates clusters strictly before
round_down(ni->uncopied_start, vol->cluster_size) would keep the fast path
working.

[ ... ]

> +static loff_t ntfs_writeback_run_end(struct inode *inode, struct folio *=
folio,
> +				     loff_t offset, unsigned int len,
> +				     loff_t end, bool *zero, bool *allocated)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *rl;
> +
> +	*zero =3D false;
> +	*allocated =3D false;
> +	down_read(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist,
> +					 ntfs_bytes_to_cluster(vol, offset));
> +	if (!IS_ERR(rl) && rl->length) {
> +		end =3D min_t(loff_t, end,
> +			    ntfs_cluster_to_bytes(vol, rl->vcn + rl->length));
> +		*allocated =3D rl->lcn >=3D 0;
> +		if (rl->lcn =3D=3D LCN_DELALLOC) {
> +			loff_t dirty_end =3D 0;
> +
> +			if (vol->cluster_size < folio_size(folio))
> +				dirty_end =3D offset + len;
> +			end =3D ntfs_uncopied_limit(ni, offset, dirty_end, end,
> +						  zero);
> +		}
> +	}
> +	up_read(&ni->runlist.lock);
> +	return end;
> +}

[Severity: Low]
Does ntfs_writeback_run_end() do redundant locking and lookups for
already-allocated runs?

On every writeback mapping miss, this acquires down_read(&ni->runlist.lock),
finds rl with rl->lcn >=3D 0, and drops the lock, after which
ntfs_writeback_range() unconditionally calls __ntfs_write_iomap_begin() ->
ntfs_write_da_iomap_begin_non_resident().  That takes mrec_lock,
down_write(&ni->runlist.lock), and read_lock_irqsave(&ni->size_lock) via
ntfs_uncopied_limit(), and repeats the MFT and runlist lookups even though
the extent was already mapped.  Populating wpc->iomap directly here when
rl->lcn >=3D 0 would avoid the second pass on fragmented files and narrow
range flushes.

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
Can this loop (and the similar one in ntfs_writeback_cluster_end()) use a
single XA_STATE walk instead of calling xa_get_mark() per page?

Each xa_get_mark() call enters rcu_read_lock() and traverses the XArray from
the root to the leaf, doing up to 4,096 full walks per 16 MiB mapping.  In
addition, struct ntfs_writeback_ctx is stack-allocated per ntfs_writepages()
call while ntfs_writeback_range() does not clamp end by wpc->wbc->range_end
or wpc->wbc->nr_to_write, so flusher batches and narrow sync_file_range()
calls on fragmented delalloc files repeatedly rescan up to 16 MiB.

[ ... ]

> +		/* an allocated run is mapped whole, nothing gets allocated */
> +		if (!allocated) {
> +			end =3D offset + min_t(u64, end - offset,
> +					     NTFS_WRITEBACK_MAP_MAX);
> +			end =3D ntfs_dirty_range_end(ctx, folio, end);
> +			end =3D ntfs_writeback_cluster_end(inode, folio, offset,
> +							 end, &zero);
> +		}

[Severity: Low]
Does clamping unallocated writeback mappings to NTFS_WRITEBACK_MAP_MAX
(16 MiB) regress large contiguous delalloc allocations?

A 1 GiB contiguous delalloc run is split into 64 ntfs_attr_map_cluster()
calls instead of one, repeating mrec_lock and down_write(&ni->runlist.lock),
duplicating the entire runlist with kmemdup() on each chunk, and rewriting
the full mapping pairs from VCN 0 to the MFT on every 16 MiB chunk when
volume free space is at or below 5%.  Because ctx->dirty_end already avoids
quadratic rescans within a ntfs_writepages() pass, this fixed 16 MiB cap
penalizes large sequential writes on low-free-space volumes or files with
large runlists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D14
