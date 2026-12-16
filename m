Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431413;
	b=RKMDNb0dWMCwzRydUdNdSnlERgQCfJL8ht+btqmsb73qqx4TAVUJHhA+hpaUehW3Aexb
	 Exk7ZhOJfBWj4rmy7nZxGVmRiFdQo1agIEh55UEyFHZkZpNjt9ZyvWDp6oa+hCx5+w5et
	 RRxcWZd8a6ao8wmEnz1kCWc04dWVYJQ3nK4eu4Ltkt7hu820WEP78+K6NU5XafGUeww1B
	 bvIs/xio3nvjbYrUSqxN09oqTkzx38SbP8c0I5iFUXdD7ypvdP1RIUpuI85mv5hsdLbLF
	 zAeRM5SmWLgdcoVSA6djB6g9+ZgckZn2uLQBxAQxSnf8gVx3w91qiNbY7qMazpbGCLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xJ8Ahaqqdnjqv89zdIYCA20gq3skfNBiP3m0bnDX1IU=;
	b=Zxx5UdxL+7suWofEB5L4EA/p0ow8vnGKHp4CjvFVTd3+BTWV+ubASyGlrWWF28mI1XTE
	 I4qCL2ZWX6U9vI4mXaVmPSmVN+yAONtEMoFRgBS2CSM4EnIdQIQeFI4qCZYlefE7HgZXm
	 7uko7fLal5vzsyrkMgdHYk5ReYPPp0bP31RVkfvu2Z6YTio3WbyraJFapXrr3TV5ZBRtl
	 dIw8miB1Q4Fgdej04AsZD+zZTAo0hvtVbffQHyJKDiOCWaGhSYrz7NU2SnGlcjhpnRcDH
	 zZUPIWrx7mB4OrCJdakewnklqhcUtR8VMOXh5PCdFZo/6i4ddxAHGchm4BIeaD/QjJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOePAB+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E8B606A324
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 14:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOePAB+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FC721F00936;
	Wed, 16 Dec 2026 14:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431412;
	bh=xJ8Ahaqqdnjqv89zdIYCA20gq3skfNBiP3m0bnDX1IU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dOePAB+Fkf6n6xu6vhz4inmRKyX1JFZaCsg6A8kB1kHLLniO78WXQg+yNHAnRY4Vp
	 wsb65LyBbCb6yIulG95jVUHEo6t5YaMkiTroiwPBOtfZmUJkHU2RJnAuNNYBRXN+fe
	 9k6BtwCwrj0wWhIdLlysdtVII4Wo0CCpwkojDkkGe9ttacedA3XHd1qpqzAeWbasIE
	 pHl5vXEYZg2nKGN9aocFbNQ5bUC2JkHZQ3LMjAMS+Mvxvg1VfPabDZgsOK2edseT91
	 ajp2hGQbwwBrC2OZRjCKCxKo/4qVqOhINMymv/qzEfmgh61WOoFDd3Q7N3v2lWAMuu
	 aTYgw8sk/ZwCQ==
Message-ID: <sashiko-outbox-273221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] xfs: step the getbmap refcount cursor forward
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shida Zhang" <zhangshida@kylinos.cn>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261216141454.1903868-3-zhangshida@kylinos.cn>
References: <20261216141454.1903868-1-zhangshida@kylinos.cn>
 <20261216141454.1903868-3-zhangshida@kylinos.cn>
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
Date: Wed, 16 Dec 2026 14:30:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] xfs: xfs_refcount_find_shared_walk() raises consumed_end while
  eof_shared is set
- [Low] xfs: misplaced doc comment for xfs_refcount_find_shared_walk()
- [Low] xfs: xfs_refcount_find_shared() breaks find_end_of_shared doc
  contract
--

commit a2d5b1fe307b30bfc248ec2b3ce7256b02516e5d
Author: Shida Zhang <zhangshida@kylinos.cn>

xfs: step the getbmap refcount cursor forward

This commit introduces xfs_refcount_find_shared_walk() to cache the
refcount btree cursor position and step forward across sequential getbmap
shared-extent queries instead of re-descending from the root on every
lookup.

> diff --git a/fs/xfs/libxfs/xfs_refcount.c b/fs/xfs/libxfs/xfs_refcount.c
> index 6a15a1afed1a8..d6bac8899b344 100644
> --- a/fs/xfs/libxfs/xfs_refcount.c
> +++ b/fs/xfs/libxfs/xfs_refcount.c
> @@ -1574,23 +1574,42 @@ xfs_refcount_decrease_extent(
>  }
> =20
>  /*
> - * Given an AG extent, find the lowest-numbered run of shared blocks
> - * within that range and return the range in fbno/flen.  If
> - * find_end_of_shared is set, return the longest contiguous extent of
> - * shared blocks; if not, just return the first extent we find.  If no
> - * shared blocks are found, fbno and flen will be set to NULLAGBLOCK
> - * and 0, respectively.
> + * Given an AG extent, find the lowest-numbered run of shared blocks wit=
hin
> + * that range, starting from the walk state's cursor position.  The state
> + * caches the record under the cursor and the end of the consumed shared=
 range
> + * between calls, so a caller that walks a file's extents can step forwa=
rd
> + * instead of re-descending from the root every time.
> + *
> + * A zeroed state (positioned =3D=3D false) performs one full lookup, wh=
ich is
> + * exactly the one-shot xfs_refcount_find_shared() behavior.
>   */
> -int
> -xfs_refcount_find_shared(
> +/*
> + * Check a btree record returned by xfs_refcount_get_rec() and mark the =
btree
> + * sick if it is malformed.
> + */
> +static int
> +xfs_refcount_check_rec(
>  	struct xfs_btree_cur		*cur,
> +	int				stat)
> +{
> +	if (XFS_IS_CORRUPT(cur->bc_mp, stat !=3D 1)) {
> +		xfs_btree_mark_sick(cur);
> +		return -EFSCORRUPTED;
> +	}
> +	return 0;
> +}
> +
> +int
> +xfs_refcount_find_shared_walk(

[Severity: Low]
The doc comment for xfs_refcount_find_shared_walk() ended up stacked above
xfs_refcount_check_rec() instead of its own function definition.

[ ... ]

> +	if (walk->eof_shared && agbno >=3D walk->consumed_end)
> +		goto done;
> +
> +	/*
> +	 * Reposition with a full lookup on the first query and whenever the
> +	 * caller cleared ->positioned (a backward or far-forward jump).  The
> +	 * lookup lands on the greatest SHARED start <=3D agbno and records do
> +	 * not overlap, so every record before the cursor ends at or below
> +	 * agbno.
> +	 */
> +	if (!walk->positioned) {
> +		error =3D xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED,
> +				agbno, &have);
>  		if (error)
>  			goto out_error;
> -		if (!have)
> -			goto done;
> -	}
> -	error =3D xfs_refcount_get_rec(cur, &tmp, &i);
> -	if (error)
> -		goto out_error;
> -	if (XFS_IS_CORRUPT(cur->bc_mp, i !=3D 1)) {
> -		xfs_btree_mark_sick(cur);
> -		error =3D -EFSCORRUPTED;
> -		goto out_error;
> +		if (!have) {
> +			/* No left extent, look at the next one */
> +			error =3D xfs_btree_increment(cur, 0, &have);
> +			if (error)
> +				goto out_error;
> +			if (!have) {
> +				walk->eof_shared =3D true;
> +				goto done;
> +			}
> +		}

[ ... ]

>  done:
> +	if (*flen && *fbno > agbno)
> +		walk->consumed_end =3D *fbno;
> +	else if (*flen)
> +		walk->consumed_end =3D *fbno + *flen;
> +	else if (walk->consumed_end < agbno)
> +		walk->consumed_end =3D agbno;
>  	trace_xfs_refcount_find_shared_result(cur, *fbno, *flen);
> +	return 0;

[Severity: Low]
Does jumping to done: while walk->eof_shared is set shrink the cached EOF
range by raising walk->consumed_end?

On the eof_shared fast path, a query at a higher agbno falls through to
done: and overwrites walk->consumed_end with agbno.  A later query at a
lower agbno still past the last shared record then misses the fast path
and pays a full btree descent.

Similarly, on an empty refcount btree when !have sets walk->eof_shared,
done: raises walk->consumed_end from 0 to agbno instead of keeping 0 to
cover the entire AG.

Returning directly after trace_xfs_refcount_find_shared_result() on the
eof_shared fast path and skipping the consumed_end update on the empty-tree
path would preserve the full cached EOF suffix.

[ ... ]

> +/*
> + * Given an AG extent, find the lowest-numbered run of shared blocks
> + * within that range and return the range in fbno/flen.  If
> + * find_end_of_shared is set, return the longest contiguous extent of
> + * shared blocks; if not, just return the first extent we find.  If no
> + * shared blocks are found, fbno and flen will be set to NULLAGBLOCK
> + * and 0, respectively.
> + */
> +int
> +xfs_refcount_find_shared(
> +	struct xfs_btree_cur		*cur,
> +	xfs_agblock_t			agbno,
> +	xfs_extlen_t			aglen,
> +	xfs_agblock_t			*fbno,
> +	xfs_extlen_t			*flen,
> +	bool				find_end_of_shared)
> +{
> +	struct xfs_refcount_walk	walk =3D {
> +		.cur			=3D cur,
> +	};
> +
> +	return xfs_refcount_find_shared_walk(&walk, agbno, aglen, fbno,
> +			flen, find_end_of_shared);
> +}

[Severity: Low]
As reported by Eric Sandeen on v2 [1], does routing
xfs_refcount_find_shared() through xfs_refcount_find_shared_walk() break
its documented find_end_of_shared contract?

Because xfs_refcount_find_shared_walk() exits early when *fbno > agbno,
queries whose shared run starts after agbno now return only the first
record's overlap in *flen instead of the longest contiguous shared extent.

That contradicts the doc comments on xfs_refcount_find_shared(),
xfs_reflink_find_shared(), and xfs_reflink_find_rtshared(), leaving a trap
in shared libxfs code for future callers even though current in-tree
callers ignore *flen when *fbno > agbno.

Updating the doc comments to state that find_end_of_shared only merges when
*fbno =3D=3D agbno, or scoping the early exit to walk callers, would keep t=
he
API contract consistent.

[1] https://lore.kernel.org/r/9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.c=
om

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216141454.1903=
868-1-zhangshida@kylinos.cn?part=3D2
