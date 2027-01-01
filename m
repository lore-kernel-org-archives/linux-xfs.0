Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822826;
	b=ezZeu+r/fJ/U433xyWYrRyqAh2vUCVLrWDh6i10Mlxee3WtZ9eL3gbSiXL2pEY/+H3xD
	 Xd9h0oJsIlzOXGyhZ5dyEOaDlgQGIsSEOFLXDlebkk3KqVcy9IiLiQkGTdltBU/HgY/xV
	 viV3aIJpipyOtMSLAOcWWnfbyZ3u5FNgarZrwxcOdNK3+YV35N/FRaWQ1culeEBXcUh3c
	 Dj/4Z7x9BmFzdx9o6QzQiAG4hpTIB0ui5G+qth3cT4vkJqxkg2a02Ym/lfYlFY7VKkbVX
	 ZkV1gvNFUfgxCt4RbNLjuPqRR9t6+jiii8F/s/jndvYDbR5SJJpbvdF6cxLirYE6S8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jx+ILwquUmE9z/LVkr8so8FTo2pBzncE8Z58Iq3uEYw=;
	b=QUFGTHT84qdZVJhqmf1ikIr4xRS7t7elZQgkhAQWPstzBab+EpVYVoyw5JTWf8I7E3Km
	 XTA9QMT3Zl5RMdUReEbrC8AUSYnSf6TkuFpp4/6WQzX2g8Cq1VrplS0e6rur00rjphioq
	 Il+b+vTL60lUaXG0sd4isUinSVminx3ac8E/LCzV84jN804CQkI3ZlC9/OIcQ961xtuWc
	 LkDo0gm0jzfMMzdPuwG4r0TVVs1tmtSM3E9px3MzHRktObsB9zlNiv4qOJVLe4X7NRXwT
	 ZaVtxiQCHdhpIW2btn8J/XMOClPc8DrUzVT8/5NAYZqcCqvEy9nQ1cGKauIpdj7DPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxueGK03;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC39C606A31F
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 17:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxueGK03
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E46D1F000C4;
	Fri,  1 Jan 2027 17:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798822825;
	bh=jx+ILwquUmE9z/LVkr8so8FTo2pBzncE8Z58Iq3uEYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jxueGK03CavKUXlyuK4Cpnqz7d8dgibJgIs/fKoGsbNhqVjc4jPMyOnapmxQOeQlY
	 kkcxdvmd4Cm79xv8WIhND3f3kcVS9ylbLvt9lDid6ZuRDM9ibtTVkJaOP9kYjelAb9
	 kl3RmpuYCND5+PrOfI0jykzOhadws2WT/GmJrFJBVJu1dG91e4A3YoBNum3l4niDKm
	 EMfeLrHxERlNiiTluKmloQd3UjvVuZQDw/C5g9twvilwVWnpgpKkz6jPK/mv3JLVHG
	 d88tmBd9eNbSQc+r6hhIXfe8Ie1a6hKVmSPwaQwkbQ0hLpGwaNbl8raYy1fNySgAEE
	 UVfFEqffLkmzw==
Message-ID: <sashiko-outbox-294868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] xfs: write back the EOF folio before zeroing for a
 write beyond EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270101163252.471705-2-karimjobeily@gmail.com>
References: <20270101163252.471705-1-karimjobeily@gmail.com>
 <20270101163252.471705-2-karimjobeily@gmail.com>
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
Date: Fri, 01 Jan 2027 17:00:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: unconditional EOF writeback on post-EOF writes when
  bsize < PAGE_SIZE
- [Medium] xfs: synchronous writeback regression in
  xfs_file_write_zero_eof()
--

commit 85a0dcc9f93738dfee4bd7ab63d990f9d96685a4
Author: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

xfs: write back the EOF folio before zeroing for a write beyond EOF

When the filesystem block size is smaller than PAGE_SIZE, this commit
writes back and waits on the EOF folio in xfs_file_write_zero_eof() before
calling xfs_zero_range().

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f55a2de84552b..6a493d368c183 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
> @@ -429,7 +429,21 @@ xfs_file_write_zero_eof(
>  	trace_xfs_zero_eof(ip, isize, iocb->ki_pos - isize);
> =20
>  	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
> -	error =3D xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac, NULL);
> +
> +	/*
> +	 * If the block size is smaller than the page size, the folio that
> +	 * straddles EOF can hold data that was stored through a mapping in
> +	 * blocks beyond EOF.  Those blocks are holes, which xfs_zero_range()
> +	 * skips.  Write the folio back first: that zeroes it beyond EOF and
> +	 * write-protects it.
> +	 */
> +	error =3D 0;
> +	if (i_blocksize(VFS_I(ip)) < PAGE_SIZE)
> +		error =3D filemap_write_and_wait_range(VFS_I(ip)->i_mapping,
> +				isize, isize);

[Severity: Medium]
Does this flush the EOF folio even when the straddling page has no post-EOF
hole blocks?

Unlike pagecache_isize_extended() in mm/truncate.c, which skips work when
round_up(from, bsize) is page-aligned, this runs whenever i_blocksize() <
PAGE_SIZE.  When isize is in the last block of a page, or page-aligned in a
dirty large folio, no post-EOF hole blocks exist, yet this still flushes.

Buffered extending writes also hit this path even though iomap_write_iter()
already calls pagecache_isize_extended() to zero and write-protect the folio
in memory without I/O.

[Severity: Medium]
Can this synchronous writeback cause a performance regression on sparse
writes beyond EOF?

xfs_file_write_checks() sends all buffered and direct writes starting beyond
EOF here.  On mounts with i_blocksize() < PAGE_SIZE (such as 4 KiB XFS on
64 KiB-page systems), filemap_write_and_wait_range() turns buffered sparse
writes into synchronous disk I/O under XFS_IOLOCK_EXCL and XFS_MMAPLOCK_EXC=
L.

This forces premature delalloc conversion and stalls concurrent readers and
page faults on storage I/O, even if the file was never mmaped.  Could this
zero and write-protect the EOF folio in memory via folio_mkclean() and
folio_zero_segment() instead of flushing to disk?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101163252.4717=
05-1-karimjobeily@gmail.com?part=3D1
