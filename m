Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901086;
	b=30Z0S8VHlhMY0VHJhvwwzYQLlstb0Gv5+HCF6CHvaEODvNLUo0YLN3dRTyha4OkWncq/
	 f7U/08524kGNP1CW8FKUPQKDg3MFtrMrCUvpw/fbgjo5mH/GMsEBNckL2T7EijZF8hKrm
	 h4aTYXQIXYOCni2hPlsoQkk189GZzyas8am7TqD8lpdt54FZOVXUyJUS0YOTcELgpsHUn
	 ABzhQdFeo9Za4r6le5ZZiGLT/LbpTuaLUaYe0KJz7d5MCuc0/Nh6t5tBJnr2ynyv9G95v
	 rcok8NJxiZRR202TZfkT6/cH/eolzkczkPxqXMZIe7H6BuOfCCnwqY7FGDE4wgr8ehQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sM8n0rLRsCbh015L9/xpOHEH3w9jyBIef27kEXlvWB4=;
	b=WjQ6affEWZ47G209rx2NtKB5qj+kVll27VGBSpY3vl20/Z/V/4K2e0/leilS8WhNOgkj
	 p9p9fcNKDwS3jrjiHr+j6NGC26PtC+My2Az7k96AlDmaX8VPh7VfUVyJUUhl4jp5bBud5
	 vNrNsoQZIHq47gAtvuutBwVJ+IW14kwJYmprqKcpoD2r2G//hYU4jtSn0Max3jMnTv/6z
	 NmSX+B7iGfawk8nkFp+rRBa0kf1pGLhZMjaBiKckSkaH42WxhUxMxJ8a3o/jrenL8soDs
	 2xVs/PA967HXw5AZPe8p3MxPepMl4LnwYbUEYcfFre6F0oYuFOqVNvTvDpVBFD9fDKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIo0AmtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E83606A333;
	Tue, 22 Dec 2026 00:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VIo0AmtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92AFB1F000D9;
	Tue, 22 Dec 2026 00:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797901085;
	bh=sM8n0rLRsCbh015L9/xpOHEH3w9jyBIef27kEXlvWB4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VIo0AmtSm+YTRL44rkTgocOVuG+HUq6wMExJ/u8H4D9BIvQKE0cIm4TcKwT1xSaW/
	 Dz9jKoJmz7cmO2J609VXL5vOFdPbHB0l+PdFmSU4owRugb1pFd5JiEHl7Xx/wo7vtz
	 0nl4utzUiBlIlPBTrk7o9z2JrB77wHHB0gSugjb18bUZRxYLGTsyNlsyZqVkQKmbS4
	 N7rK3zkToPD7EzQGBx3ieGNKCf754AY9FpmQjZTzE+3sI34gsyHHDdUOtHsmx0zE/L
	 hyW0OQZBbuO8GIHMgRWBxV9F9L4VxfyrTv1LUnWCiGS7CMpz1YqDpW9C/HOjf6vVGR
	 Ad0RLiXxXs0vw==
Message-ID: <sashiko-outbox-283587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 21/22] ntfs: zero the clusters fallocate() adds
 before the runlist shows them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-21-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-21-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:58:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_fallocate() holds locks across 16 MiB
  synchronous zeroing
- [Medium] ntfs: 16 MiB chunking in ntfs_attr_fallocate() amplifies I/O
  and metadata work
--

commit 37f1df81147866799b70fe77fa406356f1771002
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the clusters fallocate() adds before the runlist shows them

This patch changes ntfs_attr_fallocate() to pass zero_new=3Dtrue to
ntfs_attr_map_cluster() so clusters allocated for holes below
initialized_size are zeroed before being merged into the runlist.  It
also limits each allocation step to 16 MiB while mrec_lock and the
runlist lock are held.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index dc258790fe0bb..26429b690ffb6 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6316,6 +6316,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff=
_t start, loff_t byte_len, bo
>  	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
>  	s64 lcn, alloc_cnt;
>  	s64 rl_lcn, rl_length, rl_vcn;
> +	s64 zero_max =3D max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
>  	int err =3D 0;
>  	struct runlist_element *rl;
>  	bool balloc;

[Severity: Medium]
Can capping each step to 16 MiB degrade fallocate() throughput and scale
poorly when filling a large contiguous hole below initialized_size?

Splitting a large hole into 16 MiB calls to ntfs_attr_map_cluster()
forces a synchronous block-queue drain in blkdev_issue_zeroout() and
re-acquires vol->lcnbmp_lock every 16 MiB, letting concurrent allocators
fragment what was previously a single contiguous allocation.

Each step also duplicates the entire runlist via kmemdup() in
ntfs_attr_map_cluster().  When volume free space is at or below 5
percent, update_mp is forced true and ntfs_attr_update_mapping_pairs_locked=
()
rewrites the full on-disk mapping pairs from VCN 0 every 16 MiB.

[ ... ]

> @@ -6426,22 +6429,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, lo=
ff_t start, loff_t byte_len, bo
>  						NTFS_INODE_MUTEX_NORMAL);
>  				down_write(&ni->runlist.lock);
>  				err =3D ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
> -							    try_alloc_cnt, &balloc, false, false,
> -							    false);
> +							    min(try_alloc_cnt, zero_max),
> +							    &balloc, false, false, true);
>  				up_write(&ni->runlist.lock);
>  				mutex_unlock(&base_ni->mrec_lock);
>  				if (err)
>  					goto out;
> =20
> -				if (balloc) {
> -					err =3D ntfs_dio_zero_range(VFS_I(ni),
> -								  lcn << vol->cluster_size_bits,
> -								  alloc_cnt <<
> -								  vol->cluster_size_bits);
> -					if (err)
> -						goto out;
> -				}

[Severity: Medium]
Does passing zero_new=3Dtrue here stall concurrent writeback and metadata
paths by holding base_ni->mrec_lock and ni->runlist.lock across 16 MiB
of synchronous disk zeroing?

ntfs_attr_map_cluster() runs ntfs_dio_zero_range() with both locks held.
Unlike writeback, where ntfs_writeback_cluster_end() clamps zeroed
mappings to a single cluster, this holds the locks for a full 16 MiB
BLKDEV_ZERO_NOUNMAP write.

Paths that do not take inode_lock block on these locks for the whole I/O,
including bdi writeback in __ntfs_write_inode() (stalling the shared
flusher), ntfs_fiemap(), ntfs_xattr_get(), and base-file or sibling
named-stream operations sharing base_ni->mrec_lock.

Since ntfs_cluster_alloc() already marks the new clusters busy in $Bitmap
before returning them, could the zeroing run after dropping both locks,
reacquiring them only to merge the runlist or free the clusters on error?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D21
