Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842994;
	b=FSVtihlq+Jc4l9cQ/OaxbKiUIUpvfr2GpjqyshWQJWZ5u2FcWwu2DgSi4otFiYkK4pDT
	 VgBjD4kQ+Jpbgcf1+7mHlmjuHVPYolT8Kw8oAwV8dAacxdqb+TT5d6q+RE6J17C+uzYbO
	 3V/D+uB1WOZ61TldC4AzArqqnaoVs9Wd2zUoKbcMKYKzX270ndnsTpSKXOEQeCtIKcC7C
	 f+DLwVxgCasVMGet8U0oCWMPnNditH3cAeBgfSzmmQxkVTTHznCCq3wBlW0a+2LHyqv2u
	 610fCWj+F2riBWpih1DGlXzEXop1+Z09uQNSj9vB/VDZtcCRD7hCMVfOMdZcULKHbOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842994;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1WkcL/xIJ1LTWP45+z3tEsz/jVomIK9gKL67dx4YeU8=;
	b=kTkLpcr/foiggAFGxHYcYG5Ll66/Nwp0+JiPFwdOYNxJ8UKXCb+NtcuGwUC+A4z3ovZn
	 RBPIvrYZwDMFIeToSzvSSXA9L8TfiwoutqM9EUKPu7idVz/5t6/tk2LQsgu56JFksWcPr
	 kRSVBEqC09AGJbTwKNBGzQEiyEKe+NIeZcf4G/3seaTXcl4x9J1gV2rmD5EFlimxYlN3d
	 IcbLJmz/LB53PhRIUji/RL+VrsC4s6WGtDstjUgc+5AqK5rL2wTOI3pUzJxA3nuivv7xk
	 /6otxPbHjpVZYelxfxoZzrW9Pm0ZqtF2QOUhU4MLWeWooRpmJnOTkozYUsyxQVXmPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl6wyqmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B0F4606A31A;
	Mon, 21 Dec 2026 08:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jl6wyqmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EF41F000D9;
	Mon, 21 Dec 2026 08:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842994;
	bh=1WkcL/xIJ1LTWP45+z3tEsz/jVomIK9gKL67dx4YeU8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jl6wyqmgw+faK1uED3yqMm4cDhMA/VW2QESnaJqsmc2kZl6ctvS+JwQV6tbcMDuyQ
	 jqgLRVaP8y7C4/ibmcUOSO6gO9HxAEpX+dADG3RGQYRTUFqP0TeLk06+QmEhzesAQh
	 j7Q5Cz1trBpMSECsN9WdoIKa2W2YsPniIF/8PxSjDPnKzVNpKV1p0wU+OCgHksOKdO
	 Ia406cHbdYuo7W93WRHHkEZygdEmrxyAHvmAUoec3qANFbEfGMSNKgUVOqRJfDyR6n
	 zScmBai5QqhY2k4PVLKRwymxc3T02/lq9WHYA8tPe/0LTU3MTcpW7R4oKdaXzh+hHI
	 5e5r6RRcjSXPQ==
Message-ID: <sashiko-outbox-281268@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 17/21] ntfs: zero a partly initialized cluster
 before raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-17-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-17-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:49:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: sub-cluster O_DIRECT appends flush zeroed pagecache
  before DIO
- [Medium] ntfs: sub-cluster appends double-zero under invalidate_lock
  and runlist.lock
--

commit 25bf416a78b91ec65b381870b6fd44fa934f9183
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit updates __ntfs_extend_initialized_size() to also zero the
remainder of the cluster containing old_init_size, up to new_size, before
raising initialized_size.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 83c4303f850d3..ce81db2549ac8 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2650,9 +2650,19 @@ int __ntfs_extend_initialized_size(struct inode *v=
i, const loff_t offset,
>  		clear_size =3D max_t(loff_t, i_size_read(vi), new_size);
>  		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
> =20
> -		if (old_init_size < offset) {
> +		/*
> +		 * Zero up to the write, and the rest of the cluster that holds
> +		 * the old initialized size even where the write will copy
> +		 * into it: the new size is set before the copy, and writeback
> +		 * that allocates the cluster meanwhile writes only its dirty
> +		 * blocks, so its other blocks below the new size would read
> +		 * what the disk held there before.
> +		 */
> +		zero_end =3D round_up(old_init_size, ni->vol->cluster_size);
> +		zero_end =3D max(offset, min(new_size, zero_end));
> +		if (old_init_size < zero_end) {
>  			err =3D iomap_zero_range(vi, old_init_size,
> -					       offset - old_init_size,
> +					       zero_end - old_init_size,
>  					       NULL, ntfs_seek_iomap_next,
>  					       &ntfs_iomap_folio_ops, NULL);
>  			if (err)

[Severity: High]
Does this force a synchronous page-cache writeback before every sub-cluster
O_DIRECT append?

ntfs_file_write_iter() calls __ntfs_extend_initialized_size() before
branching on IOCB_DIRECT.  On an already-allocated IOMAP_MAPPED cluster,
iomap_zero_range() now allocates, zeroes, and dirties page-cache folios for
[old_init_size, zero_end) even for direct writes.

ntfs_dio_write_iter() -> __iomap_dio_rw() -> kiocb_invalidate_pages() then
flushes those zeroed folios synchronously and evicts them right before the
direct I/O bio overwrites the same blocks, doubling synchronous disk writes
and risking buffered fallback (-ENOTBLK) if invalidation returns -EBUSY.

Skipping the cluster-tail zeroing for IOCB_DIRECT writes would avoid the
extra flush and page-cache churn.

[Severity: Medium]
Can this double-pass zeroing under invalidate_lock regress buffered
sub-cluster append throughput and stall concurrent page faults?

Because ntfs_seek_iomap_begin() returns IOMAP_DELALLOC or IOMAP_MAPPED,
iomap_zero_range() cannot skip delalloc or allocated clusters.  Each
sub-cluster append now takes an extra exclusive ni->runlist.lock in
ntfs_read_iomap_begin_non_resident() and zeroes folios before overwriting.

iomap_zero_iter() also calls balance_dirty_pages_ratelimited() per folio
while holding invalidate_lock exclusively, stalling concurrent page faults
and readahead across up to a full cluster.

The extra zeroing also runs when cluster_size =3D=3D i_blocksize(vi), where=
 no
sibling blocks exist (unlike ntfs_uncopied_limit()), and on page-aligned
large-cluster delalloc appends already zeroed by
ntfs_writeback_cluster_end().

On a full-folio extending overwrite of an evicted IOMAP_MAPPED folio with
an unaligned old_init_size, starting iomap_zero_range() mid-block forces a
synchronous read via iomap_bio_read_folio_range_sync() under
invalidate_lock before the buffered write overwrites the whole folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D17
