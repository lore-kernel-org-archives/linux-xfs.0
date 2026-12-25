Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186245;
	b=uxdpq0luTftRyLVJMclYhwJsGtiSQhXpv+dvsn1s9YfZEy23Ad9X+nuoxWMm1YH34GCV
	 +AzWmTeHFyulefGXrbBR34zH1Fr+NjTo7Qd60o9wFxu16rWEQpT+lcIbXtwO/G/cMCI6O
	 fSCu6DqGDZbV/u/johtosn8i0DjdsQZOPk7yIU6C0R+EEXDjnQe/D2kzJjutmt3iQlPJ2
	 dR1z6e7RWE1YENjz+vkR8kxJotS89O2J3U7vsQed5B78bA6Z/OqJ5IP/p/7daNM7knFSy
	 6zX7jsYoL3JoLq+iFTZ1l9XcN4O28o0Yy1OrTFj59TxI5Va17saF3CkGVSUnR9Gw01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186245;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TklMG+ywgMsAdEeWtpVGQiWRKrTXr6WJfpoQHXPL96M=;
	b=Ta1I9JS+lDtfotUUiQrb/QgjbZ8PKOg4Ls6olVgj5KT/IcjMlubC9fXCKnh7vFgmAk99
	 eLhenOc/cGfwVtOk7C1/GmCVY/8MTW304Q3vKv4XUREEexgVMrsE5qfxDjODn6DKLcpKs
	 eoSZVKKffmBeJlM5sEeP6xgGPB1yS3CJtPiZAPlkKakSQo9fpziBp4TaeQVvBT+Qcz8RK
	 gOWJ6hn4CkzasjnW1cjaO4TzPHWuTu2vjP5r8czvHPd5FTMFCxU+nyjQfAbVs69gkd2S6
	 k/Xt9Q+T3h8u2bfZhapJPGLFCurZg268+l6uN60TqYvBOfSoY1SXrPoK/Bh4DU64VpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+RE7rwY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DAA606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 08:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+RE7rwY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C74141F000DA;
	Fri, 25 Dec 2026 08:10:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186244;
	bh=TklMG+ywgMsAdEeWtpVGQiWRKrTXr6WJfpoQHXPL96M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z+RE7rwYHM4PyWh+NodoyeP+mlIvTBtuE00iCiTp/e3bQz+Wr18g1j96ygDmIlLh9
	 GV27NA/r3hPwq1c3AAPgLZe7EnQxYQU7P1fsw0gXZjkq2OJNU7+nuachrKvhQbMlpH
	 GBkNpNz30i5ENiSJ3MjkHidw1xDQnMNE4Q/dEFpxLGqJqQpnw48Zq+ehR6aV36UwYs
	 o25nH0LAzGTYPEAbix6LfCf5lX1JYr9TpLgrdE7z4PoPz8wmT8LE7hc11I5YQ71pOW
	 JDnIZ5Kv/mQKaNlYD8wFJK8CH8QCt0drVIqkhqO0jVLVkYJjX4nVTfAqN37YSjtzQ4
	 VrkCvZcO02HHg==
Message-ID: <sashiko-outbox-288049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/10] xfs: clear all stale log blocks that recovery
 finds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-10-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
 <20261225-xfs-log-recovery-fixes-v1-10-7845129e2819@samsung.com>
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
Date: Fri, 25 Dec 2026 08:10:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] xfs: xlog_clear_stale_blocks() fails or skips clearing on
  full dirty log
- [Medium] xfs: xlog_clear_stale_blocks() can overwrite unmount record
  on clean log
- [Medium] xfs: xlog_clear_stale_blocks() overwrites updated tail when
  h_tail_lsn =3D=3D head
- [Medium] xfs: unconditional stale-block scan adds sync reads on clean
  and RO mounts
- [Medium] xfs: re-clearing already-cleared log blocks amplifies
  multi-mount I/O
- [Low] xfs: xlog_write_log_records() reads interior sectors at
  unaligned boundaries
--

commit 550fdb892e8c8b97dcc22749253b989cc4f3df36
Author: Daejun Park <daejun7.park@samsung.com>

xfs: clear all stale log blocks that recovery finds

This commit moves the stale-block scan in xlog_find_tail() so it also runs
on clean logs, passes the resulting stale_blks count to
xlog_clear_stale_blocks() to clear all detected stale blocks, and caps the
write buffer size in xlog_write_log_records() at XLOG_TOTAL_REC_SHIFT(log).

> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index 91ef765e63f99..9341da860e52d 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c

[ ... ]

> @@ -1424,6 +1425,14 @@ xlog_find_tail(
>  	if (error)
>  		goto done;
> =20
> +	/*
> +	 * Look for stale blocks when the in-core head is set, because that
> +	 * tells which blocks are stale.
> +	 */
> +	error =3D xlog_find_stale_blocks(log, *head_blk, &stale_blks);
> +	if (error)
> +		goto done;
> +

[Severity: Medium]
Does running xlog_find_stale_blocks() unconditionally here add unnecessary
synchronous read I/O to every clean mount, including read-only devices?

xlog_find_stale_blocks() allocates a 256 KiB buffer and issues at least
2 MiB of synchronous blocking reads via xlog_bread() -> xfs_rw_bdev().  On a
clean mount of a read-only block device, xfs_readonly_buftarg(log->l_targ)
skips xlog_clear_stale_blocks() as well, so stale_blks is never used and
the scan and allocation are completely wasted while adding an -ENOMEM mount
failure path.  Even on clean read-write mounts with less than 2 MiB of log
traffic since the previous mount, xlog_is_cleared_block() matches the prior
mount's cleared blocks and extends the scan to roughly 4 MiB.  Gating the
clean-log scan on !xfs_readonly_buftarg(log->l_targ) would at least avoid
the dead I/O on read-only devices.

[ ... ]

> @@ -1504,7 +1509,7 @@ xlog_find_tail(
>  	 * We can't recover this device anyway, so it won't matter.
>  	 */
>  	if (!xfs_readonly_buftarg(log->l_targ))
> -		error =3D xlog_clear_stale_blocks(log, tail_lsn);
> +		error =3D xlog_clear_stale_blocks(log, tail_lsn, stale_blks);

[Severity: Medium]
Can passing the un-updated tail_lsn here overwrite valid log records at the
advanced tail when a corrupt dirty head record has h_tail_lsn equal to
(head_cycle, head_block)?

Because commit "xfs: use cycle numbers to find an overwritten log tail"
changed xlog_tail_distance() to return 0 when head_blk <=3D tail_blk,
xlog_skip_stale_blocks() advances *tail_blk to head_blk + stale_blks when
stale_blks > 0, and both xlog_verify_head() and xlog_verify_tail() succeed.
xlog_clear_stale_blocks() then sees head_cycle =3D=3D tail_cycle with
head_block =3D=3D tail_block, computes tail_distance =3D log->l_logBBsize, =
and
clears up to XLOG_TOTAL_REC_SHIFT(log) blocks instead of stopping at
stale_blks.  That overwrites valid on-disk records starting at the updated
*tail_blk right before xlog_do_recover() replays them, failing recovery with
-EFSCORRUPTED and destroying those records on disk.

[ ... ]

> @@ -1662,11 +1667,13 @@ xlog_write_log_records(
> =20
>  	/*
>  	 * Greedily allocate a buffer big enough to handle the full
> -	 * range of basic blocks to be written.  If that fails, try
> -	 * a smaller size.  We need to be able to write at least a
> -	 * log sector, or we're out of luck.
> +	 * range of basic blocks to be written, but not more than for
> +	 * max iclog bufs. If that fails, try a smaller size. We need
> +	 * to be able to write at least a log sector, or we're out of
> +	 * luck.
>  	 */
> -	bufblks =3D roundup_pow_of_two(blocks);
> +	bufblks =3D roundup_pow_of_two(min_t(int, blocks,
> +					   XLOG_TOTAL_REC_SHIFT(log)));

[Severity: Low]
When capping bufblks causes xlog_write_log_records() to loop across multiple
chunks with an unaligned start_block, can the loop read an interior free-log
sector that should just be overwritten?

With the write loop from commit "xfs: fix clearing of an unaligned stale log
block", stop =3D min(start_block + bufblks, end_block) stays unaligned on
intermediate iterations when log->l_sectBBsize > 1, so ealign !=3D stop and
xlog_bread_noalign() reads the boundary sector even though the next
iteration overwrites the rest of it.  If that free-log sector has a media
read error, which xlog_find_stale_blocks() intentionally tolerates,
xlog_bread_noalign() fails with -EIO and aborts the mount.  Aligning
intermediate stop boundaries down to sectbb (such as
min(balign + bufblks, end_block)) avoids reading or double-writing interior
sectors.

[ ... ]

> @@ -1792,8 +1800,12 @@ xlog_clear_stale_blocks(
>  	 * We take the smaller so that we don't overwrite the tail and
>  	 * we don't waste all day writing from the head to the tail
>  	 * for no reason.
> +	 *
> +	 * But clear all stale blocks that were found. If they reach over this
> +	 * tail, recovery starts past them.
>  	 */
>  	max_distance =3D min(max_distance, tail_distance);
> +	max_distance =3D max(max_distance, stale_blks);

[Severity: Medium]
Does xlog_clear_stale_blocks() fail with -EFSCORRUPTED or skip clearing on a
full dirty log whose overwritten tail was just accepted by recovery?

Commit "xfs: use cycle numbers to find an overwritten log tail" allows
recovery of a full dirty log (head_block =3D=3D tail_block with
head_cycle =3D=3D tail_cycle + 1) when stale_blks > 0 by having
xlog_skip_stale_blocks() advance *tail_blk past stale_blks.  Because
xlog_find_tail() still passes the original tail_lsn here, the
head_cycle !=3D tail_cycle branch in xlog_clear_stale_blocks() rejects
head_block >=3D tail_block with -EFSCORRUPTED and fails the mount.  Even if
equality were allowed, the tail_distance <=3D 0 check returns 0 before
max(max_distance, stale_blks) is reached, leaving all stale_blks uncleared
on disk.

[Severity: Medium]
Can max(max_distance, stale_blks) overwrite the unmount record on a clean
log?

When clean is true, xlog_find_tail() skips xlog_skip_stale_blocks() and
xlog_verify_tail(), so recovery never verifies or advances the tail past
stale_blks.  Because xlog_find_stale_blocks() scans up to log->l_logBBsize
without stopping at tail_distance or rhead_blk, any matching cycle or
cleared-block header in the range up to the unmount record lets stale_blks
exceed tail_distance and override the tail_distance guard here.  That
overwrites the unmount record with empty h_len =3D=3D 0 headers, causing a
subsequent mount to fail recovery with -EFSCORRUPTED in
xlog_valid_rec_header() if no new log record is written first.

[Severity: Medium]
Does feeding stale_blks into max_distance cause subsequent mounts to
repeatedly re-read and re-write already-cleared log blocks?

xlog_find_stale_blocks() advances stale_blks for both newer-cycle blocks
(xlog_get_cycle(offset) =3D=3D cycle) and empty headers previously written =
by
xlog_add_record() (xlog_is_cleared_block()), even though already-cleared
blocks carry an older cycle number and cannot be replayed.  After a dirty
recovery clears a large region of unflushed iclogs (more than 2 MiB, up to
the full log size), every subsequent mount until normal log writes pass that
region matches those cleared blocks again, synchronously reads the remaining
cleared span plus 2 MiB, and synchronously re-writes the entire cleared span
with identical headers.  Tracking the furthest newer-cycle block separately
from the furthest cleared block would avoid re-clearing blocks that are
already safe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-log-re=
covery-fixes-v1-0-7845129e2819@samsung.com?part=3D10
