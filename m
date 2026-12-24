Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082012;
	b=y3pINOl4ZBbVqCoDl/M5mtojxn97iOKkzi8mDZPj55TqxcBtlfMImOY5jAHyWXpFWCzA
	 GLZ6ntsViCvEd5m/FNFXDBvFl19gdZuy6vhKS/J2GewLBCbhTkZL7QmDcJ866q/0st6pB
	 y5EvauwPfiegbm0iLaZoteVbAe1SHxRTX5OpCreZcuXS3RlxpGVRUOZU9PSp8F8eZH1OH
	 6TGams/9UV6tzREFHNr9cma/WQzN5AD+31BwJ1iJ8Kc9tAUV1xLpCpfbOIsH+ZJH03aOT
	 JgqPmSyyCq5JkdwmvfU9m7UkJ9z+dLswzXm2OKaRNmBOV+0u5vhlXwJuj5cdEYeeOwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082012;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9CgmU41BESavq9jXaaTGx8MUol9zwZUaXs3d7D7Ch1s=;
	b=xHY0lznC8+F+mqx1A0lSLj1Ubst2dsAZuR1LhPbHLq3C3aW72zXw1TYozSK+i5VW75xi
	 6MKBAsZ8JEYDxF29NsjmWSbwSIfAn6ti33FVTQVYjMzO9UgobpP8XinEYXPUEGu2MWHkF
	 iyVQm98iLeIM+mutbCFQ/0nQvYqHUZ1PGevSHQqaX2ELzYQ0sRgqiYEUTAGLA53hwQp2v
	 jyci1z/4lV0+kRsMaQNXqks6GSjwX1XX8HIIbKOKpnjD13UWoWUj4DY02CYvRa1TrCSeY
	 5lMe8aDidH0gUw1+8pM9kt3yRuj9ZXuDnwGj35xDvr7gH+jzwd+x7e+t4rbURIfv5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMxS4vqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C103F606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 03:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMxS4vqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E411F000D9;
	Thu, 24 Dec 2026 03:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798082012;
	bh=9CgmU41BESavq9jXaaTGx8MUol9zwZUaXs3d7D7Ch1s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NMxS4vqPuQmVP3iy5hqtTFWUWbG+cYvr2UKk+4CH8LYeq/Ll8SeYHjBKTutajCJ2N
	 WoH5azz8kvaBsy+JlO9+T9P9in5fPq0bFwtVY6s7qXrr9kDeuPNSTuFfrCrl4550s9
	 Xo/tDnaZ5RMHFyi0Nev9hhGjSryAuHosI1EEHWn1nhN8SoLy4Zc0YYtDpiSyUeqZhg
	 y9m/mb9KBMXmxTUnCGsue//ecu8INb0NdeMIPo43FPrAN37qfx6MEJ25+TDwj5UIfU
	 p8hHduLYIWfWaO5wWPgQaaptTxlWvFBBAFwPcJ954hyWA3q5jGlBddqnzxr4QzgSTn
	 3mKuzDoXJPZig==
Message-ID: <sashiko-outbox-286792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] xfs: prevent realtime flag changes while zoned
 writes are in flight
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruofan Zhu" <zhuzhuzhuzai@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
References: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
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
Date: Thu, 24 Dec 2026 03:13:32 +0000

> xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
> the realtime flag can be changed.  Zoned writes drop their delalloc
> extents on submission and zoned direct writes only record the real
> extent on completion, so xfs_inode_has_filedata() can be false and
> userspace can clear FS_XFLAG_REALTIME while a zoned write is still in
> flight.  The zoned ioend then completes through
> xfs_end_ioend_write_zoned() on an inode that is no longer realtime, or
> takes the non-zoned completion path and loses the write and the open
> zone reference.
>=20
> Do not wait for writeback or direct I/O while holding the inode lock
> and MMAPLOCK: doing so can deadlock with zoned GC, which needs those
> locks to free zones, or with direct I/O completion invalidating
> dirty page cache.  Instead, in xfs_ioctl_setattr_xflags() reject the
> realtime flag change under XFS_ILOCK_EXCL while the mapping still has
> pages under writeback or the inode still has direct I/O in flight.
> New writes and page faults cannot start while the VFS inode lock and
> MMAPLOCK are held.  Once the I/O finishes, the real extent is recorded
> or will make the existing filedata check reject the change.
>=20
> Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")
> Fixes: 2e2383405824 ("xfs: implement direct writes to zoned RT devices")
>=20
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224030007.4716=
8-1-zhuruofan.zrf@alibaba-inc.com?part=3D1
