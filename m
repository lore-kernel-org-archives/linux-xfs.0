Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917735;
	b=ydpDYrTIsbpdNqGCEZyqfoPkMqljIxD4BPfsVCNlaCdJwwh59q6ET/HcFOncTrsO2npT
	 WqxsBvs6CgHsIvZ13aAGyighGhHf4h5kc8dzmyfEEzNt3l+6DEl6nzYawqodlylnPEATy
	 P+ym6BdWknIXw8pMNS2Y3BssqCMA6/WrjTxDfvKXd6Fe8ITxf+Vwe8oU/BuUj3un9CTFO
	 2kzvQ9RoiD5CMfCnyQmEcvRrXZ9rEi+Akmfwixo5X+S1qu2uLbvOCtsMagcLOEKq4jPVy
	 t4w/0i8J3Y3eeNKqNWCLN/8vjxUD5B35/e0spSQZiVBMEbwhouB5fcaa8wH2c9OY6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5YQdp5Oz4njIoaaztK6J9vsVmoSqChE8codmTQ1EVPU=;
	b=SRXKY0wFF68kIDDAHb5EZdJif3Y34NgmzK/1dICGxECoIK/8K7FzkuQUEpl3f2aAx9KS
	 IOoeVmZy0asM6/qrttlIhYSM/ppZwDm5/B+e6PqZDtt0XFO0YwMn9u1ZVPaQeOPdKk4or
	 d6KTnnEQvcd2tPH+j4VCGKelUftTz/MWzx+0af/BGeE9pbtuYpaczt5cDbdfZLulnaj7f
	 7LwliVRHKReNpBw8xIwtT31TUKL3Wj4ejdQYfAZQ9Y0wbmPLHuK+fphXxrW0u7197oLXL
	 7IN2WI8hGnXqlIgqKGIoNrvvnBMZdE018Q4lArhkuKPiT42mTQxHuIHd/pHdvwOQSQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBkL28GG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA54606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gBkL28GG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5D741F000D9;
	Tue, 22 Dec 2026 05:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797917734;
	bh=5YQdp5Oz4njIoaaztK6J9vsVmoSqChE8codmTQ1EVPU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gBkL28GGZu42zKwnAVALP3YciiwmOldbKbgVZmi2b5xvqi1lIVu+lF7VJtmaieGq4
	 harsrW8lf5kj2JG28DJYOt3UmLYuALK06ZhY1jM1WcpEmR6nIrLHqM+WrO31xBEKT+
	 N4DLoIrrqkfOs8ccthyk8CeWbsUjozh4RvPT9XM5MSMXsDRZFadKGvjPQsGr/x91Pm
	 LCixx4g4zxy6o0EnHWQORbmIVXLMClxExnR3D9WapWTJjR+tQiRWLN57lXQLNC0FYi
	 XydEx6wQ+WOogbMxHOY1qOZL3Lv3VzHOf2gf5s3BO7H+aREHuARu6P56Y6hTcbDjGf
	 Wg4kkusIxZWCg==
Message-ID: <sashiko-outbox-283809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] xfs: bound trylock retries in
 xrep_orphanage_iolock_two()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Zhang" <zyhengzhang@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261222051413.1429075-3-zyhengzhang@gmail.com>
References: <20261222051413.1429075-1-zyhengzhang@gmail.com>
 <20261222051413.1429075-3-zyhengzhang@gmail.com>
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
Date: Tue, 22 Dec 2026 05:35:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs: nlinks repair triggers wasted full-fs rescan on
  orphanage -EDEADLOCK
- [Low] xfs: doubled xnc->lock and xfarray lookups in
  xrep_nlinks_repair_inode()
- [Low] xfs: xrep_attempt() misses INCOMPLETE flag for
  XFS_ERRTAG_FORCE_SCRUB_REPAIR
--

commit 1c987af4d5a07a39cb3a9f22dc5a6a2eb0c262cf
Author: Ziheng Zhang <zyhengzhang@tencent.com>

xfs: bound trylock retries in xrep_orphanage_iolock_two()

This commit bounds the nonblocking IOLOCK retry loop in
xrep_orphanage_iolock_two() to HZ jiffies and returns -EDEADLOCK on timeout.
It also peeks at link counts in xrep_nlinks_repair_inode() before locking t=
he
orphanage and sets XFS_SCRUB_OFLAG_INCOMPLETE in xrep_attempt() when a forc=
ed
rebuild gives up after a second -EDEADLOCK.

> diff --git a/fs/xfs/scrub/nlinks_repair.c b/fs/xfs/scrub/nlinks_repair.c
> index 09e097e166893..ec5c16c920b7a 100644
> --- a/fs/xfs/scrub/nlinks_repair.c
> +++ b/fs/xfs/scrub/nlinks_repair.c

[ ... ]

> @@ -108,11 +110,44 @@ xrep_nlinks_repair_inode(
>  		return 0;
> =20
>  	/*
> -	 * If the filesystem has an orphanage attached to the scrub context,
> -	 * prepare for a link count repair that could involve @ip being adopted
> -	 * by the lost+found.
> +	 * Peek at the observed link counts under @ip's ILOCK_SHARED before
> +	 * taking any IOLOCKs so we only contend on the orphanage IOLOCK when
> +	 * @ip actually looks orphaned.  Holding @ip's ILOCK preserves the
> +	 * ILOCK -> xnc->lock ordering and avoids observing the transient
> +	 * zero-parent state between rename's -1 and +1 dirent hooks.  We
> +	 * recheck under @ip's IOLOCK_EXCL + ILOCK_EXCL below in case the
> +	 * file's parent links changed after dropping ILOCK_SHARED.
>  	 */
>  	if (xrep_orphanage_can_adopt(sc)) {
> +		xchk_ilock(sc, XFS_ILOCK_SHARED);
> +		mutex_lock(&xnc->lock);
> +		if (xchk_iscan_aborted(&xnc->collect_iscan)) {
> +			mutex_unlock(&xnc->lock);
> +			xchk_iunlock(sc, XFS_ILOCK_SHARED);
> +			return -ECANCELED;
> +		}
> +		error =3D xfarray_load_sparse(xnc->nlinks, I_INO(ip), &obs);
> +		mutex_unlock(&xnc->lock);
> +		actual_nlink =3D VFS_I(ip)->i_nlink;
> +		xchk_iunlock(sc, XFS_ILOCK_SHARED);
> +		if (error)
> +			return error;
> +
> +		want_orphanage =3D xrep_nlinks_is_orphaned(sc, ip,
> +							 actual_nlink, &obs);
> +	}

[Severity: Low]
Does this peek double xnc->lock acquisitions and xfarray_load_sparse()
lookups for every adoptable inode during xrep_nlinks()?

xrep_nlinks_repair_inode() still unconditionally acquires XFS_IOLOCK_EXCL,
allocates a transaction, and reloads xnc->nlinks under xnc->lock below
even for healthy inodes, so every adoptable inode now runs the shmem folio
lookup in xfile_load() twice.

Because collect_iscan has already finished when xrep_nlinks() runs,
concurrent directory mutations across the filesystem contend on the same
global xnc->lock via xchk_nlinks_live_update().

[ ... ]

> diff --git a/fs/xfs/scrub/orphanage.c b/fs/xfs/scrub/orphanage.c
> index d8e1457f0d5e1..6cd62d820adf5 100644
> --- a/fs/xfs/scrub/orphanage.c
> +++ b/fs/xfs/scrub/orphanage.c
> @@ -241,31 +241,41 @@ xrep_orphanage_iunlock(
>  	sc->orphanage_ilock_flags &=3D ~ilock_flags;
>  }
> =20
> -/* Grab the IOLOCK of the orphanage and sc->ip. */
> +/*
> + * Grab the IOLOCK of the orphanage and sc->ip.  Returns 0 if both locks=
 were
> + * acquired, -EINTR if killed, or -EDEADLOCK if the locks could not be a=
cquired
> + * in time.
> + */
>  int
>  xrep_orphanage_iolock_two(
>  	struct xfs_scrub	*sc)
>  {
> +	unsigned long		deadline =3D jiffies + HZ;
>  	int			error =3D 0;
> =20
> -	while (true) {
> +	do {
>  		if (xchk_should_terminate(sc, &error))
>  			return error;
> =20
>  		/*
> -		 * Normal XFS takes the IOLOCK before grabbing a transaction.
> -		 * Scrub holds a transaction, which means that we can't block
> -		 * on either IOLOCK.
> +		 * Because the directory tree may be corrupt, we do not know
> +		 * the hierarchy between the orphanage and @sc->ip and cannot
> +		 * safely block on both IOLOCKs without risking ABBA deadlocks.
> +		 * Bound the nonblocking retry window so a continuous stream of
> +		 * shared readers cannot livelock online repair.
>  		 */
>  		if (xrep_orphanage_ilock_nowait(sc, XFS_IOLOCK_EXCL)) {
>  			if (xchk_ilock_nowait(sc, XFS_IOLOCK_EXCL))
> -				break;
> +				return 0;
>  			xrep_orphanage_iunlock(sc, XFS_IOLOCK_EXCL);
>  		}
> -		delay(1);
> -	}
> =20
> -	return 0;
> +		schedule_timeout_killable(1);
> +		if (fatal_signal_pending(current))
> +			return -EINTR;
> +	} while (!time_is_before_jiffies(deadline));
> +
> +	return -EDEADLOCK;
>  }

[Severity: Medium]
Can returning -EDEADLOCK here cause xrep_nlinks() to abort the walk and
trigger a wasted full-filesystem rescan?

xrep_nlinks_repair_inode() propagates -EDEADLOCK out of xrep_nlinks(),
breaking out of its inode walk.  xrep_attempt() turns the first -EDEADLOCK
into XCHK_TRY_HARDER and -EAGAIN, so xfs_scrub_metadata() tears down
xnc->nlinks and re-runs xchk_nlinks() across the entire filesystem.

Nothing in orphanage.c, nlinks.c, or nlinks_repair.c checks
XCHK_TRY_HARDER, so under continuous shared readers the retry hits the
same timeout on the same orphaned inode and exits without repairing the
remaining inodes.

[ ... ]

> diff --git a/fs/xfs/scrub/repair.c b/fs/xfs/scrub/repair.c
> index 99bc47f5a688f..40b45aef76a9a 100644
> --- a/fs/xfs/scrub/repair.c
> +++ b/fs/xfs/scrub/repair.c
> @@ -103,7 +103,12 @@ xrep_attempt(
>  		 * We tried harder but still couldn't grab all the resources
>  		 * we needed to fix it.  The corruption has not been fixed,
>  		 * so exit to userspace with the scan's output flags unchanged.
> +		 * If the caller forced a rebuild on a healthy object, flag the
> +		 * repair incomplete so userspace knows the rebuild did not run
> +		 * to completion.
>  		 */
> +		if (sc->sm->sm_flags & XFS_SCRUB_IFLAG_FORCE_REBUILD)
> +			xchk_set_incomplete(sc);
>  		return 0;

[Severity: Low]
Should this check !xchk_needs_repair(sc->sm) instead of only
XFS_SCRUB_IFLAG_FORCE_REBUILD?

xrep_will_attempt() also forces repair on healthy metadata when
XFS_ERRTAG_FORCE_SCRUB_REPAIR is active.  If that repair hits -EDEADLOCK
twice without XFS_SCRUB_IFLAG_FORCE_REBUILD set, xrep_attempt() returns 0
with no unclean output flags and xchk_stats_merge_one() counts it as clean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222051413.1429=
075-1-zyhengzhang@gmail.com?part=3D2
