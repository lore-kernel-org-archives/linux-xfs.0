Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299005;
	b=3ldaXsDRuONZdN+Mm0DY8B0BDJONee2iRy5s518RZjiy6iQB+enjjrOYWU5ueejUx5Ne
	 RC/9uFCvmRUTMNs6DATFQ51gHjMNDqtPXE3JxpTRfrftKHymdN63d16ySRKhqklhwV/5i
	 5J9Nx6hct+8c+8NCGTTsgQCPv8BB4I9k/4PoUhx/NdzkCAx8nNv7NR3bAfIIhAujnQ9ZH
	 6KA/odSIn1CgPXQE633Xn287PksgB2Y7TT1TNv/e66GhVPrSOSdVlYvhQk21wMvFPlzlw
	 TBGqGMNw+rl9HI/vm/5jXYt9Xz9G4RC9C638qs1emv9Nw0fnpQitKhISrgNxaPvIMUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rCNN3Gfqr9vutAZFWZ4b8CKAvK1KHbLEDsAkRmzllD4=;
	b=Iw5+/83sFflIDtjnyeDBv+cU9TOo8Hz3dYQGSI9tEzTKtE166N74HnX4u5VlxA4nSEqN
	 CdMDm8//6nKyeOM28ybJsDLJW73vtSCAToOQQ18dfTCbC6xG1eztIrkYBivlG9hUMsXiU
	 EVk8I3W1aq6Eb1ClGDpvHpcTqTYoctl6OiLcK8hvdjamXE3T8cBiAKddgoSF/5zGweuFk
	 vQqkYe2LTj8012R7dUuQl3+sOTZghL7k2VB5o28CNz4nKfLSavPJ9dXt55LtnAtSGeSd2
	 hyx1/ijjB97pIeBEDEsEBCrlTRd6tpyOkTH+9k4VGevJmV9sE9YrUYVDMSPUSawIU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bty+0s14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB56606A31D;
	Tue, 15 Dec 2026 01:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bty+0s14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773B71F00936;
	Tue, 15 Dec 2026 01:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299004;
	bh=rCNN3Gfqr9vutAZFWZ4b8CKAvK1KHbLEDsAkRmzllD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bty+0s14ehloIwNHzx6Uo0yDmIOlr0lgQRUGU35ovgneT1impcrMpw4iSwiEQi3QO
	 TdclZsjWhqchnmYmxGgw9iFsmYeqAGaQG6uUeOeoHSmJqyXjuVTmQiv1SPugMBi8Hv
	 RWWvJ3buLdzl4PaIo2Hz+JOIhc4ms/umMbmoV1RuaXYX47Zb3ajzukk7VVhs9cYFIj
	 GDCiPtL3YZ+gR1FeFZYH1fTR+4jWXQ02SKxW47GAK/LbNkKnCvQGK3pWL9AU7UdiCi
	 OJMs7oaudG9Sg54e0NR4nOICgytEKkX7wh+srzwVLSldAlu/Xn9G72jSVvhoTOBCJp
	 KTQRRMXS3ne9g==
Message-ID: <sashiko-outbox-269796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 17/18] ntfs: zero a partly initialized cluster
 before raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-17-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-17-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:43:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: sub-cluster O_DIRECT appends flush zeroed pagecache
  before DIO
- [Medium] ntfs: sub-cluster appends double-zero under invalidate_lock
  and runlist.lock
--

commit d139e8ccf3620219378d8996f5d5315228ede216
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This commit extends __ntfs_extend_initialized_size() to also zero from
old_init_size to the end of its cluster (capped at new_size) before
raising initialized_size.

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9d44817ec0a24..ecda69bdff3c7 100644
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
Does this regress sub-cluster O_DIRECT appends by dirtying page-cache
folios that must be flushed before the direct write?

ntfs_file_write_iter() calls __ntfs_extend_initialized_size() before
ntfs_dio_write_iter().  When the cluster holding old_init_size is
allocated on disk, iomap_zero_range() maps it as IOMAP_MAPPED and
zeroes and dirties page-cache folios for [old_init_size, zero_end).

__iomap_dio_rw() then calls kiocb_invalidate_pages() ->
filemap_invalidate_pages(), synchronously writing those zeroed folios
to disk via filemap_write_and_wait_range() and evicting them before the
synchronous direct I/O BIO (IOMAP_DIO_FORCE_WAIT) overwrites them.

This doubles synchronous disk writes and I/O round-trips and defeats
O_DIRECT page-cache bypass on every sub-cluster append inside an
allocated cluster.  Skipping the cluster-tail zeroing for IOCB_DIRECT
writes would avoid this regression.

[Severity: Medium]
Can this also hurt sequential sub-cluster buffered appends by running
iomap_zero_range() under exclusive invalidate_lock on every write inside
a partly initialized cluster, right before ntfs_file_buffered_write()
overwrites the same folios?

Each such append takes an extra write lock on ni->runlist.lock in
ntfs_read_iomap_begin_non_resident() and can sleep in
balance_dirty_pages_ratelimited() while holding exclusive
invalidate_lock, stalling concurrent page faults and readahead.

Unlike ntfs_uncopied_limit(), there is no cluster_size > i_blocksize(vi)
guard, so single-block cluster volumes pay this overhead even though
delalloc writeback cannot leave clean sibling blocks there.

When an evicted IOMAP_MAPPED folio has a non-block-aligned old_init_size,
a full-folio extending overwrite also triggers a synchronous disk read
via iomap_bio_read_folio_range_sync() under exclusive invalidate_lock
because iomap_zero_range() starts mid-block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D17
