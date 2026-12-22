Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960653;
	b=w1/8C++NibyU7K2/DW8HsnNLtITNtV9vfp5v1dIlNIrPr/l6cpwyJXtgUj2AXFVPiXfU
	 zIczggbN9hxtx9NqY8ztUbAabTTKA+tNZYhVcAusc6QsGABuGxIEKoBSmHklTJTmsC01i
	 c8+olH9FUSViVg4k4Phn7V1q8uojb9Bf2q05jRRwW3vF4tLTWeykjIC/hKWtly0+oL4pp
	 iH58Egt30lJ6fxok65fsPkYIHqeHT1/Kz4vjb/Q0HWu4MhmUbB/mvqBQvJ6+j0nPO1QU7
	 Hm8GwuW4kO3norjTjCAcUXnOYd+DZ62iQnuhFj6cLXEiDPZDLhnOHwbXfPgQFDQYULA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gTxElMOp/S/9iR3GbuPyAjU+VP1Pbv1VBQ0rkEZwRqw=;
	b=S1YQIDvxvzPqJLB68/5f1eqllGPaL9H+sveb/zZ+EwsSLnAqu+s1S2mskU2wy++cAtCU
	 Dc04v5lEx0GSI45k3SEP9lnHA+KWJNnQBAZo1TAdJeyQFItjknKm1EH2lQE/ZWNARvXK5
	 CMii6FAMZSda1jCILHxxWgSNHrXpa3VVmprBEc9aalPsChaJMAxdm2JuB0LMHDNr7lYvC
	 9Gi082kfbL3oNhCzPXrcSXDChEhnuQk6p17F4Uym1HU8YHSJt+J/LOAguBx/XHzHGud9N
	 a5LKQN/zzAadtoq+bGV8pwCFtn/r95GkNJsOR+tRM8TCkvB3ScAkNagGMPblt5kHRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPbkNs3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36ECC606A31A;
	Tue, 22 Dec 2026 17:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPbkNs3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93131F000DA;
	Tue, 22 Dec 2026 17:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960653;
	bh=gTxElMOp/S/9iR3GbuPyAjU+VP1Pbv1VBQ0rkEZwRqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WPbkNs3Etco7INq7WbjllWtQIAOZ/RJpaKxPKxBJgs+pCzmM7JXM1sdGiMqH29YiY
	 8Cybe8rovNVgfcW9lQrvXaVdeAUL6HmXfeuxW/trEHjSCMQ2Bh6prqFve89ccNdfgQ
	 dnvI7v5T2XnXU+BUmpkRhpZWoFdHCOxAxeiy/ULT2JwCPOpQ1Bd+Fm/pgRQWGq/5PV
	 rSam3LXBtFiuoMOt5uHpEx4NK6yoPQiwn3HlaPCYI75hx4oXdDjMsR9Gka0Fi4FBpd
	 j+r09dlANNUgPX331LnCx0s673cGVT52wv1uVVWRDYkcyFJuj9xk3hlevlgJsBhFQr
	 Ada/PoimOcnJw==
Message-ID: <sashiko-outbox-284732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 18/23] ntfs: zero a partly initialized cluster
 before raising initialized_size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-18-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-18-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:30:52 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] ntfs: skipping partial-block zeroing in
  __ntfs_extend_initialized_size()
- [High] ntfs: DIO fallback to buffered write skips partial-cluster
  zeroing
- [Medium] ntfs: unconditional ntfs_set_uncopied() adds per-folio
  size_lock writes
- [Medium] ntfs: broad uncopied range throttles writeback and forces
  disk zeroing
- [Medium] ntfs: redundant zeroing and disk reads in
  __ntfs_extend_initialized_size()
--

commit 9c51a1ca87fc9127b037419473270eb944a997dc
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a partly initialized cluster before raising initialized_size

This patch zeroes the remainder of an already-allocated cluster containing
the old initialized_size before raising initialized_size, and records the
uncopied write range so writeback zeroes newly allocated clusters on disk.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 4f58f09b069b2..db896df709686 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1313,13 +1313,15 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, =
struct iov_iter *from)
>  			i_size_write(vi, new_size);
>  		if (!ret && NInoNonResident(ni) && !NInoCompressed(ni) &&
>  		    end > old_init_size)
> -			ret =3D __ntfs_extend_initialized_size(vi, pos, new_size);
> +			ret =3D __ntfs_extend_initialized_size(vi, pos, new_size,
> +					iocb->ki_flags & IOCB_DIRECT);
>  		filemap_invalidate_unlock(vi->i_mapping);
>  		if (ret < 0)
>  			goto out;
>  	} else if (NInoNonResident(ni) && !NInoCompressed(ni) &&
>  		   end > old_init_size) {
> -		ret =3D ntfs_extend_initialized_size(vi, pos, end);
> +		ret =3D ntfs_extend_initialized_size(vi, pos, end,
> +						   iocb->ki_flags & IOCB_DIRECT);
>  		if (ret < 0)
>  			goto out;
>  	}

[Severity: High]
Can an extending O_DIRECT write that falls back to buffered I/O still
expose deleted-file data in a partly initialized cluster?

Here direct is passed as true before ntfs_dio_write_iter() decides whether
the write will stay direct, so __ntfs_extend_initialized_size() skips
zeroing the rest of an already-allocated cluster and raises
ni->initialized_size.

If iomap_dio_rw() then returns -ENOTBLK (for example on an earlier hole)
and falls back to buffered I/O, ntfs_dio_append_to_buffered() either
returns early when i_size_read(vi) >=3D end or sees ni->initialized_size
already raised and never zeroes that range.

While the buffered copy in ntfs_file_buffered_write() stalls on the user
buffer, concurrent mmap() page faults or splice() can read the unzeroed
bytes from disk.

[ ... ]

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 83c4303f850d3..4ab017dfdf6db 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2650,9 +2663,28 @@ int __ntfs_extend_initialized_size(struct inode *v=
i, const loff_t offset,
>  		clear_size =3D max_t(loff_t, i_size_read(vi), new_size);
>  		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
> =20
> -		if (old_init_size < offset) {
> +		/*
> +		 * Zero up to the write.  Then its clusters come below the new
> +		 * size before it has written them.  Writeback zeroes those that
> +		 * it allocates from now on, see ntfs_writeback_limit().  When
> +		 * the cluster of the old size is allocated already, zero the
> +		 * rest of it here, up to the end of the write.
> +		 *
> +		 * A write within the block of the old size leaves nothing to
> +		 * zero.  For direct I/O, the zeroes would be written right
> +		 * before the data.
> +		 */
> +		if (offset < new_size)
> +			ntfs_set_uncopied(ni, offset, new_size);

[Severity: Medium]
Should ntfs_set_uncopied() be skipped when the cluster at old_init_size is
already allocated or for direct I/O?

Setting the uncopied range unconditionally here, and keeping uncopied_end
pinned in ntfs_write_simple_iomap_begin_non_resident(), makes
ntfs_iomap_put_folio_non_resident() take write_lock_irqsave(&ni->size_lock)
on every folio of extending buffered writes into fallocated files.

It also adds an extra write-lock cycle at the end of ntfs_file_write_iter().
Restricting ntfs_set_uncopied() here to when the cluster at old_init_size
is LCN_DELALLOC avoids this hot-path lock overhead.

[Severity: Medium]
Does setting uncopied_start to offset throttle writeback and trigger
per-cluster disk zeroing on dirty pages below old_init_size?

For an extending O_DIRECT write starting below old_init_size over dirty
pagecache, __iomap_dio_rw() calls kiocb_invalidate_pages() while
ni->uncopied_start remains pinned at offset because direct I/O never
advances it.

ntfs_write_da_iomap_begin_non_resident() runs ntfs_writeback_limit() before
checking allocation state, splitting the flush into single-cluster mappings
and forcing synchronous ntfs_dio_zero_range() writes under mrec_lock and
write runlist.lock for every delalloc cluster before overwrite.

> +		zero_end =3D min(new_size, round_up(old_init_size,
> +						  ni->vol->cluster_size));
> +		if (zero_end <=3D offset || direct ||
> +		    new_size <=3D round_up(old_init_size, i_blocksize(vi)) ||
> +		    !ntfs_offset_is_allocated(ni, old_init_size))
> +			zero_end =3D offset;

[Severity: High]
Can skipping iomap_zero_range() when new_size is within the block of
old_init_size still expose stale on-disk bytes?

After a shrinking ftruncate(), ntfs_setattr_size() calls truncate_setsize()
which zeroes the partial folio only in RAM without dirtying it, and
ntfs_non_resident_attr_shrink() lowers ni->initialized_size while leaving
unzeroed tail bytes on disk.

Once that folio is evicted, an extending buffered write in the same block
raises ni->initialized_size without zeroing.  If the copy stalls,
concurrent mmap() faults or splice() read those stale bytes from disk
because ntfs_iomap_read_end_io() only zeroes past ni->initialized_size.

> +		if (old_init_size < zero_end) {
>  			err =3D iomap_zero_range(vi, old_init_size,
> -					       offset - old_init_size,
> +					       zero_end - old_init_size,
>  					       NULL, ntfs_seek_iomap_next,
>  					       &ntfs_iomap_folio_ops, NULL);
>  			if (err)

[Severity: Medium]
Does calling iomap_zero_range() starting at a mid-block old_init_size
trigger an unnecessary disk read on evicted folios?

Because ntfs_file_write_iter() raises i_size first, starting
iomap_zero_range() mid-block on an evicted IOMAP_MAPPED folio misses the
full-block fast path in __iomap_write_begin() and triggers a synchronous
disk read under exclusive invalidate_lock right before overwriting it.

On single-block clusters, checking new_size instead of zero_end against
round_up(old_init_size, i_blocksize(vi)) still runs iomap_zero_range() and
takes exclusive runlist.lock in ntfs_read_iomap_begin_non_resident() when a
write crosses the block boundary.

On preallocated or flushed multi-block clusters, sub-cluster appends
repeatedly zero and dirty folios under exclusive invalidate_lock (calling
balance_dirty_pages_ratelimited()) right before overwriting them.

Finally, when old_init_size is cluster-aligned with
offset < old_init_size < new_size, ntfs_offset_is_allocated() still takes
runlist.lock and searches the runlist even though old_init_size < zero_end
is false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D18
