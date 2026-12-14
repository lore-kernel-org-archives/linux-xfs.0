Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262070;
	b=2mHMPnTtwuHvKZqU24Jn64CyPte1xLx4MRPGnbIYPir3dnwyiPPDRZ19q/ozSEJrOFby
	 7z5g+zU4Vf5OFzG8GzA0PNDF5ANPcwQUsNi1wgmKHA+ljyAU6mqHZPWPCA0L3nBTCh9el
	 T6lbj4rWdBCFsoAs8Ug04t/1TtCWonlO6PHzNg1Vu8IK/gdJ2kF9v15asLGGBvJUE4LEW
	 omDDv7uDwWZ1ejARO1ekKFqYIuflR/gBuEw9d8NcxkmebOFNhTxbp7pBPy8XF/RKQndFr
	 LiWzXrJwBjFY7+OwwlUYjHWWvRXIBtFDVeOCFtP7LOT/eOMrvGcU5cWR/4MK1bMlF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=t1fjCZFtITz8Vj3kFf5R7cnnx3ZgwqM9abWEsPiNPX4=;
	b=4OD8hrLXuBGhpELOk5QianiGcDRQsEqdhGE7L0bW/jPDCaH/+RPEfEvJ5JpF6XNxD3AG
	 /AIniGKYXrMKouEA5Cnmu2L+aziQ7/Ss4vcjm5PyTJwFyUgV65jqgt2+9HzXckbgdBbcd
	 ljsXGnMSA0rdd0UoNTLF6hMwgKWQJ5YPpws2cMB3n1w4rjObzGJP5p7nqv2m9Y9yxcGG9
	 EWXO1qy90p/F3AbNDV0HU3gRcMBUGmZ6BCgr5tI74U0ZgOL5j3TkP0h3iFAVf4OmHLUJU
	 ofw1abj/gRMt9Dg6QFnU7nyPq5SR7063swqXWkzK7q/xrXWmEIDlfCIRMldXChnBQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFVyW5Ms;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D95606A327
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 15:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFVyW5Ms
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70ABE1F01563;
	Mon, 14 Dec 2026 15:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262069;
	bh=t1fjCZFtITz8Vj3kFf5R7cnnx3ZgwqM9abWEsPiNPX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PFVyW5MsEUBjiug2UzTWZZ8WBRTo0+vL4Uoogobu9a1fVRaVVeIcVD5ahPOrikHXM
	 Len7Ys6WyDpfCiOgblc9hjD0+IrjHbpmd9hajDRZc+5vrOaspNwvKVeZbN3K5ucs0n
	 c08fBMP1rCOY1Nk/x5dcD17TofUgxdAbNX9uypLvJpueBKuwMT2XL5U2HueuvEMoTF
	 k8bpUQ847n8L0dRsU2nNsd2G9QqpbEoB2B0Zo40YKJw0Wv6MFXfeVGhCvWeA+nCrZ4
	 62aRHc19ukPTvK3RDaQ4+rkyoSEbooKeFuXr3GH77cNEh1Yhw/WxZEKerk6pYFc9S6
	 sZGCRAgArD6SA==
Message-ID: <sashiko-outbox-268867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] xfs: flush device caches in syncfs to avoid data
 loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
 <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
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
Date: Mon, 14 Dec 2026 15:27:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs: xfs_fs_sync_fs() double-flushes caches on WANT_SYNC iclog
- [Low] xfs: xfs_flush_data_devices() skips realtime flush on data
  device error
--

commit 613333ddd625e5718b1a802bbdd78d45372ff21e
Author: Josef Bacik <josef@bacik.io>

xfs: flush device caches in syncfs to avoid data loss

This commit updates xfs_fs_sync_fs() to flush the data and realtime device
write caches via xfs_flush_data_devices() when _xfs_log_force() did not
already flush them and the filesystem is not frozen.

> diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
> index bdab50bce3c9d..8e84f2dfa2307 100644
> --- a/fs/xfs/xfs_super.c
> +++ b/fs/xfs/xfs_super.c
> @@ -855,12 +855,28 @@ xfs_mount_free(
>  	kfree(mp);
>  }
> =20
> +/* Flush the write caches of the devices that can hold file data. */
> +static int
> +xfs_flush_data_devices(
> +	struct xfs_mount	*mp)
> +{
> +	int			error;
> +
> +	error =3D blkdev_issue_flush(mp->m_ddev_targp->bt_bdev);
> +	if (error)
> +		return error;
> +	if (mp->m_rtdev_targp && mp->m_rtdev_targp !=3D mp->m_ddev_targp)
> +		return blkdev_issue_flush(mp->m_rtdev_targp->bt_bdev);
> +	return 0;
> +}

[Severity: Low]
Should xfs_flush_data_devices() still flush m_rtdev_targp when flushing
m_ddev_targp fails?

On a filesystem with an external realtime device, returning early leaves
the healthy realtime device's write cache unflushed.  Callers such as
ksys_sync() via sync_fs_one_sb() discard the ->sync_fs() return value, so
in-place realtime overwrites can be lost on power failure.

Flushing m_rtdev_targp regardless and returning the first non-zero error
would match xlog_flush_data_caches().

[ ... ]

> @@ -871,10 +887,24 @@ xfs_fs_sync_fs(
>  	if (!wait)
>  		return 0;
> =20
> -	error =3D xfs_log_force(mp, XFS_LOG_SYNC);
> +	error =3D _xfs_log_force(mp, XFS_LOG_SYNC, &log_flushed);
>  	if (error)
>  		return error;
> =20
> +	/*
> +	 * Flush the device caches if the log force didn't.  They can hold file
> +	 * data even if the log had nothing to write, because writing back an
> +	 * in-place overwrite doesn't dirty the log.
> +	 *
> +	 * Skip this once the filesystem is frozen.  The freeze has flushed
> +	 * everything, and the devices may have been suspended since.
> +	 */
> +	if (!log_flushed && sb->s_writers.frozen !=3D SB_FREEZE_COMPLETE) {
> +		error =3D xfs_flush_data_devices(mp);
> +		if (error)
> +			return error;
> +	}

[Severity: Low]
As reported by Christoph Hellwig on v1 [1], can xfs_fs_sync_fs() still
issue a redundant cache flush when _xfs_log_force() waits on an
XLOG_STATE_WANT_SYNC iclog?

Under concurrent log writers, _xfs_log_force() only sets *log_flushed when
an active iclog has ic_refcnt =3D=3D 0, leaving it false on the wait path:

fs/xfs/xfs_log.c:_xfs_log_force() {
    ...
	if (iclog->ic_state =3D=3D XLOG_STATE_WANT_SYNC)
		iclog->ic_flags |=3D XLOG_ICL_NEED_FLUSH | XLOG_ICL_NEED_FUA;

	if (flags & XFS_LOG_SYNC)
		return xlog_wait_on_iclog(log, iclog);
}

Because xlog_state_release_iclog() needs l_icloglock to transition the
iclog to XLOG_STATE_SYNCING and call xlog_sync(), the cache flush cannot
start until after XLOG_ICL_NEED_FLUSH is set here, and xlog_wait_on_iclog()
waits for it to complete.

xfs_fs_sync_fs() then sees log_flushed =3D=3D false and immediately issues a
second synchronous flush via xfs_flush_data_devices().  Setting
*log_flushed =3D true when waiting on an XLOG_STATE_WANT_SYNC iclog would
avoid this double flush.

[1] https://lore.kernel.org/r/20261214070829.GA8167@lst.de

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-xfs-syn=
cfs-flush-v2-0-d7d5dbbddaae@bacik.io?part=3D2
