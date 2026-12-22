Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960857;
	b=srzmRFikDNM0e11D+g2U/gTq7EC8P5fhl/QFB24nTqdTGt2UmC5RBmuP1We6x5c/XAUp
	 z+JMHQrtkIMzg6jfue97ErCUoQaZKglUG7hlNkQvblCIk5+++0vhxrpZU9hSOSQ5NFolL
	 Zm1NuJQ6JFKvYbkwMjrOlmM72bspOxV+13oJcOPwXtAzJkD7fZ5VDny40Ia7KM2N1kRIC
	 ibVLtGAFZBT+IVttRfyuTFNq0dTqEKQkEjltWpzY60qN0mXSb1sz+Tmmh/lgld7xPKy3r
	 Ydqh2azP2YhKfOMyMzeeCYlmWda6ZIjV5QKHROAs6YJ0r8s/AKTNvoWuUcLGBtHQ6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x+cLnKSyAcrCFiyihDDDMVtn5sfWfkSmtvEw4H8K+e8=;
	b=GSsb8qJwEjp7Q3GAXYbAYRUp2gjeJIswmFJm11l8boBXzEfkxf8WFiamyahSID2+ggEd
	 Cxyt+pDlBb9/8H+LD55Aor2a9mjHvKZTdidJYkeoZq2PbDe6ysTMpOJzxlv8YkItMxaj6
	 08KWPmMuvBuzxy7NsN7s0Vqm3Q8kMMlxhyR+BO+Dq7xKdSCauAO1pNZ5Tbj8lv660bb5D
	 YgU5ft2ymglXgA6U//yVt+S5ktM0RzN15dTOwwv7EGDYZQ4KWT/Ck/tcm2rqfB48MuQAI
	 T2xUQ5HSn0UCM2j4H7reruw9nNsKJlgQGgOEVLR3XbxVTJYiBIrzfW5jUfIHvyBPnKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNENCqNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E9F606A336;
	Tue, 22 Dec 2026 17:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNENCqNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5268F1F000DA;
	Tue, 22 Dec 2026 17:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960857;
	bh=x+cLnKSyAcrCFiyihDDDMVtn5sfWfkSmtvEw4H8K+e8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jNENCqNcJKjVcQ0M9+myvdE9q2QYg91FU9NyAG6UUhj24GzqZsqY0xTYOvWofJrnf
	 SS2FkK3wcBQVs9Aikn4HBDuVP5cbrzIJboNq1cNO4hGp50gIpnhutUPFEd4bT6LZUd
	 t8Hy4CeYYKWw1etTihYTyCfWxQy0QSrxFok8jsN/dkeNAH+/I+GZVlY5WojmwB9136
	 KlvdiO1FNDzvVb8/42boD4QasANN8qy/yK1nLprP2LLy8Nyffg/34Ki6UaLWexrkvo
	 5BrT8UBScB7euKMDhuHeCoevllaZ+R8GE04s/FT9a+0nMQKXcTM4LZSXsTZ+5oFIev
	 6CAquke8ZUZUA==
Message-ID: <sashiko-outbox-284738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 22/23] ntfs: zero the clusters fallocate() adds
 before the runlist shows them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-22-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-22-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:34:16 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_fallocate() rebuilds named-stream mapping
  pairs in O(K^2)
- [Medium] ntfs: ntfs_attr_fallocate() holds locks across 16 MiB
  synchronous zeroing
- [Medium] ntfs: 16 MiB chunking in ntfs_attr_fallocate() amplifies I/O
  and metadata work
--

commit 1851f20e621592a9d041469c336621b7de735739
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the clusters fallocate() adds before the runlist shows them

This commit passes zero_new to ntfs_attr_map_cluster() in
ntfs_attr_fallocate() so newly allocated clusters for holes below
initialized_size are zeroed before being merged into the runlist.  It also
caps each zeroing allocation step at 16 MiB and passes NInoAttr(ni) for
update_mp in both allocation loops.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 91e9960e48e44..747801403581e 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6329,6 +6329,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff=
_t start, loff_t byte_len, bo
>  	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
>  	s64 lcn, alloc_cnt;
>  	s64 rl_lcn, rl_length, rl_vcn;
> +	s64 zero_max =3D max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
>  	int err =3D 0;
>  	struct runlist_element *rl;
>  	bool balloc;

[Severity: Medium]
Does capping each hole allocation to 16 MiB amplify I/O and metadata work
on large sparse files?

Previously, ntfs_attr_fallocate() passed the full hole length to
ntfs_attr_map_cluster() and zeroed it in one blkdev_issue_zeroout() batch.
Splitting a contiguous hole into 16 MiB steps forces a synchronous block
queue drain in blkdev_issue_zeroout() every 16 MiB.

Each step also drops and re-acquires vol->lcnbmp_lock so concurrent
allocators can fragment the extent, copies the entire runlist with
kmemdup(), and rewrites the full mapping pairs from VCN 0 when volume free
space is at or below 5 percent.

[ ... ]

> @@ -6439,22 +6443,14 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, lo=
ff_t start, loff_t byte_len, bo
>  						NTFS_INODE_MUTEX_NORMAL);
>  				down_write(&ni->runlist.lock);
>  				err =3D ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
> -							    try_alloc_cnt, &balloc, false, false,
> -							    false);
> +							    min(try_alloc_cnt, zero_max),
> +							    &balloc, NInoAttr(ni),
> +							    false, true);
>  				up_write(&ni->runlist.lock);
>  				mutex_unlock(&base_ni->mrec_lock);

[Severity: Medium]
Can holding base_ni->mrec_lock and ni->runlist.lock across 16 MiB of
synchronous disk zeroing stall unrelated operations?

With zero_new set, ntfs_attr_map_cluster() runs synchronous
ntfs_dio_zero_range() -> blkdev_issue_zeroout() before releasing either
lock.  Callers that do not hold the target inode's inode_lock -- such as
bdi writeback in __ntfs_write_inode(), ntfs_fiemap(), ntfs_xattr_get(),
and base-file or sibling named-stream operations -- block for the entire
zeroing I/O.

On named streams, ntfs_stream_validate_for_mutation() also fails
IOCB_NOWAIT sibling-stream writes with -EAGAIN while base_ni->mrec_lock is
held.

Because ntfs_cluster_alloc() already marks the new clusters busy in
$Bitmap, could the zeroing run after dropping ni->runlist.lock and
base_ni->mrec_lock, before reacquiring them to merge the runlist or free
the clusters on failure?

[ ... ]

> @@ -6473,8 +6469,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff=
_t start, loff_t byte_len, bo
>  		mutex_lock_nested(&base_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
>  		down_write(&ni->runlist.lock);
>  		err =3D ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
> -					    try_alloc_cnt, &balloc, false, false,
> -					    false);
> +					    try_alloc_cnt, &balloc, NInoAttr(ni),
> +					    false, false);
>  		up_write(&ni->runlist.lock);
>  		mutex_unlock(&base_ni->mrec_lock);

[Severity: Medium]
Will passing NInoAttr(ni) for update_mp in both loops cause O(K^2)
mapping-pairs rebuilds on named streams?

ntfs_attr_map_cluster() calls ntfs_cluster_alloc() with is_contig =3D true,
so each call allocates at most one contiguous run (and at most 16 MiB in
the first loop).  With update_mp set, every step runs
ntfs_attr_update_mapping_pairs_locked(ni, 0, ni), walking all extents from
VCN 0, dirtying MFT records, and rewriting $ATTRIBUTE_LIST when present.

That also happens in this uninitialized-range loop where no zeroing occurs.
To persist finished steps on an error or fatal signal, could both loops
keep update_mp =3D false and flush NInoRunlistDirty(ni) once on the error
and signal exit path instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D22
