Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842201;
	b=mCDpi1Q4LERiEPs9qLTJr6n9d83SHpoQ4Iiyh2nXBCdFLQ4Q8q/i160rKBVEDPFVxo5Z
	 NIH/+dNixVHyJxqzzSXpss+Jagl4274PrZoXLboXlwl/K1yMww6tAsvE5WdYoMW+dAItm
	 hpJ1a4cC8Qgh8dnUjbMJ44yvr7t6c2Zql3j+u6oriVMOHv8Ty2EB5ak9eSlAuWV5P+YCo
	 ZIXoXxtc4OOEdZj+0MG8Juto56X4xP78mgGW3fbT03cbVkHmw46g5yoniwuZutt62hoIZ
	 yww3srCkGR0VxM2X8pe3sR51pwJfvmBoE5MXyjtQYMkUjJcPy8LgT6CzspvAavB2n9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842201;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bzIEHbEUnF1QKGgt0e/YDJRqk6I4OYhc0c1s7XbSoQQ=;
	b=lLw3Utcs/SJ0BQqjj96lZZinG3RasSWxWMK4ogI1FCxY6JawdSPsSoTs1sQijew2xjva
	 0TYsH3CCpGb2aqoTIVsV7/JsQMdRVTrEI2NuqYfGlSEpBPxU4cUeWcXs3b8GKcHMF4yVz
	 MwJn9fbzkD4O6tyKXXroCbxU4iIU+97ZEf6W3aWrjGAKVSXR2lOlm6nWt11VuEgbbff9b
	 UDE9Yv6eH+Db40lpBTcpy9uiTz0UGJ7N8+GkIOvRfPAVnQUBTkGr7ycWnjtf08wfU/Bh0
	 fY1VBbB6aKwayaNddrxODzpUsSxWR/8A/MJ+Jd0zPBNNZYdHNUCUCRh3kPrr1x7wG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ5bML7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719FF606A31A;
	Mon, 21 Dec 2026 08:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ5bML7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314ED1F000D9;
	Mon, 21 Dec 2026 08:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842201;
	bh=bzIEHbEUnF1QKGgt0e/YDJRqk6I4OYhc0c1s7XbSoQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SJ5bML7tdoWPJ/FTfyTOPhiOUj+SQFjYkWdgF1NcbdEh3E4MmC7YVtgjcLrL9TD6V
	 IPdBnD8rAjtns80gMlDtbgkze7a59XShl6Cf7L9TAIIkR9XIH22icdPFr1OoOH6p9G
	 MB79XjdT7YU85RssXYguGotAVXhFOnt7a3ZWQb60bs6oUiclyWY5YZLJn0Hb0BA5ba
	 nOYJ3n6uE1yXdinRE+v9/mD8TJSun58kIzZDtJMklxvMaCmPdxHiM8KqQPYnqycxa8
	 /raxD3POCEjhNf812f3m/sBmfQu5xGonBpKdOk+sWnBSDx2bmsBNjECLd7Rk6XtVgF
	 DpVEyC6P/0RuQ==
Message-ID: <sashiko-outbox-281228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/21] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-9-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-9-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:36:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit 7ca14b872e4ea13ff3c7925b12012dbd166e30ff
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit holds mapping->invalidate_lock across ->iomap_begin() for
non-resident buffered writes and drops ntfs_iomap_valid() so partial
delalloc cluster zeroing is not aborted by concurrent writeback.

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
Does taking filemap_invalidate_lock() unconditionally here serialize all
non-resident buffered writes with concurrent page faults?

ntfs_write_simple_iomap_begin_non_resident() only zeroes partial
clusters when converting a hole with an unaligned edge below
ni->initialized_size.  Mapped overwrites and aligned hole writes do no
zeroing, yet still take exclusive invalidate_lock on every extent.

Concurrent filemap_fault() and ntfs_filemap_page_mkwrite() paths take
invalidate_lock shared without inode_lock, so buffered overwrites at
disjoint offsets now stall behind unrelated fault I/O and block new
faults.

Holding exclusive invalidate_lock across mrec_lock, ntfs_map_runlist(),
and balance_dirty_pages_ratelimited() in ntfs_zero_range() also stalls
concurrent page faults on the inode.

Could the fast path check the runlist under mrec_lock and runlist.lock
first, dropping them to take filemap_invalidate_lock() and retrying only
when a hole needs partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D9
