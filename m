Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959343;
	b=xoknGuz4RWMZ2+REHvUhLrlqAs4fQetJheRmcm9umRreXyBMg+PWBDwu7+EpT2fRTuUU
	 70TXuEJZs+fOPBW2j+4RApGmofqrRXXvGudQu87UI3wdPwypHs+LEB4arZjAHvpsDx/mW
	 NKw7F7ppdR4vbWDVqFRuaMhxIrwEkVB+OBk9Q3Dgrda0KJCodeuyBn93c1jZSOrT3qrPH
	 aeT3wDKLfN7zssKnCtKMw1Gdmifq86y4zCMPytnyYRMtmkuhQKVjliLkQMbK/gZPbJTiA
	 Y8CrZk1XlG1r6Dv2sQBIu6UnB5yrOyq987hCp1Rd2nCbI6kpgLrlAeRt2xUklERIyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959343;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9gU9yDhCJg7G3cQapJz0B5csNP9lGfUvCnw4w1QNcmc=;
	b=lx/RufSAzMco6ryR7rkKH464KhxOOB3fgoXcYarZ5PAagcs6SyMPqeAUM10eYWD+2VSU
	 vxh9YAbZ2neWc8r3+2YAMoYyHrqBee4K8tG8ln1YeTsZ3/p35PKCqXxI7FS3xWOHSk1fP
	 Ws2d9Vjd3KT+kcGyKT8AcerP01cC2Jc0sD1TXoC+Xyc1uFZb4jLKgW1IQMnQJu1M9hatj
	 8+UTDvxPc2hnqWd1YAJSg5ZV2kUvy3563LOJtNypZbm0DWxnPA5QbsNx5hVhbzU0UP2z4
	 QXuBnnM/llEU3AVzn5gshtSv9rTKXKiU11vE09mP9BwIaY1QZBfELzeuN7MU45mudLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+g5cMJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1715F606A31A;
	Tue, 22 Dec 2026 17:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+g5cMJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5951F000D9;
	Tue, 22 Dec 2026 17:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959342;
	bh=9gU9yDhCJg7G3cQapJz0B5csNP9lGfUvCnw4w1QNcmc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+g5cMJho6mxrJ7w2Z1pvITuvjLcccHWTxXS3Ie9nZ2woJu9mTE6Tgbau+VOtbDi7
	 psa7tfSahSiqUMk+nYoyy5zhvy4izP9WcJgYIJ9cb/We/gxN9zdkXnW60s4Ab/34Vt
	 jZhPKPq8fAhGFw2P9rqNImN2AXfQN2v2dGvoqB2n5U8rIfnyvP3HbVeaJII6Xfy/Cn
	 P/9F3d9xc8n1ORH0HVz9A0QHadMmVPrwdveYE8uMQjhCyg6bd0lFFREaUB6I2K4V40
	 m0TIf09nvCngy9ohCy8GaiaSH6EKtKWYoibmfQQRI/98Sg5nO+obCQh+Bce95Wb/9y
	 7rtddIHytJ4Ww==
Message-ID: <sashiko-outbox-284681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 12/23] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-12-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-12-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:09:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit e9362114305992eb57f9dec04098a826e0c7e6a4
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds a per-inode allocation sequence counter and an
->iomap_valid() callback so buffered writes and iomap_zero_range() detect
when a concurrent write fault or writeback allocates clusters covered by an
in-flight delalloc mapping.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index ff8c6cf38061e..00df67e303ead 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, =
loff_t pos,
>  	folio_put(folio);
>  }
> =20
> +/* Never 0: a mapping with no cookie is not checked. */
> +static u64 ntfs_alloc_cookie(struct ntfs_inode *ni)
> +{
> +	return (u64)READ_ONCE(ni->alloc_seq) + 1;
> +}
> +
> +/*
> + * A buffered write maps a hole or delalloc run as delalloc and copies i=
nto
> + * the page cache afterwards, without the locks a write fault or writeba=
ck
> + * takes to allocate the clusters.  If one of them allocates them meanwh=
ile
> + * and the folio is written back and reclaimed, __iomap_write_begin() wo=
uld
> + * zero the parts of a block that the write does not cover instead of
> + * reading what a write through a mapping put there.  Every allocation
> + * bumps ni->alloc_seq; when it moved since the mapping was made, the
> + * mapping is still good only if its clusters are all still delalloc.
> + * A stale mapping ends like a short write (->iomap_end() releases what =
was
> + * not copied) and the rest of the write is mapped again.
> + */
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
> +
>  const struct iomap_write_ops ntfs_iomap_folio_ops =3D {
>  	.put_folio =3D ntfs_iomap_put_folio,
> +	.iomap_valid =3D ntfs_iomap_valid,
>  };

[Severity: Medium]
Can returning true here after a cookie mismatch trap the rest of a buffered
write on the ni->runlist.lock slow path?

Because iomap is const, returning true when the range is still LCN_DELALLOC
leaves iomap->validity_cookie stale.  Once background writeback allocates
clusters elsewhere in the same inode and bumps ni->alloc_seq, every remaini=
ng
4 KiB folio misses the fast path.

Each remaining folio then takes down_read(&ni->runlist.lock) under
folio_lock(), walks the runlist, and updates runlist->rl_hint.  That conten=
ds
with writeback's down_write(&ni->runlist.lock) in
ntfs_write_da_iomap_begin_non_resident(), hurting write throughput.

Returning false on a cookie mismatch (as xfs_iomap_valid() and
ext4_iomap_valid() do) would remap once with a fresh cookie instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D12
