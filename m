Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229971;
	b=cxiAoeLwrnSuHEuVRIg22OSNzKCdG1eyEcCuTqXkDmjBZWeMOSJS1tprInwFcbM8cZzL
	 nz3HB3LA5moc9Z6Q5QbT1r0Y3bpqQFRJWNivKXRJG7/woa1vj90dNY0RZctjo2nJniBkM
	 Y7gNbyyxbNC8/XTzazo4IO6XjUAweYRIxJ5ESnoDpi48b96WxRHUbCXN2MlgJXzQLv5iA
	 Ro/lKw/yfJGsPVuoftDdzZndabsx6Bbvku75doU4yT/fgOttQHusjJC5EFnymkXI9Y2m8
	 isGWestPoV3/NUmna7ODynsgKauZ0RSDwWN4SbVWyORjQv6QXHJUQ1R063K4GIkxMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UKylNn8iOkXisVBO7HVh10REZFKSQAAnQl/q5Y3srRY=;
	b=cPiYQrB1jum7Tfn6zw3UzhWKMmezy9HIadaTvusLRQfD0Jt8xtsZxkjJipp/cni8GE6b
	 Ay1VhCnwvhOF9qRWo6GvcgBTshQVG81Y6nF7P6rV/0aBQYjWCM6g9WLC9M/IcG9+YPG0O
	 gUXGsKbGfXQiwtwnIaHSgtsXYplb/HfudPjfszUhS26fXQ4NBmu4PRBXRFHuWo9XCWMN3
	 v/jAFmZUtzFFVhL0TXvuf5Ce4mt3VV/hIvML5em+fKao4PGAyaKpYB0SlGPoFXs81Srp3
	 MJhUrrlrpbq2w/9KyVlRyr1mDRWn3xqpMHxQoAVMF92Z0kxnSnHmTv3BbAAeU4C7WEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da9OZ5yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5BC606A327
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 06:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Da9OZ5yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD461F00936;
	Mon, 14 Dec 2026 06:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229971;
	bh=UKylNn8iOkXisVBO7HVh10REZFKSQAAnQl/q5Y3srRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Da9OZ5ywmD3lHFiPwxe/xGDl0nvZI8NJs83tyLsrCjLastjQcrJU2Zsk8hsYgCosX
	 q4IEIuy0H0aTZWMgc3I0bIEzmsuAeI3dnJqaFJrl2eMzePqRw3n8rlUtRfFaPi5o0f
	 aVYCIgfduaiyfXfsPjo1Eia7Xhj7h0a5sFDjIxs9AkWhB0iZfxK71onPQJeStIb0OR
	 SpiKqHkZnQho2rljQankQkreRq5O1NxepLE92+7ofvl8dQLK2wrSX1W3U596g/c4jM
	 ps33dipv6rw5RnX9+bXOmvvv4PDCxJcHUC+FdbJkGnRSqgTap2wcTVkroXEUBusTyC
	 1qwRx8b1qexXA==
Message-ID: <sashiko-outbox-267911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: make synchronous blockgc walks killable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunhai Dai" <daikunhai@didiglobal.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261214062341.30489-1-daikunhai@didiglobal.com>
References: <20261214062341.30489-1-daikunhai@didiglobal.com>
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
Date: Mon, 14 Dec 2026 06:32:49 +0000

> A synchronous blockgc walk retries an entire allocation group if it
> cannot acquire the IOLOCK or MMAPLOCK of even one eligible inode.
> Under sustained contention, every pass can skip an inode. The caller
> then keeps retrying without checking for fatal signals.
>=20
> On container hosts running overlayfs over XFS with project quotas,
> hundreds of buffered writers remained in this loop for days despite
> SIGKILL. Freeing quota did not help because the writers could not
> return from the scan to retry the write. They held overlayfs inode
> locks and blocked PID namespace teardown.
>=20
> Let buffered write reclaim and synchronous XFS_IOC_FREE_EOFBLOCKS
> requests opt into killable walks. Check for a fatal signal before
> taking references to each batch, including after a killable retry
> delay. Preserve an earlier corruption error if a signal is pending.
> On EINTR, drop the per-AG reference and skip the buffered write retry.
>=20
> Keep the synchronous walk for a read-only remount uninterruptible.
> It must finish cleaning up preallocations before the remount can
> proceed.
>=20
> Fixes: dc06f398f000 ("xfs: run an eofblocks scan on ENOSPC/EDQUOT")
> Signed-off-by: Kunhai Dai <daikunhai@didiglobal.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214062341.3048=
9-1-daikunhai@didiglobal.com?part=3D1
