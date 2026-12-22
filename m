Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959401;
	b=JjSHQzl8ONbbXk0UAu8sE1NTrt6OYc6pCHIXVKX6ImllLMWKTbyg73HxeQbNXWVbLNza
	 Qg1AF0rGP2pID9Zt0uoMMWd+BGTw3tc2mE/gEK2+JHgU7teHUco4vixCwUA9Hx5hfU1eR
	 mlc/R0QJQTrW+umCSW77rlvBZ/LsM4bHLeal6BrTvivDgGE4hV3/liwn6iFAxE4cj6FO3
	 c5zHbdx2bTcaaZ/5pfDac0b6DwghMQldnJm+xXb6tJROSiqVuPdgQD19Rfxjady4KHg5z
	 vnjbsoWkJP6KQbBdcJoaIi0UJr2bgtMWL5kUwrxe6YzKWY2rdR+mI9toTchRDWvYkSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959401;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/jWPvmAWTScy/iLDjq7xJas3w2ho7dQQ0YVOdJZ2gBQ=;
	b=477k+o3QF27YUPmy7akswOlqJ/Bg0xbcBXmLKp4iZ7IJ5vcrNaTGS2OgaeAolDjVXFLk
	 +vC4zMZly6ZfNP4HTz6bv+cWNxzY/DPsw+lku93zrufHaNSxZ2TsTIwWCpq5zn98s7IeJ
	 03hNZ0tIF/Vno4HyoMvhn0uhK3p28Lx9R6vjhgq+dgOam+zKwl9VmkBmEvbkohO6HnfHm
	 J3nMxeb+ZlhfOcrNcfzuq7cPoyJFGiKfrOvrD2MSu+4NIYkw1osKEAZ7dFwMJU25jqcyO
	 6E03VVZOr8mIpmsN2y9a0KuB2q2A7VZ/foGF0QRgao842gvVfp7bbhnz+W6jkbC64GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSEYZKoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E538606A334;
	Tue, 22 Dec 2026 17:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gSEYZKoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D0A1F000D9;
	Tue, 22 Dec 2026 17:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959401;
	bh=/jWPvmAWTScy/iLDjq7xJas3w2ho7dQQ0YVOdJZ2gBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gSEYZKojoC6o7d4+1Vxii4JNn7ZDSGBEW5D3vVbPfS+QYFR5fh4CAIqARDtwq5LSS
	 6a+iS9htqc7VQQPxzU4vkflcU0UWu/1SdwcM19MPx5hd1R1hjdiADfx8C5w7S91woV
	 f41HpcgjlaDhDoNahkhX5JpR+iHTst0Is4dVb1udWktAFz7zvSvJkhabKZZ7XFsmhN
	 4N8j9ZM8DTvOitQyrEH5vgBSiXsjfjBDe72lQRMfGuRjRkWXb+yDImwkeR977Rp+PU
	 mZ0tD05/DK67iLzZjUDbQNXicReewExuF26eKdeLTKSFmqPZB+aG4Q4MlpbfhdVgp8
	 N4r7cbhgvwrMA==
Message-ID: <sashiko-outbox-284686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 10/23] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-10-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-10-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:09:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: over-broad invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit 048697f0093677912eb104bdca78f018799df252
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit drops the ntfs_iomap_valid() check from partial-cluster zeroing
in ntfs_write_simple_iomap_begin_non_resident() and instead holds
mapping->invalidate_lock across ->iomap_begin() for unaligned buffered
writes so page faults cannot race with zeroing while writeback allocates the
delalloc run.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 6ff4dd09d551d..64d952de895cb 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -777,16 +740,31 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		/* Otherwise, the write fills its clusters and zeroes nothing. */
> +		bool lock =3D (offset | length) & ni->vol->cluster_size_mask;
> +		int err;
> +
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		if (lock)
> +			filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		if (lock)
> +			filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does taking filemap_invalidate_lock() before checking the runlist serialize
already-mapped overwrites against concurrent readers and page faults?

In ntfs_write_simple_iomap_begin_non_resident(), partial-cluster zeroing
only runs when lcn <=3D LCN_HOLE.  Checking alignment up front takes
mapping->invalidate_lock exclusively on every unaligned buffered overwrite
of mapped extents, such as 4 KiB writes on 16 KiB or 64 KiB cluster volumes.

Because mapping->invalidate_lock is held outside mrec_lock, concurrent
filemap_fault(), ntfs_filemap_page_mkwrite(), and filemap_splice_read()
callers stall behind unaligned overwrites (and behind writeback holding
mrec_lock in ntfs_attr_map_cluster()), and overwrites stall behind them.

Since ntfs_file_write_iter() already holds inode_lock(), could the runlist
lookup run under mrec_lock first, dropping locks to acquire
filemap_invalidate_lock() and recheck only when a hole actually needs
delalloc creation and partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D10
