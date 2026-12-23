Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050500;
	b=gAmr2KwSL6TwdbSK9zpaGdVe+tAPFkjLiFiJqK5xPse3WbLvKlem0S9AzJnPGyH/L5sW
	 seDNS8Q8sG/zurqxvlUH+UhhPqL+6mSfMOywae0gmp1W7LrwXcNkiae2qYYfT9165B3oO
	 jnQac1QhMC7zFPVHb+Bl3o8yKUCYjUIJAAEKJPVFq7YVsnTeZ1NJK94U/RrouloBSw4Xv
	 nggfhukrK8i++81KZA7eUlTDjJ/Qt4hVUVBvhoPABis9cESVNVmblo07KfXy6jhBRWNDP
	 1TVsxARTBzjevU4g4cTa8zpi3otg5MmoM4eEePkcmfWYeBGbbClZdkQZyKQuxbzSlBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jaonJYSiU/YoG6dvB5dULqeqoJ2YGyJK1+wkI+NNUr0=;
	b=TP2eK4a6VT5tmdif6mqvEmtJWWB0G6kC4SJuVoABXNTUnOhth8N89AYMjDFO6xf41zcw
	 nqlKkU9B1yHHnpMT380SsEAijB+2WGonS58lQq4DRaAPKAmsQ9KLvWqGZf/0ld9l9hwnh
	 wALDxNNwU5njebUxPladXCnVScxen0/hsK61AgHCmT6JDAp23YMKL0KjfkYcW1Ctqv1I3
	 4WPyh1Y3UuEOx+SneytHdqhd8BN0ZaLDhvI4Fqp7GOA4737yjDRimcj3dyKGXavAyHAXF
	 /OehEakL3ziYs8zRM5dWLAicej+vBJO98tVCZ9j7Mc696OTkHEejGWwU6lxNeA+bWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8iEerls;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF1F606A33A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 18:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8iEerls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78B0B1F000D9;
	Wed, 23 Dec 2026 18:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050500;
	bh=jaonJYSiU/YoG6dvB5dULqeqoJ2YGyJK1+wkI+NNUr0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=N8iEerlsnMuh+0xyAZp9vmTSIfQncm76qKhT/kyET83YlNG8k+ktyUu8WC7qcgtff
	 qwHyKE3XTzRSK0YZcykl60+6O02967nugF/L9PT89isMobEdxOhW1LuQFjzGC0VFZF
	 sVSPw/7/+cbXSFpHOG01oXg3b7+MBEjfqm6mAppchVPld1SYNlGbamgPvGYA8+gcH7
	 KHvJm0GueMP9BmGFQIqr/OEAqXc7flHLbJMaggYHYNNNhqc3lGhQ0l6umaRXRl8vJ9
	 P/KBYjXrhaLI2yjTm37ysEQLKH+4d/AfG+Seh5uNB6qdSgGvn0gyUYxGU0BiRs99Ta
	 cL0LZFxqv6ASw==
Message-ID: <sashiko-outbox-286536@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: drain zoned writes before realtime flag changes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261223175922.94711-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261223175922.94711-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Wed, 23 Dec 2026 18:28:20 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] xfs: missing inode_dio_wait() in xfs_fileattr_set() leaves
  async zoned DIO racy
- [High] xfs: AB-BA deadlock between xfs_fileattr_set() writeback and
  zoned GC
- [Medium] xfs: xfs_fileattr_set() flushes populated and non-zoned dirty
  files
--

commit dd07cc084f5d54441db5d459e3217a42aa43d057
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

xfs: drain zoned writes before realtime flag changes

This commit drains buffered writeback in xfs_fileattr_set() under the
inode lock and MMAPLOCK before toggling FS_XFLAG_REALTIME on a regular
file on a zoned filesystem.

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf952..ded56ccd0a4a2 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -815,6 +815,22 @@ xfs_fileattr_set(
>  	if (isreg)
>  		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
> =20
> +	/*
> +	 * Zoned writes drop their delalloc extents when submitted and only
> +	 * record the real extent on completion, so xfs_inode_has_filedata()
> +	 * can be false while zoned I/O is still in flight.  The VFS already
> +	 * holds the inode lock across fileattr_set, and the MMAPLOCK blocks
> +	 * new page faults, so drain buffered writeback here to let all
> +	 * in-flight zoned ioends finish before checking the flag below.
> +	 */
> +	if (isreg && fa->fsx_valid && xfs_has_zoned(mp) &&
> +	    (!!(fa->fsx_xflags & FS_XFLAG_REALTIME) !=3D
> +	     XFS_IS_REALTIME_INODE(ip))) {
> +		error =3D filemap_write_and_wait(VFS_I(ip)->i_mapping);
> +		if (error)
> +			goto error_unlock;
> +	}

[Severity: Critical]
Does calling filemap_write_and_wait() alone leave in-flight asynchronous
zoned direct I/O racing with the realtime flag change?

An async O_DIRECT write (via io_uring or AIO) to an empty realtime file
submits a zoned bio in xfs_file_dio_write_aligned() ->
xfs_zone_alloc_and_submit() without recording any extent or delalloc
blocks, then returns -EIOCBQUEUED and drops XFS_IOLOCK_SHARED.
vfs_fileattr_set() does not call inode_dio_wait(), and
filemap_write_and_wait() returns immediately for direct I/O, so
xfs_ioctl_setattr_xflags() sees xfs_inode_has_filedata() as false and
clears XFS_DIFLAG_REALTIME while the zoned ioend is still in flight:

CPU0 (async O_DIRECT write)         CPU1 (FS_IOC_FSSETXATTR)
xfs_file_dio_write_aligned()
  iomap_dio_rw()
    inode_dio_begin()
    xfs_zone_alloc_and_submit()
  xfs_iunlock(ip, XFS_IOLOCK_SHARED)
                                    vfs_fileattr_set()
                                      inode_lock(inode)
                                      xfs_fileattr_set()
                                        filemap_write_and_wait()
                                        xfs_ioctl_setattr_xflags()
                                          clears XFS_DIFLAG_REALTIME
kworker
xfs_end_io()
  xfs_end_ioend_write_zoned()
    xfs_zoned_end_io()
      xfs_rmap_finish_one()         <-- NULL pointer dereference

If xfs_end_io() enters xfs_end_ioend_write_zoned() after the flag is
cleared, xfs_rmap_defer_add() looks up the zoned RT block as an AG via
xfs_group_intent_get(), which returns NULL when the decoded AG exceeds
sb_agcount and triggers a NULL pointer dereference in
xfs_rmap_finish_one() (or maps an unallocated data-device block if it
lands inside a valid AG).  If xfs_end_io() instead sees
xfs_is_zoned_inode() as false and calls xfs_end_ioend_write(), the write
is silently lost and the open zone and rtgroup references are leaked,
hanging unmount.

Calling inode_dio_wait(VFS_I(ip)) alongside the writeback drain waits
until iomap_dio_complete() calls inode_dio_end() after zoned ioend
completion finishes.

[Severity: High]
Can starting new zoned writeback via filemap_write_and_wait() while
holding XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL deadlock with
xfs_zoned_gcd()?

When zi_nr_open_zones is 0 and zi_nr_free_zones has dropped to 1 (below
XFS_MIN_FREE_GC_ZONES, which happens when GC claims a target zone with
min_free =3D 1 while zone resets are pending or XFS_ZR_RESERVED callers
have dipped into XC_FREE_RTAVAILABLE.res_avail), xfs_select_zone() sleeps
uninterruptibly on zi->zi_zone_wait.  If xfs_zoned_gcd() is finishing a
GC chunk for the same inode, it blocks on XFS_IOLOCK_EXCL and
XFS_MMAPLOCK_EXCL and can never run xfs_zone_gc_finish_reset() to free
zones and wake zi->zi_zone_wait:

CPU0                                CPU1 (xfs_zoned_gcd)
----                                ----
lock(XFS_IOLOCK_EXCL)
lock(XFS_MMAPLOCK_EXCL)
                                    holds zone reset progress
wait(zi->zi_zone_wait)
                                    lock(XFS_IOLOCK_EXCL)
                                    lock(XFS_MMAPLOCK_EXCL)

 *** DEADLOCK ***

CPU0: vfs_fileattr_set() -> xfs_fileattr_set() ->
      filemap_write_and_wait() -> xfs_vm_writepages() ->
      xfs_select_zone()
CPU1: xfs_zoned_gcd() -> xfs_zone_gc_finish_chunk() -> xfs_ilock()

Once xfs_zoned_gcd() blocks, no zones can be reclaimed on the mount and
all subsequent zoned writes stall.  Because dirty buffered pages still
carry delalloc extents (so xfs_inode_has_filedata() is already true for
them), waiting only for already-submitted writeback via
filemap_fdatawait_range() avoids initiating new zone allocations under
these locks.

[Severity: Medium]
Should this drain skip non-realtime inodes and inodes that already have
allocated extents?

If ip->i_df.if_nextents > 0, xfs_ioctl_setattr_xflags() will always fail
with -EINVAL, so flushing the entire dirty pagecache under
XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL stalls concurrent I/O and page
faults on the inode for nothing.  Likewise, non-realtime inodes on a
zoned filesystem use xfs_writeback_ops rather than
xfs_zoned_writeback_ops and do not drop delalloc extents on submission,
so setting FS_XFLAG_REALTIME does not need this drain.

Restricting the drain to xfs_is_zoned_inode(ip) and skipping it when
ip->i_df.if_nextents > 0 avoids these stalls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223175922.9471=
1-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
