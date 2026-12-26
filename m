Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277499;
	b=r/ObyOZagmCyrLSSe32mYtgwJnCOWvw/uLWsGGaxIuc6ACMEFSMHGIW+jCvdkbb5xlkx
	 E60Hpd2c1dKbWS7BcbEqr9yJ1qtPvDINuvy5mcJKdRFWFGVT7qta2YO5nJezRAxme6tq3
	 AIseUYdaujxViOvEzsoTGvqOSMVsptcQw2Japqfqz244KAQjtafPnG/DRcrUsPWoVCmOw
	 bNRq90MueRqNVNsXY18qUuNGdh+/JLjXUIpQKUc0qxRBb8KCKEtVDYSC/d4ZQJLtbQ4Yp
	 yB6B7n4EtCILzgHJk5RKyFXvCA5KeVT5aVtC3q7QNHhJr3Nfe4Ssa79pVEjaZUZrq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YB0CNVGx8BuDsGpzb2u/2uDX62Kmyts/Gjf44B7PNmY=;
	b=KgxErvJCZwAWJbrYdHAHzQhhrY0+VAME5JfK82ECbJ3FpNdRlaCeW9vbmujQi4QVNico
	 Ph/M3/SUHP4F2nDvzn/zrKP5ZFjcCUPc3704ulaqtXWS6H2Bcc9uz6GckAzEyPQ4+PLw0
	 gSjQ1p94yhctdsZC5AoHgmTdDlnSzVPQgJ5MiwPVcPRarwqDxpnSEcWejy38BY4AmmbTj
	 rQ2Zx9LzTelwP9Czgl261kHxGxCng3R7RPCxFjXQ2o2aO1a7CpWCFaFIpLcqOrSDcUF/T
	 4WPhRtWCenbl2LQ4UOrtWo+Ld5aFEYp1WTLRvhNKMdC5JH9kViR9FzCYecOIT81H4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg7sxAj7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9604C606A31A
	for <linux-xfs@vger.kernel.org>; Sat, 26 Dec 2026 09:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg7sxAj7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4DE1F000D9;
	Sat, 26 Dec 2026 09:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798277499;
	bh=YB0CNVGx8BuDsGpzb2u/2uDX62Kmyts/Gjf44B7PNmY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zg7sxAj7+ISgGcyCkfz8gbY4U7df9YCfJqa2LWED/D38JF+mQQQdr0MlHp3x4NrB6
	 tMBqqcGNnQYCGl5vG/IYwUcN6ZTCBKDMiinnbeFUNBHUwHB2D2bqpWsKG1f1538iBx
	 fm4KWBQyMouA1d4i3yqRxe9AF+NP5umuz3rQsjwomh/Ih3FBXXzubB6kWZvBBUj7xR
	 pbjTCb3raIbN7NyLKlZSDA3SpoLJ91z38QPsHKpTGbGEarqwOs6VFjjg1iFrpfA2Ie
	 WgCEL1H8swM5+I9fATED0gpIDMPvjnvhMAKJHbyY7+1jiVSE+c9otiRz7heho9IYtx
	 ZSvQsmIEJY+0Q==
Message-ID: <sashiko-outbox-288782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] xfs: test XFS_IOC_FSCOUNTS freedata underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261226171938435OtlWVh0ABIN64V_ApQiJt@zte.com.cn>
References: <20261226171938435OtlWVh0ABIN64V_ApQiJt@zte.com.cn>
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
Date: Sat, 26 Dec 2026 09:31:38 +0000

> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>=20
> xfs_ioc_fs_counts() computes freedata as the estimated free block count
> minus the number of blocks unavailable for allocation.  The subtraction
> is performed in unsigned arithmetic and wraps when the free block
> counter drops below the unavailable count, so the ioctl reports a value
> close to 2^64 instead of zero.
>=20
> Add a regression test that creates many small files on a 2 GiB
> filesystem, fills the remaining space, remounts the filesystem to reset
> the per-CPU free block counters, reserves all free space with
> XFS_IOC_SET_RESBLKS, deletes every other small file, and verifies that
> freedata returned by XFS_IOC_FSCOUNTS never exceeds the total number of
> filesystem blocks.  Create the filesystem without reflink, finobt, or
> rmapbt so that remounting it does not reserve per-AG metadata blocks and
> leave per-CPU free block counter deltas stranded across CPUs.
>=20
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226171938435Ot=
lWVh0ABIN64V_ApQiJt@zte.com.cn?part=3D1
