Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299030;
	b=oXf2UK6mbL3JuKfS4R+xj8etqNbnQDwYbVh1+QH7+i51TJ9WEYXJXsM+GtFOzwU8JXhC
	 OxNOcOgU8Cv9YoSdIUzYP73XQumtKK0P/KZJctweOb2qMWUmgePzNX/Cm5Tf3XN30mvsx
	 Ym7l3lpugdtFutbCFIKdSffFHti73a/6beZ6YaWtULixd1CVofCulxItVa4dH8oDSFc9x
	 Mnuezm3yidZyf4rsfTncZdaOpD2m/mDor7qpsxsE1IzVL0ySy/EthMb+Qk9eym48RQJmM
	 lT8eKsgA5rJgpIvKjqTeLjxjIv1jZvCIGtCD+RB7qprUecQs57/tIPHcTioOITT1XPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QebI0wLs8RcPI9pJuyetQlcNWo9T1TpFZapFvEZNNPo=;
	b=a90EN+wpC7F5lciLItDQJML/FjCwSeGFefpMa764noQFh15nLr1tIWVNcEr7ciAk4Sxa
	 YRV/UH8Lw5r0BzvNwwCYBoLd2zCRzLnn5RXRtVZyPUhF6yxd41Id8giry43agJX6Bo55m
	 HfhwtX98MODD7IpAajc3Un9yXnUAFylkmrTCLWTxLK0bPrMOB9FnYkcedZhlTi4R8KQuQ
	 Dy5t4ZHOhD93DxP1Od+a6lPVjUHp/cPaQpOEC25Rbs3tMdcxJCScP9TCtMlMd0qsYDbc7
	 2x9rml8+55ZtmdH5XD6pei9IQnI9d32JpoxFvAE49SbExWPFLtG2bkqkN/fRebzy1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfebAwjq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0191606A31D;
	Tue, 15 Dec 2026 01:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfebAwjq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2661F00936;
	Tue, 15 Dec 2026 01:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299030;
	bh=QebI0wLs8RcPI9pJuyetQlcNWo9T1TpFZapFvEZNNPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CfebAwjq8px59SJrkU2iEKsm9vcMJqzFUqHNeRMVMb8yUlFVJOgSWVm9NKEOtPeCA
	 gS3fLMruWYIQQGx1Frya0/twOlw31G73TGmtQer82KVB//P0A7uCb+rkZ9BvxTaBOh
	 BXNfuRyCOLQxWEKIpFkvoEDOGM5Ozqp+rChelcmWz4bIgoIHO7ZcSQ2/YjKuArxT4q
	 b6/aSYP8//YL4zIvqsFlXpiV3DHxmbxa6L+4aAShA8A3Q8CHt55L9STmsxgb70dqwv
	 oR9hAnIuGQQmvG+60uPcEWWNBmlTHAq9sR3xJKihPgAAyne8MWkNrodwA2Lv3Kdchf
	 Zpppe3ijwtM2w==
Message-ID: <sashiko-outbox-269797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 13/18] ntfs: zero a write fault's new cluster before
 the runlist shows it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-13-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-13-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:43:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: ntfs_attr_map_cluster() holds mrec_lock and
  runlist.lock over zeroout I/O
- [Medium] ntfs: unnecessary sync zeroout on unaligned-EOF
  page_mkwrite() faults
- [Low] ntfs: commit message contradicts ntfs_attr_fallocate() post-map
  zeroing
--

commit d1a9e69d9ab3ad3156b11f4057d58432c345f175
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero a write fault's new cluster before the runlist shows it

This commit adds a zero_new parameter to ntfs_attr_map_cluster() so that
partial-cluster write faults zero newly allocated clusters before merging
them into the runlist.

> When the faulting range does not cover whole clusters, zero the new
> clusters in ntfs_attr_map_cluster() before they are merged into
> the runlist. Only direct I/O still zeroes after the mapping.

[Severity: Low]
Is "Only direct I/O still zeroes after the mapping" accurate?
ntfs_attr_fallocate() passes zero_new as false to ntfs_attr_map_cluster()
and still calls ntfs_dio_zero_range() after dropping ni->runlist.lock and
base_ni->mrec_lock.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 6bcb35c52b2c8..60fe4a7d4e80d 100644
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

[Severity: Medium]
Can calling ntfs_dio_zero_range() here stall concurrent readers and
metadata updates on the inode?

Previously, ntfs_write_da_iomap_begin_non_resident() dropped
ni->runlist.lock and mrec_ni->mrec_lock before zeroing.  Moving
ntfs_dio_zero_range() into ntfs_attr_map_cluster() runs synchronous
blkdev_issue_zeroout() I/O while both locks are held.

Because ntfs_read_iomap_begin_non_resident() takes
down_write(&ni->runlist.lock) and __ntfs_write_inode() takes mrec_lock,
concurrent reads, read faults, and metadata updates on the inode block
until the disk zeroout finishes.

Since rlc is already allocated in $Bitmap and not yet merged into
ni->runlist, could both locks be dropped during zeroing and re-validated
before merging?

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
unnecessary synchronous zeroout on unaligned end-of-file faults when
vol->cluster_size <=3D PAGE_SIZE?

On an end-of-file folio, iomap_page_mkwrite() ->
folio_mkwrite_check_truncate() clamps length to offset_in_folio(folio,
i_size), which is not cluster-aligned when i_size is not a multiple of
vol->cluster_size.

On default 4 KiB cluster volumes, this sets zero_new and issues a
synchronous blkdev_issue_zeroout() under mrec_lock and runlist.lock for
all newly allocated clusters, including interior clusters below i_size
when vol->cluster_size < PAGE_SIZE.

Previously, NTFS_IOMAP_FLAGS_MKWRITE skipped disk zeroing when vcn_ofs is
0 and end >=3D ni->initialized_size.  When vol->cluster_size <=3D PAGE_SIZE,
the locked faulting folio already covers every allocated cluster and
ntfs_read_iomap_begin_non_resident() clamps reads at ni->initialized_size.

This regression adds synchronous fault latency and 2x write amplification
on end-of-file faults without preventing stale reads.  Should zero_new
also require vol->cluster_size > PAGE_SIZE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D13
