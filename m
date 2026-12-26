Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265011;
	b=xQVkYAlocDfSpKFbA77ErNSUtQSlN/tmt2MAFf3+xUBXEbhN7lUEwP3C9RztP37og9kr
	 rBX+9goiAz1wa5I6xaK9jWq+QEVo1xQNfxb8BMv7jPjPFQRNj/rH7f27G1PFvXoq0ioxM
	 Ue6WybFl3PlRe1yL16xAlFzoTWy8m4wd/Agm1ORXVqkZ+TV96NNHZf1XZ83eLNN/wFb9N
	 sAKR1NhZ3uxf9sIBf8QTxpiCaHvWxZQlpu9pxeMATpvPG6P6tyh+l4lLmLVvXPnWkvSEM
	 DFQ1ovNJsWV849O+DuzWS9TmrSqM02g8TNKJe77sjYp/0mgLppmJZ43YGBT4HEBACIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g6NnWu0UchIQml0EO6w5JmmOKQ4rqgUPQHcIdH0isyQ=;
	b=zw0jimYGkuhvCrjEaUAykAGaVTY2tKpYcq06kF/Q2I7AdhD2zNEStoPwgCkG7V4R4Zip
	 PjCmstOaetC0/pp0ntOgh9hYDih4duuI2UAHnscW/z6KqSdJuMs3Mr+Y7+/f8JF2McB1D
	 wRFfPhjBgqOweijNh+SeTJe8FTaHa4MnIAWQDPXe/J6FkkkiXKceuZbxEdSP8TvxLr5SH
	 +eRHfXYlyKwfwLl+sihEzpziEdwVpRIxeOfu0dhvdtuJW5QcjCwGKi87BOQJSfQ669rvN
	 /8kyKxWWIdiGupHAEsv+5yNbFnjPfgFxGlxL4Zy+6qrBNez+4DTtjyDUUV+LX2lYOEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFtFcf3f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06971606A31A
	for <linux-xfs@vger.kernel.org>; Sat, 26 Dec 2026 06:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFtFcf3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEC661F000DA;
	Sat, 26 Dec 2026 06:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798265010;
	bh=g6NnWu0UchIQml0EO6w5JmmOKQ4rqgUPQHcIdH0isyQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JFtFcf3frGRd6tFlSHMc5bVLFsYNdOBMioNTIvFqB8Pvd9a2TAJYaxahbMIAOgGoT
	 4XVAC5LOMgc8DSLvqU53SKMdEcfUQIIVpD97wpoYeL4H+twhfvx9L8f4JJXx1YPnDx
	 iW0p7huIEELJBpoxBevH4XT/lLLYq99Z1+E1eB7wYmM3+Ni9dDWlIdMEyLL3/5w9f4
	 ef1mXTOHoqjbhIyF+GDTikhPJOK4JrES2g1jfZ8/8iFClQrqEihIfpMPtm76cUwfsG
	 a3mugYQrpZXgQzIDL33lvRZTysP1k5t9Sq+NC6gOM0Gqw8eNJ8wZRU8cDweuygwNG1
	 eooyLo1ta/IfQ==
Message-ID: <sashiko-outbox-288691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: flush zeroed page cache data on synchronous
 fallocate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingbo Fan" <fanjingbo1@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261226054343.55369-1-fanjingbo1@gmail.com>
References: <20261226054343.55369-1-fanjingbo1@gmail.com>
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
Date: Sat, 26 Dec 2026 06:03:30 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] xfs: xfs_file_fsync() under iolock in __xfs_file_fallocate()
  deadlocks GC
- [Medium] xfs: zoned space reservation held across xfs_file_fsync() in
  fallocate
- [Medium] xfs: __xfs_file_fallocate() holds exclusive iolock/mmaplock
  across fsync
- [Medium] xfs: spurious blkdev_issue_flush() in __xfs_file_fallocate()
  sync path
--

commit b1367f792a7e067dbb18e6d2a515245579981816
Author: Jingbo Fan <fanjingbo1@gmail.com>

xfs: flush zeroed page cache data on synchronous fallocate

This commit changes __xfs_file_fallocate() to call xfs_file_fsync()
instead of xfs_log_force_inode() for FALLOC_FL_PUNCH_HOLE,
FALLOC_FL_ZERO_RANGE, and FALLOC_FL_WRITE_ZEROES on synchronous files.

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f55a2de84552b..416bf3e5daa00 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -1702,8 +1702,14 @@ __xfs_file_fallocate(
>  		break;
>  	}
> =20
> -	if (!error && xfs_file_sync_writes(file))
> -		error =3D xfs_log_force_inode(ip, false, NULL);
> +	if (!error && xfs_file_sync_writes(file)) {
> +		if (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_ZERO_RANGE |
> +			    FALLOC_FL_WRITE_ZEROES))
> +			error =3D xfs_file_fsync(file, offset, offset + len - 1,
> +					       0);
> +		else
> +			error =3D xfs_log_force_inode(ip, false, NULL);
> +	}
> =20
>  out_unlock:
>  	xfs_iunlock(ip, iolock);

[Severity: High]
Can calling xfs_file_fsync() while holding XFS_IOLOCK_EXCL and
XFS_MMAPLOCK_EXCL deadlock with xfs_zoned_gcd on zoned XFS?

On a zoned mount under space pressure, xfs_file_zoned_fallocate() reserves
with XFS_ZR_RESERVED, which can succeed when no open user zone has space
and zi_nr_free_zones is below XFS_MIN_FREE_GC_ZONES.  If xfs_zoned_gcd is
relocating a victim zone with an extent of the same inode:

CPU0                              xfs_zoned_gcd
__xfs_file_fallocate()
  xfs_ilock(ip, iolock)
  xfs_file_fsync()
    ...
      xfs_select_zone()
        wait on zi_zone_wait
                                  xfs_zone_gc_handle_work()
                                    xfs_zone_gc_finish_chunk()
                                      xfs_ilock(ip, iolock)
                                      <-- deadlock

xfs_select_zone() sleeps uninterruptibly on zi->zi_zone_wait until
xfs_zoned_gcd runs xfs_zone_gc_finish_reset() to free a zone, but
xfs_zoned_gcd blocks on ip's iolock first, halting zone GC for the mount.

Moving the sync to xfs_file_fallocate() after xfs_iunlock() and
xfs_zoned_space_unreserve(), matching xfs_file_buffered_write_zoned(),
avoids this deadlock.

[Severity: Medium]
Does calling xfs_file_fsync() here hold unused zoned space reservations in
ac across blocking writeback and device flushes?

xfs_file_zoned_fallocate() reserves blocks with XFS_ZR_RESERVED, drawing
from res_avail in XC_FREE_RTEXTENTS and XC_FREE_RTAVAILABLE, and only
calls xfs_zoned_space_unreserve() after __xfs_file_fallocate() returns.

Because xfs_zone_gc_alloc_blocks() relies on those same res_avail pools to
relocate chunks and free zones, pinning unused blocks in ac.reserved_blocks
across xfs_file_fsync() can starve zone GC under reserve-pool depletion.

[Severity: Medium]
Should XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL be dropped before calling
xfs_file_fsync()?

Neither xfs_file_fsync() nor xfs_log_force_inode() requires those locks,
and other sync write paths such as xfs_file_buffered_write() unlock before
syncing.

Holding both locks across file_write_and_wait_range() and
blkdev_issue_flush() stalls all concurrent reads, writes, and page faults
on disjoint ranges of the file, affecting workloads like SCSI FILEIO
O_DSYNC backing files issuing PUNCH_HOLE for UNMAP.

[Severity: Medium]
Will calling xfs_file_fsync() unconditionally trigger spurious
blkdev_issue_flush() calls when no page-cache data was dirtied?

xfs_file_fsync() issues blkdev_issue_flush() whenever
xfs_log_force_inode() leaves log_flushed as 0, which happens on no-op
punches over existing holes and when xlog_force_lsn() coalesces onto an
iclog in XLOG_STATE_WANT_SYNC or XLOG_STATE_SYNCING.

For block-aligned PUNCH_HOLE or ZERO_RANGE calls that dirty no pages, such
as SCSI FILEIO UNMAP requests on O_DSYNC backing files, this adds
unnecessary device cache flushes and defeats log force coalescing.

Tracking whether xfs_zero_range() dirtied pages via its did_zero parameter
would allow keeping xfs_log_force_inode() when no page data needs flushing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226054343.5536=
9-1-fanjingbo1@gmail.com?part=3D1
