Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842162;
	b=j3RLo5FSy8AeGGmsu1BQPr/skHm5jVmrhQMzSgGnk8//+OIWCbaR5oQdRW5O1GiwiG8E
	 DDKtdb0kg+Sx0VIw4B1VxYLo2y7wLmWs60S9GZchDJP0u7w4X1jFF4aqULtblB4FAbm1M
	 8DV1L9px0XXPfDwXdDJ1foD9ZaMz4ykwsdXPAPAjj1RFnjhpo/taGzur96Fr8JXhJsuAw
	 MYaRZ48IvHI8PX1muVW81bO/6YFY/wxD3z+OhYNoo4xlLQOblgNBIL1f9A1AyPhEC3p0o
	 Gkwed/zAPfLemXrLLVcKL8mmR2eHOlgJXaOnVOIAFQyXBcrqIr3KPdsqE4PXONnlAgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GoR/19XOVhkd9DmjITriuCNA5tGyXcbh1gK9+zKue+4=;
	b=KIltGO9m2IiR1dYjvykZ7JWZRmw8RgN9suAvIbnVTTdvqK73gQ26YJ/h7h6gUSG9F6zo
	 XC6hobWAG31HyT6uAeZV+e0I4nxEzXfrSXDwgkX8dC5yj4O0Yo4aUg2i0ZbKdzgUTD/f/
	 KP+V6vor83JLjH8rVDupoHwtw4+c1qioeO9yJO8Ve1gzdigkZLVmrT2q6PIHsyLeBukDT
	 B8dmWh22Q1R865iPtopiFQbwgg+NrrPthIddl4oxnuuVakepgfDz2CnZwCTnnexFQS+HU
	 8JFZck2j2o8CUh9HNTrIv9W4r8HodG2D8xkrkoEHYA37Lg8OF/ayirxsus8xi+1UMgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPFgq+QZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3216C606A337;
	Mon, 21 Dec 2026 08:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPFgq+QZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77D41F00AFA;
	Mon, 21 Dec 2026 08:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842161;
	bh=GoR/19XOVhkd9DmjITriuCNA5tGyXcbh1gK9+zKue+4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CPFgq+QZkBgIx12o9/9aumihInW97ukd1mWLZ9wg6Zg3x7e77bZdhPMyTAjL/IisV
	 lQx7beEWtZA1VFbr+e/4wXHaRGaW6dCDnZ3F0HDJxQJCqjtgXI/SfcOvBx3xBdiXeb
	 Def54k1LC2w8d9CMzd4TiP3JdwcbmwIkA35hRyMuqP7L2ht1AKXdIKpUDZBSGsppvE
	 Vr5j1n9TtHD2c6kOxadb0cx++tUzo6LBBXj5H6/SX6D2mXQsv3ZYpZj8vCvlBMNw00
	 JhugpkXz0HMO5kS502PiqEZ2zYzoc/55BXs1HNXzFg/uGlZ/oQiiCyjFSxOrTKYO6h
	 hfXZjzBt+gPyA==
Message-ID: <sashiko-outbox-281225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 01/21] iomap: punch out a run of clean blocks in one
 call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-1-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-1-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:36:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iomap: signed overflow of folio_next_pos() in
  iomap_write_delalloc_ifs_punch()
--

commit 5ae3c0541b523c6d495b34855ae4b9a34d17c767
Author: Ernest Borowski <ernest.borowski.git@proton.me>

iomap: punch out a run of clean blocks in one call

This commit changes iomap_write_delalloc_ifs_punch() to coalesce
contiguous clean blocks within a dirty folio into a single ->punch()
call, leaving trailing clean blocks to be punched together with what
follows.

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 25915c0f5e1cc..d847b807a4eab 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c

[ ... ]

>  static void iomap_write_delalloc_ifs_punch(struct inode *inode,
> -		struct folio *folio, loff_t start_byte, loff_t end_byte,
> -		struct iomap *iomap, iomap_punch_t punch)
> +		struct folio *folio, loff_t *punch_start_byte, loff_t start_byte,
> +		loff_t end_byte, struct iomap *iomap, iomap_punch_t punch)
>  {
> -	unsigned int first_blk, last_blk;
> -	loff_t last_byte;
>  	u8 blkbits =3D inode->i_blkbits;
> -	struct iomap_folio_state *ifs;
> -
> -	/*
> -	 * When we have per-block dirty tracking, there can be
> -	 * blocks within a folio which are marked uptodate
> -	 * but not dirty. In that case it is necessary to punch
> -	 * out such blocks to avoid leaking any delalloc blocks.
> -	 */
> -	ifs =3D folio->private;
> -	if (!ifs)
> -		return;
> -
> -	last_byte =3D min_t(loff_t, end_byte - 1, folio_next_pos(folio) - 1);
> -	first_blk =3D offset_in_folio(folio, start_byte) >> blkbits;
> -	last_blk =3D offset_in_folio(folio, last_byte) >> blkbits;
> -	while ((first_blk =3D ifs_next_clean_block(folio, first_blk, last_blk))
> -		       <=3D last_blk) {
> -		punch(inode, folio_pos(folio) + (first_blk << blkbits),
> -				1 << blkbits, iomap);
> -		first_blk++;
> +	loff_t range_end =3D min_t(loff_t, end_byte, folio_next_pos(folio));
> +	unsigned int start_blk =3D offset_in_folio(folio, start_byte) >> blkbit=
s;
> +	unsigned int last_blk =3D offset_in_folio(folio, range_end - 1) >> blkb=
its;
> +	unsigned int blk;
> +
> +	while ((blk =3D ifs_next_dirty_block(folio, start_blk, last_blk)) <=3D
> +			last_blk) {
> +		loff_t pos =3D folio_pos(folio) + ((loff_t)blk << blkbits);
> +
> +		if (pos > *punch_start_byte)
> +			punch(inode, *punch_start_byte,
> +			      pos - *punch_start_byte, iomap);
> +		start_blk =3D ifs_next_clean_block(folio, blk + 1, last_blk);
> +		*punch_start_byte =3D min(range_end, folio_pos(folio) +
> +					  ((loff_t)start_blk << blkbits));
>  	}
>  }

[Severity: High]
Can folio_next_pos(folio) overflow signed loff_t here on a folio ending
at 2^63?

On 64-bit kernels, filesystems such as XFS set s_maxbytes to
MAX_LFS_FILESIZE (LLONG_MAX), so a short or faulting buffered write can
hit a folio ending at 2^63 (0x8000000000000000) with sub-folio block
tracking.  For that folio, folio_next_pos(folio) wraps to LLONG_MIN.

Previously, folio_next_pos(folio) - 1 wrapped back to LLONG_MAX and
stayed clamped to end_byte - 1.  Now min_t(loff_t, end_byte,
folio_next_pos(folio)) picks LLONG_MIN, so range_end - 1 wraps to
LLONG_MAX and last_blk extends to the end of the folio past end_byte.

On the first dirty block, *punch_start_byte becomes LLONG_MIN (and
folio_pos(folio) + ((loff_t)start_blk << blkbits) also wraps to
LLONG_MIN at the end of the folio).  A later dirty block in the folio
then calls ->punch() with offset LLONG_MIN and a negative length.

In XFS, xfs_bmap_punch_delalloc_range() converts LLONG_MIN into a
start_fsb past end_fsb and skips releasing the clean delalloc extents,
leaking delayed-allocation reservations.  Computing range_end and the
*punch_start_byte update in u64 avoids the signed overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D1
