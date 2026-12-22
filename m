Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900345;
	b=zBVS8aObLl+G8nJhiQx2mHftVFUH7RO7C7fER/4TcqbFnZ0AWckcUkdEZC81K0fsXQ+G
	 KyIhxRJGFZ/WPSiPOTNfIGXdzlF24fk4hX91EWLOBk/9lPyUXj1sMcK9jMx9maSxHI7rV
	 e3tU+sb9xNLogWl/7EWKt+Hcamrt4nqk/ozJsczcAm3ylVwt911XIdmcDPl2+DFT9NlqG
	 KpDOQO4/b+ZnI9TAtWtsdlL0fudI/E3A3pJnUG/PqkWL9lQmFu63+0ca45Ya3jprPmrjS
	 dKVMjzIkz5AHKlnrbRHM6FFpyMGGT4VIZr050Coopyn+KoqKxYQ82EeLlEIbrlnX/zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dpq7ePfYFzKlpSawQiOklgU7VK8i44Zs5sBwrtYVQ1E=;
	b=C2/9ULwEE87yLx8CAoLh6Kc/XJmkgmVGsYMV4gm4Eko57lowiVdTUU7HX2HBxprfcXHS
	 H7if5XtoygCNnAPGoe+CCBPzFBuMQqWziotVoJv1KdgMR/zI6bmTgOzDiu42DXW3tVJin
	 HH6bXk0gwLjsQoa71E1Oqri8IsKEPRppN1C0IlbmfwxCK7G+EcJWQZA/lGKgXtCmTR5tf
	 rnjeg8lv9uLHldCuHSwTwNwvltq+INCE+7HCwksG3v9xN5SqrXTEYun1AgvhNq2PnaYdy
	 DslEfFKI7Tg60ajW9ZKIHoEuBBkeQG8R3drE22T96a7+bmf/OS7ExmOhvsR6Q7UCr/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRroAH3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1713606A31A;
	Tue, 22 Dec 2026 00:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRroAH3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28BE1F000D9;
	Tue, 22 Dec 2026 00:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900345;
	bh=dpq7ePfYFzKlpSawQiOklgU7VK8i44Zs5sBwrtYVQ1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HRroAH3NpX0k1SZuWOYrSkqWXxpYCbnhLQIoKJz2K65XjprbZUujrqoNLcasWnkR1
	 4RccPjJqyd/mWXjwSvBzz05L9BP3ucorHLAivkk/YLU9xWoh5m7vMvNr6cloy8sd+D
	 fa2xAikHFF93ikM0f1GC8cL7Xv1ww3UUo92PNgrWG213bj+BMqdO4lChPWuhARi3Mc
	 GANMotN41jzsDgIz+tf3p5vXe5RK6AFY5TL1lNzTc1Kdn7S5b7ORpqxztX7fCTH6Ps
	 5JX9hLNdZuBa6TqQuAnE6v0oT5vmNHRADmu8h6XVURs6IFG3nMFk6eHOEdEoWMfpWl
	 AvYc0jwAEibqw==
Message-ID: <sashiko-outbox-283569@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 09/22] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-9-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-9-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:45:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit bce17fd9570f9a01774bbf8f63244cc7535b5726
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit holds mapping->invalidate_lock across ->iomap_begin() for
non-resident buffered writes and removes the delalloc-only iomap validity
check so partial-cluster zeroing completes even if writeback allocates
the delalloc run concurrently.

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
Does taking mapping->invalidate_lock exclusively on every non-resident
buffered write cause unnecessary contention with concurrent mmap faults
and readahead?

ntfs_write_iomap_begin_non_resident() now acquires invalidate_lock before
checking ni->runlist.  Mapped overwrites and aligned writes that need no
partial-cluster zeroing still serialize against shared lockers such as
ntfs_filemap_page_mkwrite() and filemap_fault().

Holding invalidate_lock across mrec_lock, runlist mapping I/O, and
ntfs_zero_range() (which can sleep in balance_dirty_pages_ratelimited())
stalls concurrent faults at unrelated offsets, and buffered overwrites
now stall behind shared fault or readahead I/O.

Could the fast path check ni->runlist under mrec_lock and runlist.lock
first, dropping them to take filemap_invalidate_lock() and rechecking
only when a hole actually requires partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D9
