Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837621;
	b=qF6/pnFDG3Z3kFc7/DwcqBPlmesict2+TMLz2E3Sss5gnMCTV5Msr1CwnUY6QskraOiX
	 fkRn5qmedTB54vk3KclErGKLU7urewoWvq+L1n3YkmteRo5coKiQtoEymjXDH5fTRODz1
	 UegjBUVmzQvCp2CnqpqCnGUuIyiWfrW9vDnyGqJTimuyaBm0Ow1zof6qaUIiKwCULOdtQ
	 oOkj3avzDT+qgpwJ+uJWQ+721DklZC30WBA3mPD4THgFPcwkig202qjyUtliqnr4xOuFs
	 dHseSPhygXcAUJ7sKuW8O5Q5l3pczYpW8f5ODPhbrf/QlwboPrl5QDQ0yw4wZNoG6FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8nD4Hkfs1sKJ1mzvPXwEj1zK7fogQb002YBlf8TY+BY=;
	b=YWHFiIAJuVotBn+TQfmPi8zqiim8LdjZHnrsJSksFpRWx22Q7whOyFf+fl2Z14l+57ne
	 bEN5iG/fduSQV642BVaQg8KPmRyIJBoOV3FLR0pkYHtHNi8FJ8wH+vErjqtl05Z6N26Sl
	 t69M/v3pm0PNhZ0rA3Uniom2VOzGPLv6U/nH56rP4nt77JMIavQjLNuwpiib3AhoT+sEa
	 Qfw4vCNWCvjEgt8AFBkB5Im915dLDptnR/zSR5zjJyZXUK/lvSbT1iVTvinHOk8w4MJh3
	 52dy1QSBaPq3L1FqVgxa4zsBnHiF5dx4vpktO0IfDnLck3KWKFQwF1R/WCvNXaSKg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noRKwRKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D66606A31A;
	Mon, 21 Dec 2026 07:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=noRKwRKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24A3A1F000DA;
	Mon, 21 Dec 2026 07:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837621;
	bh=8nD4Hkfs1sKJ1mzvPXwEj1zK7fogQb002YBlf8TY+BY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=noRKwRKGwrYfevLjI1WBZsZw2geetwZNACQPRAmRvkZksNnQKlioVYdxee0zh2Qnl
	 0+XIJFADVEGQoSH2Rr6IllbC5Lrf9dckoS3OJuRuAiWDSxcy40eD6FuJI8dZfDgUuV
	 +Fj3YHftdlDZwtnX3Y4vTxjYOEQ4or1SoDVD+hLsuZelRlpFQ1WgkD4AnClUxAkc2k
	 PvYksL9NAma9qzU7A4dUOR4GpMefF9RE+MfuoP1CUb/1T7JFW7Gobd+9HHXWGbQx1P
	 +gKs2y0Q8fqf+GVcaHcRpRp31CdB47/tHjqGMXvIxYqe5l+BJDTyhzEBH5rIp+lFyN
	 INpglK+ybbo7Q==
Message-ID: <sashiko-outbox-281081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 09/20] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-9-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-9-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:20:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit d2aace76b17253837952ec509e699f6047731652
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit drops the delalloc validity check from ntfs_zero_range() so
zeroing continues if writeback allocates the run concurrently, and instead
holds mapping->invalidate_lock exclusively across buffered write
iomap_begin to keep page faults out during zeroing.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 8cb1524779ed7..ed4c08faeb60d 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -777,16 +740,27 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		int err;
> +
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does taking mapping->invalidate_lock exclusively here serialize every
non-resident buffered write against concurrent page faults on the same
inode?

Partial-cluster zeroing only runs when a hole (lcn <=3D LCN_HOLE) has an
unaligned edge below ni->initialized_size.  Already-mapped overwrites and
cluster-aligned writes do not zero clusters, yet still acquire the
exclusive invalidate lock on every buffered write iteration.

Because filemap_fault() and ntfs_filemap_page_mkwrite() hold
invalidate_lock shared without inode_lock across disk I/O and allocation,
cached overwrites at disjoint offsets stall behind unrelated faults.
Faults also stall on mrec_lock or dirty-page throttling in ntfs_zero_range(=
).

Could ntfs_write_simple_iomap_begin_non_resident() inspect the runlist
under mrec_lock and runlist.lock first, and only drop them to take
filemap_invalidate_lock() and retry when a hole needs partial-cluster
zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D9
