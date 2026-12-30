Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798642893;
	b=o43SvbiZs+d1/p2VgqV3QR3mC/RaeURdgICE+YVkP+YxnEnzTjkn4V5aSgC737tMWUSX
	 fR8ErY7LTwtqF5MGYy75GrlmGScwsvccUQ4uG3pI0azjJPVnSAm/rpT1h5s+7SNxYt4y3
	 PkDTO/lU9BKVrwqzNjh7NZebNEXppBsX5LPJNN7XRYAiMYD59FVX0U0nbD2cTwJ+FI3m5
	 z6Xiw0OQcTVokF+72ZsS73WbJm4jeIJ5TJXWQGn8pQS+ni1nXNOodLF6QiJ7YMYoxHt2Q
	 UcSHwGv+O/P7wq34N7va4QY6HB3KkSQb+Ykn3cOZXvzAPdVRAQqS30ma99qSVNMGQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642893;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VrWRyZ+jN9Mm8LmG5ijRLoA+2PFmY5JHyf4fxisgd1U=;
	b=OTfK2VZgpantRrkUsP+WE6gZvkwCBAu5oOtRFEHCE5ZKKtFaq8TN7w7mD8PJooNasmci
	 ENieyuuDOA1AjZD5xYoCk+M5rjF5jCmgaR/bBRvvGZvkx73vjQCE+vWrm1eWwP7k7+Wsr
	 Th6Rlsu+x5Zpj13YO0XI/nrq23OhpGFwuom5Xv+v0M3u92kUQpiIVV6WN6wAUQ7g1YCTE
	 1rvBvQDT2d27FfU2PZC8CcgCwNS8mokXGtdvuYc539ZN5T7aacDzRiSAWyL9ZzYQ87Neh
	 aiNRmw7HRZfzTE/lbBJtkSiabIZOn+YwlrVrCBOJ/WvazyZmx9tg8veAmSOsquyK0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnLiRIxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1801606A684
	for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 15:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dnLiRIxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641D71F000D9;
	Wed, 30 Dec 2026 15:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642893;
	bh=VrWRyZ+jN9Mm8LmG5ijRLoA+2PFmY5JHyf4fxisgd1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dnLiRIxGYn0iumb4LTBiGVTs7Jc+LhqE/MVodJpUZr+9kHavFvTr36ANF+VKsuCzf
	 aUlXy+mwBwZs/3yjX7g+4ZUj+Pq3dEwJpmmD/GmOdZYaaxNR5t5GsFgyyM+jzHXKiH
	 HGlut6jXSsxpCd1erqGnAshUYdgw2EyiHtLagD7eU6R6OljTRvG2MqzDv6FOoQnxJv
	 FYI98hDC8/VzpzENvRlDOAfsxA3Lg5qbIRxaSWs4C9C6WHgOOm6GdJUFYdUYfPNE+R
	 My0S9Hu0GdwYl8Qu9jRA5znkzGR+KH4iT0G2ZwPBQNwVhQMCl5yjYwOMvUM3jBgVuD
	 y7bJP+2r3upbw==
Message-ID: <sashiko-outbox-292964@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: fix 32-bit wraparound in the buffer log item
 bitmap bounds check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahak Morag" <smorag@akamai.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261230-p-28-v2-1-7368ad61f313@akamai.com>
References: <20261230-p-28-v2-1-7368ad61f313@akamai.com>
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
Date: Wed, 30 Dec 2026 15:01:33 +0000

> From: Shahak Morag <smorag@akamai.com>
>=20
> xlog_recover_do_reg_buffer() rejects a logged dirty region that does
> not fit in the recovered buffer, but computes the end of the region
> as ((uint)bit << XFS_BLF_SHIFT) + (nbits << XFS_BLF_SHIFT) in 32 bits.
> bit and nbits come from the on-disk bitmap, whose size is only
> limited by the length of the first log region, and that region can
> be grown far beyond the size of any valid bitmap with continued op
> headers.
>=20
> A bitmap of 2^20 words with only bit 0x1FFFFFF set makes the sum wrap
> to 0, the check passes, and memcpy() writes the logged data to
> b_addr + 0xFFFFFF80, about 4 GiB past the buffer, at mount time.
>=20
> Do the bounds computation in 64 bits, and reject buffers that are to be
> [ ... ]
> Fixes: 813f8136a2ce ("xfs: bounds-check buffer log item's dirty bitmap")
> Cc: stable@vger.kernel.org
> Co-developed-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Arad Cohen <arcohen@akamai.com>
> Signed-off-by: Shahak Morag <smorag@akamai.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-p-28-v2-1-=
7368ad61f313@akamai.com?part=3D1
