Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185895;
	b=3NVDJcgko2PsthSVY5n3DoT7yYWAx3Drzv1pescymSSHxs7dEClawrtXAcZ9oNxL/V2r
	 s7bQcJr1XSpPzy7jsqyJtDV2ycu8xIcOeZLJE+TUt9DWiQy/2GKM61+TLGsTN9y4gKlE/
	 vP/2j23/v9YM6C1ExQm5pEUmNg8yMqac26VjiWWzoxBbkXh3AflhIN7GRP0rcHg7nGCLw
	 YWv7YWT7z8jz3aPwiqRL9hw7cYGIAOwjmpV7R7pTnNI1UR9GEcQVUCK4bDUYdkPslTCcD
	 mSmsC8PBVb9xWSezd1kHnPdCL7NezsPr2p6ExghHRU6doxcbHZX/+CGxagqbV0nhciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NdhloiQHpl5FyWtb8YxeU7XFjL54DhRSi/jE5TRvEeU=;
	b=YP1OdPe80to6N7Y8v8/0wKWjfYS0bWQgKJ0NjQMVUv9ZFO6WX3AAKQCMpLiNd4MJ6cAT
	 FyxWpaIOi2NKejd1fMcf4Ttj3pW5p4oMeHgWS9CvJon+4ZnDO2nMqxd8w21M2Y2dIGnVW
	 TAIVcMz5hadxN/Xrn/Av0WaI+p8FAGvS32koCJSEK3DbCxikM6bNvpQbjdgCzx9kwuKFS
	 JipGkugJTz/Jk26qMvG2V1Ac/Tawk+/gLNxKkkxAbISN+X18oUxGeUzJ8CEZHbFdK12ib
	 cVpDH8tgFxJgwCI/n649ISZDQHnrA12wJ9RZsW9xGfpW67A7rAhk2GMC4xjNJ7qFrgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtU3qOdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465AD606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 08:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtU3qOdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E6C1F000D9;
	Fri, 25 Dec 2026 08:04:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185895;
	bh=NdhloiQHpl5FyWtb8YxeU7XFjL54DhRSi/jE5TRvEeU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NtU3qOdJKl+xWCMTSVWJ1uvASFsFlSTgItrafUSWBS8b5Lv9svANXzJf9aG9d98LI
	 WZlSG0fPuW5PpB52W42MbXdcxzTjnX5BHwhtKuP9Tx98YoWhyu8ntLdO+C0xkQDfAH
	 7s3ngqd3DogwBwnpi0s88IvP/+sOpDqilJ54rPuB5yEP88wV82zeQAcILp0ZDzHJz8
	 lE7gahkjIkETKURgnGbSluRA/xR943fw8Ss7eiXyZT2V/2nEIprdCoqXK74IBwERBj
	 PbM9Z/GDHCwtYvXKvjF/eKAfkTCA2KFsnq7MhY616LnPdYvlUZyP29SQHffwlkY0sa
	 SMcLifv3MbzWw==
Message-ID: <sashiko-outbox-288042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/10] xfs: recover log records of different sizes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-7-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
 <20261225-xfs-log-recovery-fixes-v1-7-7845129e2819@samsung.com>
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
Date: Fri, 25 Dec 2026 08:04:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs: xlog_do_recovery_pass() fails on v4 logs smaller than
  XLOG_REC_SHIFT
- [Medium] xfs: xlog_read_rec_header() doubles header reads for
  multi-block log headers
- [Low] xfs: xlog_read_rec_header() omits hblks check after re-reading
  header
--

commit 42d4258dab62a2abb9fcb3559ed5c8b475e1b8f2
Author: Daejun Park <daejun7.park@samsung.com>

xfs: recover log records of different sizes

This commit allocates the log recovery header and data buffers for the
maximum record size and reads each record's header using its own h_size
instead of sizing the whole recovery pass from the tail record.

> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index f3995b08f2e85..6457dcfeceab0 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c

[ ... ]

>  static int
>  xlog_read_rec_header(
>  	struct xlog		*log,
>  	xfs_daddr_t		blk_no,
> -	int			hblks,
> -	int			h_size,
> +	int			bufsize,
>  	char			*hbp,
>  	struct xlog_rec_header	**rhead)
>  {
> -	char			*offset =3D hbp;
> -	int			split_hblks =3D 0;
> +	char			*offset;
> +	int			hblks, split_hblks;
>  	int			error;
> =20
> -	if (blk_no + hblks <=3D log->l_logBBsize) {
> -		/* Read header in one read */
> -		error =3D xlog_bread(log, blk_no, hblks, hbp, &offset);
> -		if (error)
> -			return error;
> -	} else {
> -		/* This LR is split across physical log end */
> -		if (blk_no !=3D log->l_logBBsize) {
> -			/* some data before physical log end */
> -			ASSERT(blk_no <=3D INT_MAX);
> -			split_hblks =3D log->l_logBBsize - (int)blk_no;
> -			ASSERT(split_hblks > 0);
> -			error =3D xlog_bread(log, blk_no, split_hblks, hbp,
> -					   &offset);
> -			if (error)
> -				return error;
> -		}
> +	error =3D xlog_bread(log, blk_no, 1, hbp, &offset);
> +	if (error)
> +		return error;
> +	*rhead =3D (struct xlog_rec_header *)offset;
> +	error =3D xlog_valid_rec_header(log, *rhead, blk_no, bufsize);
> +	if (error)
> +		return error;
> +
> +	hblks =3D xlog_logrec_hblks(log, *rhead);
> +	if (hblks =3D=3D 1)
> +		return 0;
> =20
> +	/* Check for header wrapping around physical end-of-log */
> +	split_hblks =3D min_t(xfs_daddr_t, hblks, log->l_logBBsize - blk_no);
> +	error =3D xlog_bread(log, blk_no, split_hblks, hbp, &offset);
> +	if (error)
> +		return error;

[Severity: Medium]
Does this double the number of synchronous header reads for every log
record with h_size > 32 KiB?

Each xlog_bread() issues a synchronous uncached read via xfs_rw_bdev().
On filesystems with logbsize > 32 KiB or sb_logsunit > 32 KiB (where
xfs_finish_flags() sets m_logbsize =3D sb_logsunit), every record across
all recovery passes now takes two header reads instead of one.

On 4 KiB-sector logs (l_sectBBsize =3D=3D 8), xlog_do_io() already rounds t=
he
first 1-block read up to 8 basic blocks, so the second xlog_bread()
synchronously re-reads the same sector.

Since hbp is already allocated for the maximum header length, could this
read up to min(max_hblks, log->l_logBBsize - blk_no) in one xlog_bread()?

> +	*rhead =3D (struct xlog_rec_header *)offset;
> +	if (hblks > split_hblks) {

[ ... ]

> -	*rhead =3D (struct xlog_rec_header *)offset;
> -	return xlog_valid_rec_header(log, *rhead, split_hblks ? blk_no : 0,
> -				     h_size);
> +	/* The first block was read again. Check the copy that is used. */
> +	return xlog_valid_rec_header(log, *rhead, blk_no, bufsize);
>  }

[Severity: Low]
Should this also verify that xlog_logrec_hblks(log, *rhead) still matches
hblks after the second read?

If the backing block device changes blk_no between the two uncached reads
so that h_size grows, xlog_valid_rec_header() still accepts the new header
against bufsize while hbp only holds the smaller hblks count.

xlog_do_recovery_pass() then recomputes the larger hblks, skips over
unread blocks, and lets xlog_cksum() and xlog_unpack_data() read stale
h_ext[] entries from hbp.

[ ... ]

> @@ -3064,15 +3078,16 @@ xlog_do_recovery_pass(
>  	int			pass,
>  	xfs_daddr_t		*first_bad)	/* out: first bad log rec */
>  {
> +	const int		bufsize =3D BBTOB(XLOG_REC_SHIFT(log));

[ ... ]

> +	hbp =3D xlog_alloc_buffer(log,
> +			DIV_ROUND_UP(bufsize, XLOG_HEADER_CYCLE_SIZE));
> +	if (!hbp)
> +		return -ENOMEM;
> +	dbp =3D xlog_alloc_buffer(log, BTOBB(bufsize));
>  	if (!dbp) {
>  		kvfree(hbp);
>  		return -ENOMEM;

[Severity: Medium]
Can passing BTOBB(bufsize) directly to xlog_alloc_buffer() regress
recovery on small v4 logs?

On v4 filesystems (!xfs_has_crc(mp)), xfs_log_mount() warns and continues
into recovery even when the log is smaller than XLOG_REC_SHIFT(log) (512
basic blocks for logv2, 64 for logv1).

Previously dbp was sized from the on-disk record's h_size, which fit
inside the log.  Now xlog_alloc_buffer() fails xlog_verify_bno() with
XFS_IS_CORRUPT and returns NULL, aborting recovery with -ENOMEM.

Clamping bufsize to log->l_logsize, as xlog_find_verify_cycle() does
against log->l_logBBsize, would keep recovery working on these logs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-log-re=
covery-fixes-v1-0-7845129e2819@samsung.com?part=3D7
