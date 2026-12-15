Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298122;
	b=mw1fHEFyG8YtwGfV18kpwhjVB6iSaR1L1FKR1MhglYKK4pjcz2tU6vzedXMf0iU36CvJ
	 Ypar4M6a+cAAy7M2GE3+DY+ltZH2AJbh/eIf/bv1DgDx/NToO6KEf4C1jtiI0hXmd4+sk
	 hBr6EQPAHRoRa9G2h28Z+KK5gvo8dDg9q6tnJOA+ufp2uRa/xkkwa5HxhrHw+3bPP0y+Q
	 +F1Wxn+3ufykv28Iu/qZk7IEyNpA08arkU9tZyM0f03Q7qZtGPfsS66J0EL7STtsfiOfr
	 nm8c7KRBV3bx9xGzJ1T9TICzw3PacqO5C8oInxz5yBaloSkM6w/V7gtxy4AEajWjhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a3OxQXOL34IhtMcuvDey0suJwkRRXgj7y+vf0EEMzlg=;
	b=quvXrGDj+OLZ2XA07TFS4joMkp3rMWSOKIspbhuN1jeQHTHZKBL8fByjA5XuGaCBZ2Vd
	 umt31tRL4azeUxI8/ApYe12HG/D59Uq9Y6S1a328fZh6ksbXNTAaXz5yCucvi5/vYJKcv
	 qBrX+tmk2J8W2Qyk9uZhnmw+BWcovh45tdenEKUsh0M4yQzs5skpbe53CD97REDH1IVbu
	 se6o6+dVx+JznQPN0epIrdKlzuKRrIJo7PjHTOMjdbOVtb2oobDsTyOFhjDKMDlYysvvb
	 bCo7C1KZmfYG1ipw1e3a2/ley/UcOBUDbC4xVp2fKMF+IB7WGdw3HotdurgI/1ubJyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icZ3UeNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62A2606A31D;
	Tue, 15 Dec 2026 01:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icZ3UeNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5E11F00936;
	Tue, 15 Dec 2026 01:28:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298121;
	bh=a3OxQXOL34IhtMcuvDey0suJwkRRXgj7y+vf0EEMzlg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=icZ3UeNRISFDWqiTaWId7rKzUUxTtWjdiNu+7jTIIK06soHB4uDUM/JOf0VeTj+7P
	 XWU004EFkQ5iGAJQChoebRmObOdZ9MUGZNiGdQj1WO3TJKqs04ybOc5jmpRBvw14ND
	 JIsPjcX88UAK6z9v2J0y6ed88qvQ9CvV2I5gcUV3bhcQ7HELroXvXb0p465oAUXV7x
	 9+s+2dOcj+ugsiyDSJ7uZqQL7ASQp8RtyFu2VZxJKGBJpkse8JDC6mVjS62vYgEyEI
	 xHHEOEP1HKdsarbpTvGm7vumRM7LDiF8ZbG/Ts5gY1sVisVLAYpZhLDE9A5nSowJiV
	 2bwogxv2cV8lw==
Message-ID: <sashiko-outbox-269777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 01/18] iomap: punch out a run of clean blocks in one
 call
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-1-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-1-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:28:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] iomap: signed loff_t overflow of folio_next_pos() in
  iomap_write_delalloc_ifs_punch()
- [Low] iomap: missing Fixes trailer for 4ce02c679722 on stable bug fix
--

commit 22f21838a1628b72f9a974f5d7c4de367129ebed
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> iomap: punch out a run of clean blocks in one call
>
> iomap_write_delalloc_ifs_punch() calls ->punch() once for every clean
> block of a dirty folio. A file system that reserves delayed allocation
> space in units larger than a block can release a unit only when one call
> covers it whole. ntfs reserves whole clusters and uses 512 byte blocks,
> so with 1 KiB clusters a buffered write into a hole that fails after
> zeroing the first cluster of a 4 KiB folio leaves the other three
> clusters of that folio reserved, and writeback later allocates them.
>
> Pass each range of contiguous clean blocks to ->punch() in one call.
> The clean blocks at the start of a dirty folio join the range that ends
> there, and the clean blocks at the end of the part of the folio being
> scanned are left to the next punch, which also covers what follows
> them: the next folio, the gap to the next cached data, or the range past
> the end of the scan. Otherwise a clean 1 KiB cluster that straddles
> the end of the scan, which stops at the block that holds EOF, still goes
> to ->punch() in two parts and stays reserved. The blocks left over
> are punched after their folio is unlocked, as the range past the end
> of the scan always was. XFS and ext4 punch any range they are given,
> so for them this only means fewer calls.
>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
This fixes a delalloc reservation leak in iomap_write_delalloc_ifs_punch()
and is tagged for stable.  Should this include:

  Fixes: 4ce02c679722 ("iomap: Add per-block dirty state tracking to improv=
e performance")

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

[ ... ]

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
Can folio_next_pos(folio) overflow signed loff_t to LLONG_MIN here?

On 64-bit kernels, filesystems such as XFS set sb->s_maxbytes to
MAX_LFS_FILESIZE (LLONG_MAX), so a file can have a folio ending at 2^63
(for example, a 64 KiB folio at 0x7fffffffffff0000).  For that folio,
folio_next_pos(folio) overflows to LLONG_MIN and min_t(loff_t, ...) sets
range_end to LLONG_MIN instead of end_byte.

range_end - 1 then underflows to LLONG_MAX, making last_blk scan past
end_byte to the end of the folio.  Once a dirty block is found,
*punch_start_byte is clamped to LLONG_MIN, so later ->punch() calls
receive a negative offset and an overflowed length.  On XFS,
xfs_bmap_punch_delalloc_range() then computes start_fsb > end_fsb and
skips punching the clean delalloc blocks, leaking space reservations.

Computing the folio end in unsigned u64 avoids the signed overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D1
