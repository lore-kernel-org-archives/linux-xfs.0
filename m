Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900967;
	b=giL1TI4cPd/lD9PwwZBAw/nJlufuHdBCWBVWMarhssIxu4vcJaj5LrQdqxFxumVUka3n
	 UcOsz/lF2sIFryOKwO4Lociz1vhwFFu8e4vDTZVeelIdvkNvBQRa5CJah8hbLrYfw45us
	 /2dayHuBL08Y9hZ536FCRuikn0y65vDjXwHSLilm/PaB36BSwIRlVDpOwERVmcaeTdn0q
	 EQ3rz9NZD82f9SHcU58IpEcIBP8tXpeMOKYK/3LXTijPR49IrYPJkU9CdsvAqZZKx4N06
	 kl0R0zRfkxGhjkY5EPEPNtYEi9Xtv5aDyAR/tCHIZX3vLgpTPTzoqw/AZ/3mr01OxxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A446ZK3Mkmsj1ZlZRh5zPX4D4HzG9EuFK8Zruix09gI=;
	b=2lYRH67L8egBjUmFn2CVJ0UH+WTKOa6B2GgwMHHDdvq4GMfs2EEfKV7SrfnxwtGQwpxO
	 01PTZeEGH00oHSsPDwbC0FlgX64V2Xr58lLY+EpDFVnmnoQfr0i4P8WyCP5X5KH9JUSDq
	 nA/e7duCe5ZUMxIpolLKgx1wRUybKQJdF1BCQyNLw8Ivi3Nw3B0T//2iSwWuLWCC5GjCZ
	 Sl0ojYlFOAYUbjmYGNPkJml0d4dg/rfsO3PqPYU0SFqByQ2DKh1dkjm2za/Zcenr1dA5P
	 09xTnxxuZPrAz8A1VjpcnHmRMQqpL/1i1XEYkZHfAv6Vpg8JpgOjykGi38vGoKzb4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AaT2P/e4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B23E606A337;
	Tue, 22 Dec 2026 00:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AaT2P/e4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F0C1F000DE;
	Tue, 22 Dec 2026 00:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900967;
	bh=A446ZK3Mkmsj1ZlZRh5zPX4D4HzG9EuFK8Zruix09gI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AaT2P/e4yiYyjrcLbJlNfc+jperwJqby8Gbg68Awx7uyc3W/3uhFNp0ZMTX6XI9HZ
	 KwKcYdRCBheHtTvMp9Y+QFAY6KzZVWk901e2VNV2oga6KoaDqSN/wMsWnHAFNfrqrL
	 SsQmc2T8Hj96igzzO6Q/QxSM+KVtqLs+KTg5YccJmYKPolDm0imUmT/jG+IW/uxFmy
	 5I16GMAamwGkyUIvOvj2YnLvW5uV8z1bT0zqb3G8dUYcBDOPKJOsbGXiVkt7Tv3VjQ
	 nCMRQVnzWuqpTZswuD21M4E5kmaHBMdgU0bx8SksPddkr4NV+DUV59MHwtFAu5Bf80
	 AV20b0IQOQktg==
Message-ID: <sashiko-outbox-283585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 17/22] ntfs: zero a partly initialized cluster
 before raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-17-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-17-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:56:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ntfs: ntfs_dio_append_to_buffered() zeroes past i_size before
  i_size_write()
- [High] ntfs: sub-cluster O_DIRECT writes flush zeroed pagecache before
  DIO
- [Medium] ntfs: sub-cluster appends double-zero under invalidate_lock
  and runlist.lock
--

commit 344ef287341544ddcb7f2916fb910363e3ab6779
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit extends the iomap_zero_range() call in
__ntfs_extend_initialized_size() so that it also zeroes the remainder of the
cluster containing the old initialized_size, clamped to new_size.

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
Can this zero past vi->i_size when called from ntfs_dio_append_to_buffered(=
)?

Unlike ntfs_file_write_iter(), ntfs_dio_append_to_buffered() updates i_size
only after __ntfs_extend_initialized_size() returns:

fs/ntfs/file.c:ntfs_dio_append_to_buffered() {
	...
	filemap_invalidate_lock(vi->i_mapping);
	err =3D __ntfs_extend_initialized_size(vi, iocb->ki_pos, end);
	if (!err)
		i_size_write(vi, end);
	filemap_invalidate_unlock(vi->i_mapping);
	...
}

When an O_DIRECT append at a non-cluster-aligned offset falls back to
buffered I/O (for example when kiocb_invalidate_pages() returns -ENOTBLK
against a shared writable mapping), old_init_size equals offset and i_size.
Previously iomap_zero_range() was skipped; now zero_end extends past i_size.

On volumes with cluster_size > PAGE_SIZE, zeroing a folio starting past
i_size triggers WARN_ON_ONCE(folio_pos(folio) > iter->inode->i_size) in
iomap_zero_iter().

Even when cluster_size <=3D PAGE_SIZE, concurrent writeback running before
i_size_write() clamps at old_init_size and clears dirty bits in
iomap_writeback_folio() without writing the zeroed tail blocks, which can
re-expose stale disk data if those pages are dropped before the copy runs.

Calling i_size_write(vi, end) before __ntfs_extend_initialized_size() in
ntfs_dio_append_to_buffered() would avoid zeroing past EOF.

[Severity: High]
Does this cause sub-cluster O_DIRECT writes to flush zeroed page cache to
disk immediately before overwriting the same blocks with direct I/O?

In ntfs_file_write_iter(), dio_append is only set when pos >=3D old_data_si=
ze
and end > old_data_size.  Sub-cluster O_DIRECT writes into a fallocate()
preallocated file (IOMAP_MAPPED, end <=3D old_data_size) still call
ntfs_extend_initialized_size(vi, pos, end) before ntfs_dio_write_iter().

iomap_zero_range() now allocates, zeroes, and dirties page-cache folios over
[old_init_size, zero_end).  __iomap_dio_rw() -> kiocb_invalidate_pages() ->
filemap_invalidate_pages() then synchronously writes those zeroed folios to
disk and evicts them before submitting the direct I/O write BIO.

This doubles synchronous disk writes per sub-cluster O_DIRECT write (up to
nearly 16 MiB of zeroes on large-cluster volumes), defeats O_DIRECT
page-cache bypass, and can demote the write to buffered I/O on -EBUSY.

[Severity: Medium]
Does running iomap_zero_range() unconditionally under exclusive
invalidate_lock add avoidable overhead on sub-cluster buffered appends?

Every non-cluster-aligned buffered append now takes an extra exclusive
down_write(&ni->runlist.lock) in ntfs_read_iomap_begin_non_resident() and
zeroes folios that ntfs_file_buffered_write() immediately overwrites.

iomap_zero_iter() also calls balance_dirty_pages_ratelimited() per folio
while holding exclusive invalidate_lock, stalling concurrent page faults and
readahead (across up to 4095 folios on 16 MiB clusters).

This also runs on single-block clusters (cluster_size =3D=3D i_blocksize(vi=
)),
where writeback has no sibling blocks to skip, and beyond the folio holding
old_init_size on large delalloc clusters already handled by
ntfs_writeback_cluster_end().

On an evicted IOMAP_MAPPED folio with a non-block-aligned old_init_size, a
full-folio extending overwrite from offset 0 also triggers a synchronous
disk read via iomap_bio_read_folio_range_sync() under invalidate_lock
because i_size was already raised before iomap_zero_range() started mid-blo=
ck.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D17
