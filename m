Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896815;
	b=JdXCNkfKrQgGKXw6VVm4oYXh5qbti6h32XEyCezPIFGKFkYM0XI8zxz8C6WgcUreukMv
	 zQUeYOj5sF49vkBXHGYUhqfVvIGQaTlVBRcopXIstqdS4ebuxeBNJhAq2JmjKgv1ygRau
	 YuqhCgzMrvVpmJG0IAnyW5rBlRjkYRUgvpZkd5gp8duSrSsbJ2zsIilgVcSoGs/9LibzI
	 80mQrIjE/t0N2scTCaSDbFuwHZgfAMMvFSzBgGraq5ubc1czR9TpaZix1EE8esfszUNj9
	 kfdt71qajaVz3LMfZTyHlnzmbcHFFMiRvTZJaQddpzPGEeDOTfehw7Ui9Tz9CGUZNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lAAAKbZalEDXa4ezpF058rEdJAcHzLMQrQ+Fs5qjMZg=;
	b=q1ufOITPWV0q6LKmduYlKfPVsEDKttLjMN2EpWMTwzfKnCzWSiMPtfiFcCNXlMP2USBn
	 Zb56XyPrqkZu71OCYrXFI6nwjOks53emmMgeHTU1gShzTo7U7fFQuN6332gyqvzl6nzzg
	 guHRyCzNrGig6EeHKGRgUfd+WJjAaJBQGOJISF/wvWQhIQ33YqeLam0X84tPr28QgQUES
	 +xtRL80JU9VFS8XeiNMLqh5rtAQcaBimaWokLakNK5CS+53d2ELNf4nhC22G5AR3K69Tq
	 mHB5dtqWZYlTb63l/KB1FHDEREwvyFesWt9roIHUf9ZLgikmUrnnodtaaqwgKdNqI+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/RdZZ1J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63080606A31A;
	Mon, 21 Dec 2026 23:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/RdZZ1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EB6B1F000DE;
	Mon, 21 Dec 2026 23:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797896815;
	bh=lAAAKbZalEDXa4ezpF058rEdJAcHzLMQrQ+Fs5qjMZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/RdZZ1JRTxHKPILbmZ7DApQJgrsEyJgiSnjWN9dCMuPvyne8sf62hp4D+kywsnqe
	 ctIV99TrM4oHpkyParhCYvuWprj8f3NlABBNLvjFi9o9KlGXZwp6xAeDYTkEW5X+Kc
	 7vFvPlncRACz2GiIx8uTgkOGK4v519i4wfmJGgpcAuZNG3LinJSGWOppxsWfeRsMzI
	 f4X0whlahXWQ7Pa5uFeQDqaA2TzND+coUD1C/CwYp6EsY05lI7a2oQ5Pek5NU5ij2B
	 RIlgP20X9fSlMhx6ZkpGb9PymAzlKKP3jJjIM7Z81ZwmEZFu7PbioTutJPoKfWFZIE
	 PmTBvVt4IgS7w==
Message-ID: <sashiko-outbox-283496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 26/27] xfs: check and repair the verity
 inode flag state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-27-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-27-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 23:46:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xfs: xchk_dinode() omits di_size check for XFS_DIFLAG2_VERITY
--

commit c388581f52d9713dd353abb461070738f669822d
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: check and repair the verity inode flag state

This patch adds scrub checks in xchk_inode_flags2() for XFS_DIFLAG2_VERITY
and adds repair logic in xrep_dinode_flags() and xrep_dinode_size() to clear
invalid verity flags and mark the inode with XFS_SICK_INO_FSVERITY_ZAPPED.

> diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
> index bb8d2bc008e01..1e0b4babd0c00 100644
> --- a/fs/xfs/scrub/inode.c
> +++ b/fs/xfs/scrub/inode.c
> @@ -388,6 +388,34 @@ xchk_inode_flags2(
>  	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
>  		goto bad;
> =20
> +	/* no verity iflag without the filesystem feature or on non-files */
> +	if ((flags2 & XFS_DIFLAG2_VERITY) &&
> +	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
> +		goto bad;
> +
> +	/* no verity iflag on metadata or internal inodes */
> +	if ((flags2 & XFS_DIFLAG2_VERITY) &&
> +	    ((flags2 & XFS_DIFLAG2_METADATA) || xfs_is_sb_inum(mp, ino)))
> +		goto bad;
> +
> +	/*
> +	 * Verity and DAX do not mix.  We cannot tell from the dinode alone
> +	 * which flag is the valid one, so warn here and let the fsverity
> +	 * scrub type resolve the conflict after it validates the verity
> +	 * metadata.
> +	 */
> +	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
> +		xchk_ino_set_warning(sc, ino);
> +
> +	/*
> +	 * no verity iflag on realtime files that cannot support it, i.e.
> +	 * zoned files and files with a realtime allocation unit larger
> +	 * than a filesystem block
> +	 */
> +	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags & XFS_DIFLAG_REALTIME) &&
> +	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1))
> +		goto bad;
> +
>  	return;
>  bad:
>  	xchk_ino_set_corrupt(sc, ino);

[Severity: Low]
Should xchk_inode_flags2() or xchk_dinode() also flag corruption when
XFS_DIFLAG2_VERITY is set and di_size exceeds XFS_FSVERITY_MAX_DI_SIZE?

xfs_dinode_verify_verity() rejects di_size > XFS_FSVERITY_MAX_DI_SIZE, and
xrep_dinode_size() clears XFS_DIFLAG2_VERITY for that case.

When xchk_inode() scrubs a cached in-core inode, it skips
xfs_dinode_verify().  An in-core verity inode with di_size above
XFS_FSVERITY_MAX_DI_SIZE (up to LLONG_MAX) therefore passes online scrub as
clean.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D26
