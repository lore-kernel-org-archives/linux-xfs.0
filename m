Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190548;
	b=EPdLGA0veajGJC1h502K/msA+dw0rMr4Hre55fGOugT44bJDoO8/+ovWx9VCqD/Q0r6s
	 ViXOyNQIKnkK3IXg4/Ub13XnKBj2drPtL1v3DupjVwCbgtlbkqEpKl2zmJ1yqmve2TQNm
	 /AXLx4tQQRkhjivZtjS0fsWKOVC8ZFCI0cQzcu5rMe+tyxwdrzwx/WENPjfKGuCbhv5WX
	 LizhxkYtd4a8LXcQzL0dgposGZzw+kivQbV3xnZT/os6OXRyKCQviNAFqtu3Lqdqx9lf2
	 oJZWZc/nfxZUQ4TenNSw0p2dNUGrlF/mUPM4eeGDHyxRA9DXeNLjJajJ4gZ1K73dsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190548;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2fzMZzv395vPlLP29xyA4QCV23o3F664IP4mE3zssko=;
	b=2O8dDvB/mNS1l8/G3w/uWEAd8aqHgjvh9YiWlBxWM9MHaCkqH+gqNh+TR6bHvCULa41u
	 R5VKtF+DW1QeymErhHos+LD5/eR93N/uIrmDnfGZke8jVqMNCv5PGmKFB06vkaLrzuN3Q
	 uhLhAnowQLoz4tktg2ELTFgeUwN9ZQeUGAKeV+GtYsx4ma1r+tUGCDJodWgWoYu0oxeF5
	 2zu603Do9n9o0p0Zr+6Xfxj/Orufczozl+7Aanokcd7tU5IIPbVrjHWUcsbwGqoKuJzg6
	 pZqZQBMJqrjvV09VZk5t7Iw9f6JhIh1SNtw+1mwD8buKaSkmAZC9IyN00/Ec8engNDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5wmxqz6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78107606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 09:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5wmxqz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEBBA1F000D9;
	Fri, 25 Dec 2026 09:22:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798190548;
	bh=2fzMZzv395vPlLP29xyA4QCV23o3F664IP4mE3zssko=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=W5wmxqz6JFaB8kLhDW0/mFpyXm8WcnU1WDK3abQrgJcQ+9K/+r5DMFwQjKINxAJgv
	 hPBZXnedZfMky0efblr8dhv83zltOJiIV5Jwaphazw+w3K506ZdhdBa5nCzxc0G8WP
	 OoJKykh7r6HDi4bUGr0G2ZbmoCWVDHs/O3yCq7dAx3z0Y5nwVG4Nchpxphg9sMTGyn
	 AOOyorznbZke2ZToJxKw6M25E1Y9hPOgMpZFsf8Atwz6um8vxdMmHaP5Uey8av4iuD
	 aDnw40Ch23N0hNX7ICpDB/xfDi58igwA9F+IkZKUokxYBbPvd0Unsr0L81zgl9SZ44
	 pNYEBuvMAHfDg==
Message-ID: <sashiko-outbox-288098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RESEND] xfs: stop bnobt locality scan past the best
 candidate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Takumi Kamada" <t.kamada@xserver.co.jp>, linux-xfs@vger.kernel.org
In-Reply-To: <53064.52.194.82.199.1798190174.squirrel@dsv0.sixcore.ne.jp>
References: <53064.52.194.82.199.1798190174.squirrel@dsv0.sixcore.ne.jp>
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
Date: Fri, 25 Dec 2026 09:22:27 +0000

> Commit fec0afdaf498 ("xfs: reuse best extent tracking logic for
> bnobt scan") moved the locality check after the minlen check.
> In xfs_alloc_cur_check(), undersized free extents are skipped
> without deactivating the bnobt cursor. Even after finding a usable
> candidate, the opposite-direction scan can therefore continue
> to the edge of the AG, causing severe CPU-bound write latency
> on heavily fragmented filesystems.
>=20
> On an affected test filesystem with no free extents larger than
> 63 blocks, 18 of 1,036 measured locality search intervals (1.7%)
> followed cur_left with minlen=3D63 and accounted for 99.3% of the
> measured search time. In a separate run, 600 of 603 occurrences
> of this path reached the AG end despite having a usable candidate.
>=20
> Restore early termination before the minlen check. Once a
> [ ... ]
>=20
> This patch and report were prepared in part with LLM assistance.
>=20
> Fixes: fec0afdaf498 ("xfs: reuse best extent tracking logic for bnobt sca=
n")
> Signed-off-by: Takumi Kamada <t.kamada@xserver.co.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/53064.52.194.82.199=
.1798190174.squirrel@dsv0.sixcore.ne.jp?part=3D1
