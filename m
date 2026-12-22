Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900410;
	b=2osuoaj/G8JkrSiN6mjEeb6s7Hco0BQxgMddhOUB3QN4aORwavoKml0FMxOyqFn8Q4wQ
	 iUGXtbiNzz40aS157CrBmq7KQPGNFCmK4FHxS+Mh5YyGQbbEUFOBPXLU6lOSECITeXQVY
	 6qjxTsbGDsG6NoL4d5JMdcXaqyPemujBFQJyC63gZHMwIuLbw2Ffgr74O2+A6taa+My+i
	 GGjR4IBW/uEPvnea41U5DDv+Er8r1PtIcbRGXNq1iSaI578R/02UBUvATbU1T5G8uArhJ
	 FDgOCCoPSZmzNwi1zSaJZJfJ10PImLoXGXTtRGPUiAVM7xAO7sR3VotGH6jSWgdi3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a6Z0PiQDX5UfzdYWbO4pgdoywV7UP8qo397p51IRo5U=;
	b=bGSCDlLEILmgtKqTB9k6AA92NxEoQ9l/xxBADGdZePOfx4EkIuZxIU1n+6ZmX3qdwSfo
	 NzZUz153wyzZUEQsrn90djRsFlDKZ9WlDg7TI6cznf1BSZ6haZ/f4ZFk7k44x/Du04tgn
	 thqK0RdQAnrmzWbmih4BcA3RrT1VnQEGLygBHt7rl5vI6hrxD/yLlv1LNJcF39Pi/rhMa
	 HE/jxe+zyvGrgK3AeacSseRXZB8rbKwpG4eGB/GmMbmGcs6dw9/TqE4cjCiTHEU4SqF/Y
	 dVBZzqq8Wbx9c6T3y77TwqsFXmxVgBkMTW8bYHkwW7fxQbLcSxgPFkwfpv+I7RkNodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R++nJyMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAA9606A31A;
	Tue, 22 Dec 2026 00:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R++nJyMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4D3F1F000DA;
	Tue, 22 Dec 2026 00:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900410;
	bh=a6Z0PiQDX5UfzdYWbO4pgdoywV7UP8qo397p51IRo5U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R++nJyMeYhIs8ut6awOnETNBa9eLb8Leqj0Iot26SlzZnAA332JhSgnFCHTfo5RIY
	 B8htpOhqQ2R3auB4/Aq8I8HmWNxuLOeyqcrYFOXaBc+7h2uBNm/dfSzLsQVMGjeBXW
	 GBa3FJVyDcTxGCybwwgfZMZL2UOBczjQRUvJBPLR/jztkBOWLnwCv+wZ/zwgyGjz2C
	 CKq9fqXtbNH5VLrzoGryrLiLlG6tJNdrRChNfsDV2OXr3GlWLxgAz/PM07h/TYtP15
	 lYXRMwnhEYodReq7beWMa9Dp8Jy99Iv0v+FjXlHywrXNUlryFGLC1eRFcy773cpIIt
	 FIjiWsvwIFxFQ==
Message-ID: <sashiko-outbox-283571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 11/22] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-11-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-11-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:46:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit de67415f82493a769067b50c2b4b7145993a4de8
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds an ->iomap_valid() callback to revalidate delalloc
mappings using a per-inode allocation sequence counter bumped by
ntfs_attr_map_cluster().

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 105898dfc66e2..f376af343f712 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> +static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *io=
map)
> +{
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +	struct ntfs_volume *vol =3D ni->vol;
> +	struct runlist_element *rl;
> +	s64 vcn, end;
> +	bool valid =3D true;
> +
> +	if (!iomap->validity_cookie ||
> +	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
> +		return true;
> +
> +	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
> +						  vol->cluster_size));
> +	down_read(&ni->runlist.lock);
> +	rl =3D __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
> +	if (IS_ERR(rl))
> +		valid =3D false;
> +	for (; valid && vcn < end; rl++) {
> +		if (!rl->length || rl->lcn !=3D LCN_DELALLOC)
> +			valid =3D false;
> +		vcn =3D rl->vcn + rl->length;
> +	}
> +	up_read(&ni->runlist.lock);
> +	return valid;
> +}

[Severity: Medium]
Can returning true after a validity_cookie mismatch trap the rest of a
large buffered write in the runlist.lock slow path?

Because iomap is const, returning true leaves iomap->validity_cookie
stale once ni->alloc_seq advances.  During a streaming buffered write
over 4 KiB folios, writeback on earlier dirty ranges of the same inode
calls ntfs_attr_map_cluster() and bumps the inode-wide ni->alloc_seq.

Every remaining folio of the delalloc mapping then misses the fast path
and takes down_read(&ni->runlist.lock) under folio_lock() to walk the
runlist.  That contends with writeback's down_write(&ni->runlist.lock)
in ntfs_write_da_iomap_begin_non_resident() across cluster allocation.

Returning false on a cookie mismatch, as xfs_iomap_valid() and
ext4_iomap_valid() do, would remap once with a fresh cookie instead of
taking ni->runlist.lock on every remaining folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D11
