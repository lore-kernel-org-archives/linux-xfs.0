Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624984;
	b=IuDS8r66yQlALnoVxt1tbLDM91/mnNUqDMETdi2XYvuXzZG5yxu5c8y//JUpX93dYOW/
	 kHxLdcQROUPlJR1HYlccpAXGOTR8gb63neBfuuI+b0s26iZLrEOrA/cyviRSyvn1uaIvz
	 GlSdP0kuBgfgRTWvR3yvAPEOofS5WBMq3GflwCyHiNJXDhSex6/r52gzl1KSRHCY9kISs
	 rcFHZfm8wQpPmL0aLcRPCwnOUE04AmAO17KGSRzVn9C6OlaAbwJvQ4kQc7h4pLb9IPFaQ
	 rUMWAnnTOk4TP1HthyAY9YPF5yntxqWNmsyG11rvUE3Eqzcu4kdyDIcPgVzREmKJv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KCOmC6gWO1IFimWpO/ISXA9ZHyK5fJegOWoSDxwUSXQ=;
	b=MhLrM1lvfbxcWgqQnnyh2D28/ZFufgRqpTsZ1uK+NZjJchtte0PjbsFGhvFP5ryQZNxS
	 SmqbeoCVKiZyNFExNBtw/C8hccl9T3cPreMsUTFLd21lrM4+YMLpe9h4ohfowsqoiXlvt
	 izn5AANRyufYebJcHG6GZdTnWfOnbQqcN2lhhCMKyHISVlbqNwEVx+uAWTl03j77W5OzU
	 O2ZBjf1/15xP4Ea3xrNP+O2i20N2YtPcHv1iYA+IzwoXVPCxpUdr4B4KXfnssFKu0u2fR
	 RWztX9fI+lPk0Inkwtm0ssakUmo6sEvTg+XEFuCqxzMwpqknmaiagJqJtDNbO+FHlyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSNDldXY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2DC606A69A
	for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 10:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSNDldXY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B541F000D9;
	Wed, 30 Dec 2026 10:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624984;
	bh=KCOmC6gWO1IFimWpO/ISXA9ZHyK5fJegOWoSDxwUSXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oSNDldXYDSdO1qG0RaZyoVedpyu70eN3gnW2Gw3vTT0WedCs5NFHVj3KvfmsvU4LX
	 vjYjgjGmokA4pq80WoyprzDDVbdaE5iNPkinkskvkYqMGINio6YEeXdxVsxnmf5Wj8
	 nwL2KZfYPR/Z6wCDfcTLLxAyuRYJRL4WHmm90C4rNIyTl+PjMK1NGudOS3+WIDAzg2
	 P897kbmKM2UDSGkZtVw++G0pJ6L9NeWNBItrwL7MnRxkcagSUMcAuxRqztr57fNhDZ
	 dqdz2pgSxBwdYdWxljegAhKda3KAOc4/MERTWR1YDUY5Uq2WIoKyuWMNynOkhlYf1l
	 Soslk7KH+mMQw==
Message-ID: <sashiko-outbox-292661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] xfs: handle cached and delalloc blocks past EOF
 in a pNFS LAYOUTCOMMIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
Cc: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261230-xfs-pnfs-delalloc-eof-v3-3-c04e646b0abe@samsung.com>
References: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
 <20261230-xfs-pnfs-delalloc-eof-v3-3-c04e646b0abe@samsung.com>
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
Date: Wed, 30 Dec 2026 10:03:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] xfs: i_size advances ahead of i_disk_size on error in
  xfs_pnfs_extend_isize()
- [Medium] xfs: non-zero data left past i_size on error in
  xfs_pnfs_extend_isize()
- [Medium] xfs: costly high-order kmalloc(blocksize) in
  xfs_pnfs_read_past_eof()
- [Medium] xfs: signed loff_t overflow in xfs_pnfs_extend_isize() skips
  reading past EOF
- [Medium] xfs: xfs_pnfs_read_past_eof() serializes single-block reads
  across large folios
- [Low] xfs: raw GFP_NOFS passed to kmalloc() in
  xfs_pnfs_read_past_eof()
--

commit 33b09be5ac77f66945a76a751ae97242844e6755
Author: Daejun Park <daejun7.park@samsung.com>

xfs: handle cached and delalloc blocks past EOF in a pNFS LAYOUTCOMMIT

This commit punches post-EOF delalloc extents and reads post-EOF disk
data into the cached EOF folio before advancing i_size during a pNFS
LAYOUTCOMMIT.

> diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
> index 06b5a49997f9b..3e90dfefb12cc 100644
> --- a/fs/xfs/xfs_pnfs.c
> +++ b/fs/xfs/xfs_pnfs.c

[ ... ]

> @@ -295,6 +296,123 @@ xfs_pnfs_validate_isize(
>  	return 0;
>  }
> =20
> +/* Copy a range past EOF from disk into the locked folio with EOF. */
> +static int
> +xfs_pnfs_read_past_eof(
> +	struct xfs_inode	*ip,
> +	struct folio		*folio,
> +	loff_t			pos,
> +	loff_t			end)
> +{
> +	struct xfs_buftarg	*btp =3D xfs_inode_buftarg(ip);
> +	unsigned int		blocksize =3D i_blocksize(VFS_I(ip));
> +	void			*buf;
> +	int			error =3D 0;
> +
> +	if (pos >=3D end)
> +		return 0;
> +
> +	buf =3D kmalloc(blocksize, GFP_NOFS);

[Severity: Medium]
Can kmalloc(blocksize, GFP_NOFS) fail or stall under fragmentation on
64 KiB blocksize filesystems?

On a 4 KiB-page kernel with 64 KiB XFS blocks, this requests an order-4
contiguous allocation (above PAGE_ALLOC_COSTLY_ORDER) while holding
XFS_IOLOCK_EXCL, XFS_MMAPLOCK_EXCL, and the folio lock.  Using kvmalloc()
with xfs_rw_bdev() avoids high-order contiguous allocations.

[Severity: Low]
Should this use memalloc_nofs_save() / memalloc_nofs_restore() with
GFP_KERNEL instead of passing GFP_NOFS directly?  Scoped NOFS allocation
is preferred here and is also required if switching to kvmalloc().

> +	if (!buf)
> +		return -ENOMEM;
> +
> +	while (pos < end) {
> +		unsigned int		off =3D pos & (blocksize - 1);
> +		size_t			len =3D min_t(loff_t, blocksize - off,
> +						    end - pos);
> +		struct xfs_bmbt_irec	imap;
> +		int			nimaps =3D 1;
> +		unsigned int		lock_mode;
> +
> +		lock_mode =3D xfs_ilock_data_map_shared(ip);
> +		error =3D xfs_bmapi_read(ip, XFS_B_TO_FSBT(ip->i_mount, pos), 1,
> +				&imap, &nimaps, 0);
> +		xfs_iunlock(ip, lock_mode);
> +		if (error)
> +			break;
> +
> +		if (xfs_bmap_is_written_extent(&imap)) {
> +			error =3D bdev_rw_virt(btp->bt_bdev,
> +					xfs_fsb_to_db(ip, imap.br_startblock),
> +					buf, blocksize, REQ_OP_READ);
> +			if (error) {
> +				/* Report -EIO, as a buffered read does. */
> +				error =3D -EIO;
> +				break;
> +			}
> +			memcpy_to_folio(folio, offset_in_folio(folio, pos),
> +					buf + off, len);
> +		} else {
> +			folio_zero_range(folio, offset_in_folio(folio, pos),
> +					len);
> +		}
> +		pos +=3D len;
> +	}

[Severity: Medium]
Does this loop serialize single-block reads across an entire large folio?

When a 2 MiB large folio straddles old_size on a 4 KiB blocksize
filesystem, this performs up to 512 serial i_lock acquire/release cycles,
single-block xfs_bmapi_read() calls, and synchronous bdev_rw_virt() reads
while holding XFS_IOLOCK_EXCL, XFS_MMAPLOCK_EXCL, and the folio lock.

Querying the remaining range in xfs_bmapi_read() and batching contiguous
written extents (and bulk-zeroing contiguous holes) would avoid the
per-block lock and queue-depth-1 I/O overhead.

[ ... ]

> +static int
> +xfs_pnfs_extend_isize(
> +	struct xfs_inode	*ip,
> +	loff_t			new_size)
> +{
> +	struct inode		*inode =3D VFS_I(ip);
> +	loff_t			old_size =3D i_size_read(inode);
> +	loff_t			eof;
> +	struct folio		*folio;
> +	int			error;
> +
> +	folio =3D filemap_lock_folio(inode->i_mapping, old_size >> PAGE_SHIFT);
> +	if (IS_ERR(folio)) {
> +		i_size_write(inode, new_size);
> +		return 0;
> +	}
> +	folio_wait_writeback(folio);
> +
> +	/* Any later writeback writes all of the block with the old EOF. */
> +	eof =3D min_t(u64, new_size, round_up((u64)old_size, i_blocksize(inode)=
));
> +	error =3D xfs_pnfs_read_past_eof(ip, folio, old_size, eof);
> +	if (error)
> +		goto out_unlock;
> +
> +	/*
> +	 * The client can still be writing to the blocks behind that one. If
> +	 * they get inside EOF, write a dirty folio back first, while i_size
> +	 * keeps writeback away from them. It also makes the next mmap store
> +	 * fault, so that the store reserves the blocks inside EOF by then.
> +	 * fsync() of the local writer reports a writeback error.
> +	 */
> +	if (new_size > eof && folio_test_dirty(folio)) {
> +		i_size_write(inode, eof);
> +		folio_unlock(folio);
> +		filemap_write_and_wait_range(inode->i_mapping, old_size,
> +				new_size - 1);
> +		folio_lock(folio);
> +		folio_wait_writeback(folio);
> +	}
> +
> +	error =3D xfs_pnfs_read_past_eof(ip, folio, eof,
> +			min(new_size, folio_next_pos(folio)));

[Severity: Medium]
Can min(new_size, folio_next_pos(folio)) overflow signed loff_t on the
final folio at MAX_LFS_FILESIZE?

On 64-bit systems, folio_next_pos() wraps to LLONG_MIN for the folio
covering LLONG_MAX, so xfs_pnfs_read_past_eof() returns 0 immediately and
leaves stale zeroes in [eof, new_size) after i_size moves.  Using
min_t(u64, new_size, folio_next_pos(folio)) avoids the wrap.

> +	if (!error)
> +		i_size_write(inode, new_size);
> +
> +out_unlock:
> +	folio_unlock(folio);
> +	folio_put(folio);
> +	return error;
> +}

[Severity: Medium]
Does the error path leave non-zero data past i_size in the cached folio?

If the folio is clean and the second xfs_pnfs_read_past_eof() fails, the
first call has already copied disk data into [old_size, eof) while i_size
remains at old_size.  Unlocking the uptodate folio without re-zeroing
past i_size exposes those bytes to local mmap() readers.

[ ... ]

> @@ -376,6 +494,13 @@ xfs_fs_commit_blocks(
>  		error =3D xfs_pnfs_validate_isize(ip, size);
>  		if (error)
>  			goto out_drop_iolock;
> +
> +		/* Delalloc without dirty data must not end up inside EOF. */
> +		xfs_free_posteof_delalloc(ip);
> +
> +		error =3D xfs_pnfs_extend_isize(ip, new_size);
> +		if (error)
> +			goto out_drop_iolock;
>  	}
> =20
>  	error =3D xfs_trans_alloc(mp, &M_RES(mp)->tr_ichange, 0, 0, 0, &tp);
> @@ -391,10 +516,8 @@ xfs_fs_commit_blocks(
>  	inode_set_atime_to_ts(inode, now);
>  	inode_set_mtime_to_ts(inode, now);
> =20
> -	if (update_isize) {
> -		i_size_write(inode, new_size);
> +	if (update_isize)
>  		ip->i_disk_size =3D new_size;
> -	}
> =20
>  	error =3D xfs_trans_commit(tp);
>  	if (error)

[Severity: Medium]
Can VFS i_size advance ahead of ip->i_disk_size if an error occurs after
i_size_write()?

xfs_pnfs_extend_isize() moves i_size to new_size before xfs_trans_alloc()
and xfs_trans_commit() update ip->i_disk_size, and in the dirty-folio
branch moves i_size to eof before the second xfs_pnfs_read_past_eof()
even when writeback fails or only writes an earlier block in the folio.

If the second read or the transaction fails, i_size stays ahead of
ip->i_disk_size.  A retried LAYOUTCOMMIT then sees new_size <=3D i_size in
nfsd4_layoutcommit() and xfs_fs_commit_blocks(), returns 0 without
updating ip->i_disk_size, and eviction or unmount truncates the file back.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-xfs-pnfs-d=
elalloc-eof-v3-0-c04e646b0abe@samsung.com?part=3D3
