Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986746;
	b=UaZAkXI8IjBppdeLXSgFipUDnFWnr9G0HHG7gN+oWSHtgQEVzDoNUBwyh2vw8sXAZkZT
	 cPuD0vESIxezAo7XrnLcwyhyqLuxODuYZ8Kz22bGbZoQ3pJ5xtRzPMSW53nscebvHXTuf
	 Ym/O5F9npjIKKnNWv3vhVZPMzviiTDg65GQ2Ey2w/08DNXXMe9K/jw/rwpKY1ara6SuSn
	 exw21e1ucefs/rtTMkrMf08BaoMZRzK0yUIyi7k0apVO2PlXhrKnAeW30JBCNLF/QpwhV
	 dqbOMLKTtFmA3cTxrdzLK97niWVPpwCsFwZxPVVZPzhXj6MyGSb9LYY9asHOimq0ShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=veUmxM6aLHqwA5alZEPeG/rB9UzZVYUiINOs0Y8CrF0=;
	b=uRZlvGXvrdnP6lM2m3EXFITcINQRXsS2ddYigbTG5iFJqiYPXmkzm3KUG/ZUTzI7XFrC
	 LqwwTGqaXX3E8cQ+VXQlsNXDfEYkwxhyutua6XvHRUEWrW4nDFOSUqsc9uLiKwnwIsFQO
	 5wARC2/tIFvZFR9d/IbZKTiesf7Mx7KN0ukDNmKlQkZe3MrzAlLfLems1hDSA/3wWEqVr
	 NwXvRuRk21KgqEpk1s1nXoIna5wwVefMOd2ubSoB/bWE17Upy3yFq4HtYI+LjR8KFY0t1
	 q+Utn+sw8toYHHpJSIj/nD99ZmQVERFLdhbkx2gJ3a2s1ZonD3hA2p2piTavKNw8SDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRaETJZO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0021606A31A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 00:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRaETJZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99A381F000D9;
	Wed, 23 Dec 2026 00:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986746;
	bh=veUmxM6aLHqwA5alZEPeG/rB9UzZVYUiINOs0Y8CrF0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iRaETJZOg0WrOtR83P57ivYUa4uD6worB21ezipPci3xJ54mKB+/nNS01SKxbUB2n
	 ZPoix4rsqk9wxJ2gNwuQouCalilTza0GTpRn+09MaKrAr0wsFplbrH4CXtmi8S+Ml4
	 WWaITD6c9TiCTj6XwvNOTNtvz3XX1lE/w6OJx/irP7FNCJ7tJ7qwWT6ZTKG1kuY6z7
	 bSTtRO4E65kCmdk4MeukPGG9fDHglqvrYdLIy4zMIeM2oi/HP84o+gR/yVTMFIXGRH
	 LS1zkjr5Md9hSoUgsw1k4PKCVkEfr4TrppOl+myWmlkwu6lc+JheLai2zq0ZjGLbxS
	 gVvmg/ZHyBsQg==
Message-ID: <sashiko-outbox-285216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] xfs: update mtime and ctime on equal-length
 pathname truncate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeqi Fu" <tombox1337@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <179798597148.477337.2652574015069209074@gmail.com>
References: <179798597148.477337.2652574015069209074@gmail.com>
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
Date: Wed, 23 Dec 2026 00:45:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: forcing timestamps in xfs_vn_setattr_size() regresses
  overlayfs copy-up
--

commit 3c45a2467590becde6c98f1b73dd2da658d83d06
Author: Yeqi Fu <tombox1337@gmail.com>

xfs: update mtime and ctime on equal-length pathname truncate()

This commit sets ATTR_CTIME | ATTR_MTIME unconditionally at the start of
xfs_vn_setattr_size() when neither flag is present, and removes the early
return on the zero-length fast path so equal-length pathname truncate()
updates both timestamps.

> diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
> index bb7c5b5947d6e..abf31e0426d4d 100644
> --- a/fs/xfs/xfs_iops.c
> +++ b/fs/xfs/xfs_iops.c
> @@ -948,13 +948,14 @@ xfs_vn_setattr_size(
>  	if (error)
>  		return error;
> =20
> +	/* Pathname truncate leaves the timestamp flags to the filesystem. */
> +	if (!(iattr->ia_valid & (ATTR_CTIME | ATTR_MTIME)))
> +		iattr->ia_valid |=3D ATTR_CTIME | ATTR_MTIME;
> +
>  	/*
>  	 * Short circuit the truncate case for zero length files.
>  	 */
>  	if (newsize =3D=3D 0 && oldsize =3D=3D 0 && ip->i_df.if_nextents =3D=3D=
 0) {
> -		if (!(iattr->ia_valid & (ATTR_CTIME|ATTR_MTIME)))
> -			return 0;
> -
>  		/*
>  		 * Use the regular setattr path to update the timestamps.
>  		 */

[Severity: Medium]
Does forcing ATTR_CTIME | ATTR_MTIME here regress overlayfs copy-up on
zero-byte files and O_TRUNC opens?

ovl_copy_up_metadata() calls ovl_set_size() with only ATTR_SIZE on a newly
created zero-length upper inode, then immediately overwrites the timestamps
via ovl_set_attr() -> ovl_set_timestamps().

Without the early return, xfs_vn_setattr_size() now routes that call into
xfs_setattr_nonsize(), allocating and committing a tr_ichange transaction
(and forcing a synchronous log flush on wsync mounts) for timestamps that
are immediately discarded.

Passing ATTR_MTIME | ATTR_CTIME in vfs_truncate() to match do_ftruncate()
would fix pathname truncate() across all filesystems, including shmem,
while keeping this zero-transaction fast path for internal ATTR_SIZE-only
callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179798597148.477337=
.2652574015069209074@gmail.com?part=3D1
