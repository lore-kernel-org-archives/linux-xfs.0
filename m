Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838405;
	b=w42Sfrm9WgdJmObi8sq5roBFyD0QRVINMW96IE8FzXF65Rtj1nmicErYVw4T3137NoD3
	 /eoY9mFeqhfLOh+ebPb6VZx0tUBraiL2JEzuiivJHMDu+M9ZO1oPy3XqLrYu1kiz4RiNO
	 PjB87SR02j23z0i/4XrKt7B3Eq8FAnByP8RC9WO4SPIfWUiOMkmcSnEAcfl/EMNaS4o4T
	 09fxCydkn0g/eVrOEZ4OZ9a0SHJuk9l1GI9Kqh9E834Yp3TuFoOl89oI7da3K0sf+GmSu
	 csUBg8Mc3MQ8WPOmnQifSVE0LqEkAEiLe0t1eeUsp+5cGAUFgR+vERcP+zAA7kda9jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rUEC+9QCyVDCdbvnovQO7nLNlWSYIwj1xluE0Qmnb0M=;
	b=uRBUObYOI8aRSsToIDP5CwJZ24osbCnnDvG4f6tf9Tdeznv+JKZz8WymBuMulQb5o1Lv
	 4FdhN76jjXAk5DfX6Yj3AODrWo0Z8TZsM0tIq7YAVVUJWdUtTYdbK4oM3QZjeHcxhSCb+
	 /rzV7HRYjuDw+E0R9WkV8c/EwR63tOcLULOHxSjVL7DwADki//Qwr3erhxVWP9OsoLBm+
	 TnR0tVWLyVuVtSQFDgCg1f+IUszn2BRldH3OQQNOnZvY8JCUqxooy4x2x6c67N3yVAtM8
	 a/UxzXOajduuRqGn4ttoK25+CEwUE5dIjgv6F9O9/oanlX3WnHeONVZROBBvU40U2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOn7ICEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125EF606A31A;
	Mon, 21 Dec 2026 07:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOn7ICEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CA231F000DA;
	Mon, 21 Dec 2026 07:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838404;
	bh=rUEC+9QCyVDCdbvnovQO7nLNlWSYIwj1xluE0Qmnb0M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AOn7ICEKVFUeg+4c9zjHJAhbHpAhAuJkWpWetDaid91yZBivVCp16GigUVnEMvQJW
	 MuOpp/etAh2db7btoQsfBDemTfbJkWsFdol6R67A+28UEw/OX/bSaUvrjsP4cil1gm
	 wpj4FHdjK8UtPd7cRoSBUwY1ns8aQwpXrLUZ8nkVVXXly/xsCaJCUQKJeLvpgWOodG
	 VQs+5b6SRzALTAD/SL0U/98P4Qhat2++TIfhWH8Phn6YZMI4YLnEjGPh5ox1DSErez
	 GCaG9rYS+2iypZUlvp6Y1ahPLVadFKhkixURuow5AMxCJsNzsP4Rju5VZ1g3mNyuYv
	 OOvf5RgxfDvRg==
Message-ID: <sashiko-outbox-281108@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 17/20] ntfs: zero a partly initialized cluster
 before raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-17-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-17-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:33:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: sub-cluster O_DIRECT appends flush zeroed pagecache
  before DIO
- [Medium] ntfs: sub-cluster appends double-zero under invalidate_lock
  and runlist.lock
--

commit bd0b29191f0df8c950810dd13285d3857131ff6d
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit extends __ntfs_extend_initialized_size() to zero the remainder
of the cluster containing the old initialized size (up to new_size) before
raising initialized_size, even when the upcoming write starts at or below
the old initialized size.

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
Does this introduce an O_DIRECT write regression on sub-cluster appends?

ntfs_file_write_iter() calls __ntfs_extend_initialized_size() before
checking IOCB_DIRECT.  When old_init_size is not cluster-aligned and its
cluster is already allocated on disk, iomap_zero_range() now allocates,
zeroes, and dirties page-cache folios for [old_init_size, zero_end).

This happens on preallocated files and on normal growing files after the
first sub-cluster O_DIRECT write allocates the cluster via buffered
fallback in ntfs_dio_write_iter().

Immediately afterward, ntfs_dio_write_iter() -> __iomap_dio_rw() ->
kiocb_invalidate_pages() -> filemap_invalidate_pages() synchronously
writes those zeroed folios to disk and evicts them before submitting the
direct I/O bio that overwrites the exact same blocks.

This doubles write amplification and adds a second synchronous disk
round-trip on every subsequent sub-cluster O_DIRECT append in the cluster,
while defeating page-cache bypass.  Skipping the cluster-tail zeroing for
IOCB_DIRECT writes would avoid this.

[Severity: Medium]
Can this also regress buffered sub-cluster appends by zeroing under
invalidate_lock and runlist.lock?

Previously, sequential buffered appends (offset =3D=3D old_init_size) skipp=
ed
iomap_zero_range().  Now each sub-cluster append in a partly initialized
cluster zeroes [old_init_size, zero_end) right before
ntfs_file_buffered_write() overwrites the same folios.

This doubles page-cache writes, adds an extra down_write(&ni->runlist.lock)
in ntfs_read_iomap_begin_non_resident(), and can sleep in
balance_dirty_pages_ratelimited() under exclusive invalidate_lock, stalling
concurrent page faults and readahead across up to 16 MiB clusters.

Single-block clusters (cluster_size =3D=3D i_blocksize(vi)) cannot leave cl=
ean
sibling blocks during writeback, as ntfs_uncopied_limit() checks, and
large delalloc clusters with page-aligned old_init_size are already zeroed
on writeback by ntfs_writeback_cluster_end().

Also, a full-folio extending overwrite from offset 0 on an evicted
IOMAP_MAPPED folio with a mid-block old_init_size now triggers a
synchronous disk read in __iomap_write_begin() under invalidate_lock
before the buffered write overwrites the entire folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D17
