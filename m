Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822561;
	b=tTwO6RM85mxRfmO7JAZ2GOaUumpcxK9DVRdTxMP32wvEvUvBuiQrbhh8/VFdCSadQWmB
	 +XQMLDWs2bH3o0V/005qWYz5ArnPr6uPLl4h3kdU++7UMhUNigzimX2hbEK6c8taoEPh1
	 kAatyuw3Air9X4W8zfDzNryrQuyjezMz4enbAd/6WKcYZ4A+1J2Gwd4tCoa9lyI8EfzdT
	 zAkLOxoKl1vtGiDH9z/9Sr8gkU2AYQzpVcYauKu34V8IRbVPQqHMmEJVUKR7DGjbako0y
	 R1lXesY4rak3LBItrd4bGNOYSpa1xi87205oYJMGDDmxdQzCe6TiMdEjOaEmELjrhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YzXMAfd1BHlC1CdH6lkmaw4TmwT1CcP4a1APRwQ0SdA=;
	b=IjXhzHBduy6Rc8NhPx3ui0XPol6ALULmNVP6h2UjQJWZ9TBYVmvG8ylaItZtJTFs71F8
	 eSxp7HY4ubNcuJkSbviVnxEy/3Mx1dnonDPvIv7OJDg0UeGZKGkCBMkhQkJWN+BjeiYrm
	 XuCZYg20ocopMPuSjcGRHw/a+xJ2edHFfxmARca6pxy/qZd5id1VQqmaBt7Q8/B0HlqXv
	 AWkwLmqz+itbrM78BmzW2NSprBI/UekfKygzslyC78ZSkMM9PmCJUbRx3VPkwLRPUQH/Z
	 lNFouy0mcBHj8uDCK0JHNexFw4Q4LJmlgX3nXSVdkbQ5XHJqAoLJEte/0sEEbu1lZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqg5Lh80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A53606A31F
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 16:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqg5Lh80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771381F000C4;
	Fri,  1 Jan 2027 16:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798822560;
	bh=YzXMAfd1BHlC1CdH6lkmaw4TmwT1CcP4a1APRwQ0SdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mqg5Lh80PF6mqascq/4hwkPLheLJitqwURX8AZb+h5w9C19aFsMYNv6lgPIRGqu3n
	 PL2Fmf2dGIRyUFfCBAitylsF/OwQyjfKmVHSCaAP1OoxB98YMRuFSAuuZGEsa79xU+
	 XVSS4SnFfNPqmPdZ25fXF3lprT6Hwvmxo9bZ2s1JvGMkMTf4W99E3vTSlRf9Am4MKP
	 m2JYW9fnEPha34HytPxmYnAq5lbifv/+Hh8aQs+np0NZwqay/kb/drgY0BGKz4vgjy
	 UHoR3csLgvMMgJEOHrRnAd88eq1NK6ecyUZVlbqQ5pM2L4+Oe9WInjafRqjORQi2j5
	 4oJNngCrLefnw==
Message-ID: <sashiko-outbox-294865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] xfs: call pagecache_isize_extended() after a direct
 write beyond EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270101164138.472150-1-karimjobeily@gmail.com>
References: <20270101163252.471705-1-karimjobeily@gmail.com>
 <20270101164138.472150-1-karimjobeily@gmail.com>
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
Date: Fri, 01 Jan 2027 16:56:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] xfs: race between DIO i_size update and deferred
  pagecache_isize_extended()
- [Medium] xfs: ret > 0 guard skips pagecache_isize_extended() after
  i_size extension
- [Medium] xfs: stale iolock and dio_flags leaked across atomic DIO
  retry loop
- [Medium] xfs: overbroad xfs_dio_write_extends_eof_folio() forces sync
  exclusive DIO
--

commit fd0f4acc5864ce36829e53df5401a6cfbb138d01
Author: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

xfs: call pagecache_isize_extended() after a direct write beyond EOF

This patch keeps XFS_IOLOCK_EXCL and forces synchronous completion for
direct writes starting beyond EOF when i_blocksize() < PAGE_SIZE, then
calls pagecache_isize_extended() after iomap_dio_rw() returns.

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index 6a493d368c183..d6d4a26f0ef3d 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -748,6 +748,29 @@ static const struct iomap_dio_ops xfs_dio_zoned_writ=
e_ops =3D {
>  	.submit_flags	=3D IOMAP_SUBMIT_F_IOEND,
>  };
> =20
> +/*
> + * With a block size smaller than the page size, the folio that straddle=
s EOF
> + * can be mapped writable while the blocks beyond EOF in it are holes.  =
A write
> + * that starts beyond EOF moves those blocks inside EOF, and direct I/O =
does not
> + * touch that folio unless the write starts in it.  pagecache_isize_exte=
nded()
> + * then has to write-protect the folio once i_size is updated, so that t=
he next
> + * store through the mapping calls ->page_mkwrite.
> + *
> + * It must be called with the IOLOCK held, and nothing else may move i_s=
ize or
> + * dirty that folio before it runs.  So such a write keeps the exclusive=
 IOLOCK
> + * that xfs_file_write_checks() took for it and waits for its completion.
> + */
> +static inline bool
> +xfs_dio_write_extends_eof_folio(
> +	struct xfs_inode	*ip,
> +	struct kiocb		*iocb,
> +	unsigned int		iolock)
> +{
> +	return iolock =3D=3D XFS_IOLOCK_EXCL &&
> +	       i_blocksize(VFS_I(ip)) < PAGE_SIZE &&
> +	       iocb->ki_pos > i_size_read(VFS_I(ip));
> +}
> +
>  /*
>   * Handle block aligned direct I/O writes.
>   */

[Severity: Medium]
Can xfs_dio_write_extends_eof_folio() avoid forcing exclusive synchronous
I/O when pagecache_isize_extended() will be a no-op?

pagecache_isize_extended() returns immediately when round_up(from, bsize)
is PAGE_SIZE-aligned or >=3D to, which covers empty files (isize =3D=3D 0) =
and
page-aligned EOFs.

As written, sparse writes beyond EOF on sub-page blocksize filesystems
(such as 4 KiB XFS on 64 KiB page systems) keep XFS_IOLOCK_EXCL across
iomap_dio_rw() and set IOMAP_DIO_FORCE_WAIT.  That blocks concurrent
readers and non-extending writes, strips IOCB_HIPRI, and forces AIO/io_uring
writes to wait synchronously.

Restricting this helper to pos > rounded_from &&
(rounded_from & (PAGE_SIZE - 1)) would avoid this regression for empty
files and page-aligned EOFs.

[ ... ]

> @@ -804,6 +835,8 @@ xfs_file_dio_write_aligned(
>  		dio_flags |=3D IOMAP_DIO_BOUNCE;
>  	trace_xfs_file_direct_write(iocb, from);
>  	ret =3D iomap_dio_rw(iocb, from, next, dops, dio_flags, ac, 0);
> +	if (extends_eof_folio && ret > 0)
> +		pagecache_isize_extended(VFS_I(ip), isize, pos);
>  out_unlock:
>  	if (iolock)
>  		xfs_iunlock(ip, iolock);

[Severity: High]
Does deferring pagecache_isize_extended() until after iomap_dio_rw()
returns race with MAP_SHARED writes and writeback across all three DIO
write paths?

Holding XFS_IOLOCK_EXCL does not serialize against mmap faults
(__xfs_write_fault() takes only XFS_MMAPLOCK) or writeback
(xfs_vm_writepages() takes neither).  In iomap_dio_complete(),
dops->end_io() publishes the extended i_size before blocking in
xfs_setfilesize() and generic_write_sync():

CPU0 (DIO write)                  CPU1 (MAP_SHARED write)
iomap_dio_rw()
  iomap_dio_complete()
    dops->end_io()
      i_size_write(inode, ...)
      xfs_setfilesize() [blocks]
                                  store to [old_isize, folio_end)
                                    __xfs_write_fault() [MMAPLOCK_SHARED]
                                      iomap_page_mkwrite() [dirties folio]
    generic_write_sync()
  pagecache_isize_extended()
    folio_zero_segment()          <-- zeroes CPU1's valid data

Because pagecache_isize_extended() zeroes [isize, min(pos, folio_end))
whenever the folio is dirty, valid post-extension mmap writes are silently
overwritten with zeroes.

In the reverse case, if writeback runs between i_size_write() and
pagecache_isize_extended(), iomap_writeback_handle_eof() sees the new
i_size, writes unzeroed post-old-EOF tail bytes to disk, and clears dirty
so pagecache_isize_extended() skips zeroing them.

Synchronizing the EOF folio across the i_size update itself (under
XFS_MMAPLOCK_EXCL or the folio lock) would close both races.

[Severity: Medium]
Can iomap_dio_rw() return a negative error after i_size has already been
extended, causing the ret > 0 check to skip pagecache_isize_extended()?

In iomap_dio_complete(), dops->end_io() extends i_size before
generic_write_sync() -> xfs_file_fsync() runs for O_DSYNC/O_SYNC writes,
so a flush or writeback error turns ret negative after EOF has moved.
The same happens if xfs_setfilesize() or xfs_iomap_write_unwritten() fails
after calling i_size_write().

Leaving pagecache_isize_extended() uncalled in all three DIO write paths
leaves the EOF folio mapped writable over newly exposed hole blocks, so
subsequent MAP_SHARED stores can be silently lost on eviction.

Checking new_isize =3D i_size_read(VFS_I(ip)) and calling
pagecache_isize_extended(VFS_I(ip), isize, min(pos, new_isize)) whenever
extends_eof_folio && new_isize > isize would cover these error paths.

> @@ -851,6 +884,8 @@ xfs_file_dio_write_atomic(
>  	unsigned int		iolock =3D XFS_IOLOCK_SHARED;
>  	ssize_t			ret, ocount =3D iov_iter_count(from);
>  	unsigned int		dio_flags =3D 0;
> +	bool			extends_eof_folio;
> +	loff_t			isize, pos;
>  	iomap_iter_next_fn	next;
> =20
>  	/*
> @@ -872,7 +907,12 @@ xfs_file_dio_write_atomic(
>  		goto out_unlock;
> =20
>  	/* Demote similar to xfs_file_dio_write_aligned() */
> -	if (iolock =3D=3D XFS_IOLOCK_EXCL) {
> +	isize =3D i_size_read(VFS_I(ip));
> +	pos =3D iocb->ki_pos;
> +	extends_eof_folio =3D xfs_dio_write_extends_eof_folio(ip, iocb, iolock);
> +	if (extends_eof_folio) {
> +		dio_flags |=3D IOMAP_DIO_FORCE_WAIT;
> +	} else if (iolock =3D=3D XFS_IOLOCK_EXCL) {
>  		xfs_ilock_demote(ip, XFS_IOLOCK_EXCL);
>  		iolock =3D XFS_IOLOCK_SHARED;
>  	}

[Severity: Medium]
Are iolock and dio_flags leaked across the -ENOPROTOOPT retry loop in
xfs_file_dio_write_atomic()?

A multi-block atomic write extending beyond EOF keeps
iolock =3D XFS_IOLOCK_EXCL and sets IOMAP_DIO_FORCE_WAIT on the first
attempt, then xfs_direct_write_iomap_begin() returns -ENOPROTOOPT and
jumps back to retry without resetting either variable.

On retry, xfs_ilock_iocb_for_write() reacquires XFS_IOLOCK_EXCL instead of
XFS_IOLOCK_SHARED.  If another writer moves i_size past ki_pos while
unlocked, extends_eof_folio becomes false, yet stale IOMAP_DIO_FORCE_WAIT
still strips IOCB_HIPRI and forces AIO/io_uring writes to block.

Resetting iolock =3D XFS_IOLOCK_SHARED and dio_flags =3D 0 at the retry lab=
el
would avoid carrying state from the first attempt.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101163252.4717=
05-1-karimjobeily@gmail.com?part=3D2
