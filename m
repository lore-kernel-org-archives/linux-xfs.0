Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838067;
	b=KNnXVJH2SumTlP7ZfMqC5aZHdCNvXIhYIWpF2pTXvfRxdTTGNTYM72FGKQuUrtbN9iN4
	 G7ITdA9kh5QWUCpVuUyU+BfKtNiIDYQ92D9WtSzMlA8Qbtf9JD0ur4icM7Kw8/ntFphRP
	 ZyqGRIAz+qLM5xjrKsknx7m2aB1MRv+HXEp7GK9F5YcB4l4/32tpc/9Mg/V6IoIciNKvs
	 i9gaNLdJbCsrG+5zfG14Cxy1D9/TEwamD46oEnetMT2KiFgYILY9lsudJ1Xn8frxMETyU
	 kn/RadTbFQOh0IOFi0ojDs2nu7sFuMPU+160gm0JxSNfUyDI7/kFxsgB0g6KO9hSkQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TqhxCipxI6NwXlqpXNfK90WgDSq5MfvZPoS0LjE6L0E=;
	b=lS2XjCHG99lrCHxVrJu7LDSkHZDfFzHBtjP9TdKBCkEg0VPPKms4EbqAL3O4TfZcE64I
	 cUfDtBa3KoX0b7JfIQMei+KdoEIUlYowx8V4Gd14Ys11XlmvMWcg+IkEjQap4C8XoLPMh
	 QK+F4O9WTVU4zkqDhA93t8809n0T8707+UdMFloX++UETR05REvyFZ4w8RD+wLp+TZYXU
	 L3qxvPTt+w1bSjuh5Oa4s9dbrSVG+O4p5tK7fTTROH5ybQ4Kw79a8w5ijrzzyG+SZRBe7
	 G8gh7BE6uycm1n/nA5kse31Ycz6ILl0T33k1dZpyS9/UVA7wZ47NJXXDwJxgBmJuw+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3sVxJkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427BD606A31A;
	Mon, 21 Dec 2026 07:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3sVxJkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00AD81F000D9;
	Mon, 21 Dec 2026 07:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838067;
	bh=TqhxCipxI6NwXlqpXNfK90WgDSq5MfvZPoS0LjE6L0E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I3sVxJkpsq7+YC1G1j+61UhiYjjF4aEKU1hg+CCv/rB05DyN4OosBWjkH7Q851qbe
	 WnQ2Qbl7B51+sWxgPSQiqJcgsgrGoAtbn4J2cA7jKSph690lZeM4NiPQ+nhXikL911
	 yqDzNIx3GM5G7Q7XZEjHydA+53g+uCa4k9Q8ivaIjETqq2AuLTa/Sv/LPAGJCsQ8kS
	 eSQ6DlptUuTZPReZUqmrccV+J8Qt73wWX147z/7ZmCVb7E4gxeMTd4DpWbwsge9Chg
	 Z2Wxqu4zCuOvstZS69GEANYoFgkEtDgoLJjVJea8TceeAZKJqb9fiLesD8McbqB4V2
	 kN9gUpEwDCOLQ==
Message-ID: <sashiko-outbox-281101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 06/20] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-6-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-6-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:27:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unconditional runlist scan on eviction in
  ntfs_evict_big_inode()
- [Low] ntfs: discarding runlist in ntfs_non_resident_attr_shrink()
  leaks delalloc
--

commit a1b98ec2636d48c7a82e4118c0d3252ce4260f44
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations from the
runlist of any non-resident inode during eviction in
ntfs_evict_big_inode() and removes the counter-based release from
ntfs_non_resident_dealloc_clusters().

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
Can removing this counter-based release leak vol->dirty_clusters when
ntfs_non_resident_attr_shrink() discards ni->runlist.rl?

Eviction now releases delalloc reservations only by scanning
ni->runlist.rl, but if ntfs_rl_truncate_nolock() fails in
ntfs_non_resident_attr_shrink(), the runlist is freed without releasing
LCN_DELALLOC runs below first_free_vcn:

fs/ntfs/attrib.c:ntfs_non_resident_attr_shrink() {
	...
		ntfs_release_delalloc_from(ni, first_free_vcn);

		/* Truncate the runlist itself. */
		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
			kvfree(ni->runlist.rl);
			ni->runlist.rl =3D NULL;
	...
}

On a corrupt image with highest_vcn =3D=3D 0 and mapping pairs shorter than
allocated_size, writing at VCN 0 inserts an LCN_DELALLOC run.  Truncating
past the runlist terminator then enters the expanding branch of
ntfs_rl_truncate_nolock(), where ntfs_rl_realloc() can fail with -ENOMEM.

Once ni->runlist.rl is discarded, ntfs_evict_big_inode() can no longer
release that reservation and free space is leaked until unmount.  Calling
ntfs_release_delalloc_from(ni, 0) before freeing ni->runlist.rl on that
error path would avoid the leak.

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
Does this introduce an unconditional linear scan of ni->runlist.rl for
every evicted non-resident inode?

Previously, evicting a clean linked inode passed ni->runlist.rl directly
to kvfree() in __ntfs_clear_inode() in O(1).  With this change,
ntfs_evict_big_inode() walks every runlist_element in cold memory right
before freeing it.

This also runs on read-only mounts, clean read files, and indexed
directories with AT_INDEX_ALLOCATION, faulting cold cachelines and
vmalloc TLB entries during icache reclaim or unmount.

Since LCN_DELALLOC entries are only inserted in
ntfs_write_simple_iomap_begin_non_resident(), gating
ntfs_release_delalloc_evicted() on a sticky bit in ni->state set there
would keep eviction O(1) for inodes that never used delayed allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D6
