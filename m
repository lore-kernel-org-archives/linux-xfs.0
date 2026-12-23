Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987368;
	b=oxhxrUQZOsafKC0UMMb74XA02oPUBnU5jGLfsUXSvq3a+5TzRuL+FONm1h2rk61arO9w
	 y3nP052YTnjZjR6MP9ky6SxrI48ZT1SWsf4dHoXramSMTGUGRgMU56MP30nUHleQ7A9LF
	 bMGjF3CyRFiQYhfWOL0HKUVMXmnrqe9AdzzWjotqOIvbZF1FJb+ZrntSn1CSccBMMPl1V
	 3q8zrtl5Ajd3Y5UIz4wqQX6F020HGtaL8v/DU/83/dDpLWVQUtxTSi1zbws3FUZtIKpJd
	 oJMDfdxZPUwsOZ4SgtGy2AQMZRJwdfq7ii2B+5KGFhVzz84yABp80CxxATRx/R2NI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987368;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q2t3B8MoWLNxZayrt3dHay7Xfg8GQKAFquHjZSVs5Z8=;
	b=FFt3fIJsdDkIp6MLnIf5VrARwNEKSxKwIwc3eJjEm0CB+8bHBp+Iz51z71nLOPse/OvJ
	 zBoSH8YNoB8+R1uJ4byW1iBXIr4wEN2VGd4177UTG2qg92Iq+UyM6TT5y6Qo9GVtcTJ/M
	 UGpbV4tmmwWwKFugm6HmtwVz3kXCDWnosWL68eTmEfHw9tEgMCCdJ4cqSxFCrKZHgYMdT
	 bMEpZTctB9VEg7SudFV6a23QuA2834HEquIuGxG+aemyimS8t0suyYByXs/0pzuU/BUZI
	 C3+g+uxGUC5owvKE9kG9spUteEUsUXVUOb0Frb71TUv1nNkriAjetOZCwW6tSqRrwaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWMrkfsl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B94606A33D
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 00:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWMrkfsl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 460951F000DA;
	Wed, 23 Dec 2026 00:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797987368;
	bh=Q2t3B8MoWLNxZayrt3dHay7Xfg8GQKAFquHjZSVs5Z8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WWMrkfsluwYYa1jgi9wllEUBX6VzZ/MUrgEHeuM0nwO3IXjkmtWrrgAtQ6IsCPcEw
	 IFsDhzk2zd4bCJLmNUl4B66irel2/r3p+sehqcfNs7xwhm5lWFScLUtxek2sY3MVTH
	 MZ8ydpx2lz3RphK+hFp+u42xygHZLMFQ3agyKQFvh2bDxz8ezqFGabGoUsKXEk/es8
	 Rj7ELoCPDNXNsFHH0/YdLXq3TnRZmC/+H2BS7NVatz3wq+NZMNC6Uw+FhuTCMZng0Y
	 4euccCfLLoWGEZ9f3TM0DyaQFgA0u0XOnvYPBWUAQRNXdlFWIFsG8ObEySEJcc6z5F
	 PCaniotR4B2PQ==
Message-ID: <sashiko-outbox-285223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: update st_ctime on both inodes for all
 RENAME_EXCHANGE cases
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeqi Fu" <tombox1337@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <179798693793.509060.16023690853914526031@gmail.com>
References: <179798693793.509060.16023690853914526031@gmail.com>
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
Date: Wed, 23 Dec 2026 00:56:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xfs: missing Fixes trailer for RENAME_EXCHANGE ctime fix
--

commit bde6a601f362e5d2388d8a6f1758bb18fb7c8139
Author: Yeqi Fu <tombox1337@gmail.com>

> xfs: update st_ctime on both inodes for all RENAME_EXCHANGE cases
>
> In xfs_dir_exchange_children(), ip1_flags and ip2_flags are only assigned
> XFS_ICHGTIME_CHG inside the cross-directory directory-handling branches.
> As a result, renameat2(..., RENAME_EXCHANGE) leaves st_ctime unchanged on
> both exchanged inodes for all same-directory exchanges (file<->file,
> file<->dir, dir<->dir) and for cross-directory file<->file exchanges,
> updating st_ctime only when a directory moves across parents. This is
> inconsistent with XFS's own comment in xfs_dir_exchange_children() noting
> that userspace tools such as backups rely on ctime updates, as well as
> with XFS plain rename(), ext4, and Btrfs.
>
> Initialize ip1_flags and ip2_flags with XFS_ICHGTIME_CHG and always log
> both exchanged inodes while preserving the existing cross-directory
> st_mtime updates for moved directories. xfs_rename() already locks and
> joins all participating inodes (src_dp, target_dp, src_ip, target_ip) to
> the transaction under M_RES(mp)->tr_rename, which reserves log space for
> five inodes via xfs_calc_inode_res(mp, 5) and already logs all four
> inodes in the cross-directory directory-exchange case.
>
> Signed-off-by: Yeqi Fu <tombox1337@gmail.com>

[Severity: Low]
This looks like a bug fix for RENAME_EXCHANGE ctime updates.  Should this
include:

  Fixes: d31a18254500 ("xfs: Add support to RENAME_EXCHANGE flag")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179798693793.509060=
.16023690853914526031@gmail.com?part=3D1
