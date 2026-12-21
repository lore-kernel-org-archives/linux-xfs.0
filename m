Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838352;
	b=tZ/5l17w45B/Lq6jlb0m4urOARd0ReMQCaQP/Yp40k0WaATFJm+yARrWoGaWUFO9vXM6
	 wbJ5pFFdsRQljaVz+/W1J96vGs0cR7Xp0hbjJy2RNLPz8rHw/6WpWb2HTpuvi3WNMvdDm
	 LzQLy7IwxGfyz8ccXefggSqR9v2y/cphSgeucWV5TugIE/Cb+lMaSxAMgV1HrbX3+2bo1
	 LZgpWmCEt9Rdz96CkSWGDndjPivHtFUc57g+NLfvA6m/09A6qq86NzYr8mdNHcDmf9okM
	 UEFL18WlhgwkA4/zxeK4F8cBco2ZcyLg9XYlqxk+HnluunBaU4VCZRcpOh1SdbUz4PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OQGthBptQH0x2H8JNKEIgM7xv+TiriUP/Xo2ayut5Sk=;
	b=q4K+igcFU0pcuSwWzCGQC3RnW0b2lr4kS/XQ66ff0vDItOAtYBnRuLS8fT4SQfPW4ioA
	 8/QF2CozvULMPMqW6N2DjdRrkKPXKe72GYmelTXx+g3MTdB+lfgD+NwEWN9Bw8JVFC+7G
	 YTiJNCndXXAytFiDDPLLKUuoBtLcYRkhD9yc9QB7D6O9S0WYi5VbBSHyYBD28XBhFnVim
	 Dqs39k/tLiPrIL/CgnVoL1vb0Jn48gQDgLa+wrvStagDOBBkiVewecAtRxNV6gCP/cqc2
	 lgPDsA/BjWvxwZq7m5r4483cyZfoklzAaEoPIWYeQ4JE9A3XTLZgElIfRspR3dinsWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUHkslRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B31F606A334;
	Mon, 21 Dec 2026 07:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUHkslRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BFC91F000D9;
	Mon, 21 Dec 2026 07:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838352;
	bh=OQGthBptQH0x2H8JNKEIgM7xv+TiriUP/Xo2ayut5Sk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VUHkslRBuHGCgDtK7lP/SmlQIYL2OVJHC3wc0KFLfViOrnzXiFLJrObhTSbSiX3Xx
	 CtxwF9ewnyMWq6rq5X2pz/+cE2YvGC2/TFGOMGZaBPzbavUmf3dBK/vlQXgl00Eui3
	 ZtIdtKCY+xWWUJo4c8jixtc9PcB1tlSYr4FoijbdzB6XHd+HfH1TpsCtZn9Yyf6nAw
	 IQzq6pdMgqxvNO+y8DonLMt1FKEcCm6MGHhaGVPkgmGOQZ63Si5canuh2n1K/2fXQM
	 SOFXlGg8R7slvD6XHuiVzdbDxVJH134Qw84/82c0th+J0KmH4/yyFkYk/cr0FilrO0
	 ONCq63QYkJjPg==
Message-ID: <sashiko-outbox-281105@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 20/20] ntfs: zero the clusters fallocate() adds
 before the runlist shows them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-20-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-20-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:32:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_fallocate() holds locks across 16 MiB
  synchronous zeroing
- [Medium] ntfs: 16 MiB chunking in ntfs_attr_fallocate() amplifies I/O
  and metadata work
--

commit 211d9b0aa497b10ce726146bbbc150a558773ebe
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero the clusters fallocate() adds before the runlist shows them

This commit changes ntfs_attr_fallocate() to pass zero_new=3Dtrue to
ntfs_attr_map_cluster() instead of zeroing clusters after dropping the lock=
s,
and caps each hole-filling call at 16 MiB.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 10066880300eb..805039339ca7b 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -6304,6 +6304,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff=
_t start, loff_t byte_len, bo
>  	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
>  	s64 lcn, alloc_cnt;
>  	s64 rl_lcn, rl_length, rl_vcn;
> +	s64 zero_max =3D max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
>  	int err =3D 0;
>  	struct runlist_element *rl;
>  	bool balloc;

[Severity: Medium]
Does capping each hole allocation at 16 MiB amplify I/O drains and metadata
work when fallocate() fills a large hole below initialized_size?

Previously ntfs_attr_fallocate() allocated and zeroed the full hole at
once.  With zero_max, each 16 MiB step drains the block queue synchronously
in blkdev_issue_write_zeroes() or blkdev_issue_zero_pages(), breaking
write-zeroes coalescing and pipelining.

Each step also re-acquires vol->lcnbmp_lock (letting concurrent allocators
fragment the hole), copies the entire runlist via kmemdup() and merges it
again, and rewrites all mapping pairs from the start of the attribute when
free space is at or below 5%.

[ ... ]

> @@ -6414,22 +6417,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, lo=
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
> -
>  				if (fatal_signal_pending(current))
>  					goto signal_out;

[Severity: Medium]
Can holding base_ni->mrec_lock and ni->runlist.lock across 16 MiB of
synchronous zeroing stall concurrent writeback and metadata operations?

Passing zero_new=3Dtrue runs blkdev_issue_zeroout() synchronously inside
ntfs_attr_map_cluster() under both locks.  Paths that do not hold
inode_lock, such as __ntfs_write_inode() in bdi writeback or sibling
named-stream operations, stall for the full 16 MiB zeroout.

Writeback's 16 MiB limit only applies to unzeroed delalloc mappings; when
writeback zeroes clusters, ntfs_writeback_cluster_end() clamps the mapping
to a single cluster.

Since ntfs_cluster_alloc() already marks the new clusters busy in $Bitmap
before merging them into ni->runlist, could the zeroing run without
base_ni->mrec_lock and ni->runlist.lock held, before re-acquiring them to
merge or free the clusters on error?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D20
