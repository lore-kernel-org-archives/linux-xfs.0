Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960215;
	b=wen7GMg6+IBxBXOOt3uJxM1jIslH9U/3hCakyfDtE/BN97LfoKjzBlsRBk3Vw/8ca71t
	 CTPP8qxMCQ2vrVZZwV7KlbO9YJ6CVzwNm3yJ2KmAH1jgMvw7PXSdbL5PNcRda/qmVeOP/
	 eF8kWJlzxkTvrPAF60I6INeE/BynUcFNpPEp3hNjW8yy7ry85pUUq1u1wnf2e95t16DJf
	 jGGUuI4uMRyevIXBZYPpZGKIQT3ZQuCVGrkpyrOvA8BxiknxOkvPHdxxVCTKJxxRWNfep
	 dZqthwzNlbNEpNyjUQ6l5T/27lcXynQHhYwvCEB1XJHwlINoMNcKlNHICtLY2cjhZ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960215;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8jy95SXOS8NVNa4xLc1Oiw9PaKeQX818dMzEYar2MoQ=;
	b=ZYfBA5CP3Kjx1Y8DrCGZ+gAlvtoAUl6I9zXWboYxJy9CPnCyjh8cx2CHMuJcUVVXduLk
	 5hNWfS+DqkB2MQF6IpUiOLptjpVodJzI4MZQerkVqJBQY07w9DIVC3Lrbf6ZiI92/XMNF
	 bD/L4EEGbhu5n9e4hLoL2umj4pU49AM6FmjMgvdv+feF8WDK/CDu6AaNLqqB8x3hwFX5i
	 gR5GO5GT8f6LseMgl/ADbx2GUoqthgmHQ+O4gMhhw8Zwta6zDq2wqq8yIIHm/BAnB4K3U
	 ag4pmBp+uguq6yS781xY6M15eYKRlzbC3WG/8SMDfh7VvMuo8R7IhyCqtFV0YJ3N01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPaPNii2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA094606A31A;
	Tue, 22 Dec 2026 17:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPaPNii2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98CDE1F000DA;
	Tue, 22 Dec 2026 17:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960215;
	bh=8jy95SXOS8NVNa4xLc1Oiw9PaKeQX818dMzEYar2MoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPaPNii2ezhCpgoAifw8qs0DDzp/aB0WFVvfasu+k7FTghsFSywPO5qCBfLy6RfMo
	 1A0/tZRQBhCfwkyYYVfmqauRx6LQavdo8nuG+wTZtOewkp8KHT7o9ALqUDpCVygQ1F
	 aUw2iWFRa9GZQa0lzHn8yvy7H9jGv4x+a3CZd0tDA5rnD2kXnfqwxO1UuMU83zWQ/q
	 cqpariSgiq4GJz5aFO/yUpRwHdV9k/aGr4+3S9oTniIqitkc/I/Dc+DrSeAfWnIZXn
	 Vs5ai0KZwODu+vClOzfydKMJ0d33M61euhlmYpSr48VVhMavVahec2y1uF6xf/Klzv
	 3V2BUYOFe8r5w==
Message-ID: <sashiko-outbox-284715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 19/23] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-19-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-19-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:23:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: global cluster_count_lock contention, redundant
  atomics, false sharing
--

commit 205d9375bd427c1039c24c6b8812273edc1c0a5a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit adds a volume-wide cluster_count_lock spinlock to serialize
updates to free_clusters and dirty_clusters, replacing
ntfs_available_clusters_count() with ntfs_reserve_clusters() so buffered
writes and cluster allocations check and reserve space in one step.

> diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
> index ed5c0ccb9cd9f..10441a36eb763 100644
> --- a/fs/ntfs/volume.h
> +++ b/fs/ntfs/volume.h

[ ... ]

> @@ -163,6 +165,7 @@ struct ntfs_volume {
>  	atomic64_t free_clusters;
>  	atomic64_t free_mft_records;
>  	atomic64_t dirty_clusters;
> +	spinlock_t cluster_count_lock;	/* free_clusters, dirty_clusters */
>  	u8 sparse_compression_unit;
>  	unsigned int *lcn_empty_bits_per_page;
>  	struct work_struct precalc_work;

[ ... ]

> +/*
> + * Allocate reserved clusters: they stop being free and reserved in one
> + * step, so the free clusters others see do not drop meanwhile.
> + */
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
Will vol->cluster_count_lock become a scalability bottleneck under
concurrent buffered writes to distinct files on the same volume?

Every hole-filling or extending buffered write now acquires this
volume-wide spinlock in ntfs_write_simple_iomap_begin_non_resident() ->
ntfs_reserve_clusters() while holding mrec_lock and ni->runlist.lock, and
ntfs_statfs() now takes it via ntfs_available_clusters() even though
statfs only returns an estimate.

A few additional costs compound this contention:

- Every writer to free_clusters and dirty_clusters now holds
  cluster_count_lock, yet ntfs_take_reserved_clusters(),
  ntfs_reserve_clusters(), and the other counter helpers still execute
  locked atomic64_add()/atomic64_sub() read-modify-write instructions
  inside the lock instead of non-atomic updates via atomic64_set() (or a
  plain s64 for dirty_clusters).

- ntfs_cluster_alloc() acquires cluster_count_lock up to three times on a
  partial contiguous non-delalloc allocation (and four times on rollback,
  with two acquisitions under lcnbmp_lock), and
  ntfs_mft_bitmap_extend_allocation_nolock() takes it twice in a row under
  lcnbmp_lock and folio_lock() just to reserve and immediately consume one
  cluster.

- In struct ntfs_volume, cluster_count_lock, free_clusters, and
  dirty_clusters have no cacheline isolation from free_mft_records
  (dirtied on file create and unlink) or the read-mostly
  lcn_empty_bits_per_page pointer (read on every bitmap page scan),
  causing cross-core cacheline bouncing between unrelated operations.

Keeping ntfs_statfs() lockless, replacing the locked atomic updates inside
cluster_count_lock, coalescing the back-to-back acquisitions, and
isolating the lock and counters on their own cacheline (or using
percpu_counter batching on the fast path) would avoid these regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D19
