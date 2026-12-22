Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901614;
	b=uYMgfjVsW/tRInQ1/G75c/AXgK/N/cD7a9uFlU1rDJaQ6mwBIkZIkHLddU7rZabd5W3v
	 EFYxIuKHFMKm8YqKr4G6PThql+iSGv28NKpne2fz/cR6HT1V3eDVTfXe14DqVoerzH87m
	 J5scaOH1Vyy1EqZv34FuYLoZT/ikMLMsQDJCx9uluzFsz1fVG5GiJd9BX5WJmbyhYul9K
	 GzXYXLMoRAaL/BDQ1pz6ZmmMHfALVXAcTTKfApF3N4Mxy6ST5GS8pXTToz+B5bcaY7hjJ
	 QfpFE3IIJNIXOJxqwnoN9W4V3dmKajeobKRnOkooNAt58hieLc2JfERxY3xyrFgEPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1W6SYw+aoHtay1RojvUzkHf0N1lRtFB+vqa5+GIMNtw=;
	b=jlhoppNvOZte6C9FxEyz4uQBqIdfHC8U2cdsv21cZx9s/xchr4jt7L+H8FykixYE6c1b
	 1wVHkgVnoKLzyYoE7s93vC5nD80waGqFYBmgdEpKbwdrSsY6ISYcRF6zl+h044dpR0Zj9
	 oXaIGw71jIy8iezmeo91raOp2s5E81qpuCuIxgI1HEbxWoLF+/hzYsvJqG/YRKvsp8/uw
	 jCxccYWPhvjw2YbcB1zIYDcDUBIQMJxZ1RaGXQ3jrjP9a3nTTm9zzL8Xmr4x8AgbhIeiS
	 kfuxU0JXnZ8eBVESB83F/JMF+xPWYPuEp0VRut7dLOU3K2rZfYW8Fvmebg/6/WlEJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDY1xqg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0933606A31A;
	Tue, 22 Dec 2026 01:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDY1xqg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C081F000D9;
	Tue, 22 Dec 2026 01:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797901612;
	bh=1W6SYw+aoHtay1RojvUzkHf0N1lRtFB+vqa5+GIMNtw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IDY1xqg3UIVQNKteqKoD/CAV+BRIpIeboZyjzEu2V1kqQFPcpBlA5Dfxh1X8cJiEs
	 Da0joq8awqvDSpe4W4LGExbERNfsU9g84cNfFbFGiYh/19EDDYDpxjjRV0Sr+uY/+R
	 t0V+fqBlHNaUKd1hMPGecyoA1qaWvfQMN7qlt7CekE3uAqI+NCSs7YU416fKmaDCmb
	 Kj+f9NQswBB9/2hQ1nyTwaGP3trUjOZMh1kV1P3OK+fSqRbwsEROrfW/KLcgTFBwk3
	 6zLjBEO7XUQHzqPuHkLZZXZx+Q7XFgwsobJdFVo5udBJ0fXhFtbkPMo4s+tjr4QCTK
	 kNOdp7LLKhRAw==
Message-ID: <sashiko-outbox-283591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 16/22] ntfs: write through the page cache when
 direct I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-16-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-16-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 01:06:52 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ntfs: lockless 64-bit initialized_size read in
  ntfs_file_write_dio_end_io()
- [High] ntfs: unlocked initialized_size raise in dio_end_io races with
  read iomap
- [High] ntfs: torn 64-bit initialized_size read in
  ntfs_file_write_dio_end_io()
- [Medium] ntfs: ntfs_dio_append_to_buffered() omits
  ntfs_pagecache_zero_eof()
- [Medium] ntfs: EOF-crossing and unaligned O_DIRECT appends demoted to
  buffered I/O
- [Medium] ntfs: ntfs_dio_write_iter() skips edge-cluster flush on
  failed/short write
- [Medium] ntfs: incomplete O_DIRECT alignment check on holes and NOWAIT
  writes
- [Medium] ntfs: O(E^2) runlist scan in ntfs_range_is_allocated() on
  NOWAIT DIO
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
  on delalloc
--

commit 19f76467849bc36803ee8c9bbb7af8d470b4d461
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This patch makes direct I/O writes return -ENOTBLK on sparse holes so
ntfs_dio_write_iter() falls back to buffered writes, defers i_size and
initialized_size updates for direct appends to ->end_io(), and zeroes
newly allocated delalloc clusters before exposing them in the runlist.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a430d681b87a..198ae9b5d7e70 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -775,6 +775,26 @@ static int ntfs_file_write_dio_end_io(struct kiocb *=
iocb, ssize_t size,
>  		return error;
> =20
>  	if (size) {
> +		struct ntfs_inode *ni =3D NTFS_I(inode);
> +		loff_t end =3D iocb->ki_pos + size;
> +
> +		/*
> +		 * A direct append raises the sizes only now that its data is
> +		 * on disk, see ntfs_file_write_iter().  It waits for its I/O,
> +		 * so this is not a completion interrupt.
> +		 */
> +		if (end > ni->initialized_size) {
> +			struct ntfs_inode *mrec_ni =3D ntfs_base_inode(ni);
> +			int err;
> +
> +			lockdep_assert_held_write(&inode->i_rwsem);
> +			mutex_lock(&mrec_ni->mrec_lock);

[Severity: High]
Can a lockless 64-bit read of ni->initialized_size on 32-bit SMP cause an
async direct overwrite to call mutex_lock() in softirq context?

CPU0                              CPU1
ntfs_file_write_iter()
  iomap_dio_rw(..., 0)
    -> -EIOCBQUEUED
  inode_unlock(vi)
                                  ntfs_file_write_iter()
                                    ntfs_attr_set_initialized_size()
                                      ni->initialized_size =3D 0x100000000
<softirq>
  iomap_dio_done()
    ...
    ntfs_file_write_dio_end_io()
      end > ni->initialized_size  <-- torn 64-bit read sees 0
      mutex_lock(...)             <-- sleeps in atomic context

Non-extending async writes omit IOMAP_DIO_FORCE_WAIT and release
inode->i_rwsem on -EIOCBQUEUED, and ntfs_attr_set_initialized_size() stores
64-bit ni->initialized_size without ni->size_lock.  When a concurrent write
extends ni->initialized_size across a 4 GiB boundary, a torn read enters th=
is
branch in softirq context, tripping lockdep_assert_held_write(&inode->i_rws=
em)
and sleeping (or self-deadlocking) on mrec_ni->mrec_lock.  Protecting
ni->initialized_size reads and writes with ni->size_lock avoids the tear.

> +			err =3D ntfs_attr_set_initialized_size(ni, end);
> +			mutex_unlock(&mrec_ni->mrec_lock);
> +			if (err)
> +				return err;
> +		}

[Severity: High]
If that torn 64-bit read of ni->initialized_size happens when async direct
I/O completes on s_dio_done_wq (for example with mapping->nrpages non-zero),
can ntfs_attr_set_initialized_size() corrupt initialized_size backwards?

In workqueue context mutex_lock(&mrec_ni->mrec_lock) succeeds without
inode->i_rwsem, and ntfs_attr_set_initialized_size(ni, end) does not recheck
ni->initialized_size under lock.  Both the in-memory and on-disk
initialized_size are overwritten from >=3D 4 GiB down to end, so later reads
past end return zeroes.

[Severity: High]
Does updating ni->initialized_size here without filemap_invalidate_lock race
with ntfs_read_iomap_begin_non_resident() and map unrelated physical cluste=
rs?

CPU0 (filemap_fault / readahead)  CPU1 (direct append)
ntfs_read_iomap_begin_non_resident()
  iomap->offset =3D 0
  iomap->length =3D 4096 (LCN 100)
  up_write(&ni->runlist.lock)
  offset + length > 512 (true)
                                  ntfs_file_write_dio_end_io()
                                    ntfs_attr_set_initialized_size(ni, 8192)
  iomap->length =3D 8192 - 0        <-- extends past extent onto LCN 101

Previously ntfs_file_write_iter() raised ni->initialized_size under
filemap_invalidate_lock, serializing against filemap_fault().  With this
update moved to ntfs_file_write_dio_end_io(), concurrent readers hit the
unlocked triple read in ntfs_read_iomap_begin_non_resident():

fs/ntfs/iomap.c:ntfs_read_iomap_begin_non_resident() {
	...
	if (!(flags & IOMAP_ZERO) &&
			iomap->type =3D=3D IOMAP_MAPPED &&
			iomap->offset < ni->initialized_size &&
			iomap->offset + iomap->length > ni->initialized_size) {
		iomap->length =3D round_up(ni->initialized_size, 1 << inode->i_blkbits) -
			iomap->offset;
	}

On a fragmented file, when ni->initialized_size grows between the condition
and the assignment, iomap->length is overwritten past the mapped extent
without clamping, exposing clusters belonging to other files or metadata.

[ ... ]

> +static int ntfs_dio_append_to_buffered(struct kiocb *iocb,
> +				       struct iov_iter *from)
> +{
> +	struct inode *vi =3D file_inode(iocb->ki_filp);
> +	loff_t end =3D iocb->ki_pos + iov_iter_count(from);
> +	int err;
> +
> +	if (i_size_read(vi) >=3D end)
> +		return 0;
> +
> +	filemap_invalidate_lock(vi->i_mapping);
> +	err =3D __ntfs_extend_initialized_size(vi, iocb->ki_pos, end);
> +	if (!err)
> +		i_size_write(vi, end);
> +	filemap_invalidate_unlock(vi->i_mapping);
> +	return err;
> +}

[Severity: Medium]
Does ntfs_dio_append_to_buffered() miss a call to
ntfs_pagecache_zero_eof(vi, end) before raising initialized_size and i_size?

ntfs_file_write_iter() releases filemap_invalidate_lock with i_size still at
pos, so a concurrent MAP_SHARED writer can fault a partial EOF folio writab=
le
again and store non-zero bytes past pos before the buffered fallback runs.
Inside __ntfs_extend_initialized_size(), truncate_pagecache_range() rounds
unmap_start up to PAGE_SIZE and zeroes the partial folio without
folio_mkclean(), leaving the shared-mmap PTE writable across zeroing and
i_size_write() and reopening the race fixed by commit a2f2a0133f9e ("ntfs:
zero the old end-of-file folio before a write extends the file").

[ ... ]

> +		if (written > 0) {
> +			loff_t start =3D round_down(pos, cs);
> +			loff_t end =3D round_up(iocb->ki_pos, cs) - 1;
> +
> +			err =3D filemap_write_and_wait_range(mapping, start, end);
> +			if (err) {
> +				iocb->ki_pos -=3D written;
> +				written =3D err;
> +			} else {
> +				invalidate_mapping_pages(mapping,
> +							 start >> PAGE_SHIFT,
> +							 end >> PAGE_SHIFT);
> +			}
>  		}

[Severity: Medium]
Can a failed or short buffered fallback leave pre-zeroed edge clusters dirty
in the page cache and stuck as LCN_DELALLOC?

Before any user bytes are copied, ntfs_write_simple_iomap_begin_non_residen=
t()
converts the hole to LCN_DELALLOC and calls ntfs_zero_new_cluster() on the
leading and trailing partial clusters.  If ntfs_file_buffered_write() fails
at byte 0 (for example with -EFAULT) or writes short,
iomap_write_delalloc_release() keeps those dirty folios, and this block
either skips writeback and invalidation completely or stops at
round_up(iocb->ki_pos, cs) - 1.  Background writeback then allocates blocks
for an unwritten hole, and later IOCB_NOWAIT direct I/O on those clusters
fails with -EAGAIN.

[ ... ]

> @@ -1200,12 +1260,27 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, =
struct iov_iter *from)
>  	 * whose source may be a mapping of this file.
>  	 */
>  	if (end > old_data_size) {
> +		bool dio_append;
> +
>  		filemap_invalidate_lock(vi->i_mapping);
>  		ntfs_pagecache_zero_eof(vi, end);
>  		ret =3D ntfs_expand_for_write(ni, end);
> +		/*
> +		 * Nobody can read or fault in what a direct append writes until
> +		 * both sizes cover it, so it can allocate its clusters without
> +		 * zeroing them.  Raise the sizes only to its start, so that the
> +		 * gap it leaves is zeroed and written back, and leave the rest
> +		 * to ->end_io() after the I/O.
> +		 */
> +		dio_append =3D iocb->ki_flags & IOCB_DIRECT &&
> +			     NInoNonResident(ni) && !NInoCompressed(ni) &&
> +			     pos >=3D old_data_size;
> +		if (!ret)
> +			i_size_write(vi, dio_append ? pos : end);

[Severity: Medium]
Does raising i_size here demote EOF-crossing writes and non-cluster-aligned
direct appends to buffered I/O for the entire remaining request?

When pos < old_data_size < end, dio_append is false and i_size is raised to
end before iomap_dio_rw(), so once the write reaches the newly appended
LCN_HOLE run, round_down(offset, vol->cluster_size) >=3D i_size_read(inode)=
 is
false and the whole appended tail falls back to buffered write, synchronous
writeback, and page-cache invalidation.  The same fallback happens from byte
0 for a sector-aligned but non-cluster-aligned append starting at or past E=
OF
in a hole cluster, because round_down(pos, vol->cluster_size) < pos =3D=3D
i_size_read(inode).

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index adbc593f4cc02..04aec497964e5 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO) {
> +		dio_append =3D round_down(offset, vol->cluster_size) >=3D
> +			     i_size_read(inode);
> +		zero_new =3D !dio_append;
> +	}
>  	down_write(&ni->runlist.lock);

[Severity: Medium]
Can a non-append direct write over a large orphaned LCN_DELALLOC run hold
mrec_ni->mrec_lock and write-locked ni->runlist.lock across an unbounded
synchronous zeroout?

max_clu_count is derived from the full request length with no cap, and
ntfs_attr_map_cluster() calls blkdev_issue_zeroout(..., BLKDEV_ZERO_NOUNMAP)
for the entire allocated extent while both exclusive locks stay held.  If a
prior writeback allocation failure left a multi-megabyte clean LCN_DELALLOC
run, concurrent readers (ntfs_read_iomap_begin_non_resident() takes
down_write(&ni->runlist.lock)), page faults, and metadata operations on the
inode stall for the whole zeroout, and the clusters are written twice.
Capping max_clu_count to NTFS_WRITEBACK_MAP_MAX when zero_new is set, or
returning -ENOTBLK for LCN_DELALLOC when !dio_append, avoids this.

> +	end_vcn =3D ntfs_bytes_to_cluster(vol, round_up(offset + length,
> +						      vol->cluster_size));
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && flags & IOMAP_NOWAIT &&
> +	    !ntfs_range_is_allocated(ni, vcn, end_vcn)) {
> +		up_write(&ni->runlist.lock);
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Does calling ntfs_range_is_allocated() on every iomap_iter() callback turn =
an
IOMAP_NOWAIT direct write over a fragmented file into an O(E^2) runlist scan
under exclusive mrec_lock and runlist.lock?

iomap_iter_advance() keeps offset + length at the end of the request while
ntfs_attr_map_cluster() maps one runlist element at a time, so a write
spanning E extents rescans all remaining runs on each iteration
(E * (E + 1) / 2 elements in total), stalling concurrent readers and metada=
ta
operations.  Because ntfs_file_write_iter() already holds inode_lock(vi),
checking the range once under down_read(&ni->runlist.lock) before
iomap_dio_rw() keeps this O(E).

[ ... ]

> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn =3D=3D LCN_HOL=
E) {
> +		if ((offset | length) &
> +		    (bdev_logical_block_size(inode->i_sb->s_bdev) - 1))
> +			return -EINVAL;
> +		return -ENOTBLK;
> +	}

[Severity: Medium]
Does checking only (offset | length) here allow O_DIRECT writes with
misaligned user buffers or iovec segments to succeed on holes instead of
returning -EINVAL?

ntfs_getattr() advertises bdev_logical_block_size() for both dio_mem_align
and dio_offset_align, and iomap_dio_bio_iter_one() rejects unaligned memory
buffers or iovec segments with -EINVAL on mapped clusters, whereas this che=
ck
cannot inspect struct iov_iter and returns -ENOTBLK to fall back to a
buffered write.  In addition, an unaligned IOCB_NOWAIT write overlapping a
hole hits the !ntfs_range_is_allocated() check above first and returns
-EAGAIN instead of -EINVAL.  Validating offset, length, and
iov_iter_alignment(from) in ntfs_dio_write_iter() before iomap_dio_rw()
covers both cases.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D16
