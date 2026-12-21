Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842219;
	b=BbO6xny+JiZcAJ1Zaq3DmcPo5jSVlf7fZh2sUPXFhePQC3xsyQPIgXMgslZh/+H1ioH7
	 29xiy6woEQvBL0MdGss9mkCZ5WoTpdBernvAv7jb/3Mx4R9XEUgVSaU21yNIlPFPf3seD
	 8XpZw1779fOQUaZcYwphj4rVI7MlLbrRNFTw4HqvjZHUJx7t2gZDPXdyEuFNQoQB9mZgn
	 L+kSz4YSVhJwzOoCR/catd7dFpPiPJOB8kXpcNqaIb5VlE1Cn5OjqXKJQqS3yYRtmf+rJ
	 xZSLLynVLQzYm1vtzy7eu1TdWqRbsafSthLKbHU8IobPR9W4dapC1kELMR5NFU+gaNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uT9/lUInwXeyqRpcoXJjpjwL2DUaeM7UMZ1n89beY4g=;
	b=GY5dq6WxuixWVf8xu4X90PFaFrJjqD3pPjJHunzeuP3PR4aYsKR32ab/J/4mq8pJIQno
	 LbgB/G0aIKrTrW1rOhtosvsB5q7YWDh/O7KY2fFIHO1/UNl5IZx7cNIwT7lWUflgl8Cah
	 +WX2sfgErZaYzRCiDRAvGi3WG0fAliBCFjFtzsZWphgpw0FMvx14PnEp6CJcYwnu9r2zQ
	 Dbgw8Yjz6GMxvBIc2K0zmTi07mwMaglpDbGCNWyl4snqPeaBQ9ONIgG/DN2tF7K/CuM1u
	 Eb+7clm/fuNzLogPn65REAXttuKSiGOzmh+s3voHhbITDKzXbBfPMntVBA6OiReZPVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4GE6nHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8907F606A31A;
	Mon, 21 Dec 2026 08:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4GE6nHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CE4A1F000D9;
	Mon, 21 Dec 2026 08:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842218;
	bh=uT9/lUInwXeyqRpcoXJjpjwL2DUaeM7UMZ1n89beY4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b4GE6nHf+QSGPBi8RFgTwNJiCaT4sjDNDgtwz86G8/UgxniZpArednXgs/ixCyR25
	 5ilZiojaGgRkEINCfeykfPg2P9c8bWtRkdhGDoL/Jbm+oDXq+Xp6CgWMYxUZE/4g6s
	 m5ZSIe07CO737rr3q1Ks4DKydWnEq2cbdnaAa8YIhow8tgxPNdunmYwIjHJ0bRgUXJ
	 FnAp3/3ASuhVODqrD5YHTJLVrWngwkEaeNKyPxQo4ddElC1oH4hxGhXtnOl6ECEh+z
	 Ubylg9AfY/ExwrQj9Zq/xHYgpqRff7QZ8JZ8YFM33RS0UfQJkIJFpCjxA70vZYKVJg
	 0ZuPn67ffxh+w==
Message-ID: <sashiko-outbox-281231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/21] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-11-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-11-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:36:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit 5b9debc8d4be1980f1c0a17179be1e4127b88c53
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds a per-inode alloc_seq counter bumped on cluster
allocation and wires up ntfs_iomap_valid() to revalidate buffered write
delalloc mappings when that counter changes.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 105898dfc66e2..f376af343f712 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, =
loff_t pos,

[ ... ]

> +static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *io=
map)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *rl;
> +	s64 vcn, end;
> +	bool valid =3D true;
> +
> +	if (!iomap->validity_cookie ||
> +	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
> +		return true;
> +
> +	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
> +						  vol->cluster_size));
> +	down_read(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
> +	if (IS_ERR(rl))
> +		valid =3D false;
> +	for (; valid && vcn < end; rl++) {
> +		if (!rl->length || rl->lcn !=3D LCN_DELALLOC)
> +			valid =3D false;
> +		vcn =3D rl->vcn + rl->length;
> +	}
> +	up_read(&ni->runlist.lock);
> +	return valid;
> +}

[Severity: Medium]
Can returning true here after a cookie mismatch trap the rest of a
buffered write in the runlist.lock slow path?

Because iomap is const, returning true leaves iomap->validity_cookie
stale.  When background writeback allocates clusters for an earlier dirty
range of the same inode via ntfs_attr_map_cluster(), ni->alloc_seq
increments while the current write's range is still LCN_DELALLOC.

Since ntfs uses 4 KiB folios and maps large delalloc extents in one iomap,
every remaining folio hits the mismatch and takes
down_read(&ni->runlist.lock) under folio_lock(), contending with
writeback's down_write() in ntfs_write_da_iomap_begin_non_resident().

Returning false on a cookie mismatch (as xfs_iomap_valid() and
ext4_iomap_valid() do) would remap once with a fresh cookie and return to
the lockless fast path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D11
