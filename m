Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838728;
	b=qhZ/ml1aV0wI72qn57w0kFerzBqOabZEXY5zFoukTTpY9cWSedrjEIRAyRhXst7a5ogp
	 y6UKwhtXLk5fiRMdWT5txwA8uT3EkW6h41YdWVAfCTMFDyLwDQDgydKuI1/pjFVw9yZoB
	 HLO53Aup2KWrcYbPbJzlXXF86w81ZjFlIFrB/9mG0X4IdYsYio43C9nUOqB8I/fhK4/n7
	 ju8JUIDnee3dy85TPDxnOuFX8q9tsxzB+8CEFLg/BvYZZGYZ9u2OQ6Wv511xVykxqsMEb
	 WUWks6AT597Pcr6JzbkgxIyPlUzPMUrArA48UV2l2v3GyZ3F42C75rcQVqFWYFxFU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VpSmmyc2aM0na0f0qbyL0831Byz9j+DIXiJpgPXf0Tk=;
	b=XSfnah4iZ0UajHT4VbnYzMJPgnwDIr2xkoA6TJr91posO9kQ0ZMx+V8daXJoECVHrYGi
	 OKRBLHwe+7rTnKL9azLxPfAfqxDw4+YKWClLwHFrof5vft2j93c0bffcWa5wi5SCBb9vk
	 +hUbtj4RWW/qsXZywMm4l0Q/1jk4xZ6U9hxH5mHATuQp5c9fo6Ix3rC6kHwj6YyQa1RC/
	 l1LxBqVy1+ZGb+uZP966u3U4diwSW/bMlx5cBQDjZnnCl95VodVlrhuNx5NvEJ9BHkObz
	 HWuLiY82iQfDdbWYjJCRXX0NiHc3Mx9t+qdPbLlEz6pWLZSW2lyG2zoz6ABv8/9kvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J8/+j922";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D79606A33B;
	Mon, 21 Dec 2026 07:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J8/+j922
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924FA1F000DE;
	Mon, 21 Dec 2026 07:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838728;
	bh=VpSmmyc2aM0na0f0qbyL0831Byz9j+DIXiJpgPXf0Tk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J8/+j922ZSQtHamxX4erZ6CMEtuv0hHcT6/dqqb14QS98Tq6hMbq3lurmNOKGRH6x
	 Qqh5XH7LOmgbVEZimg1x/r7h5y1ddSOWpD8c1UpUgqJNo4jZNNYLnkn0XXhlrlHVG7
	 26XYv7aBG0jMfeyTswXilVbYAEOHW3qbgqOvpSZj+zR7OXTNabgwPP0nCAxpToer2h
	 mrfzh3YT63IaWE/Qu0kUwmK9arM9Mh3B4exlXE727yV41HG5ZNXIlP3BaVCxTdCeBc
	 eVmYWcR/uJEXh673v0STFXYghf1XS+WA3WGGG1sU+X/uWN+MnHG2ZXLc/efeyQCXEi
	 UG5rFKwF4v+JQ==
Message-ID: <sashiko-outbox-281115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 16/20] ntfs: write through the page cache when
 direct I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-16-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-16-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:38:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ntfs: appending O_DIRECT writes demoted to buffered I/O after
  DIO probe
- [Medium] ntfs: duplicate writeback and invalidation in
  ntfs_dio_write_iter()
- [Medium] ntfs: quadratic O(N^2) runlist scan on IOMAP_NOWAIT direct
  writes
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
  on delalloc
- [Medium] ntfs: ntfs_dio_write_iter() skips edge-cluster flush on
  failed/short write
--

commit 966f5a645417bfcbbd175f7807411d8ba37fee1a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This commit changes direct I/O writes on holes to return -ENOTBLK and
fall back to buffered I/O, checks the whole range up front for NOWAIT
writes, and zeroes newly allocated delalloc clusters before publishing
them in the runlist.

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
Does this leave dirty edge-cluster folios in the page cache when
ntfs_file_buffered_write() fails or returns a short write?

Before any user bytes are copied, ntfs_write_simple_iomap_begin_non_residen=
t()
converts the hole to LCN_DELALLOC and calls ntfs_zero_new_cluster() on the
leading and trailing partial clusters below ni->initialized_size, dirtying
their folios.  If the copy then faults with -EFAULT at byte 0 or stops shor=
t,
iomap_write_delalloc_release() skips punching delalloc runs that already ha=
ve
dirty folios, and this block either does not run or only flushes up to
iocb->ki_pos.

Those leftover dirty folios and LCN_DELALLOC reservations get allocated on
disk later by writeback for an unwritten range, and cause subsequent
IOCB_NOWAIT direct I/O on those clusters to fail with -EAGAIN.

> +		ret =3D direct_write_fallback(iocb, from, ret, written);

[Severity: Medium]
Why call direct_write_fallback() after flushing and invalidating [start, en=
d]?

Since [start, end] is already a cluster-aligned superset of
[pos, iocb->ki_pos - 1], direct_write_fallback() runs
filemap_write_and_wait_range() and invalidate_mapping_pages() a second time
over the written subrange whenever any page remains cached on the inode.  If
an unrelated writeback error lands between the two flushes, it also rewinds
iocb->ki_pos and discards the bytes already written.  Combining ret and
written directly here avoids the duplicate pass.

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
>  	down_write(&ni->runlist.lock);

[Severity: Medium]
Can setting zero_new for DIO stall the inode under mrec_lock and runlist.lo=
ck?

When a blocking direct write hits an LCN_DELALLOC run, max_clu_count is
uncapped (derived from the full request length), so ntfs_attr_map_cluster()
allocates the whole contiguous run and runs synchronous ntfs_dio_zero_range=
()
-> blkdev_issue_zeroout(..., BLKDEV_ZERO_NOUNMAP) over all of it while hold=
ing
both exclusive mrec_ni->mrec_lock and write-locked ni->runlist.lock.  That
stalls concurrent reads, faults, and metadata operations on the inode for t=
he
duration of the zeroout and doubles the disk writes before DIO overwrites t=
he
same clusters.

Returning -ENOTBLK for LCN_DELALLOC as well, or capping max_clu_count for
zeroed DIO allocations, would bound the lock hold time.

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
Does this turn IOMAP_NOWAIT direct writes into an O(N^2) runlist scan?

__iomap_dio_rw() keeps IOMAP_NOWAIT set across its iomap_iter() loop, and
ntfs_attr_map_cluster() returns one runlist element per call while
offset + length stays at the end of the request.  On a fragmented file
spanning N extents (for example via io_uring, since ntfs_file_open() sets
FMODE_NOWAIT), ntfs_range_is_allocated() walks the remaining runlist on eve=
ry
extent while holding mrec_ni->mrec_lock and write-locked ni->runlist.lock.

Since ntfs_file_write_iter() already holds inode_lock() across
ntfs_dio_write_iter(), a single read-locked ntfs_range_is_allocated() check
before iomap_dio_rw() would keep this O(N).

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
Should appending O_DIRECT writes stay direct, or at least skip the wasted
iomap_dio_rw() round-trip?

On default NTFS 3.x volumes, ntfs_expand_for_write() ->
ntfs_non_resident_attr_expand() inserts an LCN_HOLE run for every extending
write.  ntfs_file_write_iter() then still enters ntfs_dio_write_iter() ->
iomap_dio_rw(), invalidating pages and taking mrec_lock and runlist.lock on=
ly
to hit that LCN_HOLE, return -ENOTBLK, tear down DIO, and fall back to
synchronous buffered I/O.

Unlike ext2 (which only forbids block allocation for holes below i_size) and
gfs2 (which short-circuits writes beyond EOF before iomap_dio_rw()), every
appending O_DIRECT write now loses zero-copy DMA and pays a wasted DIO probe
first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D16
