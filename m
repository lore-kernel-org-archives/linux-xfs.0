Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420529;
	b=2I6EoSCnGqmm6TVpOTwpmIz2YnohQjvZZpOfSDQG6gVLrN+hBa5v3GHJ+S6k5wOYYrEe
	 dji4Bx8D/9OhEXkR+9z1RgmShwJylQk8aTk4Mu1bwPzHuxG+CAcywXD0Jw+cldbnX2ZAQ
	 X1vkFA8fpp9JqSLRowjxLrbMvSwEnn/W68uOXz4HCnPPc9pPHsskUvjXiSmDNz+xkHvgP
	 4BFUK93PSXQXrjEhblLIeUn4dSp8f415hntGl0u4RDOilac2jXRX3i9qsgNijw7KKUOCs
	 D55s4yeg/5uQJWGEM3qm/BDdKQW6kZJvt+H6+STU5Aah6UMHRIk9v45RxtHB9kvehGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b4ByAiAqMtXn/RPUpTLHxlsLuCOFjMO/mllXxx9D5bs=;
	b=V7fdSFpkOsp/kAGMDRJycZud7xjjL1JrnFG5WDjQHwwGBKpZvdCXDpsLJtyouALEvJtP
	 87XP533nPTmgsWsWcSFSB4ve41yPJdtapT+EOCbB7NooHkWq35GFFZOqQWVel4bzt9eEe
	 GYH6bi4L8bw3+VkL2CYpgFVPtKpqcERne4tRhKMkh7Xp4RsqV3+oOMa3Laoyu4wDs7gZ/
	 03OkTx/LrGATWHNZhC+sKLDE2OEBdbd9Rhqo1U/5msvKRLC0c0TsfHMlgWcYcuChfviY2
	 UNoeuMVtEdcKt7U3JHeBZuiGHAd6uHtqkDY9L0mNbq40BDbfGfJCpKR42vSelJAXAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9unwMnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583B7606A320;
	Wed, 16 Dec 2026 11:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9unwMnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF071F00936;
	Wed, 16 Dec 2026 11:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420529;
	bh=b4ByAiAqMtXn/RPUpTLHxlsLuCOFjMO/mllXxx9D5bs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b9unwMnNGqni2moeWGsTXdNJDya236Kzvnq4P5joGrUEnhauKoMttXjGAe57+Dq2M
	 oGtJUOIcm5ItO5mqnPwz2uK+WQzjavkrP/tQmVrgWFx7Yxt9Ma23lDgYyxiECXqeLF
	 Yw5dGJck0GKIqYHHe9FEdNKgGirC2W2I59QDya68ScSzXuQzR2Z7DlN8cyM7N9QSqX
	 1wILofxnW7b6NtFh8uaf9Aqc9XSZGQogMPFmH9SVOalygn5C7RsPvQitBr0f/Upt4H
	 NJI3bEbN9+fyTjcu0LYhlc8IKb7X/cFEwheshtIBfcPYlpEyzpJp1xMsq2/VjNV2Dy
	 gLblPLt4uJiWg==
Message-ID: <sashiko-outbox-272893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ext4: drop the punch hole writeback drain on the
 iomap path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhang Yi" <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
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
Date: Wed, 16 Dec 2026 11:28:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Critical] ext4: dropping punch-hole drain in ext4_punch_hole()
  corrupts freed blocks
--

commit b961dc46e1ed725d2e5140aca2eff14586a97ddf
Author: Zhang Yi <yi.zhang@huawei.com>

ext4: drop the punch hole writeback drain on the iomap path

This commit removes the unconditional filemap_write_and_wait_range() call in
ext4_punch_hole() on the buffered iomap path, relying on AS_RELEASE_ALWAYS
and iomap_invalidate_folio() to clear the dirty bits of punched blocks.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 0a4793c7f71b9..24bffa6534995 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -5397,14 +5397,7 @@ int ext4_punch_hole(struct file *file, loff_t offs=
et, loff_t length)
>  	ret =3D ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed=
);
>  	if (ret)
>  		return ret;
> -	/*
> -	 * On the iomap path, partial invalidate of a folio without an ifs
> -	 * leaves sub-block dirty bits uncleared.  Drain writeback before
> -	 * removing extents so that any bio in flight on a partial folio
> -	 * completes against blocks still owned by this inode.
> -	 */
> -	if (ext4_inode_buffered_iomap(inode) ||
> -	    (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed)) {
> +	if (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed) {
>  		ret =3D filemap_write_and_wait_range(inode->i_mapping, offset,
>  						   end - 1);
>  		if (ret)

[Severity: Critical]
Can dropping this writeback drain allow writeback to corrupt freed blocks
when a partially punched large folio is writably mapped?

When a dirty large folio has a dirty PTE on an unpunched subpage and a
page-aligned subpage is punched, truncate_pagecache_range() leaves that PTE
mapped.  truncate_inode_partial_folio() clears the punched block's dirty bit
in iomap_invalidate_folio(), then immediately calls folio_split_or_unmap().

Because iomap_release_folio() returns false for dirty folios, folio_split()
fails with -EBUSY and falls back to try_to_unmap().  try_to_unmap_one() sees
the dirty PTE and calls folio_mark_dirty() -> iomap_dirty_folio(), which
sets dirty bits across the entire folio and re-dirties the punched block:

CPU0                                CPU1
ext4_punch_hole()
  truncate_inode_partial_folio()
    iomap_invalidate_folio()
      clear punched block dirty
    folio_split_or_unmap()
      folio_split() -> -EBUSY
      try_to_unmap()
        iomap_dirty_folio()
          re-dirties entire folio
  folio_unlock()
                                    ext4_iomap_writepages()
                                      ext4_map_blocks() -> extent valid
                                      submit bio for punched block
  down_write(&i_data_sem)
  ext4_ext_remove_space()
    frees physical block
  [block reallocated]
                                    [bio writes to reallocated block]
                                      <-- silent data corruption

Because ext4_iomap_writepages() takes neither i_rwsem nor invalidate_lock,
it can submit a bio for the re-dirtied block before ext4_punch_hole() takes
i_data_sem and removes the extent.  If the freed block is reallocated before
the bio completes, writeback silently overwrites another file or metadata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103911.3301=
249-1-yi.zhang@huaweicloud.com?part=3D3
