Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298882;
	b=bnU3DD1RUQpGEeOMSeEREYbNKWAHWceN2+5OXUi9KAoKogzmq5xKrRF4oP7BvvWJGFiD
	 xCpfa+mhcg1FvHqedUCdDk7f8RM7x7ridQuyr9k102xxIMQ7ilGCJx4z1RTwXoQ/MIFms
	 Xss3D5DuI4ZkxrZRVqWfFXhOlgYH/M3Gfsw45tpter2oFDzAGSI/OyNM7JBcTs/0aoRMM
	 e/TyZonou6t04Ab5RDZp6kS19pLhCXMODMJODgK3744vnRcq787swPj/Fh2B/UqLIz36z
	 U8p8bt65WqOygFUnQFx1kdjdyvj12vJCtecIoXW6sRRZL1/XTnpp76J+Sld8A6Bmz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HEJgCfGBVYLSaS6IO/5BuZx6+qosB0UuPW0S20Cj1WI=;
	b=NPUVFvEM39DNoZxiQzdx1LjvkVHNX4qBgIgD1SEmQQCD7bjIMOfUvgohQQg9RE1YP9t3
	 o26jF/GZp9tEcssgo4rGJRVSjFi/A+7kaFZXAhtIt0A9XJGD265rptZM7uzOlmc8nqdMP
	 EiQZBR69kGXN9mFRrAlsHl2Ly/4qPlapoAJf93vuy0+9oQ81Rm5SFqMRPG3KMDzWffyow
	 dC3v48fhFABokbU+nlPhiCLx8AQyJd6/LdZNxl8OvH1vWu4rNjvGe/d8gDzwhQZQ25Oqq
	 klghYwAPlmWOQY5fYv0w5fd3Zfvw4uP3N4Wm1mU3gw1WV8tm46BznwDTys8fMoWtlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+t8KRCr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C10606A31D;
	Tue, 15 Dec 2026 01:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+t8KRCr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DE3D1F00936;
	Tue, 15 Dec 2026 01:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298882;
	bh=HEJgCfGBVYLSaS6IO/5BuZx6+qosB0UuPW0S20Cj1WI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D+t8KRCrfYU5YqWv716bANDJdkkuQjThZStkbDOxHwbNyHN7F5DPoy/cnMAARNVfL
	 kyzDeeIhRzFUJWtlxvT74dCWWZPuwJO1wY46hCFnDdzg1QMmOknmsvYzLgXSJJkJIg
	 1qFAL1Q6SWCmDVtkggmdxuXXDNRImiyZFbsbtesI1EbYhqUQdFFVFy8ZBXackcnu9u
	 hj5mgyUtEpieTNDELa+u8shGJe40BmYjZuyTl9PCJwfOtN5q5WqX5/7mPLhFIhEsGb
	 6qaBHSmv8LQtCOO7Z08ixkeLSrjlX4RtlMtgzmwQmHpaKQtc/weXcUnIZZKORzMpB+
	 nDMSN8zeTeZUg==
Message-ID: <sashiko-outbox-269795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 18/18] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-18-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-18-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:41:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: global cluster_count_lock and redundant atomics on hot
  write path
- [Low] ntfs: delalloc rollback in ntfs_cluster_alloc() double-counts
  clusters
- [Low] ntfs: redundant zero-count cluster_count_lock in
  ntfs_cluster_alloc()
--

commit 19cc8bfe3bdae388c752093ca5424980e3150c3f
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit replaces ntfs_available_clusters_count() with
ntfs_reserve_clusters() to check and reserve free clusters atomically under
a new per-volume cluster_count_lock spinlock, and updates cluster allocation
and free paths to maintain free_clusters and dirty_clusters under that lock.

> diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
> index 2fbc24e4c6410..4ec858adfbf4f 100644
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
Can this rollback path still double-count taken clusters against
vol->dirty_clusters?

CPU0 (delalloc writeback)           CPU1 (buffered write)
ntfs_cluster_alloc(is_dealloc)
  down_write(&vol->lcnbmp_lock)
  ... takes N clusters, then err
  ntfs_dec_free_clusters(vol, N)
                                    ntfs_reserve_clusters()
                                      spin_lock(&vol->cluster_count_lock)
                                      avail =3D free_clusters - dirty_clust=
ers
                                        <-- N counted twice, returns -ENOSPC
  ntfs_cluster_free_from_rl_nolock()
    ... clears bitmap folios ...
    ntfs_inc_free_clusters(vol, N)

Because a failed delalloc allocation leaves its reservation in
vol->dirty_clusters, decrementing vol->free_clusters before
ntfs_cluster_free_from_rl_nolock() finishes clearing the bitmap opens a
window where ntfs_reserve_clusters() sees available space reduced by taken
and can spuriously return -ENOSPC.

Leaving vol->free_clusters untouched during rollback, as
__ntfs_cluster_free() now does, and only subtracting unfreed clusters if
rollback fails would avoid this window.

[ ... ]

> @@ -801,6 +816,9 @@ switch_to_data1_zone:		search_zone =3D 2;
>  				vol->data1_zone_pos);
> =20
>  out_restore:
> +	/* Release what the bitmap search did not take. */
> +	if (!is_dealloc)
> +		ntfs_release_dirty_clusters(vol, count - taken);
>  	up_write(&vol->lcnbmp_lock);
>  	memalloc_nofs_restore(memalloc_flags);

[Severity: Low]
Does this unnecessarily acquire vol->cluster_count_lock on every successful
non-delalloc allocation?

In the common case where taken =3D=3D count, count - taken is 0, yet
ntfs_release_dirty_clusters() still takes vol->cluster_count_lock and runs
atomic64_sub(0) while holding vol->lcnbmp_lock for writing.

The same zero-count lock acquisition happens at out: when taken =3D=3D 0 an=
d in
__ntfs_cluster_free() for hole-only ranges.  Checking taken < count here and
returning early on !nr_clusters in the counter helpers would avoid the
redundant locking.

[ ... ]

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index c091825e2c706..823b5c1462d26 100644
> --- a/fs/ntfs/super.c
> +++ b/fs/ntfs/super.c

[ ... ]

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
concurrent buffered writes across unrelated files?

Previously, ntfs_write_simple_iomap_begin_non_resident() updated
vol->dirty_clusters locklessly after dropping ni->runlist.lock and
mrec_ni->mrec_lock.  It now acquires vol->cluster_count_lock on every hole
or end-of-file write while holding filemap_invalidate_lock, mrec_lock, and
write-locked runlist.lock, contending with all other writers and allocators
on the volume.

In addition, ntfs_reserve_clusters() and the counter helpers in volume.h
still execute locked atomic64_add() and atomic64_sub() read-modify-write
instructions inside vol->cluster_count_lock even though all writers are
serialized by the spinlock and lockless readers only call atomic64_read().

Tracking available clusters with lockless atomic64_try_cmpxchg() or
percpu_counter batching would avoid global spinlock contention on the
buffered write path; if cluster_count_lock is kept, using atomic64_set()
with atomic64_read() avoids the redundant locked atomic updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D18
