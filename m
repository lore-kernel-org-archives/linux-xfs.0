Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115440;
	b=xSu98rXLC02TouFS3yR1CDtZXCxTWl+adzlvcsCha7jCqHouOWAwnknK3x0pXYJ12rhz
	 GByK0B3dWzJxt4Q13z/3zczLsILApRfIDh+qSRtcgblEPHS2H+TBAKXc4ekTo+e0y/zRy
	 GvIWT9J/HctvBVsnuxV2zNgaxzuLbycVcikiqZjxrqMrif5kctz4wi+WVtqzmhDO9y0VR
	 bnQLxcriCPZEfQRBSm/gxYxYgckkbddDSmYJIv7K2uLYeWU8T3LCmeeXULoeD1tZ8zNOo
	 oI3zsk1IqufmRSVyWZpl/Uwg/+rxS4SC0KwyWJQG+Br694TqswV1mzuWwd97Q4CFdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CHZayJ6khTXY2A6t1t/VHbOeOj6uqkR2FWHPYkDkKU=;
	b=iC2g6awOP20fgFnFrK96ANBEerAdchtLhDcXWt8o7K7wmVRQh9BRL2HCd3QHxeRI0xx0
	 iDgNYflhL0JrCP1/9FcZe+MLSXLzcpfkMUXUyI6vVLBrGENbFpIadeAl7MGA3YNrHyLuJ
	 Bqas1yA8KKhIt4x4OySqogjek851618IbCFDpRE2wglfk1zxDHMaRe2ULILRpSZB1VDqT
	 RMnB1AhN9ma5CJ2ah/LUfRsNUR6yFVRSvBGD87pvOeL0iXw0/AlRyjZVLbz9dkawvLrDU
	 g7gWhNrqiTW1vzwIOA0LQSDR2m8hA5Oeb251xHhodRQNo8+1LXu8Tqj+OrGt6XLv/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxBFU0M8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E03606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 12:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KxBFU0M8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54B001F000D9;
	Thu, 24 Dec 2026 12:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115440;
	bh=1CHZayJ6khTXY2A6t1t/VHbOeOj6uqkR2FWHPYkDkKU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KxBFU0M8/8eJ44Pg7Atab2Q5XaWgze+9pAF5BMod787mx0w6UP8eaqAIUoGMTe7//
	 qzewbHPF6F+G3mikILDQy+BvTEmLppA7yMBTpwI/S0D1wzXpLlfxFMJHMgDmZ3GkSy
	 /LNGliW4RlWK81E8kqZRNXC+3Ms8IQCNVeBg+SMCaLQZqgTrmG9gG0q/Qq4QoUBRCp
	 gZjHkV6F8SFPNJXbQselEEFxi4WOwkdSFcSqGQ+WfrPGTg7/hdEutFZfS1OSLINImG
	 sysIyy38s25mpknC82cGQpcL3o4qFX1vbl0RBScAUhap3NAYtpuluiS6wCttNPC8Ot
	 KKcD0LpGsVLkw==
Message-ID: <sashiko-outbox-287311@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] xfs: accept exchange intents that start beyond the
 new EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-exchmaps-recovery-sizes-v1-2-6a888d5dd4c2@samsung.com>
References: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
 <20261224-xfs-exchmaps-recovery-sizes-v1-2-6a888d5dd4c2@samsung.com>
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
Date: Thu, 24 Dec 2026 12:30:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: permissive xfs_xmi_validate_sizes() allows post-EOF
  mapped blocks
--

commit 0084a1f7a5cf6f0c096b6cda4e9c1339aa6792e1
Author: Daejun Park <daejun7.park@samsung.com>

xfs: accept exchange intents that start beyond the new EOF

This commit removes the start offset versus intended EOF checks in
xfs_xmi_validate() and replaces them with xfs_xmi_validate_sizes(), which
compares the intended sizes against the on-disk inode sizes during log
recovery.

> diff --git a/fs/xfs/xfs_exchmaps_item.c b/fs/xfs/xfs_exchmaps_item.c
> index 7d37ce501be2a..47c9a5447336d 100644
> --- a/fs/xfs/xfs_exchmaps_item.c
> +++ b/fs/xfs/xfs_exchmaps_item.c
> @@ -352,15 +352,41 @@ xfs_xmi_validate(
>  			return false;
>  		if ((int64_t)xlf->xmi_isize2 < 0)
>  			return false;
> -		if (xlf->xmi_startoff1 > XFS_B_TO_FSBT(mp, xlf->xmi_isize1))
> -			return false;
> -		if (xlf->xmi_startoff2 > XFS_B_TO_FSBT(mp, xlf->xmi_isize2))
> -			return false;
>  	}
> =20
>  	return true;
>  }
> =20
> +/*
> + * The file that shrinks keeps its size until the last step. So its size=
 is at
> + * most the sum of the new sizes. The file that grows is extended at mos=
t to the
> + * end of the last exchanged mapping, so it then ends at or before the s=
tart
> + * offset in the intent.
> + */
> +static inline bool
> +xfs_xmi_validate_sizes(
> +	struct xfs_mount		*mp,
> +	const struct xfs_xmi_log_format	*xlf,
> +	const struct xfs_inode		*ip1,
> +	const struct xfs_inode		*ip2)
> +{
> +	uint64_t			size1 =3D ip1->i_disk_size;
> +	uint64_t			size2 =3D ip2->i_disk_size;
> +	uint64_t			sizes =3D size1 + size2;
> +	uint64_t			isizes;
> +
> +	isizes =3D xlf->xmi_isize1 + xlf->xmi_isize2;
> +
> +	/* The sums are equal if nothing was extended yet. */
> +	if (sizes <=3D isizes)
> +		return sizes =3D=3D isizes;
> +
> +	return (size1 <=3D xlf->xmi_isize1 && size2 <=3D isizes &&
> +		XFS_B_TO_FSB(mp, size1) <=3D xlf->xmi_startoff1) ||
> +	       (size2 <=3D xlf->xmi_isize2 && size1 <=3D isizes &&
> +		XFS_B_TO_FSB(mp, size2) <=3D xlf->xmi_startoff2);
> +}

[Severity: Medium]
Can xfs_xmi_validate_sizes() still let a corrupt intent leave mapped
blocks past EOF on one of the inodes?

When sizes <=3D isizes, only the sum is checked, without constraining how
isizes is split between xmi_isize1 and xmi_isize2 or checking the offsets
and blockcount.  When sizes > isizes, each branch similarly leaves the
shrinking file's intended size, offset, and blockcount unconstrained.

For example, if ip1->i_disk_size is 8192 (blocks 0 and 1 mapped) and
ip2->i_disk_size is 4096 (block 0 mapped), a corrupt intent with
xmi_startoff1 =3D 1, xmi_startoff2 =3D 0, xmi_blockcount =3D 1, xmi_isize1 =
=3D 0,
and xmi_isize2 =3D 12288 passes because sizes =3D=3D isizes =3D=3D 12288.

Recovery then applies xmi_isize1 and xmi_isize2, leaving mapped blocks
past EOF on ip1.  A later size change hits WARN_ON_ONCE() in
iomap_zero_iter(), reintroducing the regression fixed by 8cd2a31c7f12
("xfs: validate intended file sizes in recovered exchange intents").

Since xfs_verify_fileext() already rejects xmi_blockcount =3D=3D 0, could
xfs_xmi_validate_sizes() constrain the individual intended sizes against
the on-disk sizes and exchange range instead of accepting any split of
the sum?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-exchma=
ps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com?part=3D2
