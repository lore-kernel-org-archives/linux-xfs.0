Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075915;
	b=i9lePdZnelq7BOHKhXQDhtFTJrFtCM6bete8+o1ayOuUwXKKPjsHRhmhEs9ACFou8BxX
	 49GU4Pbg0plyomUlT38M0xYCf54WQgyW0HT/gt5IAQJFQKWDlUToySWh+bGHpKnKYeALf
	 2j72yJmHtT9AHSiVNQ4oJSwaBnMcf0LN5NI/zeDxsv6mFTal3Uv7nmEEFxqm+J+eInbVT
	 54hGDafN1EMuXqrgz3Yc3kmUYAzxgzai7obxD90EuP3cvVoMuuDbX4Gfr+iphJ3pxxxj/
	 tTnE4CebYR5v1gZsAsWvcMb3FKL16t5dllJraXESWXB05o8wOY48rGR4rGaI/BRy8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j/xtLgCYfOQuJir03wjwI2889sBYY4X6JghP1wqryXE=;
	b=WHjkzOf7tHZbS1SL61BvsrF008l8VeMaq+TVz2+3WyGjLUsIFJcDA+AhKFxrIwW0QIeE
	 +4AEA7+isC3O3T1TIPjLVJ2bXSS1hnkVyhNaWV5VBU4Saje52eeQRBd8jczypL5HUuwrO
	 dvFE/Up8EC+t7DOFkiS6obQUEPKW5Xi9yQF8L4gW9IntAfget2oDBCj5YtsK+0jiRe5ar
	 RiYafoeIOPVNpsGoamM4h8M90iWtKLSNPja6JF24jZs4qg+14XIf6a5q9pDfy1qyCeA+I
	 nUxpH6x6pLuawu0rLk4cIoBWqy1N7rZuvrXAawBQ3RkCdUMeaA757JySzDTbgzGSJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lX1j/Mny";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26989606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lX1j/Mny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1181F000D9;
	Thu, 24 Dec 2026 01:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075914;
	bh=j/xtLgCYfOQuJir03wjwI2889sBYY4X6JghP1wqryXE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=lX1j/Mny+5nocTGH903I4KRktVQ9dGLp9eBYf0irV9NbyiYOWx6rSDgpMhvg/jCkM
	 8Nfx+Sf7ckxULIELlvt7dr3UPPR8ExBnTnfNr7jIgcpvg4Ko2FvGA3d2Ag5isdJYIf
	 HkIXFlnOD5Na/U/qTyRFlbaZveBz3M9uuIP3lgKSEcYo6e+SQ703I79eIK2vtCt3Bg
	 LuZ+YaBVskuRDz4pHoTqN/MbjxvfZ+9lDx0JBmti5Kn00S7IlM3hcH09eANR5Pae/W
	 BjjZWjQhYHJZjYzLed45W+5lbm2GXmK8gNDF6jvHt0iyy8PcJpI5HLzgpE2MmNRb9+
	 rLGJo5K0WoETA==
Message-ID: <sashiko-outbox-286713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] xfs: drain zoned writes before realtime flag changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224011557.59398-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224011557.59398-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 01:31:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] xfs: TOCTOU race in xfs_fileattr_set() bypasses zoned write
  and DIO drain
- [High] xfs: AB-BA deadlock between xfs_fileattr_set() writeback wait
  and zoned GC
- [Medium] xfs: filemap_fdatawait() in xfs_fileattr_set() clears mapping
  error flags
--

commit 0e17265ebd8c21ac24df78af9e05449207171999
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

xfs: drain zoned writes before realtime flag changes

This commit waits for in-flight direct I/O and writeback in
xfs_fileattr_set() before clearing FS_XFLAG_REALTIME on a zoned regular
file that reports no file data.

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf952..ff5a1168a03aa 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -815,6 +815,25 @@ xfs_fileattr_set(
>  	if (isreg)
>  		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
> =20
> +	/*
> +	 * Zoned writes drop their delalloc extents when submitted and only
> +	 * record the real extent on completion, so xfs_inode_has_filedata()
> +	 * can be false while zoned I/O is still in flight.  When clearing
> +	 * the realtime flag, wait for in-flight direct I/O and already
> +	 * submitted writeback to complete without starting new writeback
> +	 * while holding the inode lock and MMAPLOCK.  Starting new zoned
> +	 * writeback here could deadlock with zoned GC, which needs the same
> +	 * locks to free zones.
> +	 */
> +	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
> +	    !(fa->fsx_xflags & FS_XFLAG_REALTIME) &&
> +	    !xfs_inode_has_filedata(ip)) {

[Severity: Critical]
Can concurrent writeback still slip past this drain and clear
FS_XFLAG_REALTIME while zoned I/O is in flight?

CPU0 (xfs_fileattr_set)              CPU1 (writeback)
-----------------------              ----------------
holds XFS_IOLOCK_EXCL,
  XFS_MMAPLOCK_EXCL
!xfs_inode_has_filedata(ip) -> false
  (i_delayed_blks > 0, skips drain)
                                     xfs_zoned_map_blocks()
                                       xfs_ilock(ip, XFS_ILOCK_EXCL)
                                       xfs_bmap_del_extent_delay()
                                         /* i_delayed_blks becomes 0 */
                                       xfs_iunlock(ip, XFS_ILOCK_EXCL)
                                     xfs_submit_zoned_bio()
                                       /* zoned bio in flight */
xfs_trans_alloc_ichange()
  xfs_ilock(ip, XFS_ILOCK_EXCL)
xfs_ioctl_setattr_xflags()
  xfs_inode_has_filedata(ip) -> false
  clears XFS_DIFLAG_REALTIME         <-- zoned bio still in flight

Writeback does not acquire XFS_IOLOCK or XFS_MMAPLOCK, so an empty zoned
file with dirty buffered pages (and any concurrent async direct write)
skips both waits here.  Even without the !xfs_inode_has_filedata(ip)
guard, filemap_fdatawait() returns immediately for dirty folios not yet
under writeback, leaving the same window open until
xfs_trans_alloc_ichange() acquires XFS_ILOCK_EXCL.

Once XFS_DIFLAG_REALTIME is cleared with the zoned ioend in flight,
xfs_end_io() either takes xfs_end_ioend_write() (losing the write and
leaking oz->oz_ref and the open-zone slot) or enters
xfs_end_ioend_write_zoned() on a non-realtime inode, where
xfs_rmap_finish_one() can dereference a NULL ri->ri_group.

Reading xfs_inode_has_filedata(ip) here without XFS_ILOCK is also an
unlocked data race on ip->i_df.if_nextents and the 64-bit
ip->i_delayed_blks.

> +		inode_dio_wait(VFS_I(ip));
> +		error =3D filemap_fdatawait(VFS_I(ip)->i_mapping);

[Severity: High]
Can waiting on filemap_fdatawait() while holding XFS_IOLOCK_EXCL and
XFS_MMAPLOCK_EXCL still deadlock with zoned garbage collection?

CPU0 (fileattr_set)    CPU1 (writeback)       xfs_zoned_gcd
-------------------    ----------------       -------------
holds IOLOCK_EXCL,
  MMAPLOCK_EXCL
                       folio_start_writeback()
                       xfs_zoned_map_blocks()
                         /* drops delalloc */
                       xfs_select_zone()
                         wait(zi_zone_wait)
filemap_fdatawait()
  wait(PG_writeback)
                                              xfs_zone_gc_finish_chunk()
                                                xfs_ilock(ip, IOLOCK_EXCL |
                                                          MMAPLOCK_EXCL)

 *** DEADLOCK ***

iomap_writeback_folio() sets PG_writeback before xfs_zoned_map_blocks()
drops delalloc and before xfs_zoned_writeback_submit() calls
xfs_select_zone().  Under zone space pressure, writeback sleeps on
zi->zi_zone_wait while holding PG_writeback.

If the single per-mount xfs_zoned_gcd() thread is finishing a pending GC
chunk for the same inode, it blocks on XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL
and can never run xfs_zone_gc_finish_reset() to wake zi->zi_zone_wait,
stalling zone resets and zoned writes mount-wide.

> +		if (error)
> +			goto error_unlock;
> +	}

[Severity: Medium]
Does filemap_fdatawait() clear AS_EIO and AS_ENOSPC from mapping->flags
here?

filemap_fdatawait() calls filemap_check_errors(), which clears those bits
on mapping->flags.  That hides accumulated writeback errors from later
callers of filemap_write_and_wait() and can make clearing
FS_XFLAG_REALTIME on an empty file spuriously fail with -EIO or -ENOSPC
from a stale prior writeback error.

Should this use filemap_fdatawait_keep_errors() (as in xchk_bmap())
instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011557.5939=
8-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
