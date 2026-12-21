Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837671;
	b=Pq2WbkGuG7GwXYNiq9sGyt7nxZyVxAWwKbmcZiVlLBG9DLddpNuBgCbrhxcv5QBoj7Dy
	 qDCJ+BvqnpvbovwJcSk6udmatAFjjXmnG2Tjki88iReFQ0T5Y/+wE/cQZlhe6otnH5B20
	 sqRBi1+OI2Yzzq2qv+OTlYequD6pvBtT2QP4Mmm7bpcan1AjfkfBZ9rHux+wNlxZAu8cd
	 ZvYyAVEm45ZsqR5U7YgAiiNZwi6YBM0ApPbDp4RcahkAek5hnnjMdd9wxTZ9rCgfploG7
	 JDMK/fYdCPMbFTC/EKRS54yBnzvYrmtaxJJ8Zw4d8LV7cOI8LgLnW7z/anVVwnySqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837671;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OdbJMJcil74z1ueonqCQuyHY3Hm2lq5PQqxTN9/G8Wk=;
	b=JzuViHiGscBJakb1o39Ph+KPFduMm2JL/kH4kr51ClVjTyGHwcSHoe/zZziKk8XKZYqC
	 +c8xhf8qZDIruRHQSdYJ7NVekFfN1TW2M6cV1EdS+BR7vQ6B+3fcB3h29w/ji12HTo4rs
	 HhCAxp3dikzOE+73gleInHDRnyUk/vOYltUupwArPADmEPwvoM2/CGvehI35FbNHNQlTu
	 wxS63vsKM8qpy1kMwa3R0jyazHRi/oaITi+yAE6cTORY60FjRFmBZiVC3/zH+7l1pUr1R
	 JR/hAku0D6+itmm7zTjZXzXchtItm0ps6/F0VVvb+RWYaIscAh12pFur6weNd0GPXpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h6k/I6mF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED679606A686;
	Mon, 21 Dec 2026 07:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6k/I6mF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788891F000DB;
	Mon, 21 Dec 2026 07:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837670;
	bh=OdbJMJcil74z1ueonqCQuyHY3Hm2lq5PQqxTN9/G8Wk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h6k/I6mF0FBNDSIMXK0eD556zSANOPvS2uDeSrmJ8eS/GanQ5DWQn0vk0PVGAZW5l
	 y9q7Pmr6nw3UE8CGhxDIt5NBNTKM0RrtqOnFrkMLYsoCmT7QiSJu3ze3C4Z/biWSIx
	 xzzgD8MZotKF4X3QgJOUMvJOihyAza/E1Be6UskJAIwTAdGtSRHurOL+QQqlx4sHPG
	 TNvaBpXpxRK6LawEAeGErOEqaxmB8EPZGGUPJuamDqmQOdltUBSrNEc0EZ9M7Xshzp
	 lvhZN+Wn1ApI+2Cfsc0EynbkmsLaTe5dBETO617EC8VV6eUbpO2AZ110qVbhHSJAC6
	 haFnpuBScit0g==
Message-ID: <sashiko-outbox-281085@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 01/20] iomap: punch out a run of clean blocks in one
 call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-1-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-1-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:21:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iomap: signed overflow of folio_next_pos() in
  iomap_write_delalloc_ifs_punch()
--

commit d1a8afb15dfe5bee11663875d5d177eef21be840
Author: Ernest Borowski <ernest.borowski.git@proton.me>

iomap: punch out a run of clean blocks in one call

This commit changes iomap_write_delalloc_ifs_punch() to coalesce
contiguous clean blocks and pass each clean range to the ->punch()
callback in a single call, rather than punching one block at a time.

> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 25915c0f5e1cc..d847b807a4eab 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -1350,33 +1350,38 @@ int iomap_fsverity_write(struct file *file, loff_=
t pos, size_t length,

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
Can folio_next_pos(folio) overflow signed loff_t here and poison
range_end and *punch_start_byte?

On 64-bit kernels, filesystems such as XFS set sb->s_maxbytes to
MAX_LFS_FILESIZE (LLONG_MAX), so folio_next_pos(folio) overflows signed
loff_t to LLONG_MIN for a folio ending at 2^63.  Previously, subtracting
1 before min_t() wrapped LLONG_MIN - 1 back to LLONG_MAX.

Now range_end becomes LLONG_MIN, and range_end - 1 wraps to LLONG_MAX,
so last_blk scans to the end of the folio past end_byte.

Once a dirty block is found, *punch_start_byte is clamped to LLONG_MIN,
so the next dirty block calls punch() with a negative offset and an
overflowed length.  In XFS, xfs_bmap_punch_delalloc_range() then sees
start_fsb > end_fsb and leaks the clean delalloc reservations.

Clamping in unsigned u64 (as iomap_write_delalloc_release() does) avoids
the signed overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D1
