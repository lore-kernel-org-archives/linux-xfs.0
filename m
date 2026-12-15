Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298805;
	b=b/UrFt0IncFsGOs8i0bNgMIG//jdarXUyXWYJRzKj7XZ52/0kV9xWBuxaODBz+0uuMNZ
	 iw8j2X95RMnTzkwBSlO7j+83sww0dUfT3vNTolNwo0KimTt6dl4kjvy83ARrU/0ne5xUG
	 WSNk+mDl/BiHLhXyeF6zptCVNuFDVD4eE8wePXS7LZ9JvMriGMIxR+tculhFZWD+GBgRK
	 uZu2Ykcxpn0EmOuWO2rUTB2rdCPhfHpxWxMdck874SotwKZ/58JyEWZNz6bttR+IJdqp3
	 qagjAOo7B1K3iMd6XhMER0BBMAW9nhjmhPk6K5TIpm30HkbigpAylvTxWPnIIyQrC8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AqRVw/7m0XsuBlFlQWsE3fZUcWgW8v+Sx5S07uzcYlo=;
	b=jCqPJqLH/f0pwRH2c+/bdumVik21Qwjb9shg0PRk1s6U3fRE4278qIhlfJ9JX8jiYKu5
	 5wkY+IYAXx7o91jRfikA11Do1RrHM8XZ4uffHkcE2P14R1DVUi3qqglJKIlSvNqvqM8Lx
	 Y6nURJBZ5sCMMonB0NSRyT73V1mbj7qBclH0cZLHOtIm1cEZrD+AfowZn+q3ijaH77hCr
	 DHe1PG62v8QlyVRNnMi9sDTfJ8yHcrWUTpiSX3PSvgvFuwgCZMrThWl8FBl86PAr1Tpj/
	 ++Q7vqBaKPTRm3pNgyWP82vcRKBO/II6dKSQtw1PzJEuk0H13EQbCVyA9mMa+9xmLyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgFaAehS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED59606A31D;
	Tue, 15 Dec 2026 01:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgFaAehS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4609D1F00936;
	Tue, 15 Dec 2026 01:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298805;
	bh=AqRVw/7m0XsuBlFlQWsE3fZUcWgW8v+Sx5S07uzcYlo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EgFaAehSOBU2vhLTuH6hn/OE22sktgSD5sh5+lkBIQqOAf9CjWAnrstNPwQF3Em+P
	 KUZTItVxxmWff9YYkNu2U6NszT/587RGAM80fPh9sgh634nh9D9e/jAPbrE//3fbVg
	 56lm8PWMJhcV+dDwoZd6Mli/Xul3MpRBbvebVk+WuL7Vls5gTOYxksZgBWgU8kyWeJ
	 FOz4+boY+j3kOnc2Kbiy4MeGfTVSD7k6X5DfOBjGrXgkSW1sW7B2qjVVwaAHGForhk
	 VJsV/t8u5/O9LptFykXJRczQkELBFWgEMcgX07tqc63NOCiDBIjebOreC6AfWX0pBW
	 cmPVaKIylN1Ng==
Message-ID: <sashiko-outbox-269791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 15/18] ntfs: keep the allocation of a named stream
 on the stream inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-15-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-15-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:40:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_attr_update_i_blocks() clobbers base i_blocks for
  non-stream attrs
--

commit 9c0baa20d68e4e17705a0cdc133e2d3a85974619
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: keep the allocation of a named stream on the stream inode

This commit introduces ntfs_attr_update_i_blocks() so that updates to a
named stream's runlist write i_blocks on the stream inode instead of the
base inode.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 60fe4a7d4e80d..9d09277bc3120 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -3771,6 +3771,22 @@ int ntfs_attr_record_move_away(struct ntfs_attr_se=
arch_ctx *ctx, int extra)
>  	return err;
>  }
> =20
> +/*
> + * Set i_blocks from the allocation of the attribute @ni.  A named stream
> + * reports its own allocation, like ntfs_read_locked_attr_inode() sets i=
t;
> + * other attribute inodes (the directory index) report on @base_ni.
> + */
> +static void ntfs_attr_update_i_blocks(struct ntfs_inode *ni,
> +				      struct ntfs_inode *base_ni)
> +{
> +	struct inode *vi =3D VFS_I(ntfs_inode_is_named_stream(ni) ? ni : base_n=
i);
> +
> +	if (NInoSparse(ni) || NInoCompressed(ni))
> +		vi->i_blocks =3D ni->itype.compressed.size >> 9;
> +	else
> +		vi->i_blocks =3D ni->allocated_size >> 9;
> +}
> +
>  /*
>   * If we are in the first extent, then set/clean sparse bit,
>   * update allocated and compressed size.

[Severity: Medium]
Can non-resident metadata attributes other than the directory index still
overwrite base_ni's i_blocks here?

ntfs_inode_is_named_stream(ni) is false for AT_ATTRIBUTE_LIST, AT_EA, and
AT_BITMAP inodes opened via ntfs_attr_iget().

When __ntfs_attr_update_mapping_pairs() calls ntfs_attrlist_update_locked()
on a non-resident AT_ATTRIBUTE_LIST, ntfs_attr_truncate_i_locked() reaches
ntfs_attr_update_i_blocks() and overwrites VFS_I(base_ni)->i_blocks with the
attribute list's allocation, corrupting st_blocks on the base file.

The comment also assumes other attribute inodes are the directory index
reporting on base_ni, but ntfs_read_locked_inode() initializes a directory's
i_blocks from resident AT_INDEX_ROOT while ntfs_read_locked_index_inode()
sets AT_INDEX_ALLOCATION's size on the index inode itself.

Updating base_ni->i_blocks only when !NInoAttr(ni) (or explicitly for
AT_INDEX_ALLOCATION if directory reporting on base_ni is intended) would
avoid clobbering the base inode from auxiliary attributes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D15
