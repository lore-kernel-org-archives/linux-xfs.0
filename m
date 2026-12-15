Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298228;
	b=IQ0aaDwJrBuEyoyVdktUNY/4Lq9D6FFKadeWU4Hc7co20H7c6bJDl4h2gnKasNRjOI+y
	 m93rKAq7YQTVNEcvCrsuS/gbaHaG4ytAoXbAk7iSs/5LoVO3I54k6lmnloLPn4E5EDzQ+
	 1cou5OGZDPQYDXQSXxCXCcgmZhyvxEWPTtFH4AVB1UZ9BVD8qz1vtpFSZAADsZyF5OZ+w
	 VySRfhhx9ZchLmYpL0Y0AMB7DkcKGSHBYHt1S9kAYDSBpAe77EdJCJryVgX4tvi0/NOJa
	 vhIzA3xSMkyVxG0cW3GHf83HEH6qxsFT3m7wGbmdI96FvdpPWZgyPzfFYEE0g8fW2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u4zdd4GoZVVgn8QZdWWkJlr6ZxZTWd7kg8lyrBRwwRA=;
	b=E6XV8irwICFgcICv/CSgOLO2RFTmrOD/FuBLJ6lNoH2aO4/vQ3YKQ7YxqP8KhGSp0gbk
	 8uorOdSU8vorY+KYenHcHWpLnnnUc38LD2YCx171ZU/3tvjAufTPSQ8gCWhafEz5oGhwd
	 33fal1Nt2zDiijnnp/OC4GtH3m1ZZZwDwSe4khyi1uQpwmLNL6wld61jRTs1v8F9NKX7O
	 gUX7kEUoVyUgW0cXRrB2x2atxjsJy6N9GwVojCatZrS0/Aojab4XjDxtfRxMH4Q0jDsgg
	 uEvRXEOmVd0zTjawZQ9zhLugCTnR2ERWhZ+xw4LZUpPnPq74TRLppm2EeuBU+9okrBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFUvgaZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8F0606A31D;
	Tue, 15 Dec 2026 01:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFUvgaZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B7F1F00936;
	Tue, 15 Dec 2026 01:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797298227;
	bh=u4zdd4GoZVVgn8QZdWWkJlr6ZxZTWd7kg8lyrBRwwRA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iFUvgaZDJ/R9eScb0/EIDVT1XnhLQJpDhefwGALLZKHFAWtxYPly+iJnB7mkM6sN9
	 k/ZxkPXnVKCqA6ofXc6nxDkgAIgU317wH21QCfL4K/aGro1NsDRJiNGO8DFP20vYje
	 TOu1mlrZMz1z11kkB+oBzuC4PcclA/M8wLD3z6YdlfGzd1WmEX6iV9MqfffcYmj1XB
	 crAH3hyyygnIFaZFs/YSbjcmGJM/XkC88vnRK9Kyd4eNYhsvgEqX98cAlyHXPMdW1/
	 CaHhyXAVSTK8Ifhr9px/cUKpsKlXDqMyUtszuC1/j3E3UXoRps8JfEULlDnBcb7wRY
	 rTHIZnaVi0d2A==
Message-ID: <sashiko-outbox-269781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/18] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-6-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-6-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:30:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional linear runlist scan on eviction in
  ntfs_evict_big_inode()
--

commit bc3f84511cb845ded200726fe538237799dc8361
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed allocation cluster reservations from
ni->runlist.rl during inode eviction in ntfs_evict_big_inode() and removes
the counter-based release from ntfs_non_resident_dealloc_clusters().

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..a3a114d854278 100644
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

[Severity: Medium]
Can this unconditional scan of ni->runlist.rl cause a performance regression
during inode cache reclaim and unmount?

ntfs_release_delalloc_evicted() calls __ntfs_release_delalloc_from() to walk
every element of ni->runlist.rl right before __ntfs_clear_inode() frees it.
Previously, evicting clean linked inodes freed ni->runlist.rl via kvfree()
in O(1) without touching its memory.

Because ntfs_file_release() keeps mapped runlists attached until eviction a=
nd
NInoNonResident(ni) is also set on indexed directories and read-only files,
eviction now faults cold runlist cachelines across fragmented files and
directory trees that never used delayed allocation.

Since ntfs_write_simple_iomap_begin_non_resident() is the only place that
inserts LCN_DELALLOC runs, could a flag in ni->state gate this call so
inodes without delalloc runs skip the scan?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D6
