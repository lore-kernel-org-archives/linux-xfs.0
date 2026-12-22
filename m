Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900800;
	b=kzkjN/uR5pMZdPlRs9wxAvpuV08MfmEo6uJ1FllhiIu5H7t7L+XLTev1jJIERu0wTSH8
	 MiPy/qWM0xD/3RypDAD9FkubLrVWNVCUTHxja7IUOyFRjSQukYOh6GZjYVzDc9NGPG3Ky
	 ovGMwTMaREEsDzOz9WkJ6zk7gQTimZo0scNbw3zq3V+lu+nUol/SuVVK80ukSprah6ONE
	 9v9o8/dQBioTXYdunv5gaMs2M1iwQDvAa9alnAvDyg3cFlytbLp7CiS8mU7mYoX88bgWa
	 PJIn451orlUFMeTUeHhwp5L0aTDu/kDdb/rGse+SON7LqppXdJ+v02QkwbXUqtC6y+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900800;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5qqE7yb3F/DIVNkEIKDC81T/pm1O+75cF8ThhEkhPCc=;
	b=mcngF/8hgkiKyhW0/kesmgJMTqVkQSVOvcDRhRO6a7tF1GkJvej26OHmhOVvmZFdN+iT
	 zBnRg+q/ntX/67JRFqProx3nqNOclmR+b1pBxY9pTae8Yq8urkJgASNKq4jJbmpHB0uqk
	 Fb0pSt9VcS0J4xJHYZna7oWIdSHr1UI/22+dA7TEnUfKPSif/fbFMdScvZHvmo5zfDIO0
	 uptViG32n5Nk1BO+Gpc7k/tmZarIeBzFrO3Fe7A2TrDGWNGKcDj3nD5hyIaiGFeOLD33E
	 OR70k757evzS8WkQhsO3AiN1BazmtRg0UtfyCYM4NaQaONIeQ2bF6ehSk1ws75Pi2VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQlHrUJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8D7606A31A;
	Tue, 22 Dec 2026 00:53:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQlHrUJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1183C1F000D9;
	Tue, 22 Dec 2026 00:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900800;
	bh=5qqE7yb3F/DIVNkEIKDC81T/pm1O+75cF8ThhEkhPCc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TQlHrUJqs/80So5bBX0rQm/04nkrZtxCSr4rDjkNn9klGPk9MF7o6HzGS684YoQGf
	 mQ+55CzEZxpTuhlXHm/4QVV93Sm6EBBBHV/80rsdgxHCFIlTSUA3zW6rqNxUPvKtUU
	 lwosz5L8BB6Lnq7b8/H6bHQgE8OOJ3oGHGzNip+f8Zcgzcigb9QIdYFpLrC7DTti2z
	 Z3E4fSJ4UjTTh7ZF/7qPj0tLd7P+/uiY0PYpgytLCGoAzZAFfoD+mtSrg0TyU829q8
	 ENoF03+5frZF2W8H2kb5k3FbipYAcBMfzLX3yFpKaeeB0jcMgMtPJKKIprVOYBpGr9
	 zBNegMoLQYI2A==
Message-ID: <sashiko-outbox-283578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 18/22] ntfs: check and reserve free clusters in one
 step
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-18-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-18-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:53:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: global cluster_count_lock contention, redundant
  atomics, split locks
--

commit b45dd31e23301ef425f120d9268fe0586d2d0a20
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: check and reserve free clusters in one step

This commit replaces ntfs_available_clusters_count() with
ntfs_reserve_clusters() to check and reserve free clusters atomically under=
 a
new volume-wide cluster_count_lock spinlock, and updates cluster allocation
and free paths to use it.

> diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
> index 71c62314c2267..50ff7adce4277 100644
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
Will taking vol->cluster_count_lock here serialize concurrent buffered writ=
es
across unrelated files on the same volume?

ntfs_write_simple_iomap_begin_non_resident() now calls
ntfs_reserve_clusters() on every hole or append mapping while holding
per-inode locks (filemap_invalidate_lock, mrec_lock, and write-locked
runlist.lock), contending with other buffered writers, allocations, and fre=
es.

Since all writers to free_clusters and dirty_clusters now hold
cluster_count_lock while lockless readers only call atomic64_read(), the
locked atomic64_add() and atomic64_sub() updates inside the spinlock here a=
nd
in fs/ntfs/volume.h can use atomic64_set() instead.

Partial contiguous non-delalloc calls to ntfs_cluster_alloc() also acquire
cluster_count_lock three times (twice under lcnbmp_lock), and
ntfs_mft_bitmap_extend_allocation_nolock() acquires it twice in a row under
lcnbmp_lock and folio_lock() to reserve and immediately take one cluster.

In struct ntfs_volume, cluster_count_lock sits without cacheline isolation
next to free_mft_records and lcn_empty_bits_per_page, risking false sharing
across file create/unlink, bitmap scans, and buffered writes.

Using atomic64_set() under the lock, coalescing the back-to-back lock
acquisitions, and isolating the lock/counter cacheline (or using a
percpu_counter fast path when free space is ample) would reduce this
contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D18
