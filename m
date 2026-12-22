Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959928;
	b=OC5p1uMFn81N1GG6NWNPNl1o05lPgn5NTEb0jBatCDgG1+z4gXc/nU3rkvvrmY+0WKKe
	 NdLNHryFe8JjatqtoOAsd/AywmC6EnhE+agATWlUKY1BuWzAqJ0/s09qg3BGFumZH2mBo
	 4Izegi06VHnwcGQ7+8zW1Rcr3CxDUu30Eeb8aAhum39+O/ZvoNRO1n69YN+ppJ5qJtRgG
	 Ekedg9/Y/DZRBQuJtV6oSZpMTx7rwG7qsxGSVf0ge9NrpqQBKNTPlgVDJoJ0oyJGKxoTY
	 idJouhhRyBbjsXGa7roCx02Wn1cU7rOIHz7eu9u67NVEWdvUgdNva+vPXaNLQ3aa5Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V+H2Dgeg0Eo3PHRU3Xxf0tpzJ4+0v9PgBxBD+3GLSgM=;
	b=VBfpz00ySGtbAkXuBKjrHff8tIA+fkLO0CDB7vqa4OgywXeO9pPydD7tvghAHFlS63Mc
	 ZNkdIsOnvChVjuH//awpKULQwnFKaw9ij/xvJupIC7m5YJA1CP3evlReM7iVulhMIwgRy
	 KSdzH+GssM6JatXdaZ4cgd34tdw3Nn/8N7CkFngKle3hlN0RaiNpkrY7qzllBouJgQxbJ
	 iHcFNjV2mRFGSHuX8qwRwfaD7CvYeKWWfGsIo4cqZ8CEbhtOmBZwzNyBtnuP/8oZRa/LD
	 +r3zcfSvNfyMn02ftdOUlNVT6uL2V/pOetfeRt0ilJfXyv2S6ZGEvcBtAL/gYisiwaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=em5uKgVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0264B606A31A;
	Tue, 22 Dec 2026 17:18:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=em5uKgVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D051F000DA;
	Tue, 22 Dec 2026 17:18:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959927;
	bh=V+H2Dgeg0Eo3PHRU3Xxf0tpzJ4+0v9PgBxBD+3GLSgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=em5uKgVfTfVj+A6PD3AdMU37ylYBIYqOeT+ioDq1Rua+Bpgi0WjDztMNKWWhGmOdH
	 bIHsNPx6MAhFu4lQb/BuO62s5Si6dj5u4i/cLeiIizKNgzYnD2UolOo+56GPi7nE+g
	 RvsPtB3741ndU6o73lxaUShlh1gqplmlNnHIP16Q1iylIIjtnYsgWEhRoLkmMQQXxG
	 t0/Q6MzCS4rgJOqSyJCTnf1wvWXC2SG+cDBh/ZyO/cCJLTrulUJivwyrM5c3M0E3Z9
	 s2TTnJOfSCnc3CWyvV6ZoJWQFZuLDtzgf+9B9bfosc6GPxwMZOSK8e2xWHZUNElnzE
	 RR8ujytC1eydw==
Message-ID: <sashiko-outbox-284705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 14/23] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-14-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-14-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:18:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock during zeroout
--

commit c7cf886decdfa702abbd0f01c855147d8444bc51
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This commit adds a zero_new parameter to ntfs_attr_map_cluster() so that
partial-cluster write faults zero newly allocated clusters on disk before
merging them into the inode runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6ae54893b1456..c5c5f3daae145 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5755,6 +5755,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
64 vcn_start, s64 *lcn_start,
>  	WARN_ON(rlc->vcn !=3D vcn);
>  	lcn =3D rlc->lcn;
>  	clu_count =3D rlc->length;
> +	/*
> +	 * Zero the clusters before the runlist shows them: from then on
> +	 * readers map them, and they must not see what the clusters held
> +	 * before.
> +	 */
> +	if (zero_new) {
> +		err =3D ntfs_dio_zero_range(VFS_I(ni),
> +					  ntfs_cluster_to_bytes(vol, lcn),
> +					  ntfs_cluster_to_bytes(vol, clu_count));

[Severity: Medium]
Does calling ntfs_dio_zero_range() here hold mrec_lock and an exclusive
ni->runlist.lock across synchronous disk I/O?

ntfs_write_da_iomap_begin_non_resident() holds both locks across
ntfs_attr_map_cluster(), whereas previously it dropped them before
zeroing.

Because blkdev_issue_zeroout() waits synchronously for storage I/O,
partial-cluster write faults on large-cluster volumes now stall concurrent
reads and metadata updates on the inode even at disjoint offsets, and
serialize zeroing I/O on the inode to queue depth 1.

Since the clusters in rlc are already allocated in the bitmap and not yet
visible in ni->runlist, could zeroing be performed without holding
runlist.lock and mrec_lock (re-checking the runlist after re-acquiring
them)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D14
