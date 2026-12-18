Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590200;
	b=a9oPiIf7ixw47zFvpaKGPlRnKrSOOMJmugtfpn7vhNbyRmnzSXC4EXvVTq6XG8Jv8NuP
	 cjo6p86tWRs8c8J2pvfoIia0z3W0PMNpr6izH6LoHt9DZ1qXFICzPW+xSkaxnlNvjbWOM
	 LhsfNPDteMDhIuhtxnotGguVR/WqXo81+Jv5bA4D4hFlk0NyQFKCiceQMT1/fnW7HEl7h
	 1wODAhIXjbVx8+m7iGWDMnEqGXJyp++iFL+5X5Ib68QZ0ezVbmmq1oH6tnGcdthEEmhs0
	 h3amyUymAdFmd5NDzuUqtLJLTgPaMnXtwCSg6bq+y5D5flyA7WpzDpBSBY5m7AkigSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/a8dLsBOmMd3qsIq2SsIOLQZI8qUU/VGmtvqpqFYW6g=;
	b=4IOl0anAksttVshrbscGHdz5v02qsUBEgXECZea8mkgdlrCaq+vUjTyrq3SO3QwqF2W+
	 bwyAU9WjGWp0S1v9S5NfjbgRO1YS8tLJJfkdOx9vYk/4O3tf12KTbX3N4fqkqPoeyuHQ7
	 ZNycv5S6HYUV5YaMoSDcrCiSvDH0JyvVmAWuTioB3yZhSln3axPjBMzZCSnGPLCqAjb+D
	 a4h7BQ8aBcHqwsYHo+HFtvdFx3tAGeI0XF8BrehAnmUczfWCJwa7quWmxQgCRGZ6XeIpY
	 zYfU3rvn5G24GxH1OdwI+pPEiN6YS/RgG2a+qs9ma2AjfabbvmrOy/gke5dLOL0ZkCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTuL1iJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F918606A331;
	Fri, 18 Dec 2026 10:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTuL1iJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4B391F000DA;
	Fri, 18 Dec 2026 10:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590200;
	bh=/a8dLsBOmMd3qsIq2SsIOLQZI8qUU/VGmtvqpqFYW6g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mTuL1iJ87qzJSmDQfxAM+j8vY1fFNRSzZG/YQ+apC6Rwy9C2QBKh3AYnQmrEafjc9
	 nj9gAoxH/FaKKHZa4B+jKTywtcMBpjz3WgOH7hHHEM6EU0Z8NA6UZCFChURvDwPNOP
	 8bRpBzbeBajXBlrv2wRHdALGV7bf4DCVMt3XpNcMkdHARpcWNRL8judIjrBmqY3231
	 jCXZphjCJKidlGZwt2b5HL5sIRbmshQRtYIyzdaeMWS1h0M2ko7yoWmvTv7UA7nYxN
	 d94D/U5HOQanpw7y55t4BlcKFDBsvq/jC1CXzPXQadswfHhTNpNmM7nj6NdhWcNDR1
	 GhllQPGsS/wgw==
Message-ID: <sashiko-outbox-277336@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ext4: clear dirty folios in ext4_iomap_writepages()
 on shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218102353.2641547-4-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
 <20261218102353.2641547-4-sunjunchao@bytedance.com>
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
Date: Fri, 18 Dec 2026 10:36:39 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ext4: WB_SYNC_NONE shutdown writeback aborts after 1 folio in
  iomap
- [Medium] ext4: shutdown discard in ext4_iomap_writepages() does NOFAIL
  ifs_alloc()
- [Low] ext4: missing Fixes trailer for ext4_iomap_writepages() shutdown
  bug
- [Low] ext4: shutdown discard in ext4_iomap_writepages() skips delalloc
  past EOF
--

commit 0841a3d491c57ad2c475830dadd4ed1015a639c0
Author: Julian Sun <sunjunchao@bytedance.com>

> ext4: clear dirty folios in ext4_iomap_writepages() on shutdown
>
> Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
> immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
> folios, bypassing iomap's standard writeback-failure cleanup.
>
> On forced shutdown, only return early when the mapping has no dirty
> folios, letting iomap_writepages() run its standard error path to
> discard dirty state and delayed allocations (matching XFS).
> EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
> dirty folios.
>
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

[Severity: Low]
This fixes a bug introduced when ext4_iomap_writepages() was added.
Should this include:

  Fixes: a2e096bf5963 ("ext4: implement writeback path using iomap")

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index f076c757a06ed..346a15277d260 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_sp=
ace *mapping,
>  		.ops =3D &ext4_writeback_ops,
>  	};
> =20
> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; let iomap_writepages() discard them so they
> +	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
> +	 */
>  	ret =3D ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +	}

[ ... ]

> @@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_s=
pace *mapping,
>  	 */
>  	if (!ext4_inode_buffered_iomap(inode)) {
>  		ext4_writepages_up_read(sb, alloc_ctx);
> -		return 0;
> +		return ret;
>  	}
> =20
>  	trace_ext4_writepages(inode, wbc);
>  	ret =3D iomap_writepages(&wpc);
> +	if (!ret)
> +		ret =3D ext4_emergency_state(sb);
>  	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
>  	ext4_writepages_up_read(sb, alloc_ctx);

[Severity: Medium]
Does calling iomap_writepages() here abort WB_SYNC_NONE writeback after
clearing a single folio?

On the first dirty folio, ext4_iomap_map_writeback_range() returns -EIO,
which iomap_writeback_folio() passes back into writeback_iter().  Under
WB_SYNC_NONE, writeback_iter() exits on any non-zero *error, leaving
wbc->nr_to_write positive.

requeue_inode() then calls redirty_tail_locked() instead of requeue_io().
When wb->b_dirty has a newer dirty inode, inode->dirtied_when is reset to
jiffies, stalling kupdate per folio and causing WB_REASON_VMSCAN reclaim
to stop dispatching the inode after one tick, leaving dirty folios pinned.

Unlike ext4_shutdown_writepages(), which keeps iter_err at 0 to drain a
full wbc->nr_to_write batch, this path exits after one folio.

[Severity: Medium]
Can routing shutdown discard through iomap_writepages() trigger
GFP_NOFS | __GFP_NOFAIL slab allocations for every multi-block dirty folio?

Full-folio buffered writes skip ifs_alloc() in iomap_read_folio_for_write(),
leaving folio->private NULL.  On shutdown, iomap_writeback_folio() still
calls ifs_alloc(inode, folio, 0) before ext4_iomap_map_writeback_range()
returns -EIO.

Doing __GFP_NOFAIL slab allocations across dirty pagecache under memory
pressure can stall direct reclaim or trigger OOM kills, working against
the goal of freeing dirty folios on shutdown.

[Severity: Low]
Will iomap_writepages() skip punching delayed allocations for dirty folios
at or beyond i_size?

If a racing shutdown journal abort fails ext4_mark_inode_dirty() in
ext4_truncate_down() after i_size_write(), truncate_pagecache() and
ext4_truncate() are skipped, leaving dirty folios and delalloc extents
past EOF.

writeback_iter() clears the folio dirty bit, and iomap_writeback_folio()
then returns 0 from iomap_writeback_handle_eof() without calling
ext4_iomap_discard_folio().  Those delayed extents and reservations stay
pinned until inode eviction because writeback will not revisit the folios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102353.2641=
547-1-sunjunchao@bytedance.com?part=3D3
