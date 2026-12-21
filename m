Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837757;
	b=Eal1CZMb+2R+4UKzlXSGWZohb1EGxSAuSc+78LZ+uX05rpDbMlfwiDFHh3k2qO1of07J
	 PjdK9/TFwlLOoR5Kc2prA0/YM+x88pTqa8DVjpadOJ1cXP6mkJ7xsMRiWJ7Ro9OUFE156
	 CEZ9Cul3uwDQuJwyHzGZAdRwdmweTvIU7faPGSqLQclEHygMWPRP8qG9WeuhFP4AjKgEe
	 OuLVsWxD5+lH7lepn+vZUcYAg5L/pMWzfInQLcKhZireFSdOMHvXWSVZy99JbhQ7oCIAR
	 aMmz8XdFF/ZGdoq9DNZOPDVCPb2IDHUNbQNSyqXYcp2TvuRtdVOHCR2h0FadvfX01Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BzwUmDW2QhFxyPcp1c9hNRP1IUjcgrFwSZK3Nfwr26I=;
	b=F9TetstnB5UxX0PWXvpjmNlXzwStbKvmiobGhV9XIaZaM9EOAwtvYU6INMR2/VnjIbtr
	 h8dbe0uMAmC5TQBpYqMjSFnFhdA44MbFnK/AdVJAhIe984Eicy41CRXt7eSZD7UsHyvSF
	 JGVtcCHyjjgUMpibStXme+yhLm43oH26XVp1chBNp4wp9R3fFm9KtYgf3DhQA99LQDtsE
	 b4p2aWiwxsof2WWVNbJUROIqYN48aXY+j9Q6GFqJ05ve1pIQX2w1BY8EV+ClY0njQeD5z
	 k7CZ++xEBrqfPE2iFnkZoS0ivoBNMWjcluc0bBNJtUWvutT9XVhPfWhOjhOk0WPXv9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JX8XQoPb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC6E606A31A;
	Mon, 21 Dec 2026 07:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JX8XQoPb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD001F000D9;
	Mon, 21 Dec 2026 07:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837757;
	bh=BzwUmDW2QhFxyPcp1c9hNRP1IUjcgrFwSZK3Nfwr26I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JX8XQoPb1WO2eCcF1IE2eWhVeSbOQ231/4VxmyWcc0YDVQoSD7XX/qYjaJzsCXhke
	 HgJ0OKK3VZpy9q3vM6OfvB4FW05bwNVEB3VbBIptbQRMASGdOjhXERe91Jva6je7ru
	 88On1AFesQLL/b960uPv1+PXTwToGtMKiOuzMWXLUTX8GTHEIFPsSMuEjkPoTBPk8U
	 PYNmrm+uiMCsH31oDsrrm4U0IfXM08N0iJqm4ddpS5A7VFV29PPk7jyyyX8pGoxVyo
	 bqCU/1x+D/VUy/pnIZjDiJGfoLVCS7n9zfCj+Oa4oXGQvOK+bWRA2xYLadn3+bfQtO
	 b9k23VNGc30XQ==
Message-ID: <sashiko-outbox-281088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 11/20] ntfs: revalidate a buffered write's mapping
 after its clusters were allocated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-11-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-11-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:22:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: persistent per-folio runlist.lock slow path in
  ntfs_iomap_valid()
--

commit be19081614499a2e5f7d6ed1c98c91b4f0a4dd60
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: revalidate a buffered write's mapping after its clusters were allocat=
ed

This commit adds an alloc_seq counter to struct ntfs_inode and implements
ntfs_iomap_valid() so buffered writes detect when concurrent cluster
allocation invalidates an IOMAP_DELALLOC mapping.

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
Can returning true here after a cookie mismatch trap the rest of a buffered
write on a per-folio runlist.lock slow path?

ntfs_write_simple_iomap_begin_non_resident() maps a large buffered write in=
to
a single IOMAP_DELALLOC iomap, and ntfs writes in 4 KiB order-0 folios.  On=
ce
background writeback allocates clusters anywhere in the same inode via
ntfs_attr_map_cluster(), ni->alloc_seq advances.

Because iomap is const, returning true when the range is still LCN_DELALLOC
leaves iomap->validity_cookie stale.  Every remaining 4 KiB folio then takes
down_read(&ni->runlist.lock) under folio_lock(), contending with writeback's
down_write(&ni->runlist.lock) in ntfs_write_da_iomap_begin_non_resident().

Returning false on a cookie mismatch, as xfs_iomap_valid() and
ext4_iomap_valid() do, would remap the remaining range once with a fresh
cookie instead of re-checking the runlist on every folio.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D11
