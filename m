Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958486;
	b=WPwzp0nb36qT6xAuPkPOnFdiYbOboW0FiISZc+1cc/f0qgsOQWoXDuOFPJh/mpzuTsP+
	 dYPmpBud+uDV9YaoIYF5Ge9yaQASmR21S0Tdn26nUVG0iP0Xr5f8zz7p3PPa0xlSRPShL
	 F2QmXYPurgAZE7P0r3l8lECTR6Qk7/3g6ph5EvmoKuefWs4MQcNw/I8a9Fmacfy0Caxey
	 05fOphYrv05kOTfdN5Omwn+KzLcYV4uDPULUSWteufzwaAi+V46MybAeY9U9GH+yl1WSB
	 qakYdPk7zNB0/MDfdzEcuBA/007lLK3h6vakcqsiGTLqpBVBQkNT+GBW5I9nADEof/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OyFPxXoUppkBsvUg5wxfn2JIVRRI0/76jVq539Vcd00=;
	b=yLVPTAgye6oGp+5Rff49aScGc/W9peHBVxqlXo0eb+3/lPLpiTMC81Kat2N9b9RTS5tv
	 F+LHggtTSUMeDOL2bFkFr0cuVnu56GXlzI9+Oce6EGkngzHX8iujDp7DflVWef7w2xZAK
	 qK7MRzetp4JwUDjXVXTE4JLjATkSgZmWFeiyPg2kUIdOJ6pKl7tUh6Jx6XOXJqkM4pfIA
	 GE61W4sqHjUKtmL6npsMQ8OnHPGQ8LCIZxUnIktuSsiA1/T+AYCjKC5jlI7web/uH6kIP
	 cDgKkjXq11ZefRzj8fbqRZPjkkl21otVx0B96MFIjrSruaufPGWLWDmXzTo0Jpy3keg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQZe9Jad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FD3606A31A;
	Tue, 22 Dec 2026 16:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bQZe9Jad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 505B11F000D9;
	Tue, 22 Dec 2026 16:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958486;
	bh=OyFPxXoUppkBsvUg5wxfn2JIVRRI0/76jVq539Vcd00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bQZe9Jad0Ps7fxIuGpw2YCElSDWkP2l23IXSrunaVLQxTuh0eBj7M/D78h3AaLoRs
	 qOdSlquKeet2GmPt2d9eir0stHCRXsjiAcIu1XswVyThvaQicZbsaauI/Ni+q6zR7j
	 UMId4YfvBSzZg0tBp+bqaGtVnHkGil0MlvZzzesXClJ7ZZb9kV/bNd7Rbvk9gghcix
	 vbGzKk8OrT3o7vTid3DiKGiLsofDzj4xQPhhr+SO+sGQEhlDJa8cagqNofP3Af3SzP
	 WqVrcvGJpESjEgPpW+FINXneylfVlI+W6J2c9QuXSszN2Y07smqVq1wKtTsx9brt1E
	 8X1XlrnaSQrIQ==
Message-ID: <sashiko-outbox-284651@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 07/23] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-7-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-7-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 16:54:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unreliable i_dealloc_clusters release on shrink
  truncation error
- [Medium] ntfs: unconditional runlist scan on eviction in
  ntfs_evict_big_inode()
--

commit b9536b16a13fcd6f3e6c31cc5830d2c35d4d5ede
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations from the
runlist during inode eviction in ntfs_evict_big_inode() and on runlist
truncation failure in ntfs_non_resident_attr_shrink(), while removing
the counter-based release from ntfs_non_resident_dealloc_clusters().

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 583e3cb4ef6c6..23963b75abda1 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -4639,8 +4657,12 @@ static int ntfs_non_resident_attr_shrink(struct nt=
fs_inode *ni,
>  		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
>  			/*
>  			 * Failed to truncate the runlist, so just throw it
> -			 * away, it will be mapped afresh on next use.
> +			 * away, it will be mapped afresh on next use.  Its
> +			 * delalloc runs go with it: give back what is still
> +			 * reserved for them.
>  			 */
> +			ntfs_release_dirty_clusters(vol, ni->i_dealloc_clusters);
> +			ni->i_dealloc_clusters =3D 0;
>  			kvfree(ni->runlist.rl);
>  			ni->runlist.rl =3D NULL;
>  			ntfs_error(vol->sb, "Eeek! Run list truncation failed.\n");

[Severity: Medium]
Can releasing ni->i_dealloc_clusters here leak or double-release
vol->dirty_clusters?

At this commit, ntfs_write_da_iomap_begin_non_resident() decrements
ni->i_dealloc_clusters outside ni->runlist.lock and zeroes it on mapping
errors while LCN_DELALLOC runs remain.  Releasing that stale counter
before clearing ni->runlist.rl corrupts vol->dirty_clusters until unmount.

Later commits in the series ("ntfs: punch out the delalloc reservation of
a failed buffered write", "ntfs: do not subtract allocated delalloc
clusters twice", "ntfs: count the delalloc clusters of every attribute
extent") fix those races, but ni->i_dealloc_clusters stays 32-bit.

Because ntfs_rl_truncate_nolock() leaves ni->runlist.rl intact on error
under ni->runlist.lock, deferring ntfs_release_delalloc_from() until
truncation succeeds and calling ntfs_release_delalloc_from(ni, 0) on
failure avoids relying on the counter.

This change to ntfs_non_resident_attr_shrink() is also omitted from the
commit message.

[ ... ]

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426a6..c198780502c9f 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2484,6 +2483,14 @@ void ntfs_evict_big_inode(struct inode *vi)
> =20
>  	truncate_inode_pages_final(&vi->i_data);
> =20
> +	/*
> +	 * The dirty folios dropped above never reach writeback.  Give back
> +	 * the reservations of the delalloc runs they had, for named streams
> +	 * and attribute inodes as well as for base inodes.
> +	 */
> +	if (NInoNonResident(ni) && ni->runlist.rl)
> +		ntfs_release_delalloc_evicted(ni);
> +
>  	if (!vi->i_nlink) {
>  		if (!NInoAttr(ni)) {
>  			/* Never called with extent inodes */

[Severity: Medium]
Does this unconditionally scan ni->runlist.rl on every evicted
non-resident inode, even when it has never had delayed allocations?

NInoNonResident(ni) is also set on read-only mounts, clean files, and
indexed directories (AT_INDEX_ALLOCATION).  During icache reclaim
(prune_icache_sb()) or unmount (evict_inodes()), this turns an O(1)
kvfree() into a linear walk over cold runlist pages right before free.

Because LCN_DELALLOC runs are only inserted in
ntfs_write_simple_iomap_begin_non_resident(), gating the eviction scan on
an ni->state flag (or checking vol->dirty_clusters) would keep clean
inode teardown O(1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D7
