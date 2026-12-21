Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838323;
	b=cMsUBJh/1O3F05t9k28mMM8ZANQE03y2/OSVjH37695B8vC8UbFdrrxoObJHLTQeqDw8
	 5mQoEGjdDIXI+faoUBZdkcC/ZayPqrkjJWb//mMAsNaKTsqk1teWKVH2wtBCb0xSVqPdz
	 2IaATlKUztoBS+PETYPNl7mWYG1YEOqUXz7nzHWwy/GAVC8iCPRPRAYNHRKIsqE0XFmEs
	 AXlLy/HiuolYvuw3uoji/hD81kPlSTEWOMebNJpDaIBqyESwGeJzz47eKprDKgnjngkPH
	 TygYGCA5PjFGCjR3oDlXsUIN4dfAzdkKHS4YySsAL6gB4SDEeJEzNRXDFO4+Kv/FAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+mLCCrFNX/ft2Mdz5Be1CoIZCTout6+9RqijpOpjbtI=;
	b=Z/9rA2HEcRoiKRIlPI/jI55nMf84bWSzJAPVWL+hgYXIE8xIdVEqtTgNRzxT3At1t0rQ
	 gp2H0h3aNH/qbEQe3IQ0U7e6wlauyYoN+l5fQZCudh2zpJP4MJ4xzE9vpZWFQL9wxEqVS
	 +Fd5PxIJ8f9i8eC8lDOhGsr9NmMB2Q3Z35dTqMh/Gzi1oHEbN+gQ8hTMh9+DtiCiCgxyk
	 0MbUG20axVm28cuzCj67PLcqfhNBIcp+08bbpw5dw/Z+hQzStO7bJbfzfturWJzZZxx7f
	 dAlAK1dHya/nQhhAlHti5b99Efo4C4D1MjO80K6qyWqfzIyHnOklMDVEW/7bTd0+0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5IryxTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA7D606A335;
	Mon, 21 Dec 2026 07:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C5IryxTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013EF1F000DA;
	Mon, 21 Dec 2026 07:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838323;
	bh=+mLCCrFNX/ft2Mdz5Be1CoIZCTout6+9RqijpOpjbtI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C5IryxTHCECkLR0JKBeebF5E96uONbdQ3ScYulZNy07XAY9sroEK6B39o+kVOhBTo
	 7f5Xg1AkFlOqXGAda63wrLzNyADtJ+RbG1GL8mmTPRKyrF8VCKh5C0ItYm5w24GoSp
	 exd+5b6NRjp92hAnAwa90EpWpA6xpkCvvxBeXVNDaXZXZ4KvfjaV+7ksyx6Eq0rIBS
	 7gGqEJ3IYRMID7qIST5A0TwPbQcx3fDjnaEtiI+kT7tqzVt/eZfNRg8t7VuQEm9ndT
	 Z6NOE0yh9yEpF/+d+SPfAsfWq474rDmtA41DCPOxsgAe/+lmdnodCR5HxeM+2aNWiy
	 s8UZAmtFy+0Sg==
Message-ID: <sashiko-outbox-281104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 18/20] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-18-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-18-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:32:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: global cluster_count_lock and redundant atomics on hot
  write path
- [Low] ntfs: zero-count cluster_count_lock acquisitions under
  lcnbmp_lock
--

commit 75ebf8a99547cfd9114af040e98ed921e14c8966
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit replaces ntfs_available_clusters_count() with
ntfs_reserve_clusters() and serializes updates to vol->free_clusters and
vol->dirty_clusters under a new vol->cluster_count_lock spinlock so
concurrent writers and allocators cannot over-reserve free clusters.

[ ... ]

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
Can ntfs_cluster_alloc() skip acquiring vol->cluster_count_lock here when
taken is zero?

When the bitmap search fails before taking any cluster, this still takes
vol->cluster_count_lock under vol->lcnbmp_lock for a zero count.  The same
happens in __ntfs_cluster_free() and ntfs_cluster_free_from_rl_nolock()
when freeing a hole-only range with zero allocated clusters.

Returning early on a zero count in the shared helpers in fs/ntfs/volume.h
(or guarding taken > 0 here) would avoid these no-op lock acquisitions.

[ ... ]

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index 71c62314c2267..50ff7adce4277 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c

[ ... ]

> @@ -2408,27 +2411,41 @@ s64 get_nr_free_clusters(struct ntfs_volume *vol)
>  	return nr_free;
>  }
> =20
> -/*
> - * @nr_clusters is the number of clusters requested for allocation.
> +/**
> + * ntfs_reserve_clusters - reserve free clusters
> + * @vol:	volume to reserve on
> + * @nr_clusters: number of clusters wanted
> + * @partial:	reserve fewer clusters when not @nr_clusters are free
>   *
> - * Return the number of clusters available for allocation within
> - * the range of @nr_clusters, which is counts that considered
> - * for delayed allocation.
> + * Add @nr_clusters to the clusters reserved on @vol if that many are fr=
ee
> + * and not reserved yet. The check and the update are one step under
> + * cluster_count_lock, and every allocation reserves its clusters before
> + * it takes them from the bitmap, so no two callers can reserve the same
> + * free clusters. ntfs_release_dirty_clusters() drops the reservation, a=
nd
> + * ntfs_take_reserved_clusters() turns it into an allocation.
> + *
> + * Return: the number of clusters reserved, at least 1, or -ENOSPC.
>   */
> -s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_cluste=
rs)
> +s64 ntfs_reserve_clusters(struct ntfs_volume *vol, s64 nr_clusters,
> +			  bool partial)
>  {
> -	s64 free_clusters;
> +	s64 avail;
> =20
> -	/* wait event */
>  	if (!NVolFreeClusterKnown(vol))
>  		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
> =20
> -	free_clusters =3D atomic64_read(&vol->free_clusters) -
> +	spin_lock(&vol->cluster_count_lock);
> +	avail =3D atomic64_read(&vol->free_clusters) -
>  		atomic64_read(&vol->dirty_clusters);
> -	if (free_clusters <=3D 0)
> -		return -ENOSPC;
> -	else if (free_clusters < nr_clusters)
> -		nr_clusters =3D free_clusters;
> +	if (avail < nr_clusters) {
> +		if (!partial || avail <=3D 0) {
> +			spin_unlock(&vol->cluster_count_lock);
> +			return -ENOSPC;
> +		}
> +		nr_clusters =3D avail;
> +	}
> +	atomic64_add(nr_clusters, &vol->dirty_clusters);
> +	spin_unlock(&vol->cluster_count_lock);
> =20
>  	return nr_clusters;
>  }

[Severity: Medium]
Will taking the volume-wide vol->cluster_count_lock here serialize
concurrent buffered writes across independent files?

ntfs_write_simple_iomap_begin_non_resident() calls ntfs_reserve_clusters()
on every hole or extending write while holding filemap_invalidate_lock,
mrec_lock, and write-locked runlist.lock, turning a previously lockless
reservation path into a single per-volume spinlock.

Because all writers now hold vol->cluster_count_lock, the locked
atomic64_add() here and the atomic64_add()/atomic64_sub() calls in the
fs/ntfs/volume.h helpers (such as ntfs_take_reserved_clusters()) can be
plain atomic64_set() stores using the already-read values.

Partial contiguous allocations in ntfs_cluster_alloc() also take
vol->cluster_count_lock twice under vol->lcnbmp_lock, and
ntfs_mft_bitmap_extend_allocation_nolock() takes it twice in five lines
under vol->lcnbmp_lock and folio_lock(); both could use one lock section.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D18
