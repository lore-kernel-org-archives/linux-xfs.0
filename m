Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452966;
	b=whnX/XZ3tA3MxHZZdwme55gKzRO4j/GeKm9WwnBpRN51/R3xrw3dv4EtkTm+iNveTYiD
	 I3MWOPN1y8HyIC/h42CzABmOXbOtKrHAXMtMfZj+TLmWouEhPZKxNZZY0NkOWOfcfSGE2
	 GaEtEscPZFbg4AqaTzsQdP1q4gaxS5vOjQLyF60l/NOIrbCnaNA3JFa6/tR6gihyN6WqM
	 tp9XGmC2gQWGinIhcrQQJptNQ3nDggeFP8zj5RijN0y4R/aJBYDhv7N5j8BlNwxt8e4Ou
	 IQdzQGgDNnz0Qwwgwd4J5yKxAWBgzqW07CZjCIL2qYS3nG3vQ6w0K2D7sCkmnfzu0fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g4uGQ1ivx0EgDfwLletcIp/euvfgjChPqueySz9hqQo=;
	b=jU+PwiqVyF5FvCHJmgEwnCSbSPFYfkkjEc1+gxTSlZ6v9w5OXxxBLwNqk/gBYJ7+28Vw
	 KaPIbcZadM6lFHrxxpqEPuUcMXpmiwhXihO817pEVr5Xe+0TxeluUpuwvZ+P8/4fsDwfE
	 +UaJoUHpwGTpdNlMlZts00PFeGGuBDY0k+a1fcIc5UNUaBew7PjOgmkGlq+hRSk7ov50T
	 iJXJHndNNz9JvRvvmtReQP9pqztqDl14uTbWaduwT572e6tlUhu0JNxp1aGV0ecNqfAZd
	 qprLWyMu7QtoiLCOrEcGmgZLNkB7HVeiX+11qHVIoGDgzs9MjytBBeZ7wCYIpkf/kpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6iOvVNO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02BF606A69C
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6iOvVNO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F7D1F00936;
	Wed, 16 Dec 2026 20:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452966;
	bh=g4uGQ1ivx0EgDfwLletcIp/euvfgjChPqueySz9hqQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a6iOvVNOtQl3Vy/3L6oGw5Ix9aqUUdW7zPxi8gwpqxFmtq/8BkGHmlaQGVG+SWiJF
	 lvMckZxdBh9O1EuYiPFK6jXdGzCidqbQ4hU7oFTHWIFbAzUfCnGT232PfiSlfy2Kqa
	 n9ljeUSeLt2Q0Qh7eQcqJsuGy92jeSB7jTOWtLmGDq4jbRhFb281tjlYmEZQ1+PBaS
	 TC1NFstHc2K8n3KWjmAo80ZX2aTV6sBYAktnKOOFW0L2nQH6j+1HKHGHvt/CTlxwXk
	 mA3iWAPpR36/eeWMsEdODGvPBmE/v4Pe77+5qZ+qFyt3+o32wljDzfoeVzVBrU60P6
	 zwVjiU4zKgscw==
Message-ID: <sashiko-outbox-273830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] xfs: flush device caches in syncfs to avoid data
 loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
 <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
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
Date: Wed, 16 Dec 2026 20:29:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs: xfs_fs_sync_fs() double-flushes caches on WANT_SYNC iclog
- [Low] xfs: xfs_flush_data_devices() skips realtime flush on data
  device error
--

commit 248b93d2e45ff0312c7733a20084df6868f168ec
Author: Josef Bacik <josef@bacik.io>

xfs: flush device caches in syncfs to avoid data loss

This commit adds xfs_flush_data_devices() and calls it from xfs_fs_sync_fs()
when _xfs_log_force() did not flush the log and the filesystem is not froze=
n,
shutting down the filesystem if a flush fails.

> diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
> index 808be1bafe3ed..99bc79a61fda6 100644
> --- a/fs/xfs/xfs_super.c
> +++ b/fs/xfs/xfs_super.c
> @@ -855,12 +855,34 @@ xfs_mount_free(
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
> +	if (!error && mp->m_rtdev_targp &&
> +	    mp->m_rtdev_targp !=3D mp->m_ddev_targp)
> +		error =3D blkdev_issue_flush(mp->m_rtdev_targp->bt_bdev);
> +
> +	/*
> +	 * If that failed, the device may have lost metadata that the in-core
> +	 * log tail has moved past, so the log must not be written again.
> +	 */
> +	if (error)
> +		xfs_force_shutdown(mp, SHUTDOWN_LOG_IO_ERROR);
> +	return error;
> +}

[Severity: Low]
Should xfs_flush_data_devices() still flush mp->m_rtdev_targp when flushing
mp->m_ddev_targp fails?

Skipping it leaves a healthy external realtime device's write cache unflush=
ed
before xfs_force_shutdown().  Once shut down, later sync() or fsync() calls
bail out in _xfs_log_force(), leaving in-place realtime overwrites vulnerab=
le
to power loss (and ksys_sync() discards the ->sync_fs() error).

Other multi-device flush paths such as xlog_flush_data_caches() and
xfs_shutdown_devices() flush both devices independently.  Flushing the
realtime device unconditionally and preserving the first non-zero error wou=
ld
keep it consistent.

[ ... ]

> @@ -871,10 +893,24 @@ xfs_fs_sync_fs(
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
Can this issue two back-to-back cache flushes when concurrent log writers a=
re
active?

_xfs_log_force() only sets *log_flushed when the iclog is XLOG_STATE_ACTIVE
with ic_refcnt =3D=3D 0.  If writers still hold ic_refcnt > 0 (so the iclog=
 is
switched to XLOG_STATE_WANT_SYNC) or the target iclog is already in
XLOG_STATE_WANT_SYNC, _xfs_log_force() leaves *log_flushed false:

fs/xfs/xfs_log.c:_xfs_log_force() {
    ...
	if (iclog->ic_state =3D=3D XLOG_STATE_WANT_SYNC)
		iclog->ic_flags |=3D XLOG_ICL_NEED_FLUSH | XLOG_ICL_NEED_FUA;

	if (flags & XFS_LOG_SYNC)
		return xlog_wait_on_iclog(log, iclog);
    ...
}

Because xlog_state_release_iclog() takes log->l_icloglock before calling
xlog_sync(), that cache flush is guaranteed to run after those flags are set
and complete before xlog_wait_on_iclog() returns.  Leaving *log_flushed fal=
se
causes xfs_fs_sync_fs() to immediately issue a second synchronous flush.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-xfs-syn=
cfs-flush-v3-0-dbb6cec5c271@bacik.io?part=3D2
