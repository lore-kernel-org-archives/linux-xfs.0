Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843021;
	b=5idRTMFr1ePew7NOrbbGcdhVngXLo+hzP6SFueDZ76FhwxGX0XPjy5ajUhAj/uADl2/Y
	 skDOAvhKW21ekCfEjWz9gN/yxSVDtq8cjxSVhH/aGIMm3MUumvPeIj8rnvboDL+LiJdJt
	 md3o48Pbe8XQw+knzauzuQ8yQFdxTKgIfzbCteIqso/QBUbKiS41ORsnnX4+0UKnFfeBa
	 WBtcjL3K740cmbAqgbtM0Ba+pGKGIvqK2LMJKTe5t+Zh3yL1OlHriKjtqAeDuLenXnGkI
	 tOzYhG7gvjWRAHUZL4b48kBkcr0RkLZ64UZsjiDy1vPUrnYBTI/ytlWNBTa6rWqFgTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843021;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cKU6HMImQfCdAL45TyRYksdBobUs0i/CXL2hKFtRjW8=;
	b=4wl9Y56WaHouN8lY1dcyeOthOmaON4pYEXy53hfV5ow3aVaxx9SjN0vK/0Ny38W4uAx9
	 HnudKs69y0eCiNod5MvxU1FmabHHucFC4JSyg/KyRcTRqZ9cW5WV+zc08mhaX2pwgVyLp
	 2+VhP11Rc9tEYdKSdhnwbKeTwwevpfaGWMtGCvjQovMNYDSf5vNG3R/yPiQBYZgTMHPjJ
	 XOTKptC1XjdV8V12MT/pdrbN2o0VM3G19PLSpjC6mvYd/DsBU9DyY5ZN+ACGUmQdp5Aly
	 tkVKeUPGrnox9srF6lprcO7Bgv6kog7JMrd/iXFWMUChcltPkPP4O+RjDelWuLYvOkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir4x3BOA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597E1606A31A;
	Mon, 21 Dec 2026 08:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir4x3BOA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D681A1F000D9;
	Mon, 21 Dec 2026 08:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843021;
	bh=cKU6HMImQfCdAL45TyRYksdBobUs0i/CXL2hKFtRjW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ir4x3BOAG69+SPAKmSnqWEHxd23C7DMc9QlLV0186t9DnEJJotqmsJOMNXWcaMOgw
	 4IjWCr+r2fjKEE9hoCnt2uY2Uywenku/kZHVfq+z7emKoydZBO54XamT8PVFCW41h0
	 C3qp2UjBQyNTBgr97QaaWMKqd94WPioLQzLBeKKLiEYYWjjVXlROP9xNIMPBwy7ozB
	 S6XlhZhJVNJRA/GXwHgy26tkTn413eJ48rT2SQ6ywAbsJVqxDGWhzKYvLp5t8zK6To
	 cKb/lnGyKjobWyIXSZG8/JpheuDsu0J2nu2qRT1jsP1AyZa83cYk7B8EAUHC5QR+nY
	 eirW9Fwo4mXUw==
Message-ID: <sashiko-outbox-281271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 18/21] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-18-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-18-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:50:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: global cluster_count_lock contention, redundant
  atomics, split locks
- [Low] ntfs: delalloc error rollback in ntfs_cluster_alloc()
  double-counts clusters
--

commit 06b21e40c7c279f83b22f11965faebd67569777b
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit replaces ntfs_available_clusters_count() with
ntfs_reserve_clusters() and serializes updates to vol->free_clusters and
vol->dirty_clusters under a new cluster_count_lock spinlock.  It also
updates cluster allocation, MFT bitmap extension, and cluster free rollback
to reserve and account for clusters atomically.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 2fbc24e4c6410..d2ece29357f97 100644
> --- a/fs/ntfs/lcnalloc.c
> +++ b/fs/ntfs/lcnalloc.c

[ ... ]

> @@ -749,6 +755,17 @@ switch_to_data1_zone:		search_zone =3D 2;
>  	ntfs_debug("After outer while loop.");
>  out:
>  	ntfs_debug("At out.");
> +	/*
> +	 * Count what the bitmap search took in one step, after it: lowering
> +	 * the free clusters cluster by cluster would make an allocation that
> +	 * reserves meanwhile see the delalloc clusters of this one twice.
> +	 * A failed delalloc allocation keeps its reservation, and the
> +	 * rollback below adds the clusters to the free ones again.
> +	 */
> +	if (is_dealloc && err)
> +		ntfs_dec_free_clusters(vol, taken);
> +	else
> +		ntfs_take_reserved_clusters(vol, taken);

[Severity: Low]
Does this ntfs_dec_free_clusters() call double-count the taken clusters
while rollback runs?

When is_dealloc is true and the bitmap search fails after allocating some
clusters (for example on -EIO or -ENOMEM from ntfs_read_metadata_folio()),
those clusters are still reserved in vol->dirty_clusters.  Decrementing
vol->free_clusters before ntfs_cluster_free_from_rl_nolock() clears the
bitmap folios and calls ntfs_inc_free_clusters() lowers free_clusters minus
dirty_clusters by taken across sleeping folio I/O:

CPU0                                  CPU1
ntfs_cluster_alloc(is_dealloc=3Dtrue)
  ... (taken > 0, hits err)
  ntfs_dec_free_clusters(vol, taken)
  ntfs_cluster_free_from_rl_nolock()
    ... (clears bitmap folios)
                                      ntfs_reserve_clusters()
                                        avail =3D free - dirty
                                        return -ENOSPC  <-- spurious
    ntfs_inc_free_clusters(vol, ...)

Because ntfs_reserve_clusters() does not take vol->lcnbmp_lock, a concurrent
reservation during that rollback window can fail spuriously with -ENOSPC.
Leaving vol->free_clusters unchanged for clusters cleared by rollback and
only decrementing any clusters that fail to roll back would avoid the dip.

[ ... ]

> diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
> index ed5c0ccb9cd9f..1bf80054f0f56 100644
> --- a/fs/ntfs/volume.h
> +++ b/fs/ntfs/volume.h
> @@ -163,6 +165,7 @@ struct ntfs_volume {
>  	atomic64_t free_clusters;
>  	atomic64_t free_mft_records;
>  	atomic64_t dirty_clusters;
> +	spinlock_t cluster_count_lock;	/* free_clusters, dirty_clusters */
>  	u8 sparse_compression_unit;
>  	unsigned int *lcn_empty_bits_per_page;
>  	struct work_struct precalc_work;

[ ... ]

> +static inline void ntfs_take_reserved_clusters(struct ntfs_volume *vol,
> +					       s64 nr_clusters)
> +{
> +	spin_lock(&vol->cluster_count_lock);
> +	atomic64_sub(nr_clusters, &vol->free_clusters);
> +	if (atomic64_read(&vol->dirty_clusters) < nr_clusters)
> +		atomic64_set(&vol->dirty_clusters, 0);
> +	else
> +		atomic64_sub(nr_clusters, &vol->dirty_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
> +}

[Severity: Medium]
Will the volume-wide vol->cluster_count_lock become a scalability bottleneck
for concurrent buffered writes across unrelated files?

ntfs_write_simple_iomap_begin_non_resident() now takes cluster_count_lock on
every buffered write into a hole or past EOF while holding
filemap_invalidate_lock, mrec_ni->mrec_lock, and write-locked
ni->runlist.lock, serializing independent writers that previously used
lockless atomic updates.  Using a percpu_counter for the common non-ENOSPC
fast path could avoid taking a global spinlock on every write.

Since all writers to vol->free_clusters and vol->dirty_clusters now hold
cluster_count_lock, the locked atomic64_add() and atomic64_sub() RMWs inside
ntfs_reserve_clusters(), ntfs_take_reserved_clusters(), and the other
counter helpers could also use non-RMW atomic64_set() updates instead.

On partial contiguous non-delalloc allocations (taken < count),
ntfs_cluster_alloc() takes cluster_count_lock twice under vol->lcnbmp_lock
(in ntfs_take_reserved_clusters() and ntfs_release_dirty_clusters()), and
ntfs_mft_bitmap_extend_allocation_nolock() similarly takes it twice in five
lines while holding lcnbmp_lock and folio_lock(folio).

Placing cluster_count_lock next to free_mft_records and
lcn_empty_bits_per_page in struct ntfs_volume without cacheline isolation
also introduces false sharing between buffered writes, MFT record updates,
and bitmap scans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D18
