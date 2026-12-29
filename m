Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549279;
	b=zG+jYeuu+dIfz0fFEd/2v8qx2grVNIcNVBFQBeKsnOeQeTI8hMRc0ZRkXzHl0XCZBUVB
	 GpcDgADrXn4Cf6pnrQEpnguBTYziFgupnT2D42d2x1bGYKf2l+WSFVuZGO43+4+vKYo6K
	 Gc/8hDJEvU/amfebHg7aYJOSKCbAep0L6XiZyV+K9COIb2Q4X/wRqV/gOwnKFuefw9fFW
	 jQX2epgotJ7YGhj/WmmDXPt4lkt4on9nxz2QWHR6ePDmo8uE1EKW3ROepqKPBtag+9h1n
	 fe6zvyQqwdubN0Z8eTaBcb63Y+8HH6/CnT8QjSow0aTjSBuuezQpP9z3toz5Kt0kpjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kKgo4KngbKgO+2vn+S83ewg23yiy07qzpJt6LmlEi4s=;
	b=X4h7Bv0MFNHeQc7MAj9c7VnudfCGI2oJyyl+V7mI5seGZvp4DkvRfH7WarXH4m4HbYJJ
	 FDZKdLy9+u1V/v1gxRUHjoFoRiDKxgPJOpPBfIgLEaEGRhIcjj7GGzrEgrw3mnvPuYSuG
	 ZDjOtn2qjEqimzBoIRJQZqdySDLQ6aogmRQRzRa9S/XllNz0i9UEbqhLl+v7yxSpRciK5
	 ZlkK6vvT4YSS++t32G6wpMWlRxaeGgeuM2x2DdB6oPdjUoXtLCQqxbi44OC1LBHqH311I
	 HPS+8H+VyK4rUlEmexhsjd5PtskZ1MFTk6gdGdfiWC2QwLykbdw9uWQM7qQir1JNwLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W+pSDvm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D80B9606A68A
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 13:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+pSDvm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6202F1F000DA;
	Tue, 29 Dec 2026 13:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798549279;
	bh=kKgo4KngbKgO+2vn+S83ewg23yiy07qzpJt6LmlEi4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W+pSDvm/JJIiLqdMSlBuq3D2MdJZMsHK49n4RVOeY0OR1UKzT/wzSEJFrkFJ69MvM
	 7otUKmhdWo/M6GUUyhdppLAKbTvlaCsPRYu14R9OutJh4rYU5TVCMIrqVFeur5J+Un
	 8s/fqy04mERJQl5SWxaR0X4jHa/E1ttV/19gPpL0v3gFdZd7b2GmgRICZERJjhLYZc
	 /l4Z1vz3tWikNX4C4MgUrBce9gSAj0m/YV5hgFM4EMHdms2xIixd5KUNPGNx5IlpBl
	 fP05F4v5EHu7HuLeblT+D3oCPBgkXEymQ7SSP5ahytx+CyPPwQAWAyqvZyEy2J2aMN
	 4x8j+n+z2piFQ==
Message-ID: <sashiko-outbox-291553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: fix 32-bit wraparound in the buffer log item
 bitmap bounds check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261229-p-28-v1-1-e4c2099cfb50@akamai.com>
References: <20261229-p-28-v1-1-e4c2099cfb50@akamai.com>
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
Date: Tue, 29 Dec 2026 13:01:19 +0000

> From: Shahak Morag <smorag@akamai.com>
>=20
> xlog_recover_do_reg_buffer() rejects a logged dirty region that does
> not fit in the recovered buffer, but computes the end of the region
> as ((uint)bit << XFS_BLF_SHIFT) + (nbits << XFS_BLF_SHIFT) in 32 bits.
> bit and nbits come from the on-disk bitmap, whose size is only
> limited by the length of the first log region, and that region can
> be grown without bound with continued op headers.
>=20
> A bitmap of 2^20 words with only bit 0x1FFFFFF set makes the sum wrap
> to 0, the check passes, and memcpy() writes the logged data to
> b_addr + 0xFFFFFF80, about 4 GiB past the buffer, at mount time.
>=20
> Do the bounds computation in 64 bits, and reject buffer log formats
> whose bitmap is larger than XFS_BLF_DATAMAP_SIZE words, which no
> kernel ever writes.
>=20
> Found with an AI-assisted code review.
>=20
> Fixes: 813f8136a2ce ("xfs: bounds-check buffer log item's dirty bitmap")
> Cc: stable@vger.kernel.org
> Co-developed-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Shahak Morag <smorag@akamai.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-28-v1-1-=
e4c2099cfb50@akamai.com?part=3D1
