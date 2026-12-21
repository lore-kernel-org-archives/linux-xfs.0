Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888744;
	b=thnLq5y7gRp3lDj31a/48Xa6qI932g4kBH3nlMmohc5vSLRhSdrwRP/KPA00p8YVbuL9
	 PkwKVrKkRVtbboyow4ahojdXs+9kCWTVeMMT8MkYPc6DRD3pjuHvqkkpImdjpNPIxzGXe
	 NiEL4fdT9CGCd/ai038fvoeiVNWmU0G6ew0iRk1bUJ1ppAqyW58QhKZpyQwPJ53r10oEA
	 P6Ze6e29h6nakS+xhBM8js+WWF8/xnkkNrKVgMCqf0jC0C3spoTbbW+Pm7EDb+H9eAPed
	 26CdBdO1fmWLVaVY3cdRrzuP07wF8bp7Non86Mllwz0MKfRkFBYbdNgrZN+j2M5+kvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OGroVjuyYut9HXaN3NwSe6MeHvNmNhopQVJpHTZIwKs=;
	b=JI8NQPOCSwgLeqcE8z7lOhGEjPrTaPcLLXrTSFHR73008iUZBhgntYl3ZPg9Jm/d4bBM
	 kaZFH88C1OX8+q94j7GrlsuXi26lfBrZB3en6E5W6URrJrvw06H/6aj/w4Gftikvkajxh
	 pLe/osescxKlII6EvC8JxLY/rTq1z+IbCuaSIvhMToXCr6i76RzQDHn6X5mNCFCJs5ErC
	 GXeA3cX3xGe82HeK4OZmA38cDZpoWuBpcKcLyNIqK2nhfc1msxpbZCR/Zq6BG+cqwodbf
	 LQSA0S1k8Y7dBkgXSksn9exgNDKmLSV3wWdrw9wBWv5DUFbnAl38jOnlns/4z8jr+rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONsmZLcf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E88606A31A;
	Mon, 21 Dec 2026 21:32:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONsmZLcf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3486E1F000D9;
	Mon, 21 Dec 2026 21:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888744;
	bh=OGroVjuyYut9HXaN3NwSe6MeHvNmNhopQVJpHTZIwKs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ONsmZLcfTQHYBHNbAAtlKw5IUVkNacBDY4vkebgMHltBqRCrvjRfMvTu1FtnY3ulr
	 6uIc8XOGhQPQx+2BmOUvvKcAQHbTF1DKyGAVPChAl1hiBZhVCNuaY42whl0pIyHN0W
	 LGY1eRqComjG5HfgWQriuTUN4jTPC0/uiSjPHr9uqydDwfW8Tzf1GZT343fbrmTc/R
	 CvBuJvAswe4DRATeAHtu+zQediVTNEtslhlbZIZyKTjU+fJhlwMvVlgRgUZPOlHCz2
	 itssuXIOnmDvQDnyF+922JwZrtueKEt7bEQPRfhqDjphl3tfJZRFmDAAqigU2iMmxW
	 4Syt9EZW2dQZg==
Message-ID: <sashiko-outbox-283348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 15/27] xfs: don't report dio_mem_align
 and dio_offset_align for fsverity files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-16-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-16-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 21:32:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs: xfs_ioc_dioinfo() returns success with zero dioattr on
  fsverity files
- [Low] xfs: lockless verity flag check ordering race in
  xfs_report_dioalign()
- [Low] xfs: atomic write helpers do not exclude fsverity inodes
--

commit 05c08604938091b56fcf883702afae96ba64b621
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: don't report dio_mem_align and dio_offset_align for fsverity files

This commit updates xfs_report_dioalign() to return zero alignment values f=
or
fsverity and verity-building inodes to indicate that direct I/O is not
supported.

> diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
> index 362afa4c33d99..3d3ed311a16fe 100644
> --- a/fs/xfs/xfs_iops.c
> +++ b/fs/xfs/xfs_iops.c

[ ... ]

> @@ -579,6 +580,18 @@ xfs_report_dioalign(
>  	struct block_device	*bdev =3D target->bt_bdev;
> =20
>  	stat->result_mask |=3D STATX_DIOALIGN | STATX_DIO_READ_ALIGN;
> +
> +	/*
> +	 * The STATX_DIOALIGN | STATX_DIO_READ_ALIGN flags are used to
> +	 * explicitly report if DIO is supported or not. They can not indicate
> +	 * that fallback to the buffered IO is used for fsverity.
> +	 *
> +	 * Return zero alignment values which also mean that DIO is not
> +	 * supported on this file, see statx(2).
> +	 */
> +	if (fsverity_active(VFS_I(ip)) || fsverity_is_building(VFS_I(ip)))
> +		return;

[Severity: Medium]
Does returning zero alignment values here break XFS_IOC_DIOINFO on fsverity
files?

xfs_ioc_dioinfo() calls vfs_getattr(..., STATX_DIOALIGN, 0) and uses the
returned alignments without checking for zero:

fs/xfs/xfs_ioctl.c:xfs_ioc_dioinfo() {
	...
	da.d_mem =3D roundup(st.dio_mem_align, sizeof(void *));
	da.d_miniosz =3D st.dio_offset_align;
	da.d_maxiosz =3D INT_MAX & ~(da.d_miniosz - 1);
	...
}

When both fields are zero, d_mem and d_miniosz become 0 and
(da.d_miniosz - 1) underflows to ~0U, leaving d_maxiosz at 0 as well.  The
ioctl then returns 0 with an all-zero struct dioattr, causing callers to fa=
il
posix_memalign() with EINVAL or hit SIGFPE when dividing by d_miniosz.

Should xfs_ioc_dioinfo() return an error such as -EINVAL or -EOPNOTSUPP when
dio_mem_align or dio_offset_align is zero?

[Severity: Low]
Can a concurrent statx() miss both verity flags during the handoff at the e=
nd
of FS_IOC_ENABLE_VERITY?

xfs_vn_getattr() calls xfs_report_dioalign() without i_rwsem or i_lock, and
fsverity_active() has no memory barrier when IS_VERITY() is false.  In
fs/verity/enable.c:enable_verity(), end_enable_verity() sets S_VERITY before
I_VERITY_BUILDING is cleared, so checking the flags in the same order allow=
s:

CPU0 (enable_verity)               CPU1 (xfs_report_dioalign)
                                   fsverity_active() -> false (S_VERITY=3D0)
end_enable_verity()
  sets S_VERITY
spin_lock(&inode->i_lock)
inode_state_clear(I_VERITY_BUILDING)
spin_unlock(&inode->i_lock)
                                   fsverity_is_building() -> false
                                     <-- reports non-zero DIO alignments

CPU1 then reports non-zero DIO alignments for an inode that transitioned
directly from verity-building to verity-active.  Checking
fsverity_is_building(), then smp_rmb(), then fsverity_active() avoids this
window.

[Severity: Low]
Should xfs_inode_can_hw_atomic_write() and xfs_inode_can_sw_atomic_write() =
in
fs/xfs/xfs_inode.h also exclude fsverity inodes?

Right after xfs_report_dioalign(), xfs_vn_getattr() calls
xfs_report_atomic_write(), and xfs_file_open() sets FMODE_CAN_ATOMIC_WRITE
when xfs_get_atomic_write_min() is non-zero.  Because both atomic-write
helpers only check IS_DAX(), statx() on an fsverity file reports zero DIO
alignments alongside STATX_ATTR_WRITE_ATOMIC and non-zero atomic write limi=
ts.

ext4 already excludes fsverity inodes from atomic write reporting via
ext4_dio_alignment() as of commit a7fd013d368a ("ext4: reject atomic writes=
 on
inodes that can't do direct I/O").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D15
