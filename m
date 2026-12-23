Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045999;
	b=306KoPHCLhNVhCGBh9CDHBF/Usch5bjws7jzyVw2u658vJNKzA146WVH2xJBtYcR9/Zn
	 EJwPka1LfrndFQbXBUpvAJorRAL/wTCOXHxVRWB+YkcXbSJ1Yw3RZVJlQO9eV8JLvQ749
	 abrZaCiBJ6MTCv1A7rFWFy5t+AZG5APYjU7sqXNhMM4nwYNOIKFZbgT3lJaETMbsLOPcn
	 zVfFE7ZzqVowhkg6NapvE4g+Ipv78OmWb64sYqRANgdqVTpN5wDjr/QejhBB/sNb+Bl5G
	 oMJL5WRWhrpkgQJxw14qVb+k6quhwUFVeVSmYyXK04NiU9mDSmxXanOUnkITMxk20KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XoBPHm2hhq1xUJVdmAaSxtOB/Fb/2chDSfSVPiMqupM=;
	b=kUUNLskKK152iTJq1N+eQ5Hc5CEbql7huj4uqD8cyPAYkGr7729AjPxTrMSGXxJQp5oI
	 ue2G3fae/Nc+ZHsUmXxhM/ynP/qf6QKI3azNDMZ06WUw0KEF3JOVBB4rm1sM0auTt/R80
	 lw1+GAeZjMY1JZqV4zqJmib2hMHhqkTl9OKwgH2piIpPsujL5nTkLpE3fyT6u6W/QYHku
	 BsVDQR852mEFDVGMfw7oEN3QG4H0ZZv5837pe5tuQ9wjdbcWKq9p+dkQseyg0lrvmp1JI
	 enorklcJ+Vq5dNxKdo2NZZGMYy2V6FxBLUoOcm3RF3GqjEZDggWE0rmmdBZXTEeHYDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RRXq/iBS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D4A606A338
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 17:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRXq/iBS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2FE61F000DB;
	Wed, 23 Dec 2026 17:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045998;
	bh=XoBPHm2hhq1xUJVdmAaSxtOB/Fb/2chDSfSVPiMqupM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RRXq/iBSM1iMBX05CpTFsfNmnQhbaH8O3XEefzoNmjk/vwiuNYct0V5CQ0QV8sMKl
	 baJLk/RNIT7p/VEnn4FpN3vh6vj72xacs9s9bFVXvjIuWfwpzbYnXXQDc/e9c+/v6x
	 pDWwavlNbMDJ3Jxyc+5bQw8Jp30ngxIxf8reSiYk6aEaLwPRxMlkMKE2Gp2VBalUGA
	 QNhE4Gycp7V0bPwvH83xYDKvmz12yhmKg3U5HRUYg+4H3RL6Kjq6MPzUna7wOeQwFY
	 d3fuBoAnPAMGcxe5ssiQ/PDKnoYo3yMnNMrxBoHLNDAKOsANS+Gw7/YVNkv9xrsXDd
	 Y+w3Jmuw1FLqA==
Message-ID: <sashiko-outbox-286461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 17:13:18 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] xfs: NULL i_private TOCTOU lets zoned end_io corrupt non-RT
  inodes
- [High] xfs: io_private dispatch skips shutdown on failed zoned write
  ioends
- [High] xfs: xfs_end_io() breaks linking when CONFIG_XFS_RT is disabled
- [Medium] xfs: i_private check blocks clearing realtime flag on empty
  zoned files
- [Low] xfs: lockless READ_ONCE(i_private) races with unmarked zone
  cache stores
- [Low] xfs: commit message cites non-existent symbols and wrong
  i_private semantics
- [Low] xfs: missing Fixes trailer for commit 058dd70c65ab
--

commit 68694feb16a163b2cb771ce06602951d69e737c9
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> xfs: dispatch zoned write completions from the ioend
>
> xfs_end_ioend_work() decides whether to use the zoned completion path
> by re-reading XFS_XFLAG_REALTIME from the inode.  A zoned buffered
> write drops its delalloc extents when submitted, before the real extent
> is recorded at completion, so xfs_inode_has_filedata() can be false and
> userspace can clear FS_XFLAG_REALTIME while the write is in flight.  The
> ioend then takes the non-zoned path, losing the write and leaking the
> open zone reference.
>
> The zoned submission path is the only one that sets ioend->io_private,
> so dispatch on that value instead.  Also reject changing the realtime
> flag on a zoned inode while a cached open zone indicates outstanding
> zoned I/O.

[Severity: Low]
Are the symbol names and i_private description in the commit message
accurate?

Neither xfs_end_ioend_work() nor XFS_XFLAG_REALTIME exists in the tree;
the modified function is xfs_end_io() and the flag read by
xfs_is_zoned_inode() is XFS_DIFLAG_REALTIME.  Also, VFS_I(ip)->i_private
is a persistent open-zone cache kept until inode eviction or zone
replacement rather than an indicator of outstanding zoned I/O.

> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This looks like a bug fix for zoned buffered writes.  Should this
include:

  Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf952..ea40d7ed6f35d 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -562,6 +562,16 @@ xfs_ioctl_setattr_xflags(
>  		if (xfs_inode_has_filedata(ip))
>  			return -EINVAL;
> =20
> +		/*
> +		 * Zoned writes drop their delalloc extents on submission,
> +		 * before the written extent is recorded on completion, so
> +		 * xfs_inode_has_filedata() can be false while the write is
> +		 * in flight.  The cached open zone keeps the inode tied to
> +		 * the zoned device while I/O is outstanding.
> +		 */
> +		if (xfs_has_zoned(mp) && READ_ONCE(VFS_I(ip)->i_private))
> +			return -EINVAL;

[Severity: Critical]
Can FS_XFLAG_REALTIME still be cleared during an in-flight zoned write,
letting xfs_end_io() map an RT block into a non-RT inode?

xfs_fileattr_set() does not drain writeback, and VFS_I(ip)->i_private is
still NULL after xfs_zoned_map_blocks() drops the delalloc extent and
unlocks XFS_ILOCK_EXCL, before xfs_zone_alloc_and_submit() caches a zone
(and again whenever xfs_get_cached_zone() clears i_private on a full
zone):

CPU0 (writeback)                   CPU1 (FS_IOC_FSSETXATTR)
xfs_zoned_map_blocks()
  xfs_bmap_del_extent_delay()
  xfs_iunlock(ip, XFS_ILOCK_EXCL)
                                   xfs_ioctl_setattr_xflags()
                                     i_delayed_blks =3D=3D 0, i_private =3D=
=3D NULL
                                     clears XFS_DIFLAG_REALTIME
xfs_zone_alloc_and_submit()
  sets ioend->io_private =3D oz
...
xfs_end_io()
  xfs_end_ioend_write_zoned()
    xfs_zoned_end_io()
      xfs_bmap_map_extent()        <-- maps RT block into non-RT inode

Because xfs_end_io() now dispatches on ioend->io_private, an unprivileged
file owner can trigger xfs_bmap_update_get_group() with
xfs_ifork_is_realtime() false.  That looks up the RT block number as
XG_TYPE_AG, causing either a NULL pointer dereference in
xfs_group_intent_put() if the AG number is out of range, or silent
metadata corruption and data-device block aliasing if it falls within a
valid AG.

[Severity: Medium]
Does checking VFS_I(ip)->i_private permanently prevent clearing
FS_XFLAG_REALTIME on an empty zoned file?

xfs_set_cached_zone() pins the open zone in VFS_I(ip)->i_private until
the inode is evicted in xfs_fs_evict_inode() (or replaced when full in
xfs_get_cached_zone()).  Neither write completion nor truncating the file
to zero bytes clears it, so once a zoned file has been written to,
FS_IOC_FSSETXATTR fails with -EINVAL even after all I/O finishes and the
file is empty, until the inode happens to be evicted from cache.

[Severity: Low]
Is this lockless READ_ONCE(VFS_I(ip)->i_private) a data race against the
zone cache updates?

xfs_get_cached_zone() and xfs_set_cached_zone() update
VFS_I(ip)->i_private with plain stores under ip->i_flags_lock, which
xfs_ioctl_setattr_xflags() does not hold.  Because buffered writeback
does not hold XFS_IOLOCK, XFS_MMAPLOCK, or XFS_ILOCK across those
updates, this triggers a KCSAN data race; taking ip->i_flags_lock here or
using WRITE_ONCE() in the zone cache helpers would avoid it.

> diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
> index 900e9593e32de..03c6ec31834a9 100644
> --- a/fs/xfs/xfs_ioend.c
> +++ b/fs/xfs/xfs_ioend.c
> @@ -284,7 +284,7 @@ xfs_end_io(
>  			io_list))) {
>  		list_del_init(&ioend->io_list);
>  		iomap_ioend_try_merge(ioend, &tmp);
> -		if (xfs_is_zoned_inode(ip))
> +		if (ioend->io_private)
>  			xfs_end_ioend_write_zoned(ioend);
>  		else
>  			xfs_end_ioend_write(ioend);

[Severity: High]
Can this misroute failed zoned write ioends with a NULL io_private to
xfs_end_ioend_write()?

In xfs_zone_alloc_and_submit(), xfs_zone_alloc_blocks() increments
oz->oz_allocated before iomap_split_ioend() is called.  If
iomap_split_ioend() fails, the bio completes with an error while
ioend->io_private is still NULL, so xfs_end_io() now dispatches it to
xfs_end_ioend_write() instead of xfs_end_ioend_write_zoned().

That skips the xfs_force_shutdown() meant to handle inconsistent
open-zone accounting.  oz->oz_written can then never reach
rtg_blocks(oz->oz_rtg) in xfs_zone_inc_written(), leaking the open-zone
slot and leaving later zoned writers blocked forever in
xfs_select_zone().

[Severity: High]
Does dropping xfs_is_zoned_inode() break linking when CONFIG_XFS_RT is
disabled?

xfs_ioend.o is built unconditionally while xfs_zone_alloc.o (defining
xfs_zoned_end_io() and xfs_open_zone_put()) is only built when
CONFIG_XFS_RT is enabled, with no !CONFIG_XFS_RT stubs.  Previously
XFS_IS_REALTIME_INODE(ip) evaluated to 0 and let the compiler eliminate
xfs_end_ioend_write_zoned(); gating this branch with
IS_ENABLED(CONFIG_XFS_RT) (as in xfs_end_bio()) would restore that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223170207.7627=
4-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
