Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002400;
	b=fEAw69eEfMM78/AWhDxgHbB7BJcYkm45j0RIqZlPdnSdj23JBLl3taeHBILOQl9SgXZB
	 PQERTNRpk9N5JuTCrbxb7MIunExAl079Djp+O8i4G1YVzLJLFZJpve2xp4O7698t1EjDh
	 w/dbYz5YQWxVlISGhI2qLKCygDzFCmBx+PpFrC+9y4/4HauYm3qFUWrldf0R9s+7RaWan
	 ivCdyKrl2S9xGqZW9kZPDr+Zi0SZgyTk7Leq8ahjpi5qhaO0uUc7ZwRSOUZJt5+/Op9MS
	 EB7576quDov9LmXvLAoxzOYRy2AKH5Jh+Jqd//gAIohVXKChwbXws1rn2AUBHopN+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002400;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OYu1IngGWEwmvhn/BkvBnJAdgnibt94kMFmXEZ/G6rc=;
	b=4JVhS7egcg5mTlTJjL/DFiaG8/7crkv4TTuRF0L/VAy4A7e21HjYXnSPnLJfW8EuCEZk
	 pP7MxJ2T7pgAHFTDdFdimXDgLWzWkVELR4u9V8vbQb1i+5nG9DRhsszwWJHZeq/dBrNE2
	 xIj9EULLKl9AYA3S3NxwkJsgIibrtpXk9TOmRMr1AN7Rs63Ap04MXKioKAG3/0f3SoQBQ
	 raivRn4mWAndNbW9XSusTUOv326GP0e/g3AAPdWIG3uO4c0OpkzPqubjeRBds1woDmYnS
	 KeoBcJY+4Lf4+3GaGeFPn0DegerDIBL53dl16dHVqVT4+YZ61+D5jXvoje65fjwBcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4BqUSwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79C2606A31A
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 05:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4BqUSwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EBB31F000D9;
	Wed, 23 Dec 2026 05:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798002400;
	bh=OYu1IngGWEwmvhn/BkvBnJAdgnibt94kMFmXEZ/G6rc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=j4BqUSwO0H/W15qcqBzvw7zAXdrqpVJlKjub+0PLhEwU0R12pk3wJ8lbHQHw8Xges
	 di5X/+NruK/c0ROQo4lxlwh+Fy/94UeFFWvRVBcceqkOagSjzdYa9egcpBRJomm/4A
	 Nbe+RVCfoy9lzbtAIONpGnTQ3H3Mbg3RiuwJk5gkt8QOUeXSkrrz0fJ29KCHZi17Yt
	 Hsj3nJoXz7Rdi+biGL7MGxIe7oIMM96XCm+TbSyfnmdYTWNlajmt8zjlvC5+GOpvYa
	 yZxpUrI4mSXh4xa9iNG4Wim1z1zekkNsWylJB/+eqioq46B/mKRLhn2jfrH2P91FHh
	 1O/csqCea94Jg==
Message-ID: <sashiko-outbox-285556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: skip the left rmap neighbor search when there is
 none
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261223-xfs-rmap-noleft-v1-1-deab5ce6313f@samsung.com>
References: <20261223-xfs-rmap-noleft-v1-1-deab5ce6313f@samsung.com>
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
Date: Wed, 23 Dec 2026 05:06:39 +0000

> From: Daejun Park <daejun7.park@samsung.com>
>=20
> Cloning a fragmented file spends a quarter of its CPU time searching the
> rmapbt for a left neighbor to merge with. The extent map already shows
> whether there is one.
>=20
> When filling a hole, skip the search if there is none. Do this only for
> files created with the current in-core inode. For an inode read from
> disk, repair may have zapped the data fork and left its rmap records
> behind.
>=20
> Median FICLONE time in ms. The source has 1000 written 4KiB extents with
> holes between them. 32 vCPU guest, memory-backed null_blk:
>=20
>                                        before    after
>   1 clone                                9.24     7.02
>   1 clone, 1000 others exist            19.54    14.85
>   100 clones at once                   599.30   468.63
>   1 clone into a file read from disk     9.51     9.44
>=20
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-xfs-rmap-n=
oleft-v1-1-deab5ce6313f@samsung.com?part=3D1
