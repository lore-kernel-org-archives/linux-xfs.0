Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900467;
	b=HyRm70Lh1qciZQIHwVniV1QWjdory0mA+TbBhQzUUqRDKmOD9dEFGnyjFi/B9mFT2CNq
	 0lRh2+o+gpVVZudrLkR1b4MbOtpqjw764gK+zSDedBp13dh0K7DYna0jTWfviH0HyZOqX
	 jQ+cX8Cl0LwTdvdqD1sehUJbw6ABoUEi/OC3WkmsxhMeDvqBTseJqUb0BTRTfJrxuzuks
	 YOfRinCIt1rR54KoJpsGMjCyLBqBqYCt3lP8IUDfgXBIkZRsn+yyyI1hzkDdPXtJ0gCR+
	 OsJMDgndfuoS3wEGEeBZfBF53ayrQwrSDN6fCEQZzG8Nv4Djj4EYDPzzOUiZzTIsDoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WpX5BuLcjBWICU6jpgqaCJ/DVVuFABJ5MUjheAol/MI=;
	b=p3lZTa3RSP1+S9R8RhzD+lrKi3otUiNhe5bvuh6FXoPVzyrJhhzs9qFF3ubUfMvxN6BI
	 eNnzl+R+dP1gt25OKO0OzhdpKsD+fufZyhZ+SOlxjR42ZXPOtpyNJJwig9TSmANmVEQbg
	 JIjtGvnnydgcFFQbu1/mDonv8uYLY4MqQZtWg0p4hJEh7ag4xE2vbWeF2xoWF6SnFzNgB
	 T8Qpr1bQC6m7q8i22P7vbtbF9GKc5vShTbj5Tta6S1+bx0GdGviL6vx815QIjqQ5tTsja
	 zFqD2YFo0kdigxqlcfOAKJP1WuD3nTkcA2yBHuxeXjOvngpXvlrS1am4Yf6ksHxjZqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aza5t9+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5AF606A31A;
	Tue, 22 Dec 2026 00:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aza5t9+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A531F000D9;
	Tue, 22 Dec 2026 00:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900466;
	bh=WpX5BuLcjBWICU6jpgqaCJ/DVVuFABJ5MUjheAol/MI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aza5t9+flCfR3FeOUHp7MV0qtnwTPRA3+HByhK7K2bqtrk6l8BMTNFW6AoPwkzKKs
	 UcrkTe02NHRZhkLacoJJsZiSsWK+6TR4lr7+F+SinXp/pb0QVLTSzlouaX1EfTi0e2
	 kcloLkH06lI3OmKwE9cw2SDDPs4xkGYIO7FUvGcacxdsUsxrEn4QZ/NB0nE+UicpKR
	 smM18td/L6KY7T8JosxNbho4NdCWf8Zblj33yfCCiZWMOE+TgErguRjamceqcWxeCG
	 cc+tGFUZitEnv8Sk46sXzUWCw/pl5qXCu2l5zadpMuqA3qXx1oFL5Ou8Z2Dp1DNLFN
	 fEr+osusxCZBQ==
Message-ID: <sashiko-outbox-283572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 06/22] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-6-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-6-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:47:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unreliable i_dealloc_clusters release on shrink
  truncation error
- [Medium] ntfs: unconditional runlist scan on eviction in
  ntfs_evict_big_inode()
--

commit 420ffbab5e3723a92d61294a01c263eeace6c87e
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations by scanning
the runlist in ntfs_evict_big_inode(), removes the counter-based release
from ntfs_non_resident_dealloc_clusters(), and releases reservations on
the runlist truncation error path in ntfs_non_resident_attr_shrink().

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
Can releasing vol->dirty_clusters from ni->i_dealloc_clusters here leak
or over-release reservations?

At this commit, ntfs_write_da_iomap_begin_non_resident() zeroes
ni->i_dealloc_clusters on mapping errors while LCN_DELALLOC runs remain
active and decrements it after dropping ni->runlist.lock, so the counter
can be stale here.  Later commits in this series ("ntfs: punch out the
delalloc reservation of a failed buffered write", "ntfs: do not subtract
allocated delalloc clusters twice", and "ntfs: count the delalloc
clusters of every attribute extent") fix those counter updates.

Even with those fixes, ni->i_dealloc_clusters is a 32-bit unsigned int
while runlist lengths and vol->dirty_clusters are 64-bit, whereas
ntfs_rl_truncate_nolock() leaves ni->runlist.rl intact on error under the
write lock.  Calling ntfs_release_delalloc_from(ni, 0) before freeing the
runlist would avoid relying on the counter.

Also, this change to ntfs_non_resident_attr_shrink() is not mentioned in
the commit message.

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
Does this unconditionally walk the entire ni->runlist.rl on every evicted
non-resident inode, including clean files, read-only mounts, and indexed
directories that never used delayed allocation?

Previously, __ntfs_clear_inode() passed ni->runlist.rl straight to
kvfree() in O(1) without touching its elements.  During icache reclaim or
unmount, scanning every runlist faults cold runlist memory right before
freeing it.

Since LCN_DELALLOC entries are only inserted in
ntfs_write_simple_iomap_begin_non_resident(), could this call be gated on
a bit in ni->state set there?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D6
