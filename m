Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842771;
	b=PGiz84Hhh0LDDI8XXwNGDL5lFORHQ+BDHJunvSZzGI9zH/OpVLAsgRpYr+xp5NqwLrHK
	 2neRWStZX/O49/NgfDxzC5XgmvyTX8iliuQQlCPdbBv6+zgD0TbSGs3XBELaQU9v8ujIY
	 +y+F9f6zpAe4+iiuoXtgXbojTJy3CXldM6cBwdfg5RH247v8+t9ygfmulXtTT0I//MD/p
	 XGA68zelHQdMVgp9w3HWf3AeNpJfCYARsW5LpcKEW6/lqtjZJMGfYjuXvF3i3BRQPbLBU
	 bE6oMp2VUZHEKGUesmeXlyn7/nz2tinVnLW45qLPCdDWJ1L3wpXicR6/xE9z+L9cNsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/GVaRq+gBWGWH9EOmcINIaWQaauzTBa9p+fgSUzT4Cc=;
	b=oziXdWE8r9lpX3nJuzeEe7WDv626D4+E06WAkuM+mHPvG5mb2+dBlz5AjySSQ35fIni3
	 AqbXT9aJjzjlrItWxAUHQYPpYl0FXAchuhNjUs/UxK6VvF4AR3ecMSK5UoAzJi/EBxF2p
	 1yb6R2G90Jt5LwzMzTRgVX99LQgL2fWDPnGWPgnr82XIrFWXVcZ/wq/WWiKpRXLThq8Ug
	 aI4csB9kA9xj4sAsQIVJqaKKAFo89sz9vLvJeV27AxyWzTk8ctKkxylN2oSMmyoxeEjGn
	 6R3m3sTlzyuPISxbR9ofY0AHsg9lxk13A0IsZioPMG1wbZsTzWbs7J/QtsadoEOuWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQJ5eMFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97945606A31A;
	Mon, 21 Dec 2026 08:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQJ5eMFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5856B1F000D9;
	Mon, 21 Dec 2026 08:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842771;
	bh=/GVaRq+gBWGWH9EOmcINIaWQaauzTBa9p+fgSUzT4Cc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OQJ5eMFgciOgGCcH93u39zzqdHpQky03kxLgaYCbpvda4HUVhYvzFAMFR/RUqUeL6
	 f9dizpcX1Wd4PKa02F4B/VJQ4xoCVEGPJb109FWcxlTe1beDCijisDsUxgRI7I0BLZ
	 YUoSrEizlI3Q31A7NM3a+I2yf2fqoaaklFEq+lWCUEaikpfSUZoYlKwF0FzE4CFnRL
	 OIVbiZaIYcaVOdDt3DOWUDg1XmX/EgbaEQzhMl4fLrJfQoYLluw5gU5giRn96f0ZCR
	 nDbm/Hpgfa8sFRGCZhtnYveNv3MEEnni6eA6+8F4ixexi6S3qoVTa6bEu1EoBk7NZI
	 GDaLoVGBHwCEg==
Message-ID: <sashiko-outbox-281261@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 13/21] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-13-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-13-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:46:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock during zeroout
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite() faults
--

commit d15673761bba646a9cd8e7a8912762d3ede3c9c8
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This commit moves disk zeroing of newly allocated partial-cluster write
faults into ntfs_attr_map_cluster(), before the new clusters are merged
into the runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 06e5c79de57ac..7451757e47b0a 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5738,6 +5738,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
64 vcn_start, s64 *lcn_start,
>  	WARN_ON(rlc->vcn !=3D vcn);
>  	lcn =3D rlc->lcn;
>  	clu_count =3D rlc->length;
> +	/*
> +	 * Zero the clusters before the runlist shows them: from then on
> +	 * readers map them, and they must not see what the clusters held
> +	 * before.
> +	 */
> +	if (zero_new) {
> +		err =3D ntfs_dio_zero_range(VFS_I(ni),
> +					  ntfs_cluster_to_bytes(vol, lcn),
> +					  ntfs_cluster_to_bytes(vol, clu_count));

[Severity: Medium]
Does calling ntfs_dio_zero_range() here hold base_ni->mrec_lock and
exclusive ni->runlist.lock across synchronous disk I/O?

ntfs_dio_zero_range() runs uninterruptible blkdev_issue_zeroout(), whereas
ntfs_write_da_iomap_begin_non_resident() previously dropped both locks
before zeroing.  Concurrent reads on the same inode now stall on
ni->runlist.lock, and metadata updates contend on mrec_lock.

Since rlc is already allocated in the LCN bitmap and has not been merged
into ni->runlist yet, can the zeroing run without holding these locks
across the block I/O?

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 693c275f6d3d4..95806b76316e0 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -649,10 +649,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
> =20
>  	update_mp =3D ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLA=
GS_MKWRITE) ||
>  			NInoAttr(ni) || ni->mft_no < FILE_first_user;
> +	/*
> +	 * A write fault into a hole dirties only the faulting folio: the rest
> +	 * of a cluster that the folio does not cover has to be zeroed on disk
> +	 * before other readers can map the cluster.
> +	 */
> +	zero_new =3D ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> +		   (offset | length) & vol->cluster_size_mask;
>  	down_write(&ni->runlist.lock);
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
> -			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
> +			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);
>  	if (err)

[Severity: Medium]
Does checking (offset | length) & vol->cluster_size_mask trigger
unnecessary synchronous zeroing on every unaligned-EOF write fault?

iomap_page_mkwrite() passes the EOF-clamped length from
folio_mkwrite_check_truncate(), so any non-cluster-aligned i_size sets
zero_new even when vol->cluster_size <=3D PAGE_SIZE and the faulting folio
already covers every allocated cluster.

On default 4 KiB cluster volumes, this adds synchronous
blkdev_issue_zeroout() writes under mrec_lock and runlist.lock on every
unaligned-EOF fault where none were issued before.

When vol->cluster_size < PAGE_SIZE, ntfs_attr_map_cluster() also zeroes
interior clusters wholly covered by the folio.  When
vol->cluster_size > PAGE_SIZE, an EOF fault at cluster offset 0 zeroes
past ni->initialized_size where readers already see IOMAP_UNWRITTEN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D13
