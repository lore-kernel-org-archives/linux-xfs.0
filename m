Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551842;
	b=Lh2a8i7yRDL5xdtSMaV87if/7i+xHQq6n/Z/AwDDqfXY219qiISRzyMlcl2btI/qWc+w
	 TY3nORD1PsZ7VXPRpL1XeTmDF/5diVwNopxHGaQ79n92SbvyFdMZLy93ROsKmKNm7neMq
	 9VQLVFotwhTaFElM6ZmnYhZLVzgNFTYfzC97G9xd7qQAw9pvZ9f7SxcrtTHWi15eg2d9h
	 Wyn8dZKWmebIGX+v5cBFfqgJPXbk3lXX/sN5ZBaV8KgFi2yYhoZwIK25Du97bLBdkmOCn
	 uk3pMpp/PQMVWB/TYD+4eMDjLwPl727tQaogskDxOOOwZfu40iaV5yMFaHdImz1BVEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=27ThtY9PHPjvNUk6e1g49z6Kp1z93+hB0qU7iBb+mDI=;
	b=T4tAYIWhwEDHWSnGlFHq9sFqvYKRHz0esAAnFlaWW2dyQRYA87itYMyH/y8HMxU/AEpS
	 Z4ONEFCV4AjFKnQEt0PfhYOpg3GJeO/gmgZokXZahupMjUkROazhDPWAzqGrHmEoMKoKm
	 ISQgs3EtTEm6GKemC9HGX1EfOID4CrwtQVWS3KV0rLoyWek1uBn+HIQ8cYBjr3FCAsRy4
	 8oP70HQ3ggpkv4ybR/XLX4K0SowWLPwUSUQjK+RhF9Sa4Hy63SrZmyIefWCLzwbssyer9
	 oJ9lmyJRlkxziM0am9YUsfhkzQ5BgYuUZLhwP7AFUFenDOSZbvkuepVBXiethVSj5cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY5rYQki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7D6606A695
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 13:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JY5rYQki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9701F000DA;
	Tue, 29 Dec 2026 13:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798551842;
	bh=27ThtY9PHPjvNUk6e1g49z6Kp1z93+hB0qU7iBb+mDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JY5rYQki5Q6wzmsTgKl0VnVqBfIRnUXNon8U8mMHHZI87pCfm/ZmOR8/PLL3LTRfO
	 ssnEnXr0thWnbdzTpXvgwU2MAL/ZoTxVBdAgP5jqdTIK8WYDM+6ZdqIHqkJ8Mwoefq
	 spBNAggKOEqo56FnRwD3kQ/6A4r5qLDQgBbF4CCWD9v9hr93YNLwVrShqFytICC6pU
	 wqp1bUpsivOnwqhcXg1TOg3F5xqSA/j3htOPGfzyu6CsZ2I7SG/m3/HjWV016HB/F9
	 SvuVcpPWjr6A8yqpiVaPPQdpP1A5eBpsINZEIgMzqTGY/zUDyOYqkLIG6NB3DvSkqT
	 PcLJ6qVK6CVoA==
Message-ID: <sashiko-outbox-291591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: check the iclog again after a wakeup in
 xlog_wait_on_iclog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261229133558.115564-1-mc@raidlab.org>
References: <20261229133558.115564-1-mc@raidlab.org>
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
Date: Tue, 29 Dec 2026 13:44:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: l_icloglock contention on wakeup in xlog_wait_on_iclog()
--

commit 0d519b468aed708597ae70663e32b27cf0864e8c
Author: Miroslav Cimerman <mc@raidlab.org>

xfs: check the iclog again after a wakeup in xlog_wait_on_iclog

This patch changes xlog_wait_on_iclog() to loop on xlog_wait() and re-check
the iclog state and LSN under log->l_icloglock after each wakeup so spurious
wakeups do not return before the iclog is written.

> diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
> index 74b324f915a18..fb5f8a24eaca6 100644
> --- a/fs/xfs/xfs_log.c
> +++ b/fs/xfs/xfs_log.c
> @@ -789,15 +789,20 @@ xlog_wait_on_iclog(
>  	struct xlog_in_core	*iclog)
>  		__releases(log->l_icloglock)
>  {
> +	xfs_lsn_t		lsn =3D be64_to_cpu(iclog->ic_header->h_lsn);
> +
>  	trace_xlog_iclog_wait_on(iclog, _RET_IP_);
> -	if (!xlog_is_shutdown(log) &&
> -	    iclog->ic_state !=3D XLOG_STATE_ACTIVE &&
> -	    iclog->ic_state !=3D XLOG_STATE_DIRTY) {
> +
> +	/* If the LSN changed, the iclog was written and reused. */
> +	while (!xlog_is_shutdown(log) &&
> +	       iclog->ic_state !=3D XLOG_STATE_ACTIVE &&
> +	       iclog->ic_state !=3D XLOG_STATE_DIRTY &&
> +	       be64_to_cpu(iclog->ic_header->h_lsn) =3D=3D lsn) {
>  		XFS_STATS_INC(log->l_mp, xs_log_force_sleep);
>  		xlog_wait(&iclog->ic_force_wait, &log->l_icloglock);
> -	} else {
> -		spin_unlock(&log->l_icloglock);
> +		spin_lock(&log->l_icloglock);
>  	}
> +	spin_unlock(&log->l_icloglock);

[Severity: Medium]
Can re-acquiring log->l_icloglock on every wakeup cause a spinlock convoy on
concurrent fsync workloads?

xlog_state_clean_iclog() calls wake_up_all(&dirty_iclog->ic_force_wait) whi=
le
xlog_state_do_callback() still holds log->l_icloglock through the remaining
iclog scan and l_flush_wait wakeup.  Every woken waiter in xlog_force_lsn()
now spins on log->l_icloglock only to unlock it again on normal completion.

Because log->l_icloglock shares its cacheline in struct xlog with hot log-h=
ead
fields such as l_iclog and l_curr_block, bouncing it across all waking CPUs
degrades fsync tail latency and stalls active log writers.

Since ic_force_wait is only woken on iclog completion or log shutdown, using
woken_wake_function() or autoremove_wake_function() to filter spurious wake=
ups
would avoid re-acquiring log->l_icloglock on normal wakeups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229133558.1155=
64-1-mc@raidlab.org?part=3D1
