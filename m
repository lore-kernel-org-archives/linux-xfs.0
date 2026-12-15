Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298103;
	b=pPADQdxgP3nF99568Dbx1cWygI/mATJKqJ7UyjsQeDXlvuhpBtgVM2gFsXZ+5EveuwwZ
	 Bzm+AXAeC/ffMUm/ucErcJoXtR1UF/joGJCn/dC2Q4M8v+v3zDFUfDHOFGZjMtWdaOIpW
	 3tpuzdQPR30/XaHSYeKgZEp5a0gl/HmVGiBhSNdentLfwh7e33yph0JNOwn7m2fCLKs4o
	 8Sm5+zyv5/iIK1YhyQfDjPXM8a4apGq9mBfXYZ53RKGqW8SDpR8KzpJXFT+F1FXHQiY9Y
	 J4y2ywSIqWoUJ/Nnzx+SJdzKjGKkYTDCAuStluamsgEVC1DDHIpLIMAnBLobYHtx9Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gh8D8OlQgwZGdp2pCeD0G4zA1hluWp76bQjSJLbKpHw=;
	b=Wyk7qrRcyKc21JfTdy3Bl4OTAhes5YTOs2q5ZYFyM8+VfRSd2nrinYfG4W/azcpZfSkx
	 5OsJb7Vyg9qcAbjn6FMZq05YEFgDg6DC8R1zfHA8abhz4T+RdGz54N5LN7yACJm6YdQcC
	 Ter51oxqon/QHv/HWndBqdFjRvrmA4rhM9IQ4fm4mICWxPIRvAq1hDSyg0z7VpW9jZIsr
	 CSVRXPDUET5cVqpDNXhwDwptvGHs86wx0YLO83Pn/+KD5H316NqqqfYKpPD6UB9TT6xWh
	 B4YiT4dn7zeI8YE0fPsTNsM74kg4W2dySh76xeXc95mVMhrdHyqYJPcChmf1WRBOy5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZrfTlCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABAF606A31D;
	Tue, 15 Dec 2026 01:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZrfTlCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D74291F00936;
	Tue, 15 Dec 2026 01:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298103;
	bh=Gh8D8OlQgwZGdp2pCeD0G4zA1hluWp76bQjSJLbKpHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UZrfTlCVLe+M9nW/6RPhCgrrZIz5VcPJPfafO6MIgnf5LVTqsYX5zXzYevWBACgku
	 9muayLBL9ZUY7wZg+oMcnmA4n9KSESdcQTz5ioDSw7xUR6q8k020XEYgL987Yyp1m9
	 NXjzloOLk9iHFK1+pP5FstRRnRy7coH4JOBWkW2z5TaJXlTgluEwgGiML3d7z/ULZi
	 j0kPbUQITvxMhJPjbYB0mbfUgE8M77x1/OMqIm//nFaeE+FanBF3+LWE72WjQvylPN
	 KkRsUjLoBBa/924/KOOCdZXsDyaNDJ4kcyggR2aJ0NFWE7paqEE2Ad7EoCoSr2Mbbp
	 moMqibrp6yFCQ==
Message-ID: <sashiko-outbox-269776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 09/18] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-9-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-9-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:28:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit f5d85c251dfb7fe4bfa9d580e76d85d2b0671525
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit removes the ntfs_iomap_valid() check from partial-cluster
zeroing and instead holds the exclusive invalidate_lock across
ntfs_write_simple_iomap_begin_non_resident() so that writeback allocating
a new delalloc run does not abort zeroing.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 8cb1524779ed7..ed4c08faeb60d 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -777,16 +740,27 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		int err;
> +
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does taking filemap_invalidate_lock() unconditionally here regress
concurrency for common non-resident buffered writes?

ntfs_write_simple_iomap_begin_non_resident() only calls ntfs_zero_range()
when a hole needs partial-cluster zeroing below ni->initialized_size.
Already-mapped overwrites, writes to existing delalloc runs, and
cluster-aligned writes now also take exclusive mapping->invalidate_lock.

Paths like filemap_fault() and ntfs_filemap_page_mkwrite() take
invalidate_lock shared without inode_lock, so cached overwrites now stall
behind unrelated fault I/O.

In reverse, holding exclusive invalidate_lock across ntfs_map_runlist()
and balance_dirty_pages_ratelimited() inside ntfs_zero_range() stalls
concurrent faults, splice reads, and readahead across the inode.

Could the runlist be checked under mrec_lock and runlist.lock first,
dropping them to take filemap_invalidate_lock() and retrying only on the
slow path where a hole requires partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D9
