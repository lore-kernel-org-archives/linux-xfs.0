Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299204;
	b=bHHxMwZ/74XkjYBEehq5ZP27E0lK8lSOSvl9x3BQ5kR39vf/VkOAGrIpCkBZmidMPQyL
	 A236X8oac/U0CP+lsQitIayfKDWPOazOPVDpqTidPelfzFeT9YN9718cPVPxMBbUz1DdL
	 ORjgTJ8ver5NmwmN39UdBfSekUxI+Pj9FnBiIOkKbPREopHLEFb7BX9mkRJzsPzIZLGcC
	 0V9/nCTpo3rlWnAck6zeCnsWvvfgrvKNNeH4x9ijEuuBQbVySpki92p4fKWmOOsYYLkAn
	 3zsbvL+XOLd7FmcPuZSlhFthjLuOF+HmV9YTfI6eGRCCOEIApDkBZCBUZje7DCrLWqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C7kV+O/mDYwPv4GLJfF87VdLC8FnkKrZW+3P/WSH9Gg=;
	b=0kPTEKVWaxcS3ga387XbM9YO9wq9OgsIp07bgEhu5LAbQfwjQ5XHoM69fKZeTkuXsd8v
	 aZaJLMQEUyeZDAWTdm5HWjVeSTLi7fcvxtXYG8md6tKxTK7ViPBtukWQC3qL+C7C5nPxE
	 tcn/D4OLU6zsuz9Ey+yLLS9uXPzuRLcDA5MCvVnVvGzAmeqZA1Sk4HzNZLwgVExYjz0qw
	 FwH4IDiqnOcbVqWhhnSDDs/HJN0ZYmeN3XYsAtOrUwUhN+XEBw3kSfmwn8i83ulm9V7KI
	 wvyrpxy/I/Bc5mg0/6P/6XMIOsVhk2UuOA3lRCtWDWScbkjNjSU3bXZMD7pwZ7e8IXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xw59ikGa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D64606A31D;
	Tue, 15 Dec 2026 01:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xw59ikGa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C786D1F00936;
	Tue, 15 Dec 2026 01:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299203;
	bh=C7kV+O/mDYwPv4GLJfF87VdLC8FnkKrZW+3P/WSH9Gg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xw59ikGaUc/lArhMOphrO1chRp+/mIhK0kdba0duKb6ZLmu17x412NPvrWq4l3ZTQ
	 tTZW/+YsvcKvGut8LERnR4qzdPJb8+MMzI5mO3BcqBlsfY8MOSkEfxjHSdQu/6J00p
	 1i+5ViRXUuGeGl48GV35ZDKGjCu6qUFjbjxZcXy3PyZ992zTvT32JkHlc08OyjG3bl
	 q8/1jQIiWA97bBvpuvzvWknet7139pIUSgJG3+UGG59A2HMqgDZtbG/MTRKN046u/M
	 2HUuFMIAZEtiGOHvxFi1t4Q9rxZxe2s8HBLe2RSQOYPGFKI3c/vaCfZlztVkgFAihw
	 /pQug6Qp48/uA==
Message-ID: <sashiko-outbox-269799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 16/18] ntfs: write through the page cache when
 direct I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-16-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-16-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:46:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ntfs: failed or short DIO fallback leaves zeroed edge
  clusters dirty
- [Medium] ntfs: duplicate writeback and invalidation in
  ntfs_dio_write_iter()
- [Medium] ntfs: quadratic O(N^2) runlist scan on IOMAP_NOWAIT direct
  writes
- [Medium] ntfs: appending O_DIRECT writes on NTFS 3.x demoted to
  buffered I/O
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
  on delalloc
--

commit d75e471c927641bd7c0a1aab7b500a7db271b1de
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This commit stops direct I/O writes from allocating holes in
ntfs_write_da_iomap_begin_non_resident(), returning -ENOTBLK so
ntfs_dio_write_iter() falls back to buffered writes via
direct_write_fallback().  It also adds an IOMAP_NOWAIT range check and
enables zero_new for direct I/O allocations of delalloc runs.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5a430d681b87a..0c49741e9dfb3 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -825,22 +826,32 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *io=
cb, struct iov_iter *from,
>  		inode_dio_wait(file_inode(iocb->ki_filp));
> =20
>  		written =3D ntfs_file_buffered_write(iocb, from);
> -		if (written < 0) {
> -			ret =3D written;
> -			goto out;
> -		}
> -
> -		ret +=3D written;
> -		end =3D iocb->ki_pos + written - 1;
> -		ret2 =3D filemap_write_and_wait_range(iocb->ki_filp->f_mapping,
> -				offset, end);
> -		if (ret2) {
> -			ret =3D ret2;
> -			goto out;
> +		/*
> +		 * The write zeroed the parts of its edge clusters that it does
> +		 * not cover in the page cache: write them back with the data,
> +		 * and drop them, as direct_write_fallback() drops the rest, so
> +		 * that later direct I/O does not find them.
> +		 */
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
Can a failed or short buffered fallback leave zeroed edge clusters dirty in
the page cache and LCN_DELALLOC in ni->runlist?

When ntfs_file_buffered_write() hits a hole below ni->initialized_size,
ntfs_write_simple_iomap_begin_non_resident() converts the hole to
LCN_DELALLOC and calls ntfs_zero_new_cluster() on the leading and trailing
partial clusters before any user bytes are copied.  If copying from
userspace then fails with -EFAULT (written < 0) or completes short,
iomap_write_delalloc_release() preserves those LCN_DELALLOC extents because
their folios are dirty.

Because this block is skipped when written <=3D 0 and only covers up to
round_up(iocb->ki_pos, cs) - 1 on a short write, the zeroed edge clusters
are neither written back nor invalidated.  Background writeback will later
allocate them on disk even after a failed write, and subsequent IOCB_NOWAIT
direct writes will hit LCN_DELALLOC and fail with -EAGAIN.

> -		invalidate_mapping_pages(iocb->ki_filp->f_mapping,
> -					 offset >> PAGE_SHIFT,
> -					 end >> PAGE_SHIFT);
> +		ret =3D direct_write_fallback(iocb, from, ret, written);

[Severity: Medium]
Does calling direct_write_fallback() here run writeback and page-cache
invalidation twice on every successful buffered fallback?

When written > 0, the block above already writes back, rewinds iocb->ki_pos
on error, and invalidates [round_down(pos, cs), round_up(iocb->ki_pos, cs)
- 1], which is a superset of [pos, iocb->ki_pos - 1].
direct_write_fallback() then calls filemap_write_and_wait_range() and
invalidate_mapping_pages() again over [pos, iocb->ki_pos - 1].

Whenever any page of the inode remains cached (mapping->nrpages !=3D 0), the
second flush performs another filemap_fdatawrite_range() and wait pass, and
a concurrent writeback error landing between the two flushes causes
direct_write_fallback() to rewind iocb->ki_pos and discard the already
persisted fallback bytes.  The comment above also says
direct_write_fallback() drops the rest of the range, when the wider range
was already invalidated.  Combining ret and written directly instead of
calling direct_write_fallback() avoids the duplicate pass.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 9c1a733ff11c3..b19a6a6e25305 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -770,7 +791,31 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  	zero_new =3D (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
>  		    (offset | length) & vol->cluster_size_mask) ||
>  		   ntfs_iomap_flags & NTFS_IOMAP_FLAGS_ZERO_NEW;
> +	/*
> +	 * Direct I/O does not fill holes: the new clusters would be in the
> +	 * runlist, readable by buffered reads, page faults and splice(),
> +	 * before the data reaches them.  ntfs_dio_write_iter() writes the
> +	 * rest of the request through the page cache instead.  It can still
> +	 * allocate a delalloc run whose folios are gone (writeback failed to
> +	 * allocate it), so zero what it allocates before the runlist shows it.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO)
> +		zero_new =3D true;

[Severity: Medium]
Can setting zero_new =3D true for direct I/O trigger an uncapped synchronous
zeroout while holding mrec_ni->mrec_lock and exclusive ni->runlist.lock?

ntfs_write_da_iomap_begin_non_resident() sets max_clu_count from the full
request length with no upper cap, and ntfs_attr_map_cluster() only skips
LCN_HOLE when skip_holes is set.  If a blocking direct write hits a
multi-cluster orphaned LCN_DELALLOC run, ntfs_attr_map_cluster() allocates
the whole run and calls ntfs_dio_zero_range() -> blkdev_issue_zeroout()
with BLKDEV_ZERO_NOUNMAP while both exclusive locks remain held.

That stalls concurrent reads, page faults, and metadata operations on the
inode for the duration of the zeroout I/O, and causes 2x write
amplification before direct I/O overwrites the same clusters.  Returning
-ENOTBLK for LCN_DELALLOC as well, or capping max_clu_count for zeroed DIO
allocations, would avoid the lock-hold stall.

>  	down_write(&ni->runlist.lock);
> +	/*
> +	 * iomap submits the bios of each mapping before it asks for the next,
> +	 * so a NOWAIT write that met a hole after the first mapping would
> +	 * return -EAGAIN with that part written, and one that met a delalloc
> +	 * run would block to allocate it.  Check the whole range first.
> +	 */
> +	end_vcn =3D ntfs_bytes_to_cluster(vol, round_up(offset + length,
> +						      vol->cluster_size));
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && flags & IOMAP_NOWAIT &&
> +	    !ntfs_range_is_allocated(ni, vcn, end_vcn)) {
> +		up_write(&ni->runlist.lock);
> +		mutex_unlock(&mrec_ni->mrec_lock);
> +		return -EAGAIN;
> +	}

[Severity: Medium]
Does this check turn IOMAP_NOWAIT direct writes on fragmented files into an
O(N^2) runlist scan under exclusive locks?

__iomap_dio_rw() invokes ntfs_dio_iomap_begin() once per contiguous extent
with IOMAP_NOWAIT still set and offset + length remaining at the end of the
full write.  Because ntfs_file_open() sets FMODE_NOWAIT, io_uring sets
IOCB_NOWAIT on initial O_DIRECT writes, so a write spanning N allocated
extents calls ntfs_range_is_allocated() N times while holding both
mrec_ni->mrec_lock and write-locked ni->runlist.lock, linearly walking
O(N^2) runlist elements and stalling concurrent readers and page faults.

Since ntfs_file_write_iter() already holds inode_lock(vi) across
ntfs_dio_write_iter(), checking ntfs_range_is_allocated() once under
down_read(&ni->runlist.lock) before iomap_dio_rw() would keep this O(N)
under a shared lock.

[ ... ]

> @@ -785,11 +830,18 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
> +			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
> +					    NTFS_IOMAP_FLAGS_DIO), zero_new);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);
>  	if (err)
>  		return err;
> +	/*
> +	 * ntfs_dio_write_iter() falls back to a buffered write.  A NOWAIT
> +	 * write does not get here, the check above found the hole.
> +	 */
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn =3D=3D LCN_HOL=
E)
> +		return -ENOTBLK;

[Severity: Medium]
Does returning -ENOTBLK for every LCN_HOLE demote all appending O_DIRECT
writes on NTFS 3.x volumes to buffered I/O?

On default NTFS 3.x mounts (when NVolDisableSparse is not set),
ntfs_expand_for_write() -> ntfs_non_resident_attr_expand() appends LCN_HOLE
runs before ntfs_dio_write_iter() runs.  Every appending O_DIRECT write
(such as dd oflag=3Ddirect or fio --direct=3D1) now pays for a failed
iomap_dio_rw() probe before falling back to page-cache allocation, CPU
copying in ntfs_file_buffered_write(), synchronous writeback, and page
invalidation.

By contrast, ext2 only disables direct I/O block creation for holes below
i_size in ext2_iomap_begin(), keeping zero-copy DMA direct I/O for
appending writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D16
