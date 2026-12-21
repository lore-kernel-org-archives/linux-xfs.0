Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842679;
	b=ERjPU/Cx5nVZyQODnNRLPsiAYav1L+SSvlmhHZd1Sum3+2/qRAnvtFYip3L+uC+JdCID
	 y2GWcs5H3LrB1udt23KWrfLrFwiuRvyuFxOr5quvlXxWujNioEsWyvgC5TKDaP0DDKk7P
	 g/Yoj6Q9trslWcLv8GHGugK9nAXdtXiiBG4s10U/H0iZki2gFaAjJC4CQO++hYwbvk2yA
	 7IMr+2nLYa7Tu32T+BiTL4+Yf1pf0K8gvgWJMnDc4JPuLvbxTUeXxCDcxk8yyR703/KmY
	 JG6DEcfjuaVAPyOkBs60ZjfBnGtXdrSjUPYMPUpuBfgzvEfTLqTCg8F3cSySKzxTePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N+VG9BXbyLcpWkl3xDWHFfcpF+1BEgmPK7nNOUbM65c=;
	b=G8JPZUnTdwtdwzdHGornMwDAX5bjA5cf9pQHpiv6MReVsiMEAueL9iaQFLlgYebWd5qS
	 k73/i2Es2VUNQ3tzoXESln4EisgiSTl5ru2xvTzucZpsTlkE49LzpV5qeO4mNQQ47VmS8
	 b+DtwIAA0O1nwh/bJQGkUZc5DzplOwFJp2sO5iqGmG9ctsK5P0Oxw1OySx8RRlgzsV5rj
	 WnOg07DGXVw2UxLI0fGUAqgprXWmCnBXYW4ytu6c2sNLH+J3nnqeJ0mQEQjdG8NTrZfet
	 b9sZbYWNu7l36YoLZ2yiWWZBblxwmgyr5ZUV8GPKtFiZLNr4huLWsAYM81gYBnQXUtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h73Dq9Qm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B449606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 08:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h73Dq9Qm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3416A1F000DA;
	Mon, 21 Dec 2026 08:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842679;
	bh=N+VG9BXbyLcpWkl3xDWHFfcpF+1BEgmPK7nNOUbM65c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h73Dq9QmBRyUAIm0LWkmyj6hYCUN5NXwOeJ8D3qF8ud5zLxcUvigD1+6ZhkqIFb2/
	 DV+RJgfmw/MQV77t95dCU5b7kcpbZgTABY81OdDM8vGM0FDG+GNnaQc9luUZWS5Uzq
	 FLspV/Rnm4sNeJ1d7Z49gA4Pwfb57zdNXH+JIjFSpy0cuS5dk8wOkm2BT9XVgQcj6i
	 /WWjZgElNr9W36O7VEZctxXcu1TzksbSwRr1ZFfB2ZTatI60HL3C5wXKNh9GMEfYEb
	 b2NU19OG3inpb5DxRdZ9adhfNBYDbqUP4sutQ1zceej2OjK2NjQxaLZGbpbnj4SdFi
	 MXsjiFZP+GRhg==
Message-ID: <sashiko-outbox-281257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: punch delalloc blocks past EOF before mapping a
 pNFS layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
Cc: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261221-xfs-pnfs-delalloc-eof-v2-1-a6448b23eb5d@samsung.com>
References: <20261221-xfs-pnfs-delalloc-eof-v2-1-a6448b23eb5d@samsung.com>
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
Date: Mon, 21 Dec 2026 08:44:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: xfs_fs_map_blocks() omits xfs_need_iread_extents()
  before punching
- [Medium] xfs: unconditional xfs_inode_clear_eofblocks_tag() in
  xfs_fs_map_blocks()
--

commit 74d4730c5691c29fafeff776c1953b07c9670720
Author: Daejun Park <daejun7.park@samsung.com>

xfs: punch delalloc blocks past EOF before mapping a pNFS layout

This patch waits for direct I/O to settle i_size in xfs_fs_map_blocks(),
punches delayed allocation blocks past EOF before looking up the layout
extent, and clears the eofblocks tag for preallocated and append-only
inodes.

> diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
> index de7b8ac884fb2..e77c24ed69b02 100644
> --- a/fs/xfs/xfs_pnfs.c
> +++ b/fs/xfs/xfs_pnfs.c

[ ... ]

> @@ -192,6 +197,26 @@ xfs_fs_map_blocks(
>  	if (WARN_ON_ONCE(error))
>  		goto out_unlock;
> =20
> +	/*
> +	 * Writeback stops allocating a delalloc extent once the page it writes
> +	 * is covered, so speculative preallocation past EOF can stay delalloc.
> +	 * Delalloc past EOF never holds data. Punch all of it, as
> +	 * xfs_free_eofblocks() does for preallocated files, so that neither a
> +	 * layout nor the LAYOUTCOMMIT of its blocks has to deal with it.
> +	 */
> +	if (ip->i_delayed_blks)
> +		xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
> +				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
> +				LLONG_MAX, NULL);

[Severity: Medium]
Can this trip ASSERT(!xfs_need_iread_extents(ifp)) in
xfs_bmap_punch_delalloc_range() when ip->i_delayed_blks comes from the
COW fork rather than the data fork?

xfs_bmap_alloc_account() also counts COW-fork allocations in
ip->i_delayed_blks.  On a non-reflink inode with an unloaded btree data
fork, an RWF_ATOMIC O_DIRECT write above bt_awu_max allocates COW blocks
in xfs_atomic_write_cow_iomap_begin() without loading ip->i_df.

If that write fails before remapping (for example -EFAULT in
iomap_dio_rw()), ip->i_delayed_blks stays non-zero while
xfs_need_iread_extents(&ip->i_df) remains true, so a following LAYOUTGET
hits the assert on CONFIG_XFS_DEBUG and CONFIG_XFS_WARN kernels.

Guarding the call with !xfs_need_iread_extents(&ip->i_df), as
xfs_can_free_eofblocks() does, avoids this since an unloaded data fork
cannot hold in-core delalloc extents.

> +	/*
> +	 * Preallocated and append-only files keep their allocated blocks past
> +	 * EOF, so blockgc has nothing left to free in them. In other files it
> +	 * may.
> +	 */
> +	if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND))
> +		xfs_inode_clear_eofblocks_tag(ip);

[Severity: Medium]
Will calling xfs_inode_clear_eofblocks_tag() unconditionally here contend
on per-AG and mount-wide locks during steady-state LAYOUTGETs?

xfs_fs_map_update_inode() permanently sets XFS_DIFLAG_PREALLOC on the
first write layout, so every later read or write LAYOUTGET extent calls
xfs_blockgc_clear_iflag().  Because it lacks a fast path when the flag
is already clear, every call takes ip->i_flags_lock and pag->pag_ici_lock.

When no inode in the AG carries XFS_ICI_BLOCKGC_TAG,
xfs_perag_clear_inode_tag() also calls xfs_group_clear_mark() ->
xa_clear_mark(), taking the mount-wide xa_lock on
mp->m_groups[XG_TYPE_AG].xa.

nfsd4_block_proc_layoutget() calls xfs_fs_map_blocks() per extent across
concurrent nfsd threads, serializing layout mapping across unrelated
files and AGs.  Checking xfs_iflags_test(ip, XFS_IEOFBLOCKS) here, or
returning early in xfs_blockgc_clear_iflag(), avoids that contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-xfs-pnfs-d=
elalloc-eof-v2-1-a6448b23eb5d@samsung.com?part=3D1
