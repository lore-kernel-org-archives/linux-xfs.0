Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890988;
	b=mZwMD8xAtR/TkDjLxeAXnxXZbaX3q7GcL+rSExheqRzFnfsNTHiNywHrC7nfFMCRFCqc
	 OBjK8ucjufjJGr7aJPa7xYSRRT3tSFWzK/SQ6OsKTa7RNaJ70gfYxgKeV24cFqv5yLLLk
	 Qc2bATp+uYZxFD7X8cax8piRBe5v+tcZha8eHNC5Dy2zxy9ddGesAXRcT2WOoSWTcaqB9
	 DAsuIR+1fXwsvP5vmE6rSwqKR6mvZN/z+idtiuc+jXPNEBVz3QqseoUGZYYH3hDo6EpMt
	 QLO6hocbsg1XMSL4GeBTCVbgbYS1mfWP71YqcgbDUklvtGhEzDXcMaQiniAMl6oq/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890988;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H/tgciYsglHcpdHwaR+MZuldZ4L7PkwpXbO2hvglANU=;
	b=oZd0ASWlXb8e40lAV2TbKD6wEPXw+tRY0TKvgiMPc+4nXnjfpcNo248tPKd6PsrUZvOD
	 ocLYcoyVvaMgIo+MAP+h8nvQupsB6nZgzRRfImMOT9hHwiCmkfJ01VXPlNre6WDw1gy7M
	 0pp2k+Fq7bQp8rZMmA+kew0T1SRqNWqSW7suDM2BBby6myCY21PwJF3J2Npss6CaopCr0
	 fhQrpkUw21tK68R2MGoEtmPw3X+Uigg3ueFgyPVLwKuqxNu/+pZ/7aBesCOhXWjaBta87
	 SkWobUzGfrJDFurqDtizWS4QsEwIlH9SB7OCK1APYy9Dmd+FiMIxtnNcZv+vfsIuh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igUdx+Ap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB80A606A31A;
	Mon, 21 Dec 2026 22:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=igUdx+Ap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4BB1F000D9;
	Mon, 21 Dec 2026 22:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890988;
	bh=H/tgciYsglHcpdHwaR+MZuldZ4L7PkwpXbO2hvglANU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=igUdx+ApJc9Wl7Yhx7YZ1ht0nash3E06xd4kvyZb6hDZ9LkIodBQ9z/P6B3atOEhX
	 nTbW535PkSGBJZQYHthMnD+xuw4Wfyz54MxnCUi8LLJTurT1uQSKG1vYT3JRTIsjzB
	 NsvXQK09tpZvobUxLql/UWcH1Yi+a7v/qf/ZIrYX/ZBsoKWHVSxFnriRuIFI2m5mnA
	 Uev8KqFW20Fe9Tual7v8EAZknifHElXf/yTpmqO30NpaGF2APdIv9M4ZYXKhxZWkTg
	 uu18jzdDM/ljGhSvBfLbMVwdik9rob7KIpP1sSTIfTVetT8rW5czbUvkAmcOJUuPOn
	 RHfy5vaj5vqgg==
Message-ID: <sashiko-outbox-283385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 18/27] xfs: add XFS_BMAPI_UNWRITTEN to unmap
 unwritten extents in __xfs_bunmapi()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>, david@fromorbit.com, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-19-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-19-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 22:09:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: missing cond_resched() in __xfs_bunmapi()
  XFS_BMAPI_UNWRITTEN loop
--

commit 4434c2d137767327b05eb14c83e77247320f919e
Author: Andrey Albershteyn <aalbersh@kernel.org>

xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()

This commit adds the XFS_BMAPI_UNWRITTEN flag so __xfs_bunmapi() unmaps only
unwritten extents while skipping written ones, for cleaning up post-EOF
unwritten extents on fsverity inodes.

> diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
> index f744113129011..09e772d552e38 100644
> --- a/fs/xfs/libxfs/xfs_bmap.c
> +++ b/fs/xfs/libxfs/xfs_bmap.c

[ ... ]

> @@ -5281,6 +5297,12 @@ __xfs_bunmapi(
>  		if (del.br_startoff + del.br_blockcount > end + 1)
>  			del.br_blockcount =3D end + 1 - del.br_startoff;
> =20
> +		if ((flags & XFS_BMAPI_UNWRITTEN) &&
> +		    del.br_state !=3D XFS_EXT_UNWRITTEN) {
> +			end =3D del.br_startoff - 1;
> +			continue;
> +		}
> +
>  		if (!isrt || (flags & XFS_BMAPI_REMAP))
>  			goto delete;

[Severity: Medium]
Can this skip path walk an unbounded number of written extents without
yielding?

xfs_bunmapi_range() relies on __xfs_bunmapi() returning every
XFS_ITRUNC_MAX_EXTENTS extents so it can call cond_resched().  This branch
continues without incrementing extno, so a single call can walk backwards
across every written Merkle-tree extent past EOF under XFS_ILOCK_EXCL.

On CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels, that can cause
scheduling latency spikes or soft lockups on large, fragmented fs-verity
files.  Calling cond_resched() before continuing here avoids monopolizing
the CPU without re-initializing the cursor on skipped extents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D18
