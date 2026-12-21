Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842498;
	b=KCiqvzMoT4aqS5DQBALVyGGxZHkEzWoqz/5yBFr1ht+QIVpWuO7VyGNSBKfqPULimkzH
	 SrlxpeE1omyJTYRv9ruly64HnegFEM6U7ArqMwTQiNhD6yrY4EvXKKDOSvDeVFEBqF2dx
	 tX9eaWO2QZVAc8/sFZ/Pwb64SMd6CT2Q2FykfmVN0KEHFausU/0ifG1r9DfjhJKKi2/O3
	 eViZm2p44dniRMBR9ncNgNWaXhZZg8vd1MR8TbfrI9SvbPLT0zsOF8IhNcbRfUo1kOxNH
	 G1l1NihxFgGvI9G0pTVFZMPxBFHBlpn6w4QpNwdJNx77mAHEtlT4hHTXqLMovPlSbNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6KVrE6ar8DznreYJSBadeosu9PcHpMjgQPeZDxZLUVo=;
	b=UaZep0fxkV1Wdee1BnhZmm9RIGUib1eD9rS371iUKLcuVOg+9/i6fG/OCSAPkc0/cDGC
	 JV38eQlyLTs+Izg4z7rIJh+nlBfeHPs2UeRf3kIq+wQQBJPMSF6c/LgoBGwpo5OPjfx15
	 LtfcOMr+D/rxbXfU2oWHoXPr4SihU4YEdU1c1uuucPbyXzADNFxcqhOy3A9yTsKGCXxhu
	 I1pA7tJTaJSkWj+NxTlW+W1y1i4aFUsUpxRoF/DqB3GQq1bFyK3I+JUZH4mz12OlCExde
	 tYhVW1yk5RxEJp61piObikdn1tqHGxNNnv+tsKCPgwHCMl2ZSaLZUzheRcNMBBLw5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAWVjSLx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8872F606A31A;
	Mon, 21 Dec 2026 08:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAWVjSLx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEDC71F000D9;
	Mon, 21 Dec 2026 08:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842498;
	bh=6KVrE6ar8DznreYJSBadeosu9PcHpMjgQPeZDxZLUVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TAWVjSLxTbgqcHG0NnmrB7AzRnMYGpOCdBhNyD0nHmREXWP16QgWOtfkRcRCNDgnt
	 M1THPkvEg2LEsXMyMnn94GD2BJegXUfx8BwngetzxeF1mCHNOt+aoumYc3+RuoP4Hw
	 kF9ACVIovGyYJgXkmKoGruWfWXUdoydfrY4qoweiD0/WWOHKRrEs9NoXlFXMvh1jBr
	 lu6xMr6cbmJCyarnA3qMY8y7C1ROAQrO02WSGi9eOWMPQg5xMMF962zG0Dh0alHRTN
	 esVrL4p9HZbPulmC66bAAH0koo/a1heiv+6DBDKZ84r/Svs9vhqo/5AVF2gBmSujX8
	 Lo+09y4CT/76w==
Message-ID: <sashiko-outbox-281247@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 06/21] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-6-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-6-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:41:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: unconditional runlist scan on eviction in
  ntfs_evict_big_inode()
- [Low] ntfs: unnecessary external linkage for
  ntfs_release_delalloc_from()
- [Low] ntfs: discarding runlist in ntfs_non_resident_attr_shrink()
  leaks delalloc
--

commit 75cb9081de595b84365d55df93f275500b1f64da
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed allocation cluster reservations by scanning
the runlist in ntfs_evict_big_inode() and removes the counter-based
release from ntfs_non_resident_dealloc_clusters().

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 583e3cb4ef6c6..32361ab9b5b0f 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4460,19 +4460,20 @@ static int ntfs_attr_make_resident(struct ntfs_in=
ode *ni, struct ntfs_attr_searc
[ ... ]
> -static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_=
vcn)
> +static void __ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 star=
t_vcn)
[ ... ]
> +void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
> +{
> +	lockdep_assert_held_write(&ni->runlist.lock);
> +	__ntfs_release_delalloc_from(ni, start_vcn);
> +}

[Severity: Low]
Does ntfs_release_delalloc_from() need external linkage?  Its only caller
is ntfs_non_resident_attr_shrink() in fs/ntfs/attrib.c, so it can stay
static without a prototype in fs/ntfs/attrib.h.  The comment above
__ntfs_release_delalloc_from() also still names
ntfs_release_delalloc_from.

[ ... ]

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index e2618ef8426a6..c198780502c9f 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -430,7 +430,6 @@ static int ntfs_non_resident_dealloc_clusters(struct =
ntfs_inode *ni)
>  		}
>  	}
> =20
> -	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
>  	ntfs_attr_put_search_ctx(actx);
>  	return err;
>  }

[Severity: Low]
Can dropping the i_dealloc_clusters fallback leak vol->dirty_clusters
reservations if ni->runlist.rl is discarded on error?

In ntfs_non_resident_attr_shrink(), a failed runlist truncation frees
ni->runlist.rl after only releasing delalloc runs from first_free_vcn
onward:

fs/ntfs/attrib.c:ntfs_non_resident_attr_shrink() {
    ...
		ntfs_release_delalloc_from(ni, first_free_vcn);

		/* Truncate the runlist itself. */
		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
			kvfree(ni->runlist.rl);
			ni->runlist.rl =3D NULL;
    ...
}

On a corrupt single-extent attribute with highest_vcn =3D=3D 0 and a short
mapping pairs array, ntfs_rl_truncate_nolock() takes its expanding branch
and can fail with -ENOMEM while LCN_DELALLOC runs still exist below
first_free_vcn.  Because ntfs_evict_big_inode() now relies solely on
ni->runlist.rl, those reservations are never released and leak free space
until unmount.

Calling ntfs_release_delalloc_from(ni, 0) before freeing ni->runlist.rl on
that error path avoids the leak.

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
Does this regress inode eviction by scanning ni->runlist.rl for every
non-resident inode?

Previously, evicting a clean non-resident inode freed ni->runlist.rl
directly with kvfree() in __ntfs_clear_inode().  Now every non-resident
inode with a mapped runlist, including read-only files and indexed
directories, undergoes a linear scan over cold runlist memory right before
freeing it during icache reclaim or unmount.

Because LCN_DELALLOC entries are only inserted in
ntfs_write_simple_iomap_begin_non_resident(), gating
ntfs_release_delalloc_evicted() on a bit in ni->state would preserve O(1)
teardown for inodes that never used delayed allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D6
