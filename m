Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798282356;
	b=hiaAwwe9cNb6tyvoI8kspy+VfMeaNRa+iVnEcl6ZNmlhwiDVjnGtXeGmcvF0cBnz7b0R
	 Ezjmr4ozrLeDl+cKDz6t/x487ocYnisvZhYnVjtff4xtq5EmoMEzQsZrR376OgDKdbAxA
	 rfyVxf8Zzi71LubW7yzbKjYtGJRaWX4ga6U/MMslPPvVkHI5FzQH3PPBa69jr+KlDZJFi
	 I3Nf0j3TLgMy7JEpRAf4JLqzW19sNrDN3aSNryFNbs1eO7JWXDt9DTxfzmd679yu7QSTu
	 nKxPN+qo9lHo3tYp/hAriYXB/jJxJ2eNfnHA7O/yHjjNk0nnIrg/a7x4Zxshy+duG9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798282356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ihLxg6IxpRmoAVbfJYldvf3NvH9hIHBnriBXnof3Izg=;
	b=Nu721wq5qbLkE4n9wWFfsR5dG/Io0qqxbpBZAwJMHbyf7CVcb1ysugWqyP+IDlQEE/lB
	 ZsPTx0SH4/2y65Kqz6AaBBS9VeUD1wjz/fRNQjj3Owek8ziXME5TCw6si46o0WlAl+ukU
	 d1K3cuVeOTqlzpnsn71jVBOf+Lvwv1FdlKZqThHQDxQ1SyPMJ94B5lmLkGNUh8iB7y2uQ
	 ymObr4bTX6nc+ONrRwUD32MVjDZjGYjIzgmHef1dpM+9mR3t+TaQBpLuQFyw8c1vvrDD3
	 k3SxO1WQiFuvuO53/VSx/Cx9DtQZn692IUGJXl6b2/0GzAfAYAG32D5to0QJSo/lrOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSDzQ4P9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBF17606A31F
	for <linux-xfs@vger.kernel.org>; Sat, 26 Dec 2026 10:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSDzQ4P9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59A341F000D9;
	Sat, 26 Dec 2026 10:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798282356;
	bh=ihLxg6IxpRmoAVbfJYldvf3NvH9hIHBnriBXnof3Izg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FSDzQ4P9k5UJLoMEXRCOgT4fvDv3+9Ki26uywvJgGzlQZuGj5dUH5Z3WDATG9pxUR
	 6DQTvX7IizlSa5bVCrmfdiTrttD24muVbmBJx1z15tPPrUg7IT6utimL2hDN7h0Ffa
	 T2ewRmHEFeTPaQJjOdPleMETBNJueKWvE53widvrIcf0OEDn9vszHPsbXpMplZDzKN
	 R6gUq8I2yodIDzTcLA2JrjrMECT3Bl6YrbKzv1XPVAP8Y5jG90AzTJ2/mr1ciN95FM
	 UoCTOnwhJ9bFV6DmMfuatDsnqt3Dqr+eMamjFzx19emHbLp3opoI7hrpDFz484bmgZ
	 7bxBDkHIMoBaw==
Message-ID: <sashiko-outbox-288828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: flush zeroed page cache data on synchronous
 fallocate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingbo Fan" <fanjingbo1@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261226104018.43384-1-fanjingbo1@gmail.com>
References: <20261226104018.43384-1-fanjingbo1@gmail.com>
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
Date: Sat, 26 Dec 2026 10:52:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: direct xfs_file_fsync() in xfs_file_fallocate() skips
  sync_lazytime()
--

commit 127fc32d41e0339155f8cb1685fd70123a05e3eb
Author: Jingbo Fan <fanjingbo1@gmail.com>

xfs: flush zeroed page cache data on synchronous fallocate

This commit propagates did_zero from xfs_zero_range() through the
fallocate helpers and, on synchronous files, calls xfs_file_fsync()
after releasing the iolock and zoned space reservation instead of only
calling xfs_log_force_inode().

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f55a2de84552b..2f97cfbb35c0c 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c

[ ... ]

> @@ -1762,8 +1777,22 @@ xfs_file_fallocate(
>  	 * completely full file system.
>  	 */
>  	if (xfs_falloc_needs_zoned_resv(XFS_I(inode), mode))
> -		return xfs_file_zoned_fallocate(file, mode, offset, len);
> -	return __xfs_file_fallocate(file, mode, offset, len, NULL);
> +		error =3D xfs_file_zoned_fallocate(file, mode, offset, len,
> +						 &sync);
> +	else
> +		error =3D __xfs_file_fallocate(file, mode, offset, len, NULL,
> +					     &sync);
> +	if (error)
> +		return error;
> +
> +	switch (sync) {
> +	case XFS_FALLOC_SYNC_DATA:
> +		return xfs_file_fsync(file, offset, offset + len - 1, 0);

[Severity: Medium]
Does calling xfs_file_fsync() directly bypass sync_lazytime() on
SB_LAZYTIME mounts?

On a lazytime mount, file_modified() only marks I_DIRTY_TIME without
logging a transaction.  For a synchronous sub-block FALLOC_FL_PUNCH_HOLE
within an already-written block, no metadata transaction runs, so the
mtime and ctime updates stay unjournaled and are lost on a power cut.

Calling vfs_fsync_range(file, offset, offset + len - 1, 0) instead would
run sync_lazytime() -> xfs_vn_sync_lazytime() before forcing the log,
matching generic_write_sync().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226104018.4338=
4-1-fanjingbo1@gmail.com?part=3D1
