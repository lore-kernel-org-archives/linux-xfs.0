Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075464;
	b=M45oqJ//xL164CnTendLdv/6HeKUFleInMBZysp+W37tFidjWcgltDtrbaXoZVxXWhdf
	 l8rbs4hLSh7JgYIyQG5RQxFX20/YBMCYyGJ/z4AoJuAu/yQg8FCp5cCNglKKqpVhfA4cZ
	 aTx2JIinr178h+mc+oASQ/BD5H6xjb/ef8xeTaipZ06GBdJlWVIZQwRhOTa33akzCXjfy
	 6tQl6hS3xEdFpMFU2XifaaiqpLF9GveC8AvGlumGu8cIdRVxKhDHTBNpjpIl/XSi7MvSz
	 /XXm2vb47PZDK1fbbUjSiIet3t1vLXe8K0glcHYpAnltvnBzLUmJ1DLKYXCaPQZ+CEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075464;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2xN7WsyR5rKeOknQOrgCHBXCcGKzc4L/DYadJxfDMFw=;
	b=DpbAC4eA7ES+ohX4lSbhFXvXtRMUe0n43jrH53cwMdLMyHJ6OPK9vLOUkOF/s2xP4w5r
	 VkYw9NTuzbaULwoqSDhhrh76HcUXsW2AbNvv+/AoAy6FhuXLhWdJAq9jkPEPbiZQ62k/K
	 EceugfUnzSN/2G5gSyYQkCu6zrCEgJy7Bxq1e3vRmjMPI9cNsBbSP0h3rV0rx8Ke3yhSP
	 u1OPXhHTtvQtCoy51opT+pSeqOHM9x/o49atxJZkwhTa8St/Pv0JBppqt2KUalnzMbkZp
	 Amz3sPdl7Ylppeco9y4qPbrn6snDUTReBCFbQppVusI4Z1vf0/kVehE2anfSxuqefDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSJtsp7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1FB606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSJtsp7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3EF21F000DA;
	Thu, 24 Dec 2026 01:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075464;
	bh=2xN7WsyR5rKeOknQOrgCHBXCcGKzc4L/DYadJxfDMFw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NSJtsp7RPhJQOw++g9c45t2MLc5VWJKnDv3iDOY/s0A3udzlstdu7FfeNnMMx42i0
	 LdyWznFSmkJgdIypKlVwRk7bjyFjV3l5+O7nxk9s/5JSeIZnQsRscW1nprqTD7ibPq
	 D8DjPpJtmZ9CX9kD3ECqGHO3aaH16GKWsJ183Tc39qdNcheJd2xlFpBh21w1xugcUx
	 rKVGAfCvpYK0iux3JvEN9CN52QBP5dRXCvSW32Einr9Souc691/RjUeV6owW35CsoA
	 hw2aax9dMTdHhJ68a+rpJPy71LO6T71CGYlcMcG8IF0jQwqg0XBNTcBz1boHe7/iPK
	 78SpXZD/n82Fw==
Message-ID: <sashiko-outbox-286700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] xfs: flush before overwriting a log tail that
 recovery can still find
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-log-tail-v1-3-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
 <20261224-xfs-log-tail-v1-3-4d020fec59b8@samsung.com>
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
Date: Thu, 24 Dec 2026 01:24:23 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: xlog_state_done_syncing() regresses l_stable_tail_lsn
  out of order
- [Medium] xfs: xlog_iclog_reaches_tail() ignores l_iclog_roundoff
  alignment padding
- [Medium] xfs: xlog_iclog_check_tail() triggers redundant flushes on
  pipelined iclogs
- [Medium] xfs: xlog_iclog_reaches_tail() forces per-iclog flushes when
  log is near full
--

commit 1288ade3de57038534bcb2d6d5b91f5a684414c7
Author: Daejun Park <daejun7.park@samsung.com>

xfs: flush before overwriting a log tail that recovery can still find

This commit tracks the oldest recoverable log tail in l_stable_tail_lsn
and marks iclogs to flush caches before subsequent iclogs can overwrite
that tail on disk.

> diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
> index 74b324f915a18..935472fc3878f 100644
> --- a/fs/xfs/xfs_log.c
> +++ b/fs/xfs/xfs_log.c
> @@ -447,6 +447,80 @@ xlog_state_shutdown_callbacks(
>  	wake_up_all(&log->l_flush_wait);
>  }
> =20
> +/*
> + * Can the iclog at @head_lsn or the next l_iclog_bufs ones reach @tail_=
lsn? The
> + * last of them reuses the buffer of the first, which has completed by t=
hen.
> + * Recovery fails if the head is right at the tail, so that counts. @tai=
l_lsn
> + * can be 0 or more than a cycle back, which xlog_lsn_sub() does not all=
ow.
> + */
> +static bool
> +xlog_iclog_reaches_tail(
> +	struct xlog		*log,
> +	xfs_lsn_t		head_lsn,
> +	xfs_lsn_t		tail_lsn)
> +{
> +	int64_t			blocks;
> +
> +	blocks =3D (int64_t)(CYCLE_LSN(head_lsn) - CYCLE_LSN(tail_lsn)) *
> +			log->l_logBBsize;
> +	blocks +=3D (int64_t)BLOCK_LSN(head_lsn) - BLOCK_LSN(tail_lsn);
> +	return blocks + (log->l_iclog_bufs + 1) * BTOBB(log->l_iclog_size) >=3D
> +			log->l_logBBsize;
> +}

[Severity: Medium]
Can xlog_iclog_reaches_tail() underestimate how far the next iclogs
advance when log->l_iclog_roundoff > BBSIZE?

In xlog_state_switch_iclogs(), l_curr_block is rounded up to
BTOBB(log->l_iclog_roundoff) before wrapping by l_logBBsize.  Neither
xfs_validate_sb_common() nor xfs_finish_flags() requires l_logBBsize to
be a multiple of that sunit, so wrapping can misalign l_curr_block and
let the next iclog advance by up to BTOBB(l_iclog_size) + sunit_bb - 1
basic blocks.

When that happens, xlog_iclog_reaches_tail() returns false one iclog too
late, allowing a later iclog to reuse the first buffer and overwrite
l_stable_tail_lsn while the flushing iclog is still in flight.  On a
power failure with a torn write, recovery can then find the overwritten
tail and fail mount or lose metadata.  Accounting for the worst-case
l_iclog_roundoff padding in the per-iclog budget would close this gap.

[Severity: Medium]
When sustained metadata workloads keep free log space relative to
l_stable_tail_lsn within (l_iclog_bufs + 1) * l_iclog_size (288 KiB at
32k logbsize, 2.25 MiB at 256k logbsize), does xlog_iclog_reaches_tail()
stay true on every middle iclog?

Even after flushes complete and update l_stable_tail_lsn, every
subsequent iclog continues to satisfy the check as long as the log stays
near full.  On internal logs this reintroduces REQ_PREFLUSH on every
iclog, regressing commit eef983ffeae7 ("xfs: journal IO cache flush
reductions").  On external logs, every middle iclog enters
xlog_flush_data_caches() and blocks synchronously across all devices,
collapsing the iclog pipeline to depth 1 and contending with xfsaild
metadata writeback.

[ ... ]

> +static void
> +xlog_iclog_check_tail(
> +	struct xlog		*log,
> +	struct xlog_in_core	*iclog)
> +{
> +	struct xfs_mount	*mp =3D log->l_mp;
> +	xfs_lsn_t		head_lsn =3D be64_to_cpu(iclog->ic_header->h_lsn);
> +	unsigned int		flush =3D XLOG_ICL_NEED_FLUSH;
> +
> +	/*
> +	 * An internal log is on the data device, as is all metadata but the
> +	 * RT superblock. Mount checks that one before recovery, so the log
> +	 * tail does not matter for it.
> +	 */
> +	if (mp->m_logdev_targp =3D=3D mp->m_ddev_targp)
> +		flush =3D XLOG_ICL_NEED_FLUSH_LOG;
> +
> +	if (xlog_iclog_reaches_tail(log, head_lsn, log->l_stable_tail_lsn))
> +		iclog->ic_flags |=3D flush;
> +
> +	iclog->ic_stable_tail_lsn =3D NULLCOMMITLSN;
> +	if (iclog->ic_flags & (flush | XLOG_ICL_NEED_FLUSH))
> +		iclog->ic_stable_tail_lsn =3D xlog_lowest_logged_tail(log);
> +}

[Severity: Medium]
Will xlog_iclog_check_tail() trigger redundant flushes across all
pipelined iclogs whenever a streaming checkpoint crosses the tail
threshold?

log->l_stable_tail_lsn is only updated asynchronously in
xlog_state_done_syncing() after the bio completes.  While the first
flushing iclog is still in flight, xlog_write() fills the remaining
iclogs in RAM; each sees the unchanged l_stable_tail_lsn with a larger
head_lsn and also sets flush, injecting up to l_iclog_bufs back-to-back
REQ_PREFLUSH barriers on internal logs or repeated synchronous
xlog_flush_data_caches() calls blocking xlog_write() on external logs.

[ ... ]

> @@ -2568,6 +2645,8 @@ xlog_state_done_syncing(
>  	if (!xlog_is_shutdown(log)) {
>  		ASSERT(iclog->ic_state =3D=3D XLOG_STATE_SYNCING);
>  		iclog->ic_state =3D XLOG_STATE_DONE_SYNC;
> +		if (iclog->ic_stable_tail_lsn !=3D NULLCOMMITLSN)
> +			log->l_stable_tail_lsn =3D iclog->ic_stable_tail_lsn;
>  	}

[Severity: Medium]
Can out-of-order completion in xlog_state_done_syncing() move
log->l_stable_tail_lsn backwards?

Unlike xlog_state_iodone_process_iclog(), which enforces ascending h_lsn
order via xlog_get_lowest_lsn(), xlog_state_done_syncing() runs on the
WQ_PERCPU l_ioend_workqueue in arbitrary completion order:

CPU0 (iclog_A)                    CPU1 (iclog_B)
xlog_state_release_iclog()
  xlog_iclog_check_tail()
    ic_stable_tail_lsn =3D T0
  xlog_sync()  [in flight]
                                  (earlier iclog advances l_done_tail_lsn
                                   to T1 > T0)
                                  xlog_state_release_iclog()
                                    xlog_iclog_check_tail()
                                      ic_stable_tail_lsn =3D T1
                                    xlog_sync()  [completes first]
                                  xlog_state_done_syncing()
                                    l_stable_tail_lsn =3D T1
xlog_state_done_syncing()
  l_stable_tail_lsn =3D T0          <-- regresses l_stable_tail_lsn

Moving l_stable_tail_lsn backwards to an older LSN (or back to 0 right
after mount) causes xlog_iclog_reaches_tail() to issue unnecessary cache
flushes until a later flushing iclog completes.  Guarding the update
with XFS_LSN_CMP(iclog->ic_stable_tail_lsn, log->l_stable_tail_lsn) > 0
would keep it monotonic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-log-ta=
il-v1-0-4d020fec59b8@samsung.com?part=3D3
