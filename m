Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843422;
	b=Kcm+JFbHvEDVQ49CXfk/B57ZX51+7kuFvEnE4GFHOUv9sTIlGh68OKY9PQVOOZ9FdKYe
	 JM3yuVInG8ob+vtx8/Y8hdjfbc0CDSfIBM7tRFZ4YHsAxCVgcY8wLjOcnQqy+ROd4WxFh
	 gufLevn0tw0UKgocFcLqhaFGMtrnLoONrImjM9q5WkpaBaZDwMEsAIXEviGFF8C2jmdGT
	 pwX7Tw2goiGXT4CpVoT/uogdhDjfX0yUcXZahQb9UgJIqvEipejrZVu9votZOjhHqnQCx
	 5FPbPrBGLUbvUyUYO/3yuVQqnIs7sIZZuH/xdoOaQhestfhM3hUbfyScRjppf0OKVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BT399/M+a8a69uPLm49GuvYyu2v2RHn7pp4Ik4HmS8Q=;
	b=VXZv2ZGBprLdbA9hW9fw6EqO/jzle0xZLVunlzGNhKB6Ild9Bv/1PDZopkNx6YiZ2Tp9
	 ARuGPPlEZ8ux+zeZyfjxQ9RVkVp6+ssewHnU6i1DnBUzzbcHRkzGxKa5ckOMPSloYbA3y
	 Uwuxwvw9+x7fhSjuk2sBTpl1SB1FCuWBep8E8ENUiPOI/GIvsRsyyHFD3S6XiLg9gBC9K
	 aBzE+yn2WidoL/zwZZ+Qtkc4MBliO4INHfhpogQAk4aHyAB3O2eeRQUXcUaG9QK/BY3Np
	 MLDjY1+HgY/EJ+F2mQsCiOFVU3RTMHjUzp0kHLxCODdU7s6k5HNm/S1Eyhj+P3w7t8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8HCTqCv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0546E606A31A;
	Mon, 21 Dec 2026 08:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8HCTqCv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74F8A1F000D9;
	Mon, 21 Dec 2026 08:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797843421;
	bh=BT399/M+a8a69uPLm49GuvYyu2v2RHn7pp4Ik4HmS8Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8HCTqCv3UJ8oE3Islvy0h+ZXlh0SMKNLjkXUHGKoHwxyi3u4TtyYvSYtU5faqNR6
	 wQqN+CHCP3z6RrEyLkQI8EDepmcBjqvWeyBN3EY9UFFN+VS+jSrL/BIJ3R1DAHOsNU
	 8bLzNyqaysnUNRE0LQaw7/Y22RzBPKWFsI06G4+cjM8kCOs2brer9lGbGlguSyFeTU
	 ywTw2Yd82kklvJScpvs7dmeZzq90CQAhxhRgfiSxMh9z9Iv6Y7D5FTIBvF18ugCLAM
	 vmo8f/Uupy+2paqjV//FtKahnt2yOMC7Y1b7k1U2MUyoC30qSs6kYnpqwTgPluecV7
	 A8al0Gob/1UOg==
Message-ID: <sashiko-outbox-281289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 20/21] ntfs: zero delalloc clusters that a failure
 left partly filled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-20-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-20-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:57:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: sticky NI_DelallocPartial forces sync zeroout on
  streaming writeback
- [Medium] ntfs: NI_DelallocZeroing forces sync zeroout on unrelated
  writeback
--

commit 009625c9a7c4bbc2a2983494bdcd896a1967025e
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero delalloc clusters that a failure left partly filled

This commit adds two inode state flags, NI_DelallocPartial and
NI_DelallocZeroing, so writeback zeroes newly allocated delalloc clusters
on disk whenever a prior failure or concurrent cluster-edge zeroing could
leave a cluster only partly dirty.  It also extends ntfs_uncopied_limit()
to zero the cluster holding uncopied_start even when the copy has not
advanced past its first byte.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index c15ebf1f1efcc..2379041e30cca 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -682,6 +686,24 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
>  			iomap->length =3D rl_length - vcn_ofs;
>  		else
>  			iomap->length =3D length;
> +		if (lcn <=3D LCN_HOLE) {
> +			loff_t end =3D offset + length;
> +
> +			zero_first =3D vcn_ofs ||
> +				(vol->cluster_size > iomap->length &&
> +				 end < ni->initialized_size);
> +			zero_last =3D max_clu_count > 1 &&
> +				(iomap->length & vol->cluster_size_mask) &&
> +				end < ni->initialized_size;
> +			/*
> +			 * Zeroing dirties a cluster larger than a page folio
> +			 * by folio, and can fail in between.
> +			 */
> +			zeroing =3D (zero_first || zero_last) &&
> +				vol->cluster_size > PAGE_SIZE;
> +			if (zeroing)
> +				NInoSetDelallocZeroing(ni);
> +		}
>  		/* before writeback can see the new delalloc clusters */
>  		ntfs_set_uncopied(ni, offset, offset + iomap->length);
>  		up_write(&ni->runlist.lock);

[Severity: Medium]
Can setting NI_DelallocZeroing inode-wide force synchronous zeroout on
unrelated writeback extents and create a lock convoy on ni->runlist.lock?

On normal error-free unaligned or partial hole writes when cluster_size >
PAGE_SIZE, NI_DelallocZeroing stays set across ntfs_zero_new_cluster().
Concurrent writeback on an unrelated, already fully-dirty delalloc run
sees the flag and passes zero_new =3D true to ntfs_attr_map_cluster(),
which runs blkdev_issue_zeroout() across up to 16 MiB while holding
mrec_lock and write runlist.lock:

CPU0 (buffered write)            CPU1 (writeback)
ntfs_write_simple_iomap_begin_non_resident()
  NInoSetDelallocZeroing(ni)
  up_write(&ni->runlist.lock)
                                 ntfs_write_da_iomap_begin_non_resident()
                                   down_write(&ni->runlist.lock)
                                   NInoDelallocZeroing(ni) -> zero_new
                                   ntfs_attr_map_cluster()
                                     blkdev_issue_zeroout() (up to 16 MiB)
  ntfs_zero_new_cluster()
    ...
      ntfs_read_iomap_begin_non_resident()
        down_write(&ni->runlist.lock)  <-- blocks on zeroout I/O

This causes 2x write amplification right before writeback overwrites the
same blocks, and stalls the buffered writer on writeback's zeroout I/O,
keeping NI_DelallocZeroing set for the entire duration.  Restricting the
zeroing flag to the range being zeroed would avoid penalizing unrelated
extents.

[ ... ]

> @@ -826,11 +848,23 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  					     &zero_new) - offset;
>  		max_clu_count =3D ntfs_bytes_to_cluster(vol, length +
>  						      vol->cluster_size - 1);
> +		/*
> +		 * After ntfs_uncopied_limit(): a write that leaves a cluster
> +		 * partial sets this before it clears the uncopied range.
> +		 */
> +		if (NInoDelallocZeroing(ni) || NInoDelallocPartial(ni))
> +			zero_new =3D true;
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
>  			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
>  					    NTFS_IOMAP_FLAGS_DIO), zero_new);
> +	/*
> +	 * iomap leaves the folio clean, while the cluster stays delalloc: a
> +	 * later write to one block of it does not bring the others back.
> +	 */
> +	if (err && ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK)
> +		NInoSetDelallocPartial(ni);
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);

[Severity: Medium]
Can NI_DelallocPartial stay set indefinitely during streaming writes and
force synchronous zeroout on every subsequent writeback allocation?

NI_DelallocPartial is cleared only in
ntfs_write_simple_iomap_begin_non_resident() when a hole write observes
!ni->i_dealloc_clusters, and writeback never clears it.  After a single
transient ntfs_attr_map_cluster() error such as -ENOMEM or -ENOSPC,
continuous buffered writes overlapping background writeback keep
ni->i_dealloc_clusters non-zero, so every future writeback allocation (up
to 16 MiB) runs synchronous blkdev_issue_zeroout() under mrec_lock and
write runlist.lock.

Unlike ntfs_uncopied_limit(), this path also does not check
vol->cluster_size > i_blocksize(inode), so even volumes where a cluster is
a single block (such as 4 KiB clusters on 4Kn disks, which cannot be
partly dirty) pay the same sticky zeroout cost.  Clearing
NI_DelallocPartial when writeback drains i_dealloc_clusters to zero (or
tracking the affected range) and gating on cluster_size > i_blocksize()
would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D20
