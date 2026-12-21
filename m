Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843396;
	b=24L7kGBWtVi+MJUb3SHDs3uUPZXtzyhfmybrJMSdAljIUS2OQjLOzpyMvLLQA5OjunEc
	 Gp7f0UjPDNAokCtdc110/yUTOqw05gIxqHJBo6+2ZeiDiuNGNw/3uBYy2hv8J+Ux4oS5L
	 xWM6pKdRBBtVVzxxxcASIlIIqbH9MsUH7XJKLHx1amvxbK4mN30igZFoOmOvoznlEwpc1
	 c8//29mgoYCmchvx6K+qR4pj/9VEkSneVuUcC1Hek1xSOTIX68lkkydcR/gJKjSjolw7h
	 szcqu0eA+IPXM028iwK9BKqdBgQ7KHrjLQ9V/9n9aBOFPNs00OtLelapihBSRZeLxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zbV8dG1SdFNnT5PEc5D1ny9hgHXZskuXEKi1xpIEI5I=;
	b=2w/S1AEcLzd/n8Nltc5i39SBRw0F4M9/pqjbPMonO0ZpYCdJvMV8P53BjC4tAmrP1SlV
	 2wxLn27MKaYXS5U8HnbmTjcBEkelF84v5q9mNtdemWFOUkqdrw0V/zqQfdL9034PbuGW+
	 XCiUt4eVy3JLNnE9uE/jPJ0wS/mg+oWnguaFmC+rIgkPMwMMMyxtwesHGs1H1C2Ggom6n
	 w04hNbHU4UsQLbLU3BGrvCXNbW4As5mrfR6srTpzCtDrrBXx9qGfx6e9pCRFi4SYdnleL
	 zKn5OWNae9FtOf5RRM7G87If/T5tskLRQw1CW8sV8zPFN/xESBmUKLqqDs3/tQTIYzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fgpl1EFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E474606A31A;
	Mon, 21 Dec 2026 08:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fgpl1EFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B65831F000D9;
	Mon, 21 Dec 2026 08:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843395;
	bh=zbV8dG1SdFNnT5PEc5D1ny9hgHXZskuXEKi1xpIEI5I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fgpl1EFlJ9d+x+H+8GcYMa9NMIJNdmkvCthA2rWyLBmgahmj3k5u6F/a3QEODtyG1
	 401mcKuaathHImNjFeTzMzjhqUaLOTIQxi6JGqeoybPROKEFKTepf2DBj4MHSiEah+
	 GKLjfQA0wxJqN3U0NyljzdPlM7SDuUILN2rCky2PwQYX7VHSVSjJtwNnaksM6+iuqp
	 RaN2Wv40O952haXagjkriLmbc7FCkhQnEFgZBPU/EXKbj3/k3Ih2zL30GL70Xj2T/R
	 henM9tvCPyBy19iZh+V0X29zElaKhbL7HdKPRpcNbtEuPLaqJhr84VnbzATxfoXtyw
	 sW9f93HLiFXJA==
Message-ID: <sashiko-outbox-281286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 16/21] ntfs: write through the page cache when
 direct I/O hits a hole
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-16-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-16-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:56:35 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] ntfs: unaligned O_DIRECT writes to holes bypass EINVAL via
  fallback
- [Medium] ntfs: duplicate writeback and invalidation in
  ntfs_dio_write_iter()
- [Medium] ntfs: ntfs_dio_write_iter() skips edge-cluster flush on
  failed/short write
- [Medium] ntfs: quadratic runlist scan in ntfs_range_is_allocated() on
  NOWAIT DIO
- [Medium] ntfs: uncapped DIO zeroout under mrec_lock and runlist.lock
  on delalloc
- [Medium] ntfs: appending O_DIRECT writes demoted to buffered I/O after
  DIO probe
- [Medium] ntfs: NULL dereference in ntfs_range_is_allocated() with
  stale runlist.count
--

commit 20d94526f3ae357988753242bbb0c1f16684a487
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: write through the page cache when direct I/O hits a hole

This patch makes direct I/O writes return -ENOTBLK when hitting a hole in
ntfs_write_da_iomap_begin_non_resident() so ntfs_dio_write_iter() falls back
to a buffered write via direct_write_fallback().  It also adds a NOWAIT
allocation check in ntfs_range_is_allocated() and zeroes newly allocated
delalloc clusters before exposing them in the runlist.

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
Can this leave pre-zeroed edge clusters dirty in the page cache when
ntfs_file_buffered_write() fails or returns a short write?

Before copying user bytes into a sparse hole below ni->initialized_size,
ntfs_write_simple_iomap_begin_non_resident() converts the range to
LCN_DELALLOC and calls ntfs_zero_new_cluster() to zero and dirty both edge
clusters.  If iomap_write_iter() then faults with -EFAULT at byte 0 or after
a partial copy, iomap_write_delalloc_release() preserves extents covered by
dirty folios, while this block only flushes [round_down(pos, cs),
round_up(iocb->ki_pos, cs) - 1] when written > 0.

Those leftover dirty folios stay LCN_DELALLOC in ni->runlist, so background
writeback later allocates disk blocks for an unwritten hole and subsequent
IOCB_NOWAIT direct I/O on those clusters fails with -EAGAIN.

> -		invalidate_mapping_pages(iocb->ki_filp->f_mapping,
> -					 offset >> PAGE_SHIFT,
> -					 end >> PAGE_SHIFT);
> +		ret =3D direct_write_fallback(iocb, from, ret, written);

[Severity: Medium]
Does calling direct_write_fallback() here duplicate the writeback and
invalidation just performed above?

When written > 0, the block above already runs filemap_write_and_wait_range=
()
and invalidate_mapping_pages() over the cluster-aligned superset
[start, end], and direct_write_fallback() unconditionally runs both again on
[pos, iocb->ki_pos - 1].  Whenever any unrelated page on the inode is cache=
d,
mapping_needs_writeback() returns true and triggers a second writeback/wait
scan, and an unrelated writeback error arriving between the two calls would
rewind iocb->ki_pos and discard already-persisted bytes.

The comment above also states that direct_write_fallback() drops the rest of
the range, which contradicts the code since [start, end] already covers the
entire write.  Combining ret and written directly after the cluster-aligned
flush would avoid both the duplicate pass and the mismatch.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index a56fa31b703a9..0ca74a194e270 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -742,6 +742,27 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
>  /* Zero the clusters ->iomap_begin() allocates before mapping them. */
>  #define	NTFS_IOMAP_FLAGS_ZERO_NEW	BIT(5)
> =20
> +/*
> + * Return true if clusters [vcn, end) of @ni are all allocated, false if=
 a
> + * hole, a delalloc run or a part of the runlist that is not mapped lies=
 in
> + * the range.
> + */
> +static bool ntfs_range_is_allocated(struct ntfs_inode *ni, s64 vcn, s64 =
end)
> +{
> +	struct runlist_element *rl;
> +
> +	lockdep_assert_held(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
> +	if (IS_ERR(rl))
> +		return false;
> +	for (; vcn < end; rl++) {
> +		if (!rl->length || rl->lcn < 0)
> +			return false;
> +		vcn =3D rl->vcn + rl->length;
> +	}
> +	return true;
> +}

[Severity: Medium]
Can ntfs_range_is_allocated() trigger a NULL pointer dereference in
__ntfs_attr_find_vcn_nolock() when ni->runlist.rl is NULL with a stale
ni->runlist.count?

__ntfs_attr_find_vcn_nolock() only checks runlist->count <=3D 1 before
dereferencing runlist->rl.  If a prior truncate hits an allocation failure =
in
ntfs_rl_truncate_nolock(), ntfs_non_resident_attr_shrink() frees
ni->runlist.rl and sets it to NULL without resetting ni->runlist.count to 0.
A subsequent IOCB_NOWAIT direct write now calls ntfs_range_is_allocated()
before ntfs_attr_map_cluster() can remap the runlist, dereferencing NULL.

Checking !runlist->rl in __ntfs_attr_find_vcn_nolock() (or in
ntfs_range_is_allocated()) and resetting ni->runlist.count =3D 0 whenever
ni->runlist.rl is cleared would prevent this.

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
Can setting zero_new =3D true here stall concurrent readers and cause 2x wr=
ite
amplification when a blocking direct write hits a large delalloc run?

With zero_new set, ntfs_attr_map_cluster() allocates up to the uncapped
max_clu_count for an LCN_DELALLOC run and runs synchronous
ntfs_dio_zero_range() (blkdev_issue_zeroout() with BLKDEV_ZERO_NOUNMAP) over
the entire extent while holding both mrec_ni->mrec_lock and write-locked
ni->runlist.lock, before direct I/O overwrites the same clusters.  Since
ntfs_read_iomap_begin_non_resident() takes down_write(&ni->runlist.lock),
all concurrent reads, page faults, and metadata operations on the inode sta=
ll
for the duration of the zeroout.

Returning -ENOTBLK for LCN_DELALLOC as well as LCN_HOLE, or capping
max_clu_count, would avoid both the unbounded lock hold and the extra write=
s.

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
Does calling ntfs_range_is_allocated() inside
ntfs_write_da_iomap_begin_non_resident() turn NOWAIT direct writes on
fragmented files into an O(M^2) runlist scan under exclusive locks?

__iomap_dio_rw() keeps IOMAP_NOWAIT set across every iomap_iter() callback
with offset + length unchanged, and ntfs_attr_map_cluster() caps each mappi=
ng
to one contiguous runlist element.  An IOCB_NOWAIT direct write (such as fr=
om
io_uring) spanning M extents therefore calls ntfs_range_is_allocated() M
times, walking M * (M + 1) / 2 runlist elements while holding exclusive
mrec_ni->mrec_lock and write-locked ni->runlist.lock and stalling concurrent
reads.

Since ntfs_file_write_iter() already holds inode_lock(), a single pre-check
under down_read(&ni->runlist.lock) before iomap_dio_rw() would keep this
O(M).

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
Does returning -ENOTBLK here allow unaligned O_DIRECT writes to holes to
silently succeed instead of returning -EINVAL?

Neither ntfs_file_write_iter() nor ntfs_dio_write_iter() checks O_DIRECT
alignment before calling iomap_dio_rw(); alignment is only enforced in
iomap_dio_bio_iter() after ->iomap_begin() returns a mapped extent.
Returning -ENOTBLK for LCN_HOLE bypasses that check and falls through to
ntfs_file_buffered_write(), so unaligned O_DIRECT writes to holes or
extending writes on NTFS 3+ volumes now succeed (or return -EAGAIN under
IOCB_NOWAIT), whereas unaligned O_DIRECT writes to allocated clusters and
unaligned O_DIRECT reads in ntfs_file_read_iter() still return -EINVAL,
contradicting the STATX_DIOALIGN alignment advertised by ntfs_getattr().

[Severity: Medium]
Does returning -ENOTBLK for every LCN_HOLE demote all appending O_DIRECT
writes on default NTFS 3+ volumes to synchronous buffered I/O after a wasted
DIO probe?

On default NTFS 3+ mounts, ntfs_non_resident_attr_expand() appends an
LCN_HOLE run before ntfs_file_write_iter() calls ntfs_dio_write_iter(), so
every appending O_DIRECT write pays for iomap_dio_rw() setup, locking,
runlist lookup, and teardown before falling back to page-cache allocation,
data copy, writeback, and invalidation.  Unlike ext2 (which keeps DIO writes
at or beyond i_size on the direct path) or gfs2 (which short-circuits writes
beyond EOF before calling iomap_dio_rw()), this neither preserves direct
appends nor avoids the wasted DIO probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D16
