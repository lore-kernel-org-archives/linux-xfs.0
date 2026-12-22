Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937644;
	b=yIDwDM3Wr15WmSr9yh3qt2THnH80TRtVwOg2hRU24drxylW5I0+F/VdI4o2M/pmZX8Er
	 8n1oVmJ1kVm8S7BL7KX08EWmKzV/144TMaccDpUcAVuc8sSaM3NEb2sLzUJ/CBxiTQURT
	 47gC2el1fxLDkIa1ckLH9XHsbFSIPWnziLpBY49MShAlSLIF/eG6tseAF8BbcIUWTg1pT
	 Z+b5NZyOggnTGqbikXK3OBRaxLOk9rqn5IiVL936oWj4NjN5kp8btQqDnd1K96ZAlBMXg
	 Nl3zS2UAmz60YK7j+jR9nuzNlMPkZWYIf2T+v8Vc2rwv4+Yu8+FuqVY/eyO0JhsOlJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GKgHlg/hadehpkUlZknPjHJ7gA3Uu13mltWHCiFJrJo=;
	b=euNf3nmVzuxq+qTwuZbU4YpOraane7f68ZxOCUwnk0CegC2eVt/lqebnAGE7qL5lC4b9
	 pl1xnzjZidZbEbaC2B5OBRA32agkUS1kQeH6flI80y+CQRldBvEuhRNnGDlh9wvDQ43ws
	 lvx08GltD/rRasaepGCBxEiiE7+XaL8WHmKJ5g53cZkpdmE4VnsdhfFhsCE2X8zSffYQA
	 STjCuE3KJqQ7QOWTfHsrotf8buYoLc4hUbXKQJv0vArW8VLvD5TyfNJ/ZJsx2kFEkVnKw
	 XtIGaMvA2PGycdpfxFMpCzge3TEZAB/S87hcRJGgukLfH1VvWbj4QISXDPjFzkVObDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaQOaat1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE8606A333
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 11:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaQOaat1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02BD1F000D9;
	Tue, 22 Dec 2026 11:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937643;
	bh=GKgHlg/hadehpkUlZknPjHJ7gA3Uu13mltWHCiFJrJo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jaQOaat1SqYQR8kAAIUsT0joq2S+5XBI7yNfRyHJRUppERrxYi7nRSQX2UAIj26Rj
	 O3E+IW7H1JwlFC5F6e5IwQB1x/TWChTq4rYk9JsEIPiS5SEsJOW3GjJn6KuMc63Uh9
	 TU/xsjKujSFqyKyeHMKbVYH1NrIPOHXLrdXkkGKwDbwAMdzfCFYh6SBpLSkse4LIWV
	 ygCZ9xi6YsptQnIqvImi8JVKxUn35q5VdJcpTwqSJHIDAxdbPy6IVwzaN2lbSVbQMP
	 fPXexdWNTramLPs893JXnDmIP9LibBfPr7XTCPiU1Vpj01yqP0sMQztgrtc2WsHwhy
	 zIs7UR5A3PgBw==
Message-ID: <sashiko-outbox-284178@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: clamp XFS_IOC_FSCOUNTS freedata to zero
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-xfs@vger.kernel.org
In-Reply-To: <202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn>
References: <202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn>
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
Date: Tue, 22 Dec 2026 11:07:23 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/202612221903222716f=
zZislvUzQS61FY1b0Ze@zte.com.cn?part=3D1
