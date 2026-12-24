Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155521;
	b=jmJ/6QF3EQVFEcoU7CqGuLsF6+gmCqVGnXH7vLMjSZI1OtRs6HgI8UphI8akalT6oFiy
	 GzGzMdRJbc/bckw+rGZwoNb+6aYgoKTk7h07ZHb8JmMNlvylMRfif3ekwzmzVFYRfnM7q
	 mO9W2ANKUwslCfi2fn3DRgq60JZ429doXpJ4x9HCfGFUx/d2xoy2NSi5GX0HmozJriX+t
	 ltHllJseI7NncIhVRKSqPwKxaBB0ecnnzzXsybRfx2oSm15g8L2TfS9gg9yAzOVpACM8Y
	 YDCcqlbjmhEUU/rVCAvj2RNAk33bzqHesZUfCiyXVnMk5ErMrYw25L6T+TfQG1plYiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155521;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cf/baPd4deVfV79Kf9abCeTG8LwP6KCrrAcopbqZ91Q=;
	b=cU3fm1NcZx+GlblfiJScG0ldCnOZ1EVfMw+yvNXm9sgWz2r0NEyXOkIrwKTShVcfquJU
	 vWasg0+0qk9mroFTOYNmOm2nBko9wOVUinWPKmv/lt02qcaI+skYfptWLg5LI40doZ/Eg
	 Znttg9jRL75Q5DRuQWArDuKST+nYlKJJXdxdgZQNhNello5xE30Ord3QzhtESNqxaXVpk
	 XtnhQYmwKfNbclVFkaqb2vYo1A9Y7iXnmoqRBG6KxncIvuWIrl5XsX4MZa8o3LDR/r+kp
	 FLB8ufCQakl7aMkwOww1Im5syGKLhtyLE/TTRU6vcQQHUXEsokVJOJ6R6SBlDie+cMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cON156lQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E191606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 23:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cON156lQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37CBB1F000D9;
	Thu, 24 Dec 2026 23:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798155521;
	bh=Cf/baPd4deVfV79Kf9abCeTG8LwP6KCrrAcopbqZ91Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cON156lQHAGYXjZANCbSmvJ5n8jTAimAE+J6eefDLtStX6As+06mMljigDOlsMAiZ
	 ytr6nu8Oe3nHQZG9ebsUxO5kXotHN5rsVqObm3laWJWRUN0SICOGmvZhxd2SDw45VD
	 rRQhRP620WYB4FELOETAnaNta0mlyL16hybiXmieyU+dfwp3mjqS2n83xbboPYTsJU
	 alll9oXZpzeSIPVsWV/kjrtqiIp8zBAC7OLhO8jjjYC3a2qDAGXZ/UQ6tscqYdttr8
	 geQkOHwjeylaLWVa0iAnI2sXuTdovHxwzOb9zMJ9VvkOVZFLCrEKaDdtkSnNpj0Ou3
	 JbhYfzW7ilR0Q==
Message-ID: <sashiko-outbox-287751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH fstests] xfs: test log recovery of freed realtime inodes
 with large hints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-free-inode-hint-test-v1-1-db505bb98ad5@samsung.com>
References: <20261225-xfs-free-inode-hint-test-v1-1-db505bb98ad5@samsung.com>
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
Date: Thu, 24 Dec 2026 23:38:40 +0000

> From: Daejun Park <daejun7.park@samsung.com>
>=20
> Freeing a realtime inode clears the realtime flag but leaves the extent
> size hint. If the hint is larger than half an AG, log recovery rejects
> the freed inode and the mount fails. Check this for extsize and, with
> realtime reflink, for cowextsize.
>=20
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-free-i=
node-hint-test-v1-1-db505bb98ad5@samsung.com?part=3D1
