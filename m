Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896107;
	b=QMbO1US/v48Fibf8dIq2mIU1UGgZTi1oAr5gvOSmggZJPBQu4nOxG3iUU6pAqqz067Ri
	 saMENvesQdulmIVIlupP2tkNDHxAfHLmaGww7o5n76KSxDY5gr7TFOpYAkerD3WS9W5Iv
	 CE5sgBE72s69Qj/BkrpzMhp8tx8MIP/R1acWF1CNe9RtEHQb/XPRBsDBWZE3jXcOBIbPW
	 K6A234Rpy+RjSayYUwzl3WgPTY4oKuHJYHYYv0KYBSX8102etCXEW7zBYmMeDjWYjp8Lv
	 2YhXzPFsowtZi8ryJXwDF9AcgqieQYNy/Dx4IfrDnjsKOWDgwhWoZJq2mowl8eAJehA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kbTOZsuHHJ5M19Z8d+a4XSml3pfzUTxklDwb3CBbbhs=;
	b=YZmzVC2Olf8HJt8tR05dozD4DnYLoz61TdVXFqh4wfQVFHgEn+wOgvxv5Fh5aKFDo/PH
	 wLuvr8AGtgd78MTg7DCCZMI3EsKqoH9WvjDgySsVjnin5J6xPDZn+BbCMh4an4Yv0S4H7
	 myzNEwjMKJX/s2PfHq02BCFCsJ+BRs7hfOefuKh9q05T5dbz7xoR8pEoZNBo7g/soO6AW
	 c4b1UOJ6BZfSL7CDntsDJNoDCw9LppyJxoIOBlvWJrEm9T3BsdbkFtM6/nwNxin/BVrYb
	 min2X6tfAVD8oXA58ywbowi3EMcIS6Nk9FTtwKL7q/rmOSf6Yg0f5Yxa+3BwsxcOHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlcFoDe6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726F4606A31A;
	Mon, 21 Dec 2026 23:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlcFoDe6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67FE11F000D9;
	Mon, 21 Dec 2026 23:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896107;
	bh=kbTOZsuHHJ5M19Z8d+a4XSml3pfzUTxklDwb3CBbbhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YlcFoDe6wQrYUAaJuKyqnQl4YU3N8pua+oNqNGacJF7cpDxL1n12VTg1nOQiL7inG
	 6vMAf/xn8CG4sKV3NDe9ZoGcjxRmhd7la55uYhFeYzuh5xSoPisElab8og5vr9ow0w
	 CYxEAJCaXUXR0dh5429blg0obeVPuC6fQvJwE/MBQvKda/Wnwz4dxfvVDqKXfknIkR
	 c+0TsgfVRRwasttET3q2FJYcMH1hHeugnMM/EslB1fpG55CSxs1pDRsKoEpm4UVu6t
	 e+DGZy98gkxdz/26nH5KnmFHZ2RDyYU1x2hjaNWa/DL4P+6yBq3X/QHgwnRCDHjb3c
	 pbOn7d5F13aKw==
Message-ID: <sashiko-outbox-283492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 25/27] xfs: repair fsverity metadata
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-26-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-26-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 23:35:05 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] xfs: missing layout break and dio wait before unmap in
  xrep_setup_fsverity()
- [Medium] xfs: unconditional bigrtalloc block reservation in
  xchk_setup_fsverity()
- [Medium] xfs: missing xfs_iext_count_extend() before realtime split in
  xrep_fsverity()
- [Medium] xfs: xrep_fsverity() walks unchecked attr fork via
  xrep_inode_blockcounts()
- [Medium] xfs: xrep_fsverity_clear_flag() leaves S_VERITY set on cached
  inodes
- [Low] xfs: commit message and comment contradict xrep_fsverity()
  realtime unmap
--

commit 6aed4afb3ce5d2247579ff04f9de4469c6c90a5c
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: repair fsverity metadata

This commit adds online repair support for fsverity metadata by unmapping
post-EOF blocks and clearing the on-disk verity flag when the descriptor is
corrupt or the metadata is orphaned.

> Only whole realtime allocation units can be freed, so start at the first
> allocation unit boundary past EOF.

[Severity: Low]
Does this sentence contradict xrep_fsverity()?  xrep_fsverity() starts
unmapping at XFS_B_TO_FSB(sc->mp, XFS_ISIZE(sc->ip)) without rounding up
to the next realtime extent boundary, relying on __xfs_bunmapi() to split
the tail realtime extent and convert the post-EOF portion to unwritten.

The comment above xfs_bunmapi_range() in xrep_fsverity() also states that
a later eofblocks scan can free those converted post-EOF blocks, but
xfs_can_free_eofblocks() rounds end_fsb up with xfs_fileoff_roundup_rtx()
on bigrtalloc inodes, so an eofblocks scan will not free that partial tail
extent.

> diff --git a/fs/xfs/scrub/fsverity.c b/fs/xfs/scrub/fsverity.c
> index 7000ea4619b6f..dc10afa61e16a 100644
> --- a/fs/xfs/scrub/fsverity.c
> +++ b/fs/xfs/scrub/fsverity.c
> @@ -142,6 +142,16 @@ xchk_setup_fsverity(
>  	if (xfs_inode_has_bigrtalloc(sc->ip))
>  		resblks =3D XFS_DIOSTRAT_SPACE_RES(sc->mp, 0);
> =20
> +	/*
> +	 * Repair will free the Merkle tree, so invalidate those pages first or
> +	 * they would sit over a hole
> +	 */
> +	if (xchk_could_repair(sc)) {
> +		error =3D xrep_setup_fsverity(sc);
> +		if (error)
> +			return error;
> +	}
> +
>  	error =3D xchk_trans_alloc(sc, resblks);

[Severity: Medium]
Should resblks be computed inside xrep_setup_fsverity() only when
xrep_fsverity_will_zap(sc) is true?

xchk_trans_alloc() checks XFS_SCRUB_IFLAG_REPAIR rather than
xchk_could_repair(), so resblks is reserved even on the post-repair
re-scrub (when XREP_ALREADY_FIXED is set) and on ordinary non-verity
bigrtalloc files.  On a full data device, the post-repair re-scrub can
fail with -ENOSPC before xchk_fsverity() and xchk_update_health() clear
XFS_SICK_INO_FSVERITY and XFS_SICK_INO_FSVERITY_ZAPPED, leaving stale
health flags.

Passing &resblks into xrep_setup_fsverity(), like xrep_setup_symlink(),
would avoid reserving blocks unless repair will actually unmap extents.

> diff --git a/fs/xfs/scrub/fsverity_repair.c b/fs/xfs/scrub/fsverity_repai=
r.c
> new file mode 100644
> index 0000000000000..674533c870eea
> --- /dev/null
> +++ b/fs/xfs/scrub/fsverity_repair.c
> @@ -0,0 +1,156 @@

[ ... ]

> +/* Drop the stale post-EOF metadata before repair frees those blocks. */
> +int
> +xrep_setup_fsverity(
> +	struct xfs_scrub	*sc)
> +{
> +	if (!xrep_fsverity_will_zap(sc))
> +		return 0;
> +
> +	/* the lock would be unlocked by teardown */
> +	xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
> +	truncate_inode_pages(VFS_I(sc->ip)->i_mapping, XFS_ISIZE(sc->ip));
> +	return 0;
> +}

[Severity: High]
Should xrep_setup_fsverity() call xfs_break_layouts(..., BREAK_UNMAP) and
inode_dio_wait() before unmapping post-EOF extents?

On an XFS_SICK_INO_FSVERITY_ZAPPED inode, S_VERITY is clear and
fsverity_active() is false, so normal extending async O_DIRECT writes,
pNFS layouts, and DAX mappings are allowed.  xfs_file_dio_write_aligned()
drops XFS_IOLOCK_SHARED before xfs_dio_write_end_io() advances i_size:

CPU0 (O_DIRECT write)            CPU1 (xfs_scrub)
xfs_file_dio_write_aligned()
  xfs_ilock(ip, IOLOCK_SHARED)
  iomap_dio_rw(...)
  xfs_iunlock(ip, IOLOCK_SHARED)
                                 xchk_setup_fsverity()
                                   xchk_ilock(sc, IOLOCK_EXCL)
                                   xrep_setup_fsverity()
                                     xchk_ilock(sc, MMAPLOCK_EXCL)
                                 xrep_fsverity()
                                   xfs_bunmapi_range(...)
                                     <-- frees blocks with DMA in flight
xfs_dio_write_end_io()

Without inode_dio_wait(), xrep_fsverity() reads the stale XFS_ISIZE(sc->ip)
and frees blocks while DMA is still in flight, allowing them to be
reallocated and overwritten.  Without xfs_break_layouts(..., BREAK_UNMAP),
it can similarly free extents still referenced by an active pNFS layout or
pinned DAX mapping.

Because xfs_break_layouts() can cycle IOLOCK_EXCL and MMAPLOCK_EXCL,
layouts would need to be broken before checking verity state or the state
re-checked afterward.

> +static int
> +xrep_fsverity_clear_flag(
> +	struct xfs_scrub	*sc)
> +{
> +	sc->ip->i_diflags2 &=3D ~XFS_DIFLAG2_VERITY;
> +
> +	/*
> +	 * Leave S_VERITY set: fsverity assumes that the flag is never cleared
> +	 * while the inode is in use.  The inode is reloaded from disk without
> +	 * the flag after it is evicted.
> +	 */
> +	d_mark_dontcache(VFS_I(sc->ip));
> +
> +	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
> +	return xrep_roll_trans(sc);
> +}

[Severity: Medium]
Does leaving S_VERITY set and relying on d_mark_dontcache() leave the
repaired inode unusable while it stays cached?

d_mark_dontcache() only sets DCACHE_DONTCACHE and I_DONTCACHE; it does not
prune unreferenced dentries already sitting on the LRU (such as from an
earlier failed open) and cannot evict an inode pinned by an O_PATH file
descriptor, which any unprivileged user with parent directory search
permission can open via do_dentry_open().

While S_VERITY remains set after post-EOF metadata is unmapped, read opens
fail with -ENODATA in __fsverity_file_open(), write opens and truncate()
fail with -EPERM, FS_IOC_ENABLE_VERITY fails with -EEXIST, and statx()
reports STATX_ATTR_VERITY set while file_getattr() reports FS_XFLAG_VERITY
clear.  Because xrep_fsverity_clear_flag() only runs for
XCHK_VERITY_BAD_DESC (where no fsverity_info exists and no read/write fd
could be open) while holding IOLOCK_EXCL, MMAPLOCK_EXCL, and ILOCK_EXCL,
clearing S_VERITY directly would avoid leaving the inode stuck.

[ ... ]

> +	error =3D xrep_inode_blockcounts(sc);
> +	if (error)
> +		return error;
> +	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);

[Severity: Medium]
Can calling xrep_inode_blockcounts() here fail on an unchecked corrupt
attribute fork and shut down the filesystem?

Both xchk_fsverity() and xrep_fsverity() check only data-fork sickness
(XFS_SICK_INO_BMBTD | XFS_SICK_INO_BMBTD_ZAPPED), yet
xrep_inode_blockcounts() unconditionally walks XFS_ATTR_FORK after
updating the data fork.  If the attribute fork is corrupt,
xchk_inode_count_blocks(sc, XFS_ATTR_FORK, ...) returns -EFSCORRUPTED or
-EFSBADCRC after xrep_ino_ensure_extent_count() on the data fork may have
set XFS_DIFLAG2_NREXT64 and logged the inode, causing xchk_teardown() to
cancel a dirty transaction and shut down the filesystem.

[ ... ]

> +	error =3D xfs_bunmapi_range(&sc->tp, sc->ip, 0,
> +			XFS_B_TO_FSB(sc->mp, XFS_ISIZE(sc->ip)),
> +			XFS_MAX_FILEOFF);

[Severity: Medium]
Can xfs_bunmapi_range() overflow di_nextents on a bigrtalloc inode when
splitting the tail realtime extent?

xrep_inode_blockcounts() calls xrep_ino_ensure_extent_count() only for the
existing extent count.  When __xfs_bunmapi() ->
xfs_bmap_add_extent_unwritten_real() splits a written realtime extent
straddling EOF into written and unwritten parts, it increments if_nextents.
If the inode is already at XFS_MAX_EXTCNT_DATA_FORK_SMALL without
XFS_DIFLAG2_NREXT64, di_nextents exceeds the 32-bit limit instead of
upgrading to XFS_DIFLAG2_NREXT64 or returning -EFBIG, causing
xfs_dinode_verify_fork() to fail and shut down the filesystem.

Calling xfs_iext_count_extend(sc->tp, sc->ip, XFS_DATA_FORK,
XFS_IEXT_PUNCH_HOLE_CNT) when xfs_inode_has_bigrtalloc(sc->ip) is true, as
xfs_unmap_extent() does, would handle the upgrade or return -EFBIG cleanly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D25
