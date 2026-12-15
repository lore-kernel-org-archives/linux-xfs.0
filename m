Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298367;
	b=QXERLn4mqLoDp3jipIGuZPWP8NScSapxaRVNcpzVqr+BDlM9JNO7wwEhar/805HA9GWK
	 4p/QEKjULOTII/mLgmjTB47rQQFSYjmSegJuA+eIaLRgrrRZPAtY46XI3uInCZLPA4kOL
	 /ySQ8IIBznelBK3LyGLijvCEUwtlc75WGchBOuBQIbTf7BzS5/R3Y3DzrEUhLktgafvZW
	 vIKwRB/hIYLaE6JhPA+urz0csDSXRtgoRt8Glk2xzNT1XEMmBvkwPfA5JP8joDLoNrXTX
	 LvCBU9+0cLtCBiUdcfBZxPJkEC6zRy2oSXYq7yd7vTdZ01nw9PKulDzqY3RFQsz+uCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oe/8MO9u4Wqy1q7YxMNd5pVykXxEfuX/oOUe4wNOP30=;
	b=nfV6Wm6C7L47PU4PR13Yw4b4ZixsUWJjYGvsUjwII7RUe853LBqE0r2Hgo727R52yFV0
	 Q+UlivtMmbn99Pm+RcCDSzYf/FSb+ZkOrdoMzeFU9PxMCBljbCMLRVTNGxMgP10cOWuaS
	 jpC7IzBGxIkd28FPb/nFd+hxrQQQZjxU73P0PUj6Avt5YYOE9eqq0cBkhxeVRgIuSl1aj
	 6YhveJa70AxH9Vxse8anGPsYd7410VZ6hsH67oeJ5l2qQlPZuyxKliFPrQgAT/LCPt/e+
	 6PcUTCX9kXJ0KR2lVekefQM7r5p9lVRUpT15lz2qM1Qzlq7nE0Bcuurfb1Q8WB3VHtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGox1Znw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2FA606A31D;
	Tue, 15 Dec 2026 01:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGox1Znw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709051F00936;
	Tue, 15 Dec 2026 01:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298367;
	bh=Oe/8MO9u4Wqy1q7YxMNd5pVykXxEfuX/oOUe4wNOP30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SGox1ZnwihZmz+qq59xghFMJ6n8R8tP+ox9Vj7b+sdj5gUeAh5tQl2wxk1uFNg8ls
	 paTNKdeZtfSsmN2oWQhAb041Z6K1WHTbOhVX1cIR8z4pHUh8r/+XZrPS/8BJOc/Pxv
	 3mXvBxl0lmkk/w6omvsV3mNjMigEhIyJvVgmzBfQV8Wz30kR1/Jguduv9lKB6NEBZ/
	 KQ7SZ4WkJhMv0J3gEjLBGHaoMi8/6lj7UzbIQoC9DK7mA4LAMZ1Vl5aJIN2IvmMa6H
	 ixWUveiNBnb1xFmtIMNL85A70EG17rR+CJpiDK7iptAIneVPhgTUS46VUPQ9s2XF8d
	 UW0WWEnoObmmw==
Message-ID: <sashiko-outbox-269785@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 11/18] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-11-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-11-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:32:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit f733f64e32d16cf7b06f00c2bae88c1f5ef470a7
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds an ->iomap_valid() callback backed by a per-inode
allocation sequence counter so buffered writes revalidate delalloc
mappings when clusters are allocated concurrently.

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
Does returning true after a cookie mismatch leave the rest of the mapping
stuck on the ni->runlist.lock slow path?

Whenever concurrent writeback or a write fault allocates clusters anywhere
in the same inode, ntfs_attr_map_cluster() bumps ni->alloc_seq.  Because
iomap is const, returning true leaves iomap->validity_cookie stale for the
remaining folios in the mapping.

Because ntfs uses 4 KiB folios and iomap_write_begin() calls
ntfs_iomap_valid() per folio under folio_lock(), a large buffered write
takes down_read(&ni->runlist.lock) on every remaining folio, contending
with writeback in ntfs_write_da_iomap_begin_non_resident().

Returning false on a cookie mismatch (as xfs and ext4 do) would force a
single remap with a fresh cookie instead of repeating the runlist lookup on
every folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D11
