Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299801;
	b=EMzf8mZX4qGYv90usb118trufgftHzQ/GHhH/HPbT5rlssDaAV6eJ4SUAkTjTpOADEIW
	 F/3v0OSeL88Y+DZgG2L8WOxLAS2+ZBqCiiJ5MX7wODZw+6i/tkh2bqj8mrNtRddhFp7D/
	 mWvxu7hCTmun8DGFtAJIhWkM708A6p7BSzbePkX8efExLQ4Ku2O+RJI4OvBb/PMO5hTe9
	 HUGmHsQbBcjQP9GSKi5SqqkAjkn2F/qh5vy1ASKk30RriDCkTssZ1/wdADIdfnsqTwzKC
	 M8MnV87TfBu0L34CkQii8oxYucgp6yRVK7MHC9N1YfasY0NT8JX27GIjm42+hWTCcFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HwOU5460bYHBZD0+DLDw8fNwV2DUksEtBHktniTLMI0=;
	b=THRcGmxp2xDH+MTp65YSKJ4ffhYviM0FGzcyOCCU6PNJEFFDFsrezezctJNRAqDoUORM
	 YCnxga5uVUuvCnpvy379UsAy/V6Et/qjrPktg61VTSY2Cc9JfzdQZV0N3N+5i3WtmsBBZ
	 TQBrP+iU+plqxKa9KRVGbnba+bZ5iJ9q0Zh+5GqZFkk7Zc5e6YNxjqlEhiwNLwAzTNXvG
	 YvRQbtHaOlqRGVNJ7+wNGxS/oc+drqArqPqwfqfg3QpAEq8CPR0uI7n/GBNjgtiANDySx
	 mIH8IntOqRyonDqQ7ULXqOr0SRlbldhEZewGaZ/VRw86wsXglMkj90xrmJ61CbnOxzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr7MfQUk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE27606A31D;
	Tue, 15 Dec 2026 01:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr7MfQUk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4561F00936;
	Tue, 15 Dec 2026 01:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299801;
	bh=HwOU5460bYHBZD0+DLDw8fNwV2DUksEtBHktniTLMI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cr7MfQUk9rTdydMHtyR8PiI8xy65iypiLT08ztMKT8/j7qCtEPIV5nDHSewEKNxg2
	 WT8ZDocj8nUVhGMySDWIH5+wSTMXvlk9Kj8HkilbJ79iNwJtzbKIfxi/i6MqaIVLd5
	 dq+h3JsHA6RXgygiqYDUXAarfsgZk9YCAvozcL7QCrOgLGfuZd4P5b7jdrvICVASaS
	 UlUi1sno+cj6l3Mqa/v3z1YqXqEot38c7tC2To6yzDv1IV8AhamB6OtBz95i/R9WMm
	 g0R1HQlxjfRfj83UpPYnpoEHl5uAkyFGl7H1TQpIqDvR+89WxSQbggKdAUgoH6blya
	 UfSvSIjOPlEnA==
Message-ID: <sashiko-outbox-269804@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 14/18] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-14-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-14-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:56:40 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ntfs: stale ctx->dirty_end in ntfs_dirty_range_end() skips
  cluster zeroing
- [Medium] ntfs: unconditional per-folio size_lock in put_folio() on
  buffered writes
- [Medium] ntfs: per-page xa_get_mark() walks and 16 MiB rescans across
  writepages calls
- [Medium] ntfs: TOCTOU in writeback scan allocates unzeroed delalloc
  cluster
- [Medium] ntfs: unsynchronized 64-bit ni->initialized_size reads in
  writeback can tear
- [Medium] ntfs: ntfs_iomap_valid() permanently loses validity_cookie
  fast path
--

commit 43255c339feacc996f5f4d16ad0f1887dda59efb
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit limits writeback delalloc cluster allocation to ranges covered
by dirty folios, tracks the uncopied byte range of an in-flight buffered
write on ntfs_inode, and zeroes partially dirty clusters on disk before
mapping them.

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
Does this need to take write_lock_irqsave(&ni->size_lock) unconditionally on
every copied folio?

Because ntfs_file_buffered_write() uses ntfs_iomap_copy_ops for all
non-resident writes and ntfs only uses order-0 folios, overwrites of
IOMAP_MAPPED extents acquire this exclusive IRQ-disabling lock every 4 KiB
even when uncopied_start =3D=3D uncopied_end.

size_lock shares the first cacheline of struct ntfs_inode with hot
read-mostly fields such as state, flags, mft_no and vol.  Checking
ni->uncopied_start < ni->uncopied_end before taking size_lock (serialized by
the inode lock) would skip the lock on mapped overwrites.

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
Does returning true here permanently defeat the validity_cookie fast path f=
or
the rest of the delalloc mapping?

When concurrent writeback allocates already-copied prefix clusters of a lar=
ge
buffered write, ntfs_attr_map_cluster() increments ni->alloc_seq.  Because
iomap is const and no validated sequence is cached on ntfs_inode, every
remaining 4 KiB folio fails the validity_cookie check.

Each remaining folio then takes size_lock and down_read(&ni->runlist.lock) =
to
walk the runlist, stalling the writer while writeback holds runlist.lock for
writing.  Caching the validated alloc_seq on ntfs_inode would preserve the
fast path for the remaining folios.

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
Can a hole punch and a short write between ntfs_writeback_range() and
down_write(&ni->runlist.lock) leave this allocating an unzeroed cluster?

With cluster_size > PAGE_SIZE (for example 64 KiB) and clusters 0..1 initia=
lly
all dirty below initialized_size:

CPU0 (writeback, folio 0 locked)    CPU1
ntfs_writeback_range()
  end =3D 128 KiB, zero =3D false
                                    fallocate(PUNCH_HOLE, 64 KiB, 64 KiB)
                                      evicts cluster 1, makes it LCN_HOLE
                                    pwrite(64 KiB, 64 KiB) hits bad user pa=
ge
                                      copies 4 KiB into folio 16
                                    ntfs_write_delalloc_release()
                                      ntfs_dirty_cluster_tail() -> -ENOMEM
                                    ntfs_set_uncopied(ni, 0, 0)
down_write(&ni->runlist.lock)
  ntfs_uncopied_limit() -> no-op
  ntfs_attr_map_cluster(..., false) <-- allocates cluster 1 unzeroed

Because ntfs_write_da_iomap_begin_non_resident() only re-checks
ntfs_uncopied_limit() and does not re-verify dirty-folio coverage under
runlist.lock, cluster 1 is mapped without zeroing its missing tail folios,
permanently exposing up to 60 KiB of stale disk data to readers.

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

[Severity: High]
Can fast-forwarding index to a stale ctx->dirty_end skip on-disk zeroing of=
 a
partially dirty multi-page cluster?

Suppose cluster_size is 64 KiB and clusters 0..2 (folios 0..47) are all dir=
ty
below initialized_size (192 KiB).  Writeback caches ctx->dirty_end =3D 48 w=
hile
mapping folio 0, gets a 1-cluster short allocation for cluster 0, and moves=
 on:

CPU0 (writeback)                     CPU1
folio 0: ctx->dirty_end =3D 48
short alloc: cluster 0 submitted
                                     fallocate(PUNCH_HOLE, 64 KiB, 128 KiB)
                                       evicts folios 16..47 (LCN_HOLE)
                                     pwrite(64 KiB, 68 KiB)
                                       marks clusters 1..2 LCN_DELALLOC
                                       ntfs_set_uncopied(ni, 64 KiB, 132 Ki=
B)
                                       ntfs_zero_new_cluster(inode, 2)
                                         dirties & unlocks folio 32
locks dirty folio 32 (offset 128 KiB)
  ntfs_uncopied_limit() -> no-op
  ntfs_dirty_range_end()
    jumps index 33 -> 48             <-- skips clean/absent folios 33..47
  ntfs_writeback_cluster_end()
    end =3D=3D 192 KiB -> *zero =3D false
  ntfs_attr_map_cluster(..., false)  <-- allocates cluster 2 unzeroed
                                         ntfs_zero_range() fails (-ENOMEM)
                                         drops folio 32; cluster 2 mapped

Because offset >=3D cstart + cs and dirty_end =3D=3D 0, ntfs_uncopied_limit=
()
neither clamps end nor sets *zero.  When ntfs_zero_range() then fails with
-ENOMEM, ntfs_zero_new_cluster() drops folio 32 while cluster 2 stays mappe=
d,
permanently exposing up to 64 KiB of stale disk data to readers.

The same skip also happens when uncopied_start =3D=3D cstart during first-c=
luster
zeroing, or after a short write fails ntfs_dirty_cluster_tail().

> +	while (index < last &&
> +	       xa_get_mark(&mapping->i_pages, index, PAGECACHE_TAG_DIRTY))
> +		index++;
> +	ctx->dirty_index =3D folio->index;
> +	ctx->dirty_end =3D index;
> +	return min_t(loff_t, (loff_t)index << PAGE_SHIFT, end);
> +}

[Severity: Medium]
Does calling xa_get_mark() per page here (and in ntfs_writeback_cluster_end=
())
add avoidable XArray traversal overhead during writeback?

Each xa_get_mark() enters rcu_read_lock() and walks the XArray from the root
down to the leaf, up to 4,096 times per 16 MiB mapping instead of using a
single XA_STATE cursor under one RCU read lock.

In addition, ntfs_writeback_ctx is stack-allocated per ntfs_writepages() ca=
ll
and ntfs_writeback_range() does not bound the lookahead by wbc->range_end or
wbc->nr_to_write, so fragmented delalloc files rescan up to 16 MiB on every
flusher batch or narrow sync_file_range() call.

[ ... ]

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
Is this unlocked 64-bit read of ni->initialized_size safe against concurrent
updates?

ntfs_writeback_cluster_end() reads ni->initialized_size without holding
size_lock or mrec_lock, and ntfs_uncopied_limit() reads it under size_lock
while mutators in fs/ntfs/attrib.c such as ntfs_attr_set_initialized_size()
and ntfs_non_resident_attr_shrink() update it without taking size_lock.

This is a data race on all architectures, and on 32-bit kernels a torn read
across a 4 GiB boundary can observe a smaller value, skip required cluster
zeroing, and expose stale disk data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D14
