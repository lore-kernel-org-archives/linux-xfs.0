Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897665;
	b=xiv1GBYr/PIHjO7ahM1VBtf0y0I4nQoVBGmwVrAIl5GLgyeVPfBN0g9P65+kc6e7Lyib
	 q+Fb9zhs3U3x26nCKFEmJxb4qhFHKRkIGHF5krUVtPBfdariB88t3Coko6X7bIXh2HbM1
	 HfNX7dxeAgptZNdnD0XyJJEaV4GfekuveRNGIpUNvStyj/I168i1sh6HHeU9mQB2JQGn3
	 j2xUjJU7GAVclxA8iAeu+RbSNoI25LU8YuskXotNix4w25ZqqJ+c4Vw1Lxj/8eDAnomK1
	 A21r5gA3vvTiiPc/jhBrutDwbYcGOyfT8KwdHV+bJMlfz6g2uJWN289Ge8j1SKksb7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897665;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W0KIYJzP7PAWdQ+E7HGl0MLeYwCe0W45oLji0A6X9fo=;
	b=jr2VmdtMm36Cp9C1ChdCVrzI9kfgk35/zg+dRPDx2HHmi4UDbObtG3qKnThS+OjnHdVO
	 f3InrPd0KE606epNbkYSvChds6SJT6cbJJJrVfwrlGKfWzGYsZHxK0bfZEc1UZEtoD+qg
	 9FxX3AIHRyYRf4v3ciy2mFCUughrZ0F7Z8QA3bepM+cTN1wOx2n7k08YDScRzxYDgfs6F
	 xIWw3Je5sWtqAXY0mbJLL+XCPV1N288l4kDaN5TWwSQLG46SIiz2TuMLdOn9BnQ2P7Tcn
	 sL7R4KZ7TFtVVtF7aHtgVRqDajOByKVjccicOlPErsfkB062OWu8hW0wYbJpYXQKaKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgQA7tOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C487B606A31A;
	Tue, 22 Dec 2026 00:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgQA7tOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2C51F000D9;
	Tue, 22 Dec 2026 00:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897665;
	bh=W0KIYJzP7PAWdQ+E7HGl0MLeYwCe0W45oLji0A6X9fo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LgQA7tOWM6jBcztXoOO54fLR+F8P8qoIYj5kXX9jy9f7D0GJPla0CQjurBVLOl5qI
	 8QrJ+Udvq7nx3V/ZTSVtx/hUYGv3iREORpXfG7nBPDUlI7mSeRbx0S/XuMZAfD2xGA
	 Tp7RePk0U9k4KBqZ/usrHAIzgqWOMLRNL9670vzvn7gL7FHwwMCr/WP/29704cRATy
	 UJ82KPnD50TKoa5IXcCjHV3XlTB/EetgrVSxqQb7zp7yrlTaO/f2sZgwB8HApmuCtP
	 ggqOhOZoYeKSm9wz25YpLIfLqrknoI3c6B3ZOTKP4i9NFCE6ZQ4P+VL9yPMX4+gSxu
	 JP7rFO4Sxan+A==
Message-ID: <sashiko-outbox-283502@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 27/27] xfs: enable ro-compat fs-verity
 flag
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-28-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-28-aalbersh@kernel.org>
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
Date: Tue, 22 Dec 2026 00:01:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] xfs: TOCTOU race in xfs_vm_read_folio() causes slab OOB write
  with fs-verity
--

commit c67400c3108052bc31813089013d167cf1cc1506
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: enable ro-compat fs-verity flag

This commit adds XFS_SB_FEAT_RO_COMPAT_VERITY (guarded by CONFIG_FS_VERITY)
to XFS_SB_FEAT_RO_COMPAT_ALL, enabling read-write mounts of fs-verity XFS
filesystems and activating fs-verity support.

> diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
> index 1e017f4e328c4..a94e20c2a7905 100644
> --- a/fs/xfs/libxfs/xfs_format.h
> +++ b/fs/xfs/libxfs/xfs_format.h
> @@ -375,11 +375,23 @@ xfs_sb_has_compat_feature(
>  #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
>  #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
>  #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
> +
> +/*
> + * Kernels built without fs-verity support don't know how to work with
> + * fs-verity inodes, so don't claim the feature is supported.
> + */
> +#ifdef CONFIG_FS_VERITY
> +# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
> +#else
> +# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
> +#endif
> +
>  #define XFS_SB_FEAT_RO_COMPAT_ALL \
>  		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
>  		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
> -		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
> -		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
> +		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
> +		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
> +		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)

[Severity: High]
Can enabling fs-verity here expose a race in xfs_vm_read_folio() that
causes an out-of-bounds slab write on integrity-capable block devices?

xfs_fsverity_end_enable() only holds XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXCL
(mapping->invalidate_lock) while setting S_VERITY.  Callers such as
uprobes (__copy_insn() -> read_mapping_page()) invoke xfs_vm_read_folio()
without either lock, so a read can straddle S_VERITY activation:

CPU0 (FS_IOC_ENABLE_VERITY)     CPU1 (uprobe_mmap)
enable_verity()
  fsverity_set_info(vi)
                                __copy_insn() -> read_mapping_page()
                                  xfs_vm_read_folio()
                                    xfs_get_iomap_read_ops()
                                      /* !S_VERITY -> xfs_iomap_read_ops */
  xfs_fsverity_end_enable()
    xfs_ilock(MMAPLOCK_EXCL)
    inode_set_flags(S_VERITY)
    xfs_iunlock(MMAPLOCK_EXCL)
                                    iomap_read_folio()
                                      ctx->vi =3D fsverity_get_info(...)
                                      /* bio from iomap_ioend_bioset */
                                      xfs_bio_submit_read()
                                        xfs_ioend_submit_read()
                                          INIT_WORK(&fsv_ioend->work, ...)
                                            <-- slab out-of-bounds write

When bdev_has_integrity_csum() is true, xfs_get_iomap_read_ops() returns
xfs_iomap_read_ops, which allocates bios from iomap_ioend_bioset (without
the leading struct work_struct of struct xfs_fsverity_ioend) while sharing
xfs_bio_submit_read().

Because xfs_ioend_submit_read() only checks vi and offset,
xfs_fsverity_ioend_from_ioend() backs up sizeof(struct work_struct) bytes
before the slab object.  INIT_WORK() then writes out of bounds into
adjacent slab memory, and xfs_end_io_read() enqueues that work_struct.

On devices without integrity checksums, the same race selects
iomap_bio_read_ops, causing iomap_read_folio() to call fsverity_readahead()
without mapping->invalidate_lock and insert an unverified folio into an
S_VERITY inode's page cache.

Keeping ctx.ops selection consistent with ctx.vi (or checking that the bio
came from xfs_fsverity_bioset in xfs_ioend_submit_read()) would prevent the
out-of-bounds write.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D27
