Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843338;
	b=paiP51JtK61SG9rsSl/z1NnIVSiHutF5F8D8V+h4rg9q+QEcIVWuhS53MYAukc6hTWzB
	 riRYHvUuS8WQVpsKD4cYRZTGjPCMdqBMrIg8gx06F1mjM4bHHJsThCk4+azQCDRwDNyv6
	 7hMIS2ryiwta5Fx79A6g/B2o37bTfRYxRQtBri9/FC8M41kW0R6R0HPt6teffaBCc6txB
	 y6x+U1q1wEkehATX0AOY3GcDOUqie3VKsUM0RC3dlg/eoXXJiCQvJKvtqf8573/I6NwqT
	 j/Y/eLtgpkKQcJ6sr+xVpXxuJ+uej+H5efOce60a8ObBYt5dzcnAhs7C3ttVp84+8Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843338;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CDXuCbd7KLviJlPbEdQIACqEPMXAQSeIrqnjLGpP9CY=;
	b=KofaUHyt4CXzDAAy2KzfwNqh/H/SuijFQ+9VVox/nC8MrAvPRsj1aDgMjC5mDo/luawL
	 Kx5XldWO1XmygHIdYPe4zsoINDyb9ZwnQTXGyAvyhkVgtAxRwVDrLS2q5kvd3zWV1K2AY
	 n1wO+EASrD73P/KMu4GYav/ndVM3T2hU1jekHwVjUpDIEBYbf/zZ6y9QxHYM6IC5vMMTl
	 MpoSK05szginJir+IueelowP7Y21mfXA/TSzuHQDZpwYXCiEFnIJM9JMPozd2sFY2XCnV
	 h2d7i7bZ6DTl+wk16CMvoS80Pk+51aVA3xcXKEFfvCG0Roqa0MfpKADKLLYmVXVmH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxR65+HB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08164606A31A;
	Mon, 21 Dec 2026 08:55:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxR65+HB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3D21F000D9;
	Mon, 21 Dec 2026 08:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843337;
	bh=CDXuCbd7KLviJlPbEdQIACqEPMXAQSeIrqnjLGpP9CY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxR65+HBjXvMf/ZbvdnIYD9PbIIhucBMczZhil2O+lUt6k9nZqCILjCZvBlMZe4Gv
	 N1M+uFdRDLUMVD2TayKG5fBajkoSv1MDK5Rs9TJpezIsDabXCqbCCXRZs/7IgG14S7
	 n1csd+425riLt/wrVC3F6TlaBvgTg2GkdgfopcUOl0SkFpmBsTPxmJkibGv6FlDSjw
	 bK/QBLrES6VD+YHTZlDK8+HCrZ2SbR18VVrr2P18K6zUzkkf5w0tlVU9tTBiIxCkmc
	 zYb6Vx0ZZ0HLhPiHsDcCfxZ5cqHk89f5aGH6mx3kYi9PYEAoVUzSlUcATsruQju4G3
	 NjQWR65clIPIA==
Message-ID: <sashiko-outbox-281284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 21/21] ntfs: zero the clusters fallocate() adds
 before the runlist shows them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-21-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-21-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:55:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_fallocate() holds locks across 16 MiB
  synchronous zeroing
- [Medium] ntfs: 16 MiB chunking in ntfs_attr_fallocate() amplifies I/O
  and metadata work
--

commit 6c0f3d6afdb5a04a8b7e6f72d379ed4652b95d5d
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the clusters fallocate() adds before the runlist shows them

This patch moves hole zeroing below initialized_size in ntfs_attr_fallocate=
()
into ntfs_attr_map_cluster() by passing zero_new =3D true and caps each ste=
p at
16 MiB so newly allocated clusters are zeroed before they enter the runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6dd61a70eafa8..16f708bba79ba 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6308,6 +6308,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff=
_t start, loff_t byte_len, bo
>  	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
>  	s64 lcn, alloc_cnt;
>  	s64 rl_lcn, rl_length, rl_vcn;
> +	s64 zero_max =3D max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
>  	int err =3D 0;
>  	struct runlist_element *rl;
>  	bool balloc;

[Severity: Medium]
Does capping each step at zero_max (16 MiB) regress throughput and amplify
metadata work when fallocate() fills a large contiguous hole below
initialized_size?

Previously ntfs_attr_fallocate() passed try_alloc_cnt in one call.  With a
16 MiB cap, blkdev_issue_write_zeroes() and blkdev_issue_zero_pages()
synchronously drain all submitted bios on every step instead of coalescing
larger REQ_OP_WRITE_ZEROES requests.

Each step also re-acquires vol->lcnbmp_lock in ntfs_cluster_alloc(), copies
the full runlist with kmemdup() in ntfs_attr_map_cluster(), and when volume
free space is at or below 5 percent, rewrites all mapping pairs via
ntfs_attr_update_mapping_pairs_locked() every 16 MiB.

[ ... ]

> @@ -6418,22 +6421,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, lo=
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

[Severity: Medium]
Can holding base_ni->mrec_lock and ni->runlist.lock across up to 16 MiB of
synchronous zeroing stall concurrent writeback and metadata lookups?

Passing zero_new =3D true runs ntfs_dio_zero_range() (blkdev_issue_zeroout()
with BLKDEV_ZERO_NOUNMAP) inside ntfs_attr_map_cluster() while both locks a=
re
held exclusively.  In normal writeback, NTFS_WRITEBACK_MAP_MAX bounds unzer=
oed
delalloc, whereas ntfs_writeback_cluster_end() clamps zeroing to one cluste=
r.

Paths that skip inode_lock and filemap_invalidate_lock now wait on the 16 M=
iB
zeroout, including __ntfs_write_inode() on the shared bdi flusher,
ntfs_fiemap(), ntfs_xattr_get(), and sibling named-stream operations on
base_ni->mrec_lock (ntfs_stream_validate_for_mutation() returns -EAGAIN).

Since ntfs_cluster_alloc() already marks the new clusters busy in $Bitmap
before they are merged into ni->runlist, zeroing could run after dropping b=
oth
locks and before re-acquiring them to merge the runlist or free on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D21
