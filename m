Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838062;
	b=rWS02+J5ZyVh09Ni1KPNy/gpW9C+wFWO5YavtAPiH3P4QNpBAlZFqek0pIxbBfH8w3C0
	 vK31+Y0N1LNbhTAYhlt8CpXIXJCcXgnLqbg+o3fN+r+PXkmiMWxKIH272MLI90CS8sBNq
	 V2+m/Kb1Rm4ZiScOKwIxj1HoaezHoOUTf8cQlCBlG0PkgaC5Fst+BWDIiRS0CxEBb7vUN
	 r6fuCw1YeEt2IyLWZRYrLUzt09piIotfXbeT78mb07bmCegAVHrW+VoxaduvnGK43gWH5
	 wzrp/2eWn6uUlF0wkv651sCGP6iwnq3U3IaRgd3pCfdKe2ZejMOpBzbsf76w4u95yfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838062;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CbzIChg5PEfxqUOEpzK6ujOzNoUBXwBKS/XWoECnXqA=;
	b=s698/t9EgtKBt5nPdpSmrRhpHpmtap7QYYmSCHQCBLdR5QVXxKQPTr2n8eu9d1+1zezr
	 zx9Y8/ahOMFmFTYhoyKF5Sg7TuzRkM0jtNMGYFIJwlhu/rLP61fsuvrREwrJPH6EA8Px/
	 DWItvE7ICuq47aADo3cBkNvkUj/yyXxjy9orGUL1TTxpYRQoegOcrdQ2cLrP+2wo6dkhJ
	 Z1x9FJzDQfIA5TWYIkg5jIKhqFSHqyjuEX4pnKNKxV0WmPQFMT3g8xG6mGfouXNP+b2SW
	 pK3La4zUtkG5Ic+1CkdfpFWakDiQCKdBoGYVh1S5bc1AYP0v9AddyDfoAQo2O4tUSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clML5Wp1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F37606A31A;
	Mon, 21 Dec 2026 07:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clML5Wp1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62BED1F000D9;
	Mon, 21 Dec 2026 07:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838061;
	bh=CbzIChg5PEfxqUOEpzK6ujOzNoUBXwBKS/XWoECnXqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=clML5Wp1fkbdpVivbRfeqDVb/icCo0cE9WcKg7fbtVx2y5897+SOwVEDdWln9auUl
	 oqPpHMIkEZVJXjin4e6gbyjV70emj87X2Q8z8MfUmUs4Rd3h6r2IInV5CLUrlqHFZ8
	 vMHlmf92t5v79uIyqzg9IUQzCbSDkx+NGmT6CPUsxDZIHU1hWldkXEg1w2wFlyfDV3
	 L9PE2AuYoTEzmZZER0iH7AfnTM3yhTFVG+7mRzRMZ/hmWTHs6rLeJQuURyctdQ1APY
	 mbpwrCXxm6JmmG4QW5aIwIoRLw1fFth4wEfTUI0c/zz5qoMuGKr8csbZZriAG9sqWP
	 cJRs5OldKzmvg==
Message-ID: <sashiko-outbox-281100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 13/20] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-13-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-13-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:27:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock during zeroout
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite() faults
--

commit 9ff6ceb4c0729e9afcc8c459fbc9e1a3eca3fccc
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This patch adds a zero_new parameter to ntfs_attr_map_cluster() so that
newly allocated clusters for unaligned page_mkwrite() faults are zeroed
on disk before being merged into the runlist, instead of zeroing them in
ntfs_write_da_iomap_begin_non_resident() after releasing locks.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 06e5c79de57ac..7451757e47b0a 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5738,6 +5738,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s=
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
> +		if (err) {
> +			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
> +			if (ntfs_cluster_free_from_rl(vol, rlc)) {
> +				ntfs_error(vol->sb,
> +					   "Failed to free clusters that could not be zeroed.");
> +				NVolSetErrors(vol);
> +			}
> +			kvfree(rlc);
> +			goto out;
> +		}
> +	}

[Severity: Medium]
Should ntfs_dio_zero_range() run while holding both base_ni->mrec_lock
and write-locked ni->runlist.lock?

ntfs_dio_zero_range() issues synchronous uninterruptible
blkdev_issue_zeroout() I/O.  Because ntfs_read_iomap_begin_non_resident()
takes down_write(&ni->runlist.lock) and inode writeback takes mrec_lock,
concurrent reads and metadata updates on the inode stall until I/O finishes.

Since rlc is not yet merged into ni->runlist or the MFT record, could the
locks be dropped around ntfs_dio_zero_range() and rechecked before merging?

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 693c275f6d3d4..95806b76316e0 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -649,10 +649,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
> =20
>  	update_mp =3D ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLA=
GS_MKWRITE) ||
>  			NInoAttr(ni) || ni->mft_no < FILE_first_user;
> +	/*
> +	 * A write fault into a hole dirties only the faulting folio: the rest
> +	 * of a cluster that the folio does not cover has to be zeroed on disk
> +	 * before other readers can map the cluster.
> +	 */
> +	zero_new =3D ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> +		   (offset | length) & vol->cluster_size_mask;

[Severity: Medium]
Does checking (offset | length) & vol->cluster_size_mask trigger
unnecessary synchronous disk zeroing on unaligned-EOF write faults?

iomap_page_mkwrite() passes the EOF-clamped length from
folio_mkwrite_check_truncate(), so length is unaligned whenever i_size is
not cluster-aligned.  Even when vol->cluster_size <=3D PAGE_SIZE and the
locked folio covers the whole cluster, zero_new zeroes it synchronously.

When vol->cluster_size < PAGE_SIZE, this also zeroes leading interior
clusters wholly below i_size.  Previously, page_mkwrite() skipped zeroing
when vcn_ofs =3D=3D 0 and offset + length >=3D ni->initialized_size, since =
the
dirty folio writes the tail and reads beyond it map as IOMAP_UNWRITTEN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D13
