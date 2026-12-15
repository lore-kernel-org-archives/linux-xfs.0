Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337872;
	b=bkElOt+XC8pNk6FFs4q3iLSJffFozrGYl8UeH+aM/J5QDeF3OhtAOj4WNHbEA9wS/zv5
	 X/cjl0TT3dbEHH3Gqm5wdvAlO/BG8yuhKSrdIasenWs+Ld3WXDdOXZnw5hjn7Wd/wNSqB
	 23p/t6gdlGpM/bXuHzV8hlq867swAMJjUJsHXPynAVoQrkjUOeBMQ71aUfie4l44YeNhC
	 aSbgcooB1C2dYFCKPo1/00cNjOuK7jR+5Y/WULS1Z8/wfj/3XoOflCHtsHYoIMsWSGX/U
	 UxMY/Aa7LV5DCXgPiXaiiSpZnfLRaYIczKgcFYFCZs4kGDxCTrZuvJ1+XMae6XSo+kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n9MQvO65kyoCcbm3LsJgtwdAIIQj66KmVaFpVAVAStk=;
	b=AR9V4mkWeShOUNdD2k250DtUwNz/+8W7y0+8Tq3aIU49X9Dm966gyLCXgy6PwFuW9BJI
	 EfLC2geghxamHkUISNCVssJ6D2LmzlMuz/hDrY3CqyOXXo9pqVJPEks91Qc/heqLDrKJa
	 5rEts8aYv39/0IrgR4oMEsSCeBhaUp6wfzdRGh8VK8kM6sugvvbpeJ1T6YJcfbcMW0/Sm
	 FIILKA86KgF8KhAUpRSt+dI+QcwVvn2jcowhxx4/xJqQHzuB7sfEs6otPPqVgcbQgIEKL
	 8y+UkKA/bV2AZLbDXFcpeRPZ4ee33nHDuOfrsBOL0/5SaMOp3GqCk1qsS89TO1PQSVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzjvj7T6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20DD606A321
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 12:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fzjvj7T6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D30F1F01566;
	Tue, 15 Dec 2026 12:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337872;
	bh=n9MQvO65kyoCcbm3LsJgtwdAIIQj66KmVaFpVAVAStk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Fzjvj7T6yylbVIkLBOg+t9KmrfIjn8Tv7IlH81sTdqAXKZvZvWTG5+r1F+UKqe6j5
	 NUbt6l72V54UabnkWkCNL2YoUBoRrrcUDTDXOcEBqn/zFqnS8ChAUGUybItriNoi91
	 xrTNEBqzgu+XWIBrHtN4FGOKS5sFp8IpxXAPwc2bGchfgUJfdKfu5tZQl+EHIjrScu
	 xpREgej6AdAfoa5ozugVhsWMeXOuTJ9uBpFJdcDQrvb/GrpPTZGtT9e/CkvP1Z09ne
	 OrEt+sn1dE30IAyFWQ81DP6ps2IpCg/FRPxofKn4Wg4CJr/bR2whE8v8shTsQT/anB
	 ylc2ezAAzMetQ==
Message-ID: <sashiko-outbox-270594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: clamp XFS_IOC_FSCOUNTS freedata to zero
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn, linux-xfs@vger.kernel.org
In-Reply-To: <20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn>
References: <20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn>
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
Date: Tue, 15 Dec 2026 12:31:11 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215202321957gM=
PzwzHLKudZhnVRvhNPh@zte.com.cn?part=3D1
