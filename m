Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186229;
	b=Fz7R/LvZ/BiB5RVWaCjeOMEJPlBjYc8HSHSMPFTtF991Kp7ywyHO/g1a9durXWJrhaKF
	 etsfGt4j6KNa8gaFuG7QOOVvc0ZjcxEUsKOV2zeXdcnj7UC2j8NBr1Uqp2/pQYC9GsZQJ
	 oYOHgYqgLysG/LjGsIfWmpZqcb9nGI5v6+LgPC7L5QeDvworm1vn/1jvU6W9wELeTjGPX
	 HLGdTpyu2wAuiOinQIAgY+8avZNyhs+XbyJ7ZHGW/uASs4TvkpnVrbdNmeBb7/z9xuDsV
	 qSryUHXYQNindLl7vEVD1PBwtLNpguIjq1GcSSFa2Q1mNSCtcAe1VYrBiexmMQn4mkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fINfXHpFIv7T0twOnbokGyxYfJjRUlxCgb+dqdF6hDQ=;
	b=S+TOcFaN2A3roBmd4wnxrWAJW2OrJAUiuAcw1sen0VRCnZ4+Hlg+CMiRf4KZPz2ZWtUA
	 voWYJtXcQ+pxF9SvlXY5+VPj85h+3QCZaTlD0NBks3NH9f2wQQMg8aWxkB+ADeW1MZWlj
	 mDE9bOkUlQf+Hs/dRlXVMljc3NMa/4HLc7qCPtnO9Qkp6H8yhbHbR9PCnFlhL32EwgYbG
	 rW8rHe8CwcsSJvs9+V5kCPm4eYbGKuc6kH3UM4bUVPLoyHl3FjUudevpOIRJ8gJ4Uj/bv
	 IJYoXVQ/IBo/Wnfzga8BkMucE3Ht+yvF8Nz6RpwmlzOsWMfYIjLrtmcqHt5Ajli0mFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyGeYoAe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5A8606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 08:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyGeYoAe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1F601F000D9;
	Fri, 25 Dec 2026 08:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186228;
	bh=fINfXHpFIv7T0twOnbokGyxYfJjRUlxCgb+dqdF6hDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hyGeYoAe0tH/wM+YNm8imJPtjFA3OaRb9ERlZXViALAELa9mU2O1DRoPwv9i20D3V
	 kASEGFtFad71N3U8fh25JL/84tp9YLHfk0p2Y4BHhO+3on0FSCnPAHSiPlGz+YFCTR
	 OTbYKbiHospDkcERyRkjeoPf3zc3P14kB6D4549bvBTj43gOSnJIhD5JcRLLAvb4p3
	 kt670ZX7P6jlS1xEmxd2tF1K0o4S2yKCS9noi867WIuJN3gI1WIRvgKKjjcNWzoLKz
	 yYDypEn6KFvgI5wF6F7GfAHje22OPRIiehiw0XnMWs4ubqmTR+NUhJG7zLEAPsZcc1
	 jGQsXgcCAjq3g==
Message-ID: <sashiko-outbox-288047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/10] xfs: handle more than eight unflushed iclogs in
 log recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-8-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
 <20261225-xfs-log-recovery-fixes-v1-8-7845129e2819@samsung.com>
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
Date: Fri, 25 Dec 2026 08:10:28 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: xlog_find_scan_blks() narrows scan to limit on read
  error
- [Medium] xfs: xlog_find_scan_blks() issues serialized 1-BB reads per
  block
- [Medium] xfs: unsigned underflow of cycle - 1 in
  xlog_find_cycle_start()
- [Low] xfs: xlog_find_scan_blks() runs redundant I/O loop when
  scan_blks <=3D limit
--

commit 10c857adb8161b719ca5d963553a7e5e3ba6c6df
Author: Daejun Park <daejun7.park@samsung.com>

xfs: handle more than eight unflushed iclogs in log recovery

This commit extends the lost-write scan during XFS log recovery to look
back to the tail LSN of the last record rather than stopping at 2 MiB
from the log head.  It also adjusts xlog_find_cycle_start() to treat
cycle - 1 as a lost write in the last half of the log.

> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index 6457dcfeceab0..c4f5c94a1cc0f 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c
> @@ -287,7 +287,8 @@ xlog_find_cycle_start(
>  		if (error)
>  			return error;
>  		mid_cycle =3D xlog_get_cycle(offset);
> -		if (mid_cycle =3D=3D cycle)
> +		/* cycle - 1 is a lost write in the last half */
> +		if (mid_cycle =3D=3D cycle || mid_cycle =3D=3D cycle - 1)
>  			end_blk =3D mid_blk;   /* last_half_cycle =3D=3D mid_cycle */
>  		else
>  			first_blk =3D mid_blk; /* first_half_cycle =3D=3D mid_cycle */

[Severity: Medium]
Can cycle - 1 underflow when xlog_find_zeroed() calls
xlog_find_cycle_start() with cycle =3D=3D 0?

For a partially zeroed first-cycle log, unsigned 0 - 1 wraps to
0xffffffff.  If a corrupted block before the real head has 0xffffffff in
its cycle word and is probed as mid_blk, the search moves end_blk left
instead of advancing first_blk.

xlog_find_verify_cycle() then only scans before that truncated head, so
CRC verification misses the corruption and xlog_clear_stale_blocks()
overwrites committed log records past it instead of failing the mount.
Guarding this with (cycle && mid_cycle =3D=3D cycle - 1) avoids the
underflow.

[ ... ]

> @@ -482,6 +488,64 @@ xlog_find_verify_log_record(
>  	return error;
>  }
> =20
[ ... ]
> +static int
> +xlog_find_scan_blks(
> +	struct xlog		*log,
> +	xfs_daddr_t		head_blk,
> +	uint			cycle,		/* of the block before head */
> +	char			*buffer,
> +	int			scan_blks)
> +{
> +	const int		limit =3D min_t(int, scan_blks,
> +					      XLOG_TOTAL_REC_SHIFT(log));
> +	struct xlog_rec_header	*rhead;
> +	char			*offset;
> +	xfs_daddr_t		blk;
> +	xfs_lsn_t		tail_lsn;
> +	u64			blks;
> +	int			i;
> +
> +	for (i =3D 1; i <=3D limit; i++) {
> +		blk =3D head_blk - i;
> +		if (blk < 0)
> +			blk +=3D log->l_logBBsize;
> +		/* If the scan needs this block, it returns the error. */
> +		if (xlog_bread(log, blk, 1, buffer, &offset))
> +			return limit;

[Severity: Medium]
Can returning limit on an xlog_bread() error skip lost writes beyond
2 MiB and suppress the I/O error?

xlog_find_verify_cycle() scans forward from the oldest block and returns
0 immediately on the first lost write.  In xlog_find_head()'s wrap-around
path, finding a lost write at the end of the log jumps to validate_head
without scanning [0, head_blk) at all.

If a block in [0, head_blk) fails to read, a lost write exists within
limit before it, and an earlier lost write exists beyond limit, recovery
truncates to the later lost write without seeing the read error or the
earlier lost write.  Returning scan_blks on read failure avoids narrowing
the scan.

[Severity: Medium]
Won't this loop issue up to 4,096 serialized synchronous 1-BB reads on
every non-zeroed mount?

xlog_bread() submits direct synchronous I/O via xlog_do_io() ->
xfs_rw_bdev(), and xlog_do_io() aligns each 1-BB read to
log->l_sectBBsize.  Stepping back one basic block at a time re-reads
every physical log sector l_sectBBsize times (8x on 4 KiB-sector
storage) right before xlog_find_verify_cycle() reads the same region in
bulk.

Even normal mounts with 256 KiB log records or logsunit=3D256k can trigger
around 512 serialized single-sector reads, and a missing header triggers
up to 4,096.  Allocating a bulk buffer with xlog_alloc_buffer() and
scanning backwards in memory, falling back to 1-BB reads only on
allocation failure like xlog_find_verify_log_record(), would avoid this
regression.

> +
> +		rhead =3D (struct xlog_rec_header *)offset;
> +		if (rhead->h_magicno !=3D cpu_to_be32(XLOG_HEADER_MAGIC_NUM) ||
> +		    be32_to_cpu(rhead->h_cycle) !=3D cycle - (blk > head_blk))
> +			continue;
> +
> +		/* A corrupt tail LSN can give any number here. */
> +		tail_lsn =3D be64_to_cpu(rhead->h_tail_lsn);
> +		blks =3D (u64)(cycle - CYCLE_LSN(tail_lsn)) * log->l_logBBsize +
> +				head_blk - BLOCK_LSN(tail_lsn);
> +		if (blks && blks < scan_blks)
> +			return max_t(int, blks, limit);
> +		break;
> +	}
> +	return scan_blks;
> +}

[Severity: Low]
When scan_blks <=3D XLOG_TOTAL_REC_SHIFT(log), is this loop redundant?

In that case limit equals scan_blks, so every exit path returns
scan_blks regardless of what the loop reads.  For example, mounting a
fresh filesystem in xlog_find_zeroed() with last_blk <=3D
XLOG_TOTAL_REC_SHIFT(log) performs up to 4,096 wasted reads right before
xlog_find_verify_cycle() reads the same blocks; returning scan_blks
immediately when scan_blks <=3D XLOG_TOTAL_REC_SHIFT(log) avoids them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-log-re=
covery-fixes-v1-0-7845129e2819@samsung.com?part=3D8
