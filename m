Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377494;
	b=4UfwE79GcJhvgk1t4AS7YmLPluBWs4pGA7f0iuLXYM4NLVl5SAddlv9dxW+vbvGohg94
	 RrLxQx/A11ZAQmqibqqCaDmw7C8W9RwS1a2Yr8q760MRgcp8oSmEi0T05HVfkFjA/wzBu
	 6iLo6OOS56WU6CKryCm6R/FEwpvR/am8qeGPA9lMe+LGVOHJeNYZMkmNIHChCwCmUd/w3
	 fqm6vkQlMIt9P63Huvk2Y2nSttaX/etL33ajpGIY6H9WbsMyB1+tr3mwVRw3YiVdw3pIV
	 UwZgf/JmcJpWas6h9tsGzbEOoXknHe2wrhcgNo2wAvAhuHLERh+oOWGQpj6dTyqUN5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7GQmEAL7ON09firfIRtyTqPW8d7m6UNtrue3z6iijRw=;
	b=iPR7wPSnhRaUhVZ5Syz34RwA1ig/aq5C9bF8wYA7bKn8Sqo/icvcTd98BqDx9HvoPyxp
	 9ss2sMGeNHDWCMtxeYq7d3oxkeEIYXN3v6/If02DkENArRkhUMzgZpEJUcoBb6tVSsWI0
	 vtStrJe5lJC1cfbXx8QZXBSztd5QAgDSEzcHSj4ojwctB2o4fthvvAmxBmIE/PY2c+pEh
	 aWt9HNIdCd3wcY/YLYc94HK8yJPCXCrK94GuD0j83VfOAUlCk6gCNwQDj5jGEGQVLtzhp
	 4VoKRPBx02MB88s3ucJA8iZsMet4LDYNjE1IY1skDpBg7XIDiaEgUr7abnleg7QFm+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdVaR8ki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746B6606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 23:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdVaR8ki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D101F00936;
	Tue, 15 Dec 2026 23:31:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377494;
	bh=7GQmEAL7ON09firfIRtyTqPW8d7m6UNtrue3z6iijRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OdVaR8ki7Vde3xv6SfZFSXzZQ4iFtUhRjL99DYbPMIzCNNSigIFs09Yfev+/Apxbf
	 gjMS2VGQT5dVT6vF44RJWOrsoH2htJZ2vd8vgu+XLg60NCfGsmUBmhOYLKmZX0jKJh
	 HlPlRcAGuT7SM6wHESByw8iTDa4XxDx4HnNCbJtOFiF+SukD6NmgmAVzKxaReR/EXY
	 PuuH2t6XyaLQvfoThqTl2zuURscNCxc4frKzooMBMbzWGtLsu5o8KrqVQN4MFR0A2j
	 MOOFoRaw3GD+BI9opNw2JCNZwmMpcU0D7mo1mQONkZeFo/FEqMdz/niRI18g2i5P/L
	 ppt0TDd3AdvPw==
Message-ID: <sashiko-outbox-271589@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Boettcher" <p@yai.se>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261215231734.1290225-1-p@yai.se>
References: <20261215231734.1290225-1-p@yai.se>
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
Date: Tue, 15 Dec 2026 23:31:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xfs: Fixes trailer cites f273387b0485 instead of 3a1af6c317d0
--

commit 453b4e693926e7eb933582c007439cfa21dab7ba
Author: Patrick Boettcher <p@yai.se>

> xfs: attach dquots before joining the inode in xfs_trans_alloc_inode
>
> xfs_trans_alloc_inode() takes the ILOCK, joins the inode to the new
> transaction and only then calls xfs_qm_dqattach_locked().  On a dquot
> cache miss, xfs_qm_dqget_inode() drops the ILOCK around
> xfs_qm_dqread().  In that window another thread can take the ILOCK and
> join the same inode to its own transaction.  xfs_trans_add_item() then
> links the inode log item into the second transaction's t_items list
> while it is still on the first one; the list_empty() assert that would
> catch this only exists with CONFIG_XFS_DEBUG, and CONFIG_DEBUG_LIST
> does not check the entry being added.
>
> The first transaction's t_items list no longer leads back to its head,
> and the next walk of it never ends.  We hit this with concurrent
> O_DIRECT writes to a file with shared (reflinked) extents on a
> filesystem with quotas enabled, after a mount: the direct write CoW
> path, xfs_reflink_allocate_cow() -> xfs_reflink_fill_cow_hole(), calls
> xfs_trans_alloc_inode() without attaching the dquots first.  One writer
> spins forever in xfs_trans_buf_item_match() with the ILOCK held:
>
>   xfs_trans_buf_item_match+0x84/0xd0
>   xfs_trans_read_buf_map+0x72/0x270
>   xfs_read_agf+0xb6/0x160
>   xfs_alloc_read_agf+0x54/0x200
>   xfs_alloc_fix_freelist+0x3df/0x520
>   xfs_alloc_vextent_prepare_ag+0x2f/0x120
>   xfs_alloc_vextent_iterate_ags.constprop.0+0xa2/0x220
>   xfs_alloc_vextent_start_ag+0xcc/0x1f0
>   xfs_bmap_btalloc+0x313/0x6d0
>   xfs_bmapi_allocate+0xdf/0x2d0
>   xfs_bmapi_write+0x2d8/0x640
>   xfs_reflink_allocate_cow+0x3a6/0x450
>   xfs_direct_write_iomap_begin+0x258/0x780
>   iomap_iter+0x44/0x2e0
>   __iomap_dio_rw+0x210/0x870
>   xfs_file_dio_write_aligned+0xe2/0x170
>   xfs_file_write_iter+0x1ff/0x290
>
> The second writer sleeps in xfs_qm_dqget_inode() waiting for the
> ILOCK, its transaction holding only the inode item.  Every other access
> to the inode blocks behind the ILOCK, the filesystem cannot be
> unmounted, and only a reboot clears it.  Reading the lists with drgn
> during the hang showed the first transaction's t_items head pointing at
> the inode log item, and that item and the second transaction's t_items
> head pointing only at each other.
>
> Before the commit below, xfs_reflink_allocate_cow() attached the dquots
> before joining the inode.
>
> Attach the dquots before joining the inode, so that the ILOCK is only
> dropped while no transaction references the inode.
>
> The problem was found, the fix written and the testing done with the
> help of an AI coding assistant (Claude Code, model Claude Opus 5.5);
> the change and this description were reviewed by the submitter.
>
> Fixes: f273387b0485 ("xfs: refactor reflink functions to use xfs_trans_al=
loc_inode")
> Cc: stable@vger.kernel.org
> Signed-off-by: J=C3=A9r=C3=B4me Bertorelle <jerome.bertorelle@vsora.com>
> Signed-off-by: Patrick Boettcher <p@yai.se>

[Severity: Low]
Should the Fixes tag cite 3a1af6c317d0 ("xfs: refactor common
transaction/inode/quota allocation idiom") instead?

Commit f273387b0485 ("xfs: refactor reflink functions to use
xfs_trans_alloc_inode") only converted reflink callers and did not modify
fs/xfs/xfs_trans.c.  The join-before-dqattach ordering in
xfs_trans_alloc_inode() was introduced when that helper was added:

  Fixes: 3a1af6c317d0 ("xfs: refactor common transaction/inode/quota alloca=
tion idiom")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215231734.1290=
225-1-p@yai.se?part=3D1
