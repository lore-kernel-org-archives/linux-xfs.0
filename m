Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961085;
	b=Selg8AZH8xEZrhhuhhWKGT35O2YjW/hfCuC7TGvMMDcQHMKRutq3PsF6W428NDMcvBIA
	 SpQKV8DwuwTDMcuPzalxYPkYaE48iTjAEf1LOCrd22yrmj64GyArbkaRmx2ykQJV2YZPg
	 6DQugyDaM+jAzWnKHunkiT2ETM2Cu/GumeCSsYfpViBdoeNSiFsBx1625G5zb/DDQhnDQ
	 x2a/2dXNje4q0IQsnXWEXKgxjSuLRJbfftjc2a1SMFMu0kIaaLj2e8fk5klq//oBBsmHd
	 URlNpyMk5kvltVNqAMtdTND6DQRx3rJDu+Lon6jxozgrMFBx5rBpk1ZfDN+yWUsqvrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dQOzzBx7XpJ8pb6oU30n/LE3idmSC1gU4IgK0TEsO10=;
	b=xOrs7WflgLrqBXFhfumGH7SKNyVtU6qX9msMb7zkL5xm9aoLxKE283THrLfkwPOU7Clf
	 a3bAtb5DUdH3JuPDKKhCpIGM8cnHb0LesOqKkUWXwd/9N2ayNw1s7D8/CkJ1MEQQSDkbD
	 gk9EsQbbp6i2u/aGW+zpP5tXEBJvZrQzOwkOhohcoXTGmxrb1xlJ1Y50kD3i1e1j2m6Hp
	 mr/Hqu3d10sIjlU5ifDq8BuhU2fomMiHvfNTq6eX4vjtl6lJ2aZronM7daK0X2nz7Ib0F
	 /MQoQWPEudr7Yo0zd4FUILyiIfFWB0aNEyWS7OSZNIDLD6A7vtKZ+0/H39Z/YqmX0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFFe6+Uq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C7F606A31A;
	Tue, 22 Dec 2026 17:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFFe6+Uq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 785AB1F000D9;
	Tue, 22 Dec 2026 17:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961085;
	bh=dQOzzBx7XpJ8pb6oU30n/LE3idmSC1gU4IgK0TEsO10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFFe6+UqWpvlR+c4lsDGAcmudgCD9j8Va01MfRplY30xi9RnAOTFvwK5qJ5WKgpeG
	 LzINTJ7K6xKkDasJ7+nZZdLf98RNmJWTAc6Oa3uPDyknfQ/I+fQ/d6/LzXI7bfFQ79
	 2N8QUcAkQoWmswuaa6dLCTWNhYA/1gdGYWUWcAaxggkSA7PG7f7efLrqOvd5cFd/M7
	 5D1/UoCefkhT6F5pKE4SIoASKN9jP3lVAG9F5pbsfrC67s/qkV6LgfqGxS3iPf1yE9
	 mw8pVc5g0iCjhe48tsJOZwva6CU3dicOvCNSW5DR4xXrhkZbrxFTeR7gNAxydZYrQQ
	 M3ak8PkGgcLzA==
Message-ID: <sashiko-outbox-284741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 17/23] ntfs: write through the page cache when
 direct I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-17-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-17-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:38:05 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] ntfs: unlocked initialized_size raise in dio_end_io() races
  with read iomap
- [High] ntfs: torn initialized_size read in
  ntfs_file_write_dio_end_io()
- [Medium] ntfs: IOCB_NOWAIT check runs after mutations and blocks in
  rollback
- [Medium] ntfs: ntfs_range_is_allocated() blocks on down_read() for
  IOCB_NOWAIT
- [Medium] ntfs: ntfs_file_write_dio_end_io() raises i_size without
  invalidate_lock
- [Medium] ntfs: unconditional size_lock read lock in
  ntfs_file_write_dio_end_io()
- [Medium] ntfs: incomplete O_DIRECT alignment checks in
  ntfs_dio_write_iter()
- [Low] ntfs: premature 16 MiB clamp splits large contiguous O_DIRECT
  overwrites
--

commit 85c9c0324ff10dd09edf6e24ddea70bf64eaa1cf
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This commit stops direct I/O writes from allocating holes in-place by
returning -ENOTBLK from the iomap handler and falling back to buffered
writes, while keeping direct appends direct by raising initialized_size
and i_size in the DIO completion handler.  It also adds an IOCB_NOWAIT
pre-check for allocated ranges and zeroes newly allocated delalloc runs
before exposing them in the runlist.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index b908e5d049b19..4f58f09b069b2 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -775,6 +775,30 @@ static int ntfs_file_write_dio_end_io(struct kiocb *=
iocb, ssize_t size,
>  		return error;
> =20
>  	if (size) {
> +		struct ntfs_inode *ni =3D NTFS_I(inode);
> +		loff_t end =3D iocb->ki_pos + size, init_size;
> +		unsigned long flags;
> +
> +		read_lock_irqsave(&ni->size_lock, flags);
> +		init_size =3D ni->initialized_size;
> +		read_unlock_irqrestore(&ni->size_lock, flags);

[Severity: Medium]
Can this size_lock acquisition be gated behind i_size_read(inode) < end?

Every non-zero direct I/O completion now disables IRQs and takes
ni->size_lock, bouncing cacheline 0 of struct ntfs_inode across CPUs
during concurrent async overwrites.  Because ntfs_file_write_iter()
already extends ni->initialized_size up to at least i_size before direct
I/O starts, end > ni->initialized_size cannot hold when
end <=3D i_size_read(inode).

> +		/*
> +		 * A direct append raises the sizes only now that its data is
> +		 * on disk, see ntfs_file_write_iter().  It waits for its I/O,
> +		 * so this is not a completion interrupt.
> +		 */
> +		if (end > init_size) {
> +			struct ntfs_inode *mrec_ni =3D ntfs_base_inode(ni);
> +			int err;
> +
> +			lockdep_assert_held_write(&inode->i_rwsem);
> +			mutex_lock(&mrec_ni->mrec_lock);
> +			err =3D ntfs_attr_set_initialized_size(ni, end);
> +			mutex_unlock(&mrec_ni->mrec_lock);
> +			if (err)
> +				return err;
> +		}

[Severity: High]
Does ntfs_attr_set_initialized_size() write ni->initialized_size without
holding ni->size_lock, allowing a torn 64-bit read here on 32-bit SMP?

CPU0 (async DIO overwrite)        CPU1 (extending write)
ntfs_file_write_iter()
  iomap_dio_rw(..., 0)
    -> -EIOCBQUEUED
  inode_unlock(vi)
                                  ntfs_file_write_iter()
                                    inode_lock(vi)
                                    ntfs_attr_set_initialized_size()
                                      ni->initialized_size =3D 0x100000000
                                        (low 32 bits written as 0)
<softirq>
iomap_dio_done()
  ntfs_file_write_dio_end_io()
    init_size =3D ni->initialized_size  <-- torn read sees 0
    if (end > init_size)
      mutex_lock(&mrec_ni->mrec_lock) <-- sleep in atomic, no i_rwsem

Because ntfs_attr_set_initialized_size() updates ni->initialized_size
without write_lock_irqsave(&ni->size_lock, flags), a 64-bit store
crossing a 4 GiB boundary can tear on 32-bit SMP.  An async overwrite
completing without inode->i_rwsem then trips
lockdep_assert_held_write(&inode->i_rwsem) and sleeps on
mrec_ni->mrec_lock in atomic BIO completion context (or, when run on
s_dio_done_wq, overwrites ni->initialized_size backwards to end).
Taking ni->size_lock in ntfs_attr_set_initialized_size() would prevent
the torn read.

[Severity: High]
Can raising ni->initialized_size here without filemap_invalidate_lock
race with ntfs_read_iomap_begin_non_resident() and map past the end of a
physical extent?

fs/ntfs/iomap.c:ntfs_read_iomap_begin_non_resident() {
    ...
	if (!(flags & IOMAP_ZERO) &&
			iomap->type =3D=3D IOMAP_MAPPED &&
			iomap->offset < ni->initialized_size &&
			iomap->offset + iomap->length > ni->initialized_size) {
		iomap->length =3D round_up(ni->initialized_size, 1 << inode->i_blkbits) -
			iomap->offset;
	}
    ...
}

CPU0 (page fault / readahead)     CPU1 (direct append)
ntfs_read_iomap_begin_non_resident()
  iomap->length =3D rl_length (1024)
  up_write(&ni->runlist.lock)
  check ni->initialized_size (512)
                                  ntfs_file_write_dio_end_io()
                                    ntfs_attr_set_initialized_size(4096)
  re-read ni->initialized_size
  iomap->length =3D 4096            <-- exceeds physical extent (1024)

Previously ni->initialized_size was updated under
filemap_invalidate_lock, which serialized against filemap_fault() and
readahead.  Moving the update here without that lock lets a concurrent
reader on a fragmented file (with cluster_size < folio_size) overwrite
iomap->length past rl_length, reading unrelated physical clusters into
the page cache and disclosing data from other files or metadata.

>  		if (i_size_read(inode) < iocb->ki_pos + size) {
>  			i_size_write(inode, iocb->ki_pos + size);

[Severity: Medium]
Can a concurrent MAP_SHARED write fault dirty the partial EOF folio
before ntfs_file_write_dio_end_io() raises i_size?

CPU0 (O_DIRECT append)            CPU1 (MAP_SHARED store past EOF)
ntfs_file_write_iter()
  filemap_invalidate_lock()
  ntfs_pagecache_zero_eof()
  i_size_write(vi, old_data_size)
  filemap_invalidate_unlock()
  iomap_dio_rw() (bio in flight)
                                  filemap_fault() / page_mkwrite()
                                    fault & dirty partial EOF folio
  ntfs_file_write_dio_end_io()
    set initialized_size & i_size
  kiocb_invalidate_post_direct_write()
    folio_unmap_invalidate()      <-- -EBUSY on dirty folio

Because ntfs_file_write_iter() drops filemap_invalidate_lock while
i_size is still at old_data_size, and ntfs_file_write_dio_end_io()
raises both sizes without re-acquiring it or zeroing the partial EOF
folio, folio_unmap_invalidate() cannot evict the dirty folio.  The stale
post-EOF mmap stores remain in the page cache and overwrite the appended
direct I/O data on writeback.

[ ... ]

> +static bool ntfs_range_is_allocated(struct ntfs_inode *ni, loff_t pos,
> +				    size_t count)
> +{
> +	struct runlist_element *rl;
> +	loff_t end =3D pos + count;
> +	bool ret =3D false;
> +
> +	down_read(&ni->runlist.lock);

[Severity: Medium]
Should this use down_read_trylock(&ni->runlist.lock) instead of
down_read()?

ntfs_range_is_allocated() is only called for IOCB_NOWAIT writes, but
concurrent writeback or ntfs_filemap_page_mkwrite() can hold
ni->runlist.lock for write across cluster allocation and up to 16 MiB of
synchronous blkdev_issue_zeroout().  Blocking here violates IOCB_NOWAIT
and can stall io_uring submission threads.

[ ... ]

> +	if (iocb->ki_flags & IOCB_NOWAIT &&
> +	    !ntfs_range_is_allocated(NTFS_I(file_inode(iocb->ki_filp)),
> +				     iocb->ki_pos, iov_iter_count(from)))
> +		return -EAGAIN;

[Severity: Medium]
Does running the IOCB_NOWAIT range check here still mutate inode state
and block on rollback before returning -EAGAIN?

By the time ntfs_dio_write_iter() is called, ntfs_file_write_iter() has
already run ntfs_file_modified() (updating timestamps and clearing
SUID/SGID) and ntfs_set_volume_flags() (blocking on the global $Volume
mrec_lock).  Returning -EAGAIN then enters ntfs_write_rollback(), which
unconditionally blocks on filemap_invalidate_lock(vi->i_mapping) even
though no sizes changed.  Moving this check next to the early
IOCB_NOWAIT checks in ntfs_file_write_iter() would avoid both.

[ ... ]

> +		/* iomap refuses such a buffer for allocated clusters, too. */
> +		if (!ret && iov_iter_alignment(from) &
> +			    bdev_dma_alignment(mapping->host->i_sb->s_bdev)) {
> +			ret =3D -EINVAL;
> +			goto out;
> +		}

[Severity: Medium]
Are O_DIRECT alignment checks missed in two cases here?

First, ntfs_dio_write_iter() runs !ntfs_range_is_allocated() before
iomap_dio_rw() checks offset/length alignment and before this buffer
alignment check, so an unaligned IOCB_NOWAIT write hitting a hole
returns -EAGAIN instead of -EINVAL.

Second, the !ret guard skips iov_iter_alignment() whenever direct I/O
has already written an earlier allocated extent before hitting a hole.
A multi-iovec pwritev() whose first iovec is aligned on an allocated
cluster and whose second iovec has a misaligned buffer on a hole
silently succeeds through the buffered fallback instead of returning
-EINVAL, contradicting STATX_DIOALIGN in ntfs_getattr().  Validating
offset, length, and iov_iter_alignment(from) at entry to
ntfs_dio_write_iter() would handle both cases.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 2581bdbeee754..d31ea7f8b947a 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -757,6 +758,27 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  		   (offset | length) & vol->cluster_size_mask &&
>  		   (vol->cluster_size > PAGE_SIZE ||
>  		    offset + length < i_size_read(inode));

[ ... ]

> +		dio_append =3D round_down(offset, vol->cluster_size) >=3D
> +			     i_size_read(inode);
> +		zero_new =3D !dio_append;
> +	}

[ ... ]

> +	/* The zeroing holds the locks, so do not zero too much. */
> +	if (zero_new)
> +		max_clu_count =3D min_t(s64, max_clu_count,
> +				      max(SZ_16M >> vol->cluster_size_bits, 1));
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
> +			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
> +					    NTFS_IOMAP_FLAGS_DIO) && !dio_append,
> +			zero_new);

[Severity: Low]
Does clamping max_clu_count to 16 MiB here unnecessarily split large
contiguous O_DIRECT overwrites of already-allocated extents?

For any non-appending direct overwrite below i_size, dio_append is false
and zero_new is true, so max_clu_count is capped before
ntfs_attr_map_cluster() checks whether the clusters are already
allocated.  Its fast path for lcn > LCN_DELALLOC returns that capped
length even though no zeroing happens, forcing extra mrec_lock and
runlist.lock acquisitions and attribute lookups every 16 MiB.  Applying
the 16 MiB cap only on the allocation/zeroing path inside
ntfs_attr_map_cluster() would avoid splitting allocated extents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D17
