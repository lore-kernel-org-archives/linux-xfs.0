Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704688;
	b=zDZMW3HtZyfUovgRJCHtGroJeiFlQhzN1POQQYNfkFP47m7KGlBAmz2ZjC+dMGvskUp6
	 e2JllvXlEk8JM+dRHrRLfPfDm9CQk7yf6B+y0qtWJPfPBJ/4vocPd9Cz+wAJhnZG9iyim
	 ihiNNH/U6gEL1ght6li/j4VVmxbUUuzMb+J94IBjJWeGDDEzLx9Tvne6wF4DTF6fAKwHz
	 i9QuWJkYj6gtM0H1RFz26gbms244hsJxMawV95Gpx8PBY/t1h9lMjM9LYJ3CZ4jOyQObh
	 ZzgpPkjDwuJ0ho+gi89c0D0srXEXKP2ha+b01fHgNti9OoNpT7EXTW5ffYM63l7kr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5zcNCkk+QkynB/4Ap0lycw7y+1DBw6iM3wSUtjYWByI=;
	b=fU3XxcfZscLkEkwd4uOZLi3Zm3D9PoJsrbRu55A9dgrklHKfXoHl7Si3mJCDwa/TNKK+
	 aZ3nL3iwyoxQGwK782iaunKyB94EyW+MqwQyZEN44bR7NOnrd4ypzNRPegK/oN5RtWgql
	 HraQeSdoRVYcVIaHOxkLzGiN7kjz3Zc+nVHxe3ya0ftsf+ZRJuOoXKBUCuIn/JIyX3K0I
	 0R0BQ4CP6V1N3w3ycmBRiL6Gbz/ufxZC66N0ddJnYSugOmW2tLh7KqQ6mHZcSSOoIgznj
	 e7pe1m4eR/ZBoci7WbBMD7FQ+k52f1DU1+TeGwV0jIx1OR79RaGr0iCAs0Qr+YQ4DOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch0tpFzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1563C606A31F
	for <linux-xfs@vger.kernel.org>; Thu, 31 Dec 2026 08:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch0tpFzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933161F000DA;
	Thu, 31 Dec 2026 08:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798704687;
	bh=5zcNCkk+QkynB/4Ap0lycw7y+1DBw6iM3wSUtjYWByI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ch0tpFzY8Ud1jdpqeK0OOO/+2SkF66Vpip9k49FHcOoujv4qxWDemlKlASveFKfnP
	 hKHvPIi1whUgt/33DSVe+a+HaHdCjUgoIa1d09HkmgV0+lOrP0Zs/bkivfWUTfk/4g
	 yJ9KzKNW0GLj2lV94BHm2ze+X33ejRvI+gCKWqAflOCnrJ9h30mF0QzkTwiWxJIwJC
	 ZYfwDKjZgCpGXVuaYSIk0523LJ9sQWpa4ocKvdn/aZyIdjVmkiEnKB8sfE55s7YEeY
	 tOcjIDQeECKjgsXLZhpin5SPKjb+MWmW6rJjH7Uco20R1N7oTQwt9cuR9sWYClnEp3
	 olnb3GCaMxlxQ==
Message-ID: <sashiko-outbox-293703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: revalidate COW mappings before writing back the
 next folio
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Zeng" <kylebot@openai.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261231075056.70167-1-kylebot@openai.com>
References: <20261231075056.70167-1-kylebot@openai.com>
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
Date: Thu, 31 Dec 2026 08:11:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] xfs: per-folio COW writeback runs full transaction and
  exclusive ilock
--

commit 2fe5cc744d703a073136b8e86a9945e2b40c458d
Author: Fedor Korotkov <fkorotkov@openai.com>

xfs: revalidate COW mappings before writing back the next folio

This patch changes xfs_imap_valid() to always return false for cached COW
mappings (IOMAP_F_SHARED) so writeback revalidates them after locking each
folio.

> diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
> index 4ed11eb072db2..484c568ffeb4d 100644
> --- a/fs/xfs/xfs_aops.c
> +++ b/fs/xfs/xfs_aops.c
> @@ -126,12 +126,12 @@ xfs_imap_valid(
>  	    offset >=3D wpc->iomap.offset + wpc->iomap.length)
>  		return false;
>  	/*
> -	 * If this is a COW mapping, it is sufficient to check that the mapping
> -	 * covers the offset. Be careful to check this first because the caller
> -	 * can revalidate a COW mapping without updating the data seqno.
> +	 * A previous ioend can move this extent out of the COW fork.  If
> +	 * those blocks have since been freed, the cached address can belong
> +	 * to another file.  Revalidate after locking each folio.
>  	 */
>  	if (wpc->iomap.flags & IOMAP_F_SHARED)
> -		return true;
> +		return false;

[Severity: High]
Does returning false unconditionally for IOMAP_F_SHARED cause a writeback
regression by running a full transaction and exclusive ilock for every
dirty folio in an already-allocated COW extent?

Because iomap_writeback_folio() invokes xfs_map_blocks() for every dirty
folio or subrange, xfs_map_blocks() now looks up ip->i_cowfp under
XFS_ILOCK_SHARED on each folio and jumps straight to allocate_blocks
without checking isnullstartblock(imap.br_startblock).

xfs_bmapi_convert_delalloc() -> xfs_bmapi_convert_one_delalloc() then
allocates and cancels a tr_write transaction with XFS_TRANS_RESERVE,
acquires XFS_ILOCK_EXCL, and repeats the extent lookup before hitting the
!isnullstartblock() fallback.

On multi-folio COW writebacks this adds per-folio log reservation
contention and exclusive inode locking, and emits
trace_xfs_map_blocks_alloc() instead of trace_xfs_map_blocks_found().

Checking !isnullstartblock(imap.br_startblock) under XFS_ILOCK_SHARED in
xfs_map_blocks() and populating wpc->iomap via xfs_bmbt_to_iomap()
directly would still revalidate each folio without the per-folio
transaction and exclusive lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231075056.7016=
7-1-kylebot@openai.com?part=3D1
