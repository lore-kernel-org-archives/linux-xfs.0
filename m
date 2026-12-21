Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836748;
	b=kLmTh3Ud33N9qTQBFBsZOgImfgt6GqXbfhjpBcc+1b7/Zz1x1H29BlGLF68tv5ay/1uI
	 9Le/VZ5Z32AeFy3ktsFzZDFkX478H9YyP8+vMv0Unm6RZ7ZSprYtpYS9d71A79o9MA5nn
	 RM/Lm/RjSsYsh0PWRjgJZqEUz5wI7xwmskeCLIEyyLqDsKqjYYEnorIfOt0nQFXx6RHI3
	 z4k041icr5uWTRsHsiLqn+uovX3tNY7MXhQwuWlobiYRT8GyAK/Pow705laZ/3JZSc3BQ
	 RtkGBGjvm+Gv40+aHQ0Xd/hGRHR7ZbmnEgNRceR5wHicR7eVcD/oAjIBkVdQIo844gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836748;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U3a1VG6GfMbmB3cnYMf1EnEr7L3RYaZIilg4hCpOq78=;
	b=GDAoB1zGqb9MGWa4Fa7NXyEDv0D/MSv4tekJ2CY1ZXg2guyjjZzO6VNSdC0rl4LHBRq5
	 f3XPbWEM3bK/6Qz1JIJuNpsZp2KMzlFBmBTmHZTK6bnDm3OJS0qXtP4gQ9rbzdrqwklX1
	 mXFfYin6kTfbaY763ZvvaWkICXFzQZPxJlmeVJY4+FOcWuqEbkwnF5ZvYhD4R/pD0LL5U
	 OfZuV1ovFSLQ6UMb/WLhzER8G69yyam0wMm8liD11hGnWDEb/cG7GH6dzDxUIxeQOA0xK
	 bSF1Ux7jnPKUHnUMD8nO8FXahjWOcLdnNb/taqEp1gVQ51BNCIoKyqzM/6eyyH+xiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEC50mBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D112606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 07:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEC50mBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4520D1F000D9;
	Mon, 21 Dec 2026 07:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836747;
	bh=U3a1VG6GfMbmB3cnYMf1EnEr7L3RYaZIilg4hCpOq78=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SEC50mBglXYS+Tgwv899Nf4h+YeD5XPV/9/0Hk0YoU0CMB64eKNBcWDqkF16/5iak
	 dI/8PxhUwx2BpmWZcLHl34g2GOF6J4+07aABlykIe7n/rRfRDMCpngXr8ph/wZ/GRB
	 XrvzmEOI+LJJUgqZkqAji6EBwzb9eOYMT6H+3Hg5Wm8s0yBmY/X6T7j+m0c/E2Y6dJ
	 +yEcWYbRFjacaxEwjbaUbEJt/ptvuU5TJLEtgu9c6VyqwqAaYQSeH3rdJf7YDHQEam
	 RRBcCEgZpMQ2JIR9RWzi8tCoD/G+Yw8A8AiHZ0Sk6dxL7DA0IIPY84m+YOpMX2Aa+0
	 R0XuSrXR8+xWw==
Message-ID: <sashiko-outbox-281056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] xfs: skip the fsync flush when a later flush has
 completed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-xfs-fsync-flush-seq-v4-2-15a31f3d54ba@samsung.com>
References: <20261221-xfs-fsync-flush-seq-v4-0-15a31f3d54ba@samsung.com>
 <20261221-xfs-fsync-flush-seq-v4-2-15a31f3d54ba@samsung.com>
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
Date: Mon, 21 Dec 2026 07:05:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: cacheline false sharing of flush counters and
  bt_hash.nelems
--

commit 0692dadbcf77e812056060cbff26c15b86266f66
Author: Daejun Park <daejun7.park@samsung.com>

xfs: skip the fsync flush when a later flush has completed

This commit adds per-buftarg submitted and completed flush sequence
counters so xfs_file_fsync() can skip issuing its own cache flush when a
flush submitted after its data writes has already completed.

> diff --git a/fs/xfs/xfs_buf.h b/fs/xfs/xfs_buf.h
> index a4729253b56fd..f961a41f241bf 100644
> --- a/fs/xfs/xfs_buf.h
> +++ b/fs/xfs/xfs_buf.h
> @@ -103,6 +103,17 @@ struct xfs_buftarg {
>  	unsigned int		bt_awu_max;
> =20
>  	struct rhashtable	bt_hash;
> +
> +	/*
> +	 * Cache flush tracking: a flush that takes the next number from
> +	 * xfs_buftarg_flush_start() before it is submitted records it here
> +	 * once it completes without error, keeping the highest number. A
> +	 * completed flush with a number above a sample taken after some
> +	 * writes completed covers those writes. Flushes without a number
> +	 * are not counted.
> +	 */
> +	atomic64_t		bt_flush_submitted;
> +	atomic64_t		bt_flush_completed;
>  };

[Severity: Medium]
Can bt_flush_submitted and bt_flush_completed suffer from cacheline false
sharing with each other and with bt_hash?

Both counters sit on the same cacheline, so atomic64_inc_return() on flush
submission and atomic64_try_cmpxchg() on flush completion invalidate each
other and concurrent xfs_file_fsync() readers across CPUs.

In addition, struct rhashtable ends with lock and atomic_t nelems, which
are updated on every xfs_buf_find_insert() and xfs_buf_kill().  When
bt_hash does not end on a cacheline boundary, buffer cache churn bounces
the cacheline read on every xfs_file_fsync(), even without a write cache.

Putting bt_flush_submitted and bt_flush_completed on separate cachelines
with ____cacheline_aligned_in_smp, as done for l_tail_lsn and ic_refcnt
in fs/xfs/xfs_log_priv.h, would eliminate both sources of false sharing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-xfs-fsync-=
flush-seq-v4-0-15a31f3d54ba@samsung.com?part=3D2
