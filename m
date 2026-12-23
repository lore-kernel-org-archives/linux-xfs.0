Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006864;
	b=vHLNjAV0OhDgVKpzH6ntONEwpV7PqFpvCkNBUFU0GTzoOS546T8gc6iIkzUjXxcCxZdo
	 3eHhUT9izK7SlSi0i2mtN/PS5uKv0t4Z+YWEMCR71zbFnol8Kq5SLdtNfAsh11cS0bjDs
	 VKjTZkzEgcEZcEjC/ukXiqeRU+YN2qy+tbLLpb/wFhlfDiAxhddYeUdPFcbjmyCx4UrXA
	 5esnhXYTI4dnyjNMxjD7ehtTO6oZ3ee/m4CEXRZrz+x8DqKB4DtSiHFj7TbXgm/5KHgb9
	 r5mT2rOois5AQbK245ytDWpGeoe/70IlOxNWG3NQkxi8CNlry8ig3dTu5rYFkn0ZHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006864;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T1O0559nPSKzp+mqB2QUVT4XIAqtmL2KLB8xPbbFvyk=;
	b=tXrboGz+0G0YnALZg93jKric26LLb2dnYno+mOdSkKAqJKUpxHD8+8UZ/ndgWAE+Dp7z
	 xBqX5da+eLaPc/IfSXEDQDAbmgnkeCmyhfT5ahbH8CQqMribk5RJ0zgOHiyHmVyRaaR/u
	 jnat3/MVutcmFKOQ9pPf7wbx0lDKEO7HMV9PT/a1bzytkHch2xb4Nb6I1yuAQPawFvLkc
	 hvObw/RX9qcbTsb5NBtiWIfbnuoBe1anFcTH3Axbe7SUBz8Jpj9EHEjrVFsJ/rDTe1j1O
	 M7htWO64BdnHjWjPIYXb2WvQMPMGEYqj7x9KkeEkx5perTVYd6EqZY3hgTJeKXm5xkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFFypLzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E230606A31A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 06:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFFypLzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 812CE1F000D9;
	Wed, 23 Dec 2026 06:21:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006863;
	bh=T1O0559nPSKzp+mqB2QUVT4XIAqtmL2KLB8xPbbFvyk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=KFFypLzY07xyy4slqR//jmbpx6Yf8lAJa0dAK6mn0BxeAOSDJoDPULxMBx2MMNZQ5
	 mAn2SmdLPrthHUfHub64xMfy89Iog/PZYFObAacGW/KcvJCotb4wdxa9mSzcPaveIc
	 Bop7fST4OBKiFJwZbnEryoIPc6hMI1l0RTjT1rs4I8Q4ohUF1y14jbqlpE3WMlHcRN
	 F8We2uwJulPp8tDm9pGjKrwbpI3Ih4rXa0OSRc4gG5Dq5iw7uTHuuMhhpp6Vm8KfLh
	 dvwcUOOCYzVI0p7NSmIPHQYqBhwduAi69WE2epWZITOSchh2TfGZ1k5yv2thyCXf34
	 zzDgcKnJOKgOg==
Message-ID: <sashiko-outbox-285640@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] xfs: clamp XFS_IOC_FSCOUNTS freedata to zero
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-xfs@vger.kernel.org
In-Reply-To: <20261223141232579IpZHx6B3Op-yLDoczk6k1@zte.com.cn>
References: <20261223141232579IpZHx6B3Op-yLDoczk6k1@zte.com.cn>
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
Date: Wed, 23 Dec 2026 06:21:03 +0000

> From: Shao Mingyin <shao.mingyin@zte.com.cn>
>=20
> xfs_ioc_fs_counts() computes freedata as the estimated free block count
> minus the number of blocks that are unavailable for allocation.
> xfs_estimate_freecounter() returns a signed value, but
> xfs_freecounter_unavailable() returns uint64_t, so the subtraction is
> performed in unsigned arithmetic and wraps around when the free block
> counter is below the unavailable count.  The ioctl then reports a
> freedata close to 2^64 instead of zero.
>=20
> A filesystem can get into that state when the administrator reserves the
> free space: XFS_IOC_SET_RESBLKS sets a reservation larger than the
> available free blocks, leaving the free block counter at the unavailable
> count.  Freed blocks then refill the reserve instead of the free block
> counter, and subsequent freespace btree growth increases the unavailable
> [ ... ]
> equivalent clamp.
>=20
> Fixes: 85bcfa26f9a3 ("xfs: don't report reserved bnobt space as available=
")
> Cc: stable@vger.kernel.org # v5.18+
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223141232579Ip=
ZHx6B3Op-yLDoczk6k1@zte.com.cn?part=3D1
