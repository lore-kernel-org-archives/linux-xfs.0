Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813953;
	b=K/C473Te99FDVcZ68Skj7FGBErjr5e+8Sb4B2wVSny0lnBibC/58p/LoOHVb2UwYpDFH
	 YO62GgCepwlu1Xy77FxM/PLodlafJiy7nvIVsE5kcDLV5Qn5s0MvBvSk6cSgF5QvMjFCS
	 OK/IXis1Y4G7jSWNACEmnOn0mFuxvuq4WO/TOOphx67BSSUjBvvCkmjlbbGaepYMSr2kU
	 wbfN8ZqVGv1UIcZ4MGl28xPyjNjPa+Jk2dZYzaBJl2UN2IFeEgGSUdE0HNuTI8Xg/6DlK
	 omzVutsk5CqOoZeDY7FX1T+6sFQ1m9Mg/YYjKsOgFESrVl4YwWseF4Rsg16eaBvqmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IInoKmmBPvcjzYWPs0eVkgNCsWTIrzOoBfhlWnZA16o=;
	b=fCWPeAS3JP1Dn+n1F9IcFi8yeGR7PVyMiozgnI75qRUxZf+aUs0eeFjfzRfe3RSx9UfC
	 k2a3DoH2yF/kzqwpKKRIlE2PWTHIBp6jp7TNuHXSQhwNvZ+zCZ44I809A9F6xwi1mzWbG
	 rmSgmHygqWqJuIgIGJv1OD6hJP+W+EnKHlVsuFklQs99t9dGfViraEmMIGHJGfQnYEeTO
	 ldadsEgjE7e+guAGS02kVRJhry+GYrXHw2lRqgk1DPGiLTJWFwHqPQlBfsEuMd9WhOFaV
	 8BJyy4Lm29Min91ux9oO7g+O7HAPDTdeh1+bA5GSlz0zV/CU3w6JkkHTM+Ao9LpA+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV0nZCaq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF1E606A31F
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 14:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YV0nZCaq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BED71F000C4;
	Fri,  1 Jan 2027 14:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798813953;
	bh=IInoKmmBPvcjzYWPs0eVkgNCsWTIrzOoBfhlWnZA16o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YV0nZCaqkSRT96bPzscaScHIzr1FycJhdEjsY1H44n/0X/86Xz0fpfduZdr76ifdI
	 bb6XdnPWgvVB+RpbOTT2UxOPgC2u2BRWo9jdkRhAjjEzrENE8ylU05y6ANkpVPPNQD
	 jlj+if4V/TazQnF47Eo7NjCqco9IZr9qzrMyq0+2yONvnJPqlssCqF/+NLTmAVq8FG
	 OlWL9xmceTigUdVelarIJX2touZyvod+HvTBic8M7Z+gWXTHpTpYbrbGJSo+Xh7N30
	 /ybVEbWS0e2KUeebTcdBzrfbqCC+NDDZs1C3q2IGgUCTHAIVfIAnjUnCDphqpblImo
	 PvJH1vOvH9lvQ==
Message-ID: <sashiko-outbox-294777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] xfs: refuse a pNFS layout over delalloc past EOF
 without a warning
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
Cc: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20270101-xfs-pnfs-delalloc-eof-v4-2-60e8e2cb3dcf@samsung.com>
References: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
 <20270101-xfs-pnfs-delalloc-eof-v4-2-60e8e2cb3dcf@samsung.com>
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
Date: Fri, 01 Jan 2027 14:32:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: xfs_fs_map_blocks() mutates inode before returning
  -ENXIO on delalloc
--

commit 265ad3c6b0ef20c6c09d961daa5fd603d4ec300b
Author: Daejun Park <daejun7.park@samsung.com>

xfs: refuse a pNFS layout over delalloc past EOF without a warning

This commit returns -ENXIO from xfs_fs_map_blocks() when a pNFS layout
covers a post-EOF delayed-allocation extent, and moves the
DELAYSTARTBLOCK assertion after xfs_fs_map_update_inode().

> diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
> index f278969caa778..54f4bcf043a12 100644
> --- a/fs/xfs/xfs_pnfs.c
> +++ b/fs/xfs/xfs_pnfs.c
> @@ -223,8 +223,6 @@ xfs_fs_map_blocks(
>  				offset_fsb);
>  	seq =3D xfs_iomap_inode_sequence(ip, 0);
> =20
> -	ASSERT(!nimaps || imap.br_startblock !=3D DELAYSTARTBLOCK);
> -
>  	if (write && (!nimaps || imap.br_startblock =3D=3D HOLESTARTBLOCK)) {
>  		if (offset + length > XFS_ISIZE(ip))
>  			end_fsb =3D xfs_iomap_eof_align_last_fsb(ip, end_fsb);
> @@ -259,6 +257,23 @@ xfs_fs_map_blocks(
>  		if (error)
>  			goto out_unlock;
>  	}
> +
> +	/*
> +	 * Writeback can leave delalloc past EOF. It has no disk address, so let
> +	 * the client do its I/O through the server. Delalloc inside EOF is a
> +	 * bug, so leave it to the warnings below and in nfsd.
> +	 *
> +	 * Test only after marking the inode above: without the mark, blockgc
> +	 * can free allocated blocks that a store through an existing mmap needs
> +	 * once a direct append has moved EOF over them. That problem does not
> +	 * need pNFS.
> +	 */
> +	if (imap.br_startblock =3D=3D DELAYSTARTBLOCK &&
> +	    imap.br_startoff >=3D XFS_B_TO_FSB(mp, XFS_ISIZE(ip))) {
> +		error =3D -ENXIO;
> +		goto out_unlock;
> +	}
> +	ASSERT(imap.br_startblock !=3D DELAYSTARTBLOCK);

[Severity: Medium]
Should the post-EOF DELAYSTARTBLOCK check run before
xfs_fs_map_update_inode() so a refused write LAYOUTGET does not mutate
the inode?

When write is true and xfs_bmapi_read() returns a post-EOF delalloc
extent on an inode without XFS_DIFLAG_PREALLOC, xfs_fs_map_blocks() sets
update_inode and calls xfs_fs_map_update_inode() before returning
-ENXIO.

Even though nfsd maps -ENXIO to nfserr_layoutunavailable and grants no
layout, xfs_fs_map_update_inode() strips S_ISUID/S_ISGID, updates
mtime/ctime, forces the log, and permanently sets XFS_DIFLAG_PREALLOC.

Once XFS_DIFLAG_PREALLOC is set, it is never cleared, so
xfs_free_eofblocks() and xfs_can_free_eofblocks() stop reclaiming real
post-EOF speculative preallocation extents on close and blockgc until
explicit truncation or unlink.

Checking for DELAYSTARTBLOCK before setting update_inode would avoid
both the unnecessary log force and the permanent inode mutation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-xfs-pnfs-d=
elalloc-eof-v4-1-60e8e2cb3dcf@samsung.com?part=3D2
