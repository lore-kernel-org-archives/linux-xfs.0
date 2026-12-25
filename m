Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186515;
	b=anGceDQoq065xKdlXh3Y5OcdtL0G/6gzI5y0Y9HWaUWswcqgx6GqRlZWC9eP42DVZpFM
	 xy+quqgyzr25sAKGl19g1pYRodTNCrFN0sm0lnAU/KjlczTXsVwDg7BEjzqdMHutrXwq9
	 WxfpGEtYpqcUXakiLLZlxTHmPnwiWvVeXsQFEMD0sIFXtlTX2h2nSG18ifykcl3YFQENT
	 9335wPSso5Xfznm2QzbnSuCf4MufUFB7ef7qEVA8N3PFY/diRdhJwDe0n8LiAfpn0JFZF
	 ijXQESEIGcI1x8UHeWCj4zX3amPUyiRBCx0faIU+pxlKpHJ5BGkke0iHQ/+tfW4VRKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s7CZ4fvSN67tT4eJNPh5hQMeGio1i9d2LE0wDGRTllw=;
	b=osOqnlaqTNmtWGUoIXX505MSmRikCX9Zzdg0UPDrztYhQrEFpXqmAs3ZV82ceqIz32mY
	 8UtMHdxvoNSWVilcQewuQBXrbEHUggEPOQKZUXd2IYJKcS+WtYHH9AKvbm0WSwIw6byXI
	 KY2LTUiuaf/E4g3lf8l8MTxzlLQVBwPU4URXsNC0Y/SEbdfr5JDi1mhUpRbyM15+McujW
	 YM2RFwGDhzF2ucKDPv6rHZ95VUBZM/tKnhPyEHV7LLKexObV+fwNGsxp/1f3Z2V2bXNCo
	 6HG1Sug1OFKYq9kRGvqvQATXzgKJXuTuz1FXRVCsTvsi9s/recsTHvXkHrsUuc2S9nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um7dgSSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4268606A682
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 08:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Um7dgSSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AA21F000D9;
	Fri, 25 Dec 2026 08:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186515;
	bh=s7CZ4fvSN67tT4eJNPh5hQMeGio1i9d2LE0wDGRTllw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Um7dgSScU9gzYbMjk10X9YgjL0vYIOGULHRYJy3jek7DbOBKS62D53qzxit1QvRaX
	 gmuIniHIB0XJbTk0ocvT9zGpOf4HTETmyVN6YU3quBJj5KlXb/GJkwB2WO3aPb929/
	 soBkd+2UPdianZuinqesUsqZSVNaS8KtAjnYoe5O0h7+1ldPnPaRgjyZHncm3pBZEk
	 1xTLXfvwDZBWgi8WZEPFDcn4r3m+ccb5mi14RvOt2f3j8BL6ETcIwLrHqi0a9VIvh4
	 pk7PlsJP30rTYAG4TCh4pJ2fp6QGEzSb250J+nuo5D+/39yTdHcKQS17/MJeIaX3hL
	 MOPLxVU5dLztg==
Message-ID: <sashiko-outbox-288053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/10] xfs: use cycle numbers to find an overwritten log
 tail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-9-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
 <20261225-xfs-log-recovery-fixes-v1-9-7845129e2819@samsung.com>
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
Date: Fri, 25 Dec 2026 08:15:14 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] xfs: xlog_clear_stale_blocks() fails full dirty log recovery
  after tail skip
- [Medium] xfs: missing wrap, zero-found, and head checks in
  xlog_skip_stale_blocks()
- [Medium] xfs: unvalidated tail_blk bypasses bounds check in
  xlog_skip_stale_blocks()
- [Low] xfs: xlog_find_stale_blocks() never restores read batch size
  after I/O error
--

commit e1b0fa99415e5849f57797cc98244e0995325051
Author: Daejun Park <daejun7.park@samsung.com>

xfs: use cycle numbers to find an overwritten log tail

This commit scans ahead of the log head for stale blocks using cycle numbers
and advances the recovery tail past them before running head and tail
verification.  It also removes the CRC retry loop from xlog_verify_tail() a=
nd
drops the old mkfs unmount record exception in xlog_valid_rec_header().

> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index c4f5c94a1cc0f..91ef765e63f99 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c
> @@ -956,116 +956,102 @@ xlog_seek_logrec_hdr(
>  }
> =20
>  /*
> - * Calculate distance from head to tail (i.e., unused space in the log).
> + * Calculate distance from head to tail (i.e., unused space in the log).=
 The log
> + * is dirty, so it is full if the tail is at the head.
>   */
> -static inline int
> +static inline xfs_daddr_t
>  xlog_tail_distance(
>  	struct xlog	*log,
>  	xfs_daddr_t	head_blk,
>  	xfs_daddr_t	tail_blk)
>  {
> -	if (head_blk < tail_blk)
> +	if (head_blk <=3D tail_blk)
>  		return tail_blk - head_blk;
> =20
>  	return tail_blk + (log->l_logBBsize - head_blk);
>  }

[Severity: Medium]
Does xlog_clear_stale_blocks() still fail full dirty log recovery with
-EFSCORRUPTED even after xlog_skip_stale_blocks() advances *tail_blk?

When a full dirty log (orig_tail =3D=3D head_blk with head_cycle =3D=3D
tail_cycle + 1) has stale in-flight writes past head_blk,
xlog_tail_distance() returns 0 and xlog_skip_stale_blocks() advances
*tail_blk.  However, xlog_find_tail() still passes the original unmodified
tail_lsn to xlog_clear_stale_blocks(), which rejects head_block >=3D tail_b=
lock:

fs/xfs/xfs_log_recover.c:xlog_clear_stale_blocks() {
    ...
	if (head_cycle =3D=3D tail_cycle) {
		...
	} else {
		if (XFS_IS_CORRUPT(log->l_mp,
				   head_block >=3D tail_block ||
				   head_cycle !=3D tail_cycle + 1))
			return -EFSCORRUPTED;
		tail_distance =3D tail_block - head_block;
	}
    ...
}

As a result, mounting a writable filesystem in this state fails with
-EFSCORRUPTED despite the tail skip.  Commit "xfs: clear all stale log bloc=
ks
that recovery finds" later passes stale_blks into xlog_clear_stale_blocks(),
but still hits this head_block >=3D tail_block check first.

[ ... ]

> +	*tail_blk =3D head_blk + stale_blks;
> +	if (*tail_blk >=3D log->l_logBBsize)
> +		*tail_blk -=3D log->l_logBBsize;
> +
> +	/* skip to the next record; returns positive count on success */
>  	error =3D xlog_seek_logrec_hdr(log, head_blk, *tail_blk, 1, buffer,
> -			&tmp_tail, &thead, &wrapped);
> +				     tail_blk, &thead, &wrapped);
> +	kvfree(buffer);
>  	if (error < 0)
> -		goto out;
> -	if (*tail_blk !=3D tmp_tail)
> -		*tail_blk =3D tmp_tail;
> +		return error;
> =20
> -	/* A dirty log is not empty. */
> -	if (XFS_IS_CORRUPT(log->l_mp, orig_tail =3D=3D head_blk ||
> -				      *tail_blk =3D=3D head_blk)) {
> -		error =3D -EFSCORRUPTED;
> -		goto out;
> -	}
> +	xfs_warn(log->l_mp,
> +		"Tail block (0x%llx) overwrite detected. Updated to 0x%llx",
> +		 orig_tail, *tail_blk);
> +	return 0;
> +}

[Severity: Medium]
Can xlog_skip_stale_blocks() return 0 with *tail_blk =3D=3D head_blk or poi=
nting
to a non-header block?

xlog_find_stale_blocks() can return stale_blks =3D=3D log->l_logBBsize, whi=
ch
wraps *tail_blk back to head_blk and makes xlog_seek_logrec_hdr() scan
forward through stale blocks.  When head_blk > *tail_blk,
xlog_seek_logrec_hdr() also scans inclusively up to head_blk and can match a
stale or cleared header there.  Finally, error =3D=3D 0 (no header found) is
ignored, and *tail_blk =3D=3D head_blk is not checked before xlog_verify_he=
ad()
runs.

If *tail_blk =3D=3D *head_blk reaches xlog_verify_head(), xlog_rseek_logrec=
_hdr()
wraps backward into stale blocks and can set tmp_rhead_blk =3D=3D *head_blk,
hitting ASSERT(head_blk !=3D tail_blk) in xlog_do_recovery_pass().  Rejecti=
ng
stale_blks >=3D log->l_logBBsize, error =3D=3D 0, and *tail_blk =3D=3D head=
_blk here
would avoid that.

[ ... ]

> @@ -1185,6 +1167,87 @@ xlog_wrap_logbno(

[ ... ]

> +	for (i =3D 0; i < *stale_blks + XLOG_TOTAL_REC_SHIFT(log) &&
> +	     i < log->l_logBBsize; i +=3D count) {
> +		blk =3D xlog_wrap_logbno(log, head_blk + i);
> +		count =3D min_t(int, step - (blk & (step - 1)),
> +			      log->l_logBBsize - max_t(int, blk, i));
> +
> +		/*
> +		 * Skip the sectors that are not readable, so that a media error
> +		 * in the free part of the log does not fail the mount.
> +		 */
> +		if (xlog_bread(log, blk, count, buffer, &offset)) {
> +			if (step > log->l_sectBBsize) {
> +				step =3D log->l_sectBBsize;
> +				count =3D 0;
> +			}
> +			continue;
> +		}

[Severity: Low]
Should step be restored to bufblks once the scan moves past an unreadable
sector?

Right now a single xlog_bread() error lowers step to log->l_sectBBsize for
the rest of xlog_find_stale_blocks(), turning the remaining 256 KiB reads
into synchronous single-sector reads (thousands of REQ_SYNC I/Os across the
2-4 MiB scan) and stalling mount on degraded storage.  Resetting step back
to bufblks once blk reaches the next bufblks-aligned boundary would limit
the fallback to the affected chunk.

[ ... ]

> @@ -1373,6 +1437,16 @@ xlog_find_tail(
>  	if (!clean) {
>  		xfs_daddr_t	orig_head =3D *head_blk;
> =20
> +		error =3D xlog_find_stale_blocks(log, *head_blk, &stale_blks);
> +		if (error)
> +			goto done;
> +
> +		/* keep the head check out of the stale blocks */
> +		error =3D xlog_skip_stale_blocks(log, *head_blk, tail_blk,
> +					       stale_blks);
> +		if (error)
> +			goto done;
> +
>  		error =3D xlog_verify_head(log, head_blk, tail_blk, buffer,
>  					 &rhead_blk, &rhead, &wrapped);

[Severity: Medium]
Can an out-of-bounds *tail_blk from rhead->h_tail_lsn bypass the bounds che=
ck
in xlog_verify_tail() here?

When rhead->h_tail_lsn has a block number in [log->l_logBBsize, *head_blk +
stale_blks), xlog_tail_distance() returns a value smaller than stale_blks, =
so
xlog_skip_stale_blocks() rewrites *tail_blk to an in-range block before
xlog_verify_tail() checks *tail_blk >=3D log->l_logBBsize.  xlog_find_tail()
then passes the original unvalidated tail_lsn to xlog_clear_stale_blocks(),
which accepts tail_block >=3D log->l_logBBsize when head_cycle =3D=3D
tail_cycle + 1 and writes cleared headers containing that out-of-bounds
tail_block onto disk.

If orig_tail > INT_MAX is not overwritten, xlog_rseek_logrec_hdr() also
narrows (int)tail_blk to a negative value and scans backward through stale
blocks.  Validating *tail_blk < log->l_logBBsize before calling
xlog_skip_stale_blocks() would prevent both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-log-re=
covery-fixes-v1-0-7845129e2819@samsung.com?part=3D9
