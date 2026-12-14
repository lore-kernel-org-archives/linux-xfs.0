Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258825;
	b=0nljUz2C/9VTJMO3NwoL9EtSmzoAjHxhus4n15fuUNsQoqPJIlPivWAjKqG3uk7VtqqT
	 h5auYz4egSFR0/f2PXCYiQ1S2TTP9qGmPeDMfmk0cZIYBLp9YsPL377KbomPgi1dQquYE
	 VHvx/5IEcDSJWT26aKtKw9rsEw+0jlmxhJ1Ipr6vYdJcwokvfgHk0SYiXz3+WmLxshuAE
	 Op2nQ/6BvUFEKVt8EzBYYuaMEnez4k+ttNTVx0SVz/O46mPxl5Bvgqs3J43xqV/JPRI/X
	 bLYgZl0LIVjOYCUeG44+EaJ1jf5RqqO5/G5m2uevrnOHsXAZlBpBBpz3pf8gZKk/elQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258825;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Of90sXLp3Hq1ifEH0LYVlqIiwaTVj1LeyqCKLeQLAw8=;
	b=CXw1AnxG3sNZ7EDXL016kNmYLSHnWCXZ1fnDIuARZ+q2kPHsl50u4tjkeHiaqlw2j/+Z
	 dSTITlfWgjgR+p5Cv4JZYEBlrokU+HcMNIZCDmf8AkbCzZ5oZG4g37Dl0T3mCWo88E2wP
	 oG/qKmCYAdOVyZDQgdIUQPpfNs0HrJeMqOBF0Q+UZ9ZNKAq6rU/FWroKV1tr7HJxnKzct
	 hZ7nFjzTbjlbBjBpvkYnLYy5Wuzr7XuKo1QV/nIkxz+l/gKWN9jR1DXTEN8uTzyvXQEa2
	 WB6avpPrAUDq7KNO51YHUEoCInIX4JmEsEU22eWb5DEvQUgBxj5kpB9pAZfyRnJzH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJd0pecc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ED3606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJd0pecc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A301F00936;
	Mon, 14 Dec 2026 14:33:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258824;
	bh=Of90sXLp3Hq1ifEH0LYVlqIiwaTVj1LeyqCKLeQLAw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PJd0peccJwsSc9QMkmHk/AGk347XC3D94rVMqzDcr0GGoWqVp3lN4vU2lgebBlv4c
	 MNVd7bkAhm2auFBZPyapR/aSg1h0YSEsAi/it65NMVtgDMXeIqfTA7Rhu3pqjbPy6e
	 +laCSsNAMRweN2Dy96E/Zso4EvLb7UEXN6gv3/4KpSphu7okXLsAlspxGhvgf7ryRk
	 SFuPuTtAyrEWzXg26Te09EgLxtLl5PVAZN76EWMlrv6sIx0NBUueVANWOKbYnxThzY
	 ygwTjh2Rm0iE1SxmVXPK+3T3sto8fAKEQYwpLVQWqVpgXswv4a3gxRyxLzqJc8xAXL
	 tCu5mhxaJu0Lg==
Message-ID: <sashiko-outbox-268702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261214091555.2661-1-mason@kernel.org>
References: <20261214091555.2661-1-mason@kernel.org>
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
Date: Mon, 14 Dec 2026 14:33:44 +0000

> XFS writes data to the wrong offset or spins a CPU if a task is killed
> while its direct write waits for the mmap_lock.
>=20
> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
> its initial wait for the lock. XFS retries a blocking write on -EAGAIN,
> so it spins while another task holds the lock. If part of the buffer was
> already written and GUP-fast can now pin the rest, the retry puts the
> rest at the original file offset.
>=20
> The fix used here is to return -EINTR, as GUP does elsewhere for a fatal
> signal.
>=20
> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
> reports this -EINTR to fanotify, as it already does with GUP's others.
>=20
> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_l=
ock()")
> Suggested-by: Christoph Hellwig <hch@lst.de>
> Suggested-by: John Hubbard <jhubbard@nvidia.com>
> Signed-off-by: Chris Mason <mason@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214091555.2661=
-1-mason@kernel.org?part=3D1
