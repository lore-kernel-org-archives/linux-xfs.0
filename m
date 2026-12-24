Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075533;
	b=1gnGUK3zRvRO7yAyTKkcXV72xDefMfw9+87H7jd5bcbMjlhOqvmkSOh9a3nA+nbzxyqx
	 bFQxso+49TZK6a+EJS4aS+RKR8oLXBRohkrRStjYqd0pmvd83jvlcoi6tO57OwMRI4c92
	 qbc5FLHQw07Ceo1Ti7jE3TvcC5wqcJEn6VzwZieEDmglpSmPGGIw4V9220XrtSxEekG7H
	 YCSoRmDwLgJvee3fI0/oWOtfymL62kzSClcnqJ1jMc+AESJGbm6ZHIF+3F3XMnQ1uV1SH
	 dE42HB01QV9CdDAyUlJNa2q49/QrqkEJBLjfdIjJ5JiAfSWYAH9yVjWIxCB/IBH9Ghw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zVRdcj0u2k0LG6E7H+HpISteo4vcuH0uGkhr3gLR9RA=;
	b=vvTPbFlcBVGeOBzZYkpE3xXKG6ZTKI7HJkjT7nPLD2UJ9NLMACnSqd6eBwnjEud9eZmn
	 NryG1h5/r/uoUGC5deUP4jW/xHINd9bz5K8M3vfGU7mpXuFbmSA52G0wgsFHh1n/pPYim
	 dmcrHl138SV7wdB7HD2SEZQXBDEZpcUVgN4B1eBb3O8vOFZj6K4WAXXT0wZ0OKsxllWIP
	 +ZuK0oIL8eck85Mommfk3qztHQvghTht4uDYeH4ay5S4g/pct74y67cu0kQVLMv9fmWeD
	 q5ttEXMjizO2GCLhlg0g/aIyF80OigCAyP/mnFDWhI2+sECLhJQfUu7a7DSjjHNBbTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fofDvkjK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992EB606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fofDvkjK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6319E1F000D9;
	Thu, 24 Dec 2026 01:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075533;
	bh=zVRdcj0u2k0LG6E7H+HpISteo4vcuH0uGkhr3gLR9RA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fofDvkjK/0cAfWtn2BZO2w99XdLAqOMQ3LB2bdX6BDw7UY2ga8CwkMQyI8mBupirj
	 4oVlvf0ed09M97GqRckOUH2TbPDA89lErfcpqi5G4aCPRvR7cZ0Qm6iBFV8GxsUV4/
	 0Kaj5c67CLUgtDY09yBfIcvI4satoGL7yAZdRSgrjDxnefSE8Gli9p/bCMLUbvVdLx
	 d7zK8Ug6sx/hhguMknLhteHB61dPFUvlvqSiNwInWiTByBqNQt14HEvXeKmiJ0r3ka
	 hipbany+bN3YEEgRHcKsct7UMFDz1nmTcNZY306/Dwa+4KDkOcHgF7q5WxbAXk/gUq
	 g21lZUrq4f8aw==
Message-ID: <sashiko-outbox-286701@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] xfs: don't log a tail lsn before its metadata is
 stable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-log-tail-v1-4-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
 <20261224-xfs-log-tail-v1-4-4d020fec59b8@samsung.com>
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
Date: Thu, 24 Dec 2026 01:25:31 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: xlog_state_done_syncing() can regress l_stable_tail_lsn
  out of order
- [Medium] xfs: h_tail_lsn clamping in xlog_iclog_check_tail() forces
  two flush waves
- [Medium] xfs: xlog_iclog_check_tail() ignores XLOG_ICL_NEED_FLUSH_LOG
  on external logs
- [Low] xfs: xlog_verify_tail_lsn() runs before h_tail_lsn clamping
--

commit d02ffdbc84210a40c777541c92e7c8efa488e4e1
Author: Daejun Park <daejun7.park@samsung.com>

xfs: don't log a tail lsn before its metadata is stable

This patch tracks the newest tail LSN covered by a completed flush in
log->l_flushed_tail_lsn and clamps h_tail_lsn on non-flushing iclogs back
to that value.

> diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
> index 935472fc3878f..8113ed9d9db2b 100644
> --- a/fs/xfs/xfs_log.c
> +++ b/fs/xfs/xfs_log.c

[ ... ]

> @@ -503,6 +506,8 @@ xlog_iclog_check_tail(
>  {
>  	struct xfs_mount	*mp =3D log->l_mp;
>  	xfs_lsn_t		head_lsn =3D be64_to_cpu(iclog->ic_header->h_lsn);
> +	xfs_lsn_t		tail_lsn =3D
> +				be64_to_cpu(iclog->ic_header->h_tail_lsn);
>  	unsigned int		flush =3D XLOG_ICL_NEED_FLUSH;
> =20
>  	/*
> @@ -519,6 +524,9 @@ xlog_iclog_check_tail(
>  	iclog->ic_stable_tail_lsn =3D NULLCOMMITLSN;
>  	if (iclog->ic_flags & (flush | XLOG_ICL_NEED_FLUSH))
>  		iclog->ic_stable_tail_lsn =3D xlog_lowest_logged_tail(log);

[Severity: Medium]
Should XLOG_ICL_NEED_FLUSH_LOG also advance l_stable_tail_lsn on external
logs?

On external-log mounts, flush stays XLOG_ICL_NEED_FLUSH, so this check
ignores XLOG_ICL_NEED_FLUSH_LOG set on multi-iclog CIL commit iclogs in
xlog_cil_push_work().  Because this patch already clamps h_tail_lsn to
l_flushed_tail_lsn, the metadata behind xlog_lowest_logged_tail() is
already flushed and a log-device flush is enough to advance
l_stable_tail_lsn.

Leaving ic_stable_tail_lsn at NULLCOMMITLSN lets l_stable_tail_lsn lag
until xlog_iclog_reaches_tail() sets full XLOG_ICL_NEED_FLUSH, forcing
synchronous xlog_flush_data_caches() stalls across the data, RT, and log
devices and undercutting commit fe8b1951cd81 ("xfs: optimize cache flushing
for CIL commits on multi-device file systems").

> +	else if (XFS_LSN_CMP(log->l_flushed_tail_lsn, tail_lsn) < 0)
> +		iclog->ic_header->h_tail_lsn =3D
> +				cpu_to_be64(log->l_flushed_tail_lsn);
>  }

[Severity: Medium]
Does clamping h_tail_lsn here force two consecutive waves of cache flushes
whenever the log reaches l_stable_tail_lsn?

While non-flushing iclogs clamp h_tail_lsn to l_flushed_tail_lsn, both
l_done_tail_lsn and the preceding in-flight iclogs stay pinned at the old
tail.  When xlog_iclog_reaches_tail() then triggers a flush,
xlog_lowest_logged_tail() still returns that old tail, so the first wave
of flushing iclogs advances l_flushed_tail_lsn without advancing
l_stable_tail_lsn.

A second full wave of flushes is then required after the first wave
completes before l_stable_tail_lsn moves forward, amplifying REQ_PREFLUSH
or synchronous xlog_flush_data_caches() stalls during sustained metadata
workloads.

[Severity: Low]
In xlog_state_release_iclog(), xlog_verify_tail_lsn() runs right before
xlog_iclog_check_tail().  Does clamping h_tail_lsn here cause
xlog_verify_tail_lsn() on CONFIG_XFS_DEBUG builds to validate the
discarded newer tail instead of the older clamped tail actually written
to disk?  Moving xlog_verify_tail_lsn() after xlog_iclog_check_tail()
would check the final header value.

[ ... ]

> @@ -2645,8 +2653,14 @@ xlog_state_done_syncing(
>  	if (!xlog_is_shutdown(log)) {
>  		ASSERT(iclog->ic_state =3D=3D XLOG_STATE_SYNCING);
>  		iclog->ic_state =3D XLOG_STATE_DONE_SYNC;
> -		if (iclog->ic_stable_tail_lsn !=3D NULLCOMMITLSN)
> +		if (iclog->ic_stable_tail_lsn !=3D NULLCOMMITLSN) {
> +			xfs_lsn_t	lsn;
> +
> +			lsn =3D be64_to_cpu(iclog->ic_header->h_tail_lsn);
>  			log->l_stable_tail_lsn =3D iclog->ic_stable_tail_lsn;
> +			if (XFS_LSN_CMP(lsn, log->l_flushed_tail_lsn) > 0)
> +				log->l_flushed_tail_lsn =3D lsn;
> +		}
>  	}

[Severity: Medium]
Can out-of-order bio completion in xlog_ioend_work() regress
log->l_stable_tail_lsn here?

Unlike xlog_state_iodone_process_iclog(), xlog_state_done_syncing() runs
in bio completion order.  If iclog 1 captures ic_stable_tail_lsn =3D 0
right after mount and iclog 2 later captures T1 after iclog 0 completes,
iclog 2 finishing first lets iclog 1 overwrite l_stable_tail_lsn back to
0:

kworker 0 (iclog 2)               kworker 1 (iclog 1)
ic_stable_tail_lsn =3D T1           ic_stable_tail_lsn =3D 0
xlog_ioend_work()
  xlog_state_done_syncing()
    l_stable_tail_lsn =3D T1
                                  xlog_ioend_work()
                                    xlog_state_done_syncing()
                                      l_stable_tail_lsn =3D 0  <-- regresses

Moving l_stable_tail_lsn backwards causes xlog_iclog_reaches_tail() to
emit spurious cache flushes on subsequent iclogs until another flushing
iclog completes.  Guarding the update with XFS_LSN_CMP() like
l_flushed_tail_lsn below avoids the regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-log-ta=
il-v1-0-4d020fec59b8@samsung.com?part=3D4
