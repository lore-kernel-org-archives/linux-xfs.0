Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079357;
	b=GSXMDmYD/gDZDNnsfD5iOTPAwivLoV+p8c7LJtNs0n3847q/43mpDRhF91qCDkIvwUe/
	 pUoh2eIbhAIYc76IbkmNMzEqsDRkxSD+s+GAAllEQ5Iq2B4H8gOxnpS1445ew64s+yftk
	 ThugrvAfbjn62zj3cPz0+5jW2pQaYaeesRQDdxceJ5nJXOetO5xRV2nCb5KyUOE/eDlNS
	 3X/5cOOicyrfkMamxz8JVSQ2El1N6DsrjB3UZUgarshuHDBVGnOq7/0XayZIFDVp9TBXg
	 wPDgW1ZuATeIXxLsucVL5hh5dZB6o7eygZnyefU3Szf1Uw5F7jMkZjpO49WMd8KxBgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OWrQ4ahnn4bpJSdcTzCXP0bN/6+1ddxekId7Ro62ZVQ=;
	b=07ov6Fftkex7oaoTV1GiVy7wuR0xt4uH4A2/XX1+CJ4Ygq82n36LDQbnFBKShyNnge6V
	 aKoD0SBA86bK+bTBQW/xIuMipK4pxF4ZpJFGmzKbHv4Rg80x978ns/Q6tXK3Q2cG6uHv7
	 Vz+gui6E1fDw1AksdAUvm1iButeWG4cm3+ni5CsICHl8KN0UF2gZjxEdGVhNg5604WK5V
	 FG+lXQw1lmb7DYAccwxzuvZlKUxvj2WqL2xph49OV2biQQtLjofwCsqqBC1mQgFlkTFw9
	 Fz+rKnjanyyWKxbyBuXp6W+AesaY86SoJ7cjwAPOa3Mgt+jwhT9rhpwL0uTZHEUi60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1DghXrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F80F606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 02:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1DghXrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5EED1F000D9;
	Thu, 24 Dec 2026 02:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079356;
	bh=OWrQ4ahnn4bpJSdcTzCXP0bN/6+1ddxekId7Ro62ZVQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=H1DghXrKK+yZD4B/jd+rsVNNBdXmzJGr/MI/Nfmzh1qH1Z+Rmq1kAugdTwDmaIFRO
	 tEml5PDGucd9PX5vbjBj0XipWQfCUJwEYiorY294Quz8Xeo4bQoQ8MQ5aPOnueMh5W
	 J7EI2uRuKJ6U0CyFIRR3DwrXZpj28Dk0r+tuQ8ENX33VH3Q6nFs31wdb2fXDL4Ocyy
	 tnKZQQP0ABscgY2eoDj96A8pcAmIeBuVMjA40ErX31XFVI7QOk9Ho175Pj6VgVznQW
	 4zNu+vHpK5UqhoYs1ySjJMX4nB0gkV9LE2kj1Ok4FnA29IiZUB2YSEN2kUllbnSWbh
	 1ivqpbPNqXS7g==
Message-ID: <sashiko-outbox-286756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] xfs: prevent realtime flag changes while zoned
 writes are in flight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224021325.57820-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224021325.57820-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 02:29:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] xfs: inode_dio_wait() in xfs_fileattr_set() can deadlock with
  zoned GC
- [Low] xfs: Fixes trailer omits commit introducing zoned direct writes
--

commit 30209ffb33d11fe2709ad1d5c6ead5a3d4e50dba
Author: Ruofan Zhu <zhuzhuzhuzai@gmail.com>

> xfs: prevent realtime flag changes while zoned writes are in flight
>
> xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
> the realtime flag can be changed.  Zoned writes drop their delalloc
> extents on submission and only record the real extent on completion, so
> xfs_inode_has_filedata() can be false and userspace can clear
> FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend then
> completes through xfs_end_ioend_write_zoned() on an inode that is no
> longer realtime, or takes the non-zoned completion path and loses the
> write and the open zone reference.
>
> Fix this without starting or waiting for buffered writeback under the
> inode lock and MMAPLOCK, which can deadlock with zoned GC that needs
> those locks to free zones.  Wait for in-flight direct I/O when clearing
> the realtime flag on a zoned inode with no extents, and in
> xfs_ioctl_setattr_xflags() reject the flag change under XFS_ILOCK_EXCL
> while the mapping still has pages under writeback.  Once writeback has
> finished, the real extent is recorded or will make the existing
> filedata check reject the change.
>
> Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")
>
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

[Severity: Low]
This patch also fixes the race for zoned direct writes in
xfs_fileattr_set(), which were introduced separately from buffered
zoned writes.  Should this also include:

  Fixes: 2e2383405824 ("xfs: implement direct writes to zoned RT devices")

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index c76e36dadf952..ff7679fe10de3 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c

[ ... ]

> @@ -815,6 +826,25 @@ xfs_fileattr_set(
>  	if (isreg)
>  		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
> =20
> +	/*
> +	 * Zoned direct I/O submits writes during submission and records the
> +	 * real extent only on completion, so xfs_inode_has_filedata() can be
> +	 * false while direct I/O is still in flight.  When clearing the
> +	 * realtime flag on a zoned inode, wait for in-flight direct I/O
> +	 * before checking the flag below.  Buffered writeback is checked
> +	 * under XFS_ILOCK_EXCL in xfs_ioctl_setattr_xflags().
> +	 */
> +	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
> +	    !(fa->fsx_xflags & FS_XFLAG_REALTIME)) {
> +		bool wait_dio;
> +
> +		xfs_ilock(ip, XFS_ILOCK_SHARED);
> +		wait_dio =3D !ip->i_df.if_nextents;
> +		xfs_iunlock(ip, XFS_ILOCK_SHARED);
> +		if (wait_dio)
> +			inode_dio_wait(VFS_I(ip));
> +	}

[Severity: High]
Can inode_dio_wait() here still deadlock with zoned GC?

If a zoned inode with an in-flight GC chunk is truncated to zero
extents, an async direct write can be submitted while
ip->i_df.if_nextents stays 0 and a concurrent buffered write or mmap
fault dirties a folio in the same range.  Because iomap_dio_complete()
invalidates the page cache before calling inode_dio_end(),
inode_dio_wait() under XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL can
transitively wait on zoned buffered writeback:

CPU0              CPU1              CPU2               xfs_zoned_gcd
----              ----              ----               -------------
holds IOLOCK_EXCL
  + MMAPLOCK_EXCL
                                    folio_start_writeback()
                                    xfs_select_zone()
                                      wait zi_zone_wait
inode_dio_wait()
                  iomap_dio_complete()
                    ...
                    folio_wait_writeback()
                                                       xfs_ilock(ip, ...)
                                                         <-- deadlock

CPU0: vfs_fileattr_set() -> xfs_fileattr_set()
CPU1: iomap_dio_complete() -> kiocb_invalidate_post_direct_write() ->
      invalidate_inode_pages2_range()
CPU2: iomap_writeback_folio() -> xfs_zoned_writeback_submit() ->
      xfs_zone_alloc_and_submit() -> xfs_select_zone()
xfs_zoned_gcd: xfs_zone_gc_finish_chunk() ->
      xfs_ilock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL)

Because xfs_zoned_gcd is single-threaded, blocking it on ip prevents
zone resets and wakeups on zi_zone_wait, wedging ip and stopping
zoned GC across the mount.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224021325.5782=
0-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
