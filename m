Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497185;
	b=diWtHkM9+xKP5FPLAIP0byri1PNSCyf7Y2cdooHctGfLG9UR0PumbMXe050jFwgU6qrL
	 QX7XDStInQLv4Yyh3lh9YooqnrGTIXi6Zd1XiSA+VXsnP+qd/R3vtAcV53ENSjMkvtz2v
	 WNVBK+Z2NTTp8QXjYHPnmkXEjEtZeqoiCrt6KgPDQFEgY3gcMXMHo4ohu/egv2vXliuhc
	 S+NV01HVmiMV7xIo0Mqd4CwriKPCxWR0XYMug87d5ZCqDDpsqq9NPtqKp5YhPNLIw10NI
	 f9oU7l/CanR38yS9mPSHGbWfGemD4T2QLPinYiuEcqQFcf5YlZF5LS4CQP9SAqh71+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LAl+8kJ/XYhXon9NokDPjx3rlVDpcVMMUYSpO7YZdls=;
	b=jg0LvwunxxjSNdX4RNo1rtjMHLHrL62vTX6F5ZF0txbo+DqlQbRsd8Y2aukQ9+UVVNsZ
	 6MBidgpnWoKkCbcOE3vNNBZIqfaVixaw5KXA+Y4Q0YUW63lkRnr8shb4Se2HofT6ZvVs0
	 s+dvoZvj60VjEkSXv+h3mWA6cmGNZJP6a42am/os21svPRXlZliqUvM+NWuywtc9VtOZO
	 Tla5blknDh9EdLuoUUjb10RcC0TnqmnF4HvDSjAiOQkViRJqL436/qebK1NbLmzly3VIa
	 IGJD2D/FTChqyyaAOcEKM4OfwENptUGWETBfBz8/HjsS8s+7XYaGs1gEMnZ4Qgt8irA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PF/go7lt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8F7606A695
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 08:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PF/go7lt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBC61F00936;
	Thu, 17 Dec 2026 08:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497185;
	bh=LAl+8kJ/XYhXon9NokDPjx3rlVDpcVMMUYSpO7YZdls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PF/go7ltCOYD6BYm5sRLCKzqDAnaH/UshNpFKXvFNO5L728DjZfXv7FcIauDGnZYQ
	 FAkCyvr2Kxzo9ZViDky0pBme/Dkv9U5TGCIfmLt00SMzkrYIxbqsXpIElvQ8WjwqEz
	 oZHtxniiUNImlkXhtuQis/cIWvp90urK8Fs9NThRwBTb6HnF0wLVKK2V8qSdyyopdY
	 YHV15KQ8iO0wGgQLxmIZig6/T6axibAFQSFmc9QPd7wTTRtBfmJ9/JXy8toJBkg+WD
	 DaH12ALIh21sjOYpehJ79ESZpE4is0uu/wlN4KjfLac0YAZ9pbURAyJQ5vl7pGyIZi
	 Q5a9RorP1xhHA==
Message-ID: <sashiko-outbox-274813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] xfs: step the getbmap refcount cursor forward
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shida Zhang" <zhangshida@kylinos.cn>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261217083311.2455975-3-zhangshida@kylinos.cn>
References: <20261217083311.2455975-1-zhangshida@kylinos.cn>
 <20261217083311.2455975-3-zhangshida@kylinos.cn>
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
Date: Thu, 17 Dec 2026 08:46:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs: xfs_refcount_find_shared() breaks find_end_of_shared doc
  contract
- [Low] xfs: xfs_refcount_find_shared_walk() raises consumed_end at
  eof_shared
--

commit 6f54ab0d0580f35697ecf0d2f52a7bd9dd7e3a37
Author: Shida Zhang <zhangshida@kylinos.cn>

xfs: step the getbmap refcount cursor forward

This commit introduces xfs_refcount_find_shared_walk() to cache the
refcount btree cursor position between getbmap shared-extent queries and
step forward instead of re-descending from the root on every extent.
xfs_refcount_find_shared() becomes a one-shot wrapper around the new walk
helper.

> diff --git a/fs/xfs/libxfs/xfs_refcount.c b/fs/xfs/libxfs/xfs_refcount.c
> index 6a15a1afed1a8..e6bbc4c8fc2e5 100644
> --- a/fs/xfs/libxfs/xfs_refcount.c
> +++ b/fs/xfs/libxfs/xfs_refcount.c

[ ... ]

> @@ -1601,62 +1624,80 @@ xfs_refcount_find_shared(
>  	*fbno =3D NULLAGBLOCK;
>  	*flen =3D 0;
> =20
> -	/* Try to find a refcount extent that crosses the start */
> -	error =3D xfs_refcount_lookup_le(cur, XFS_REFC_DOMAIN_SHARED, agbno,
> -			&have);
> -	if (error)
> -		goto out_error;
> -	if (!have) {
> -		/* No left extent, look at the next one */
> -		error =3D xfs_btree_increment(cur, 0, &have);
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
Can jumping to done from the eof_shared fast path or the empty-btree path
unintentionally raise walk->consumed_end?

Because *flen is 0 on both paths, the done block overwrites
walk->consumed_end with agbno whenever agbno is greater than the previous
watermark.  On an empty refcount btree or after a forward jump past the
last shared extent in the AG, this shrinks the known EOF suffix, so a later
query at a smaller agbno misses the eof_shared shortcut and triggers a
redundant full btree lookup.

Skipping the consumed_end update on the eof_shared fast path and keeping it
at 0 on the empty-btree path would preserve the cached EOF suffix.

[ ... ]

> @@ -1690,6 +1741,31 @@ xfs_refcount_find_shared(
>  	return error;
>  }
> =20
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
As reported by Eric Sandeen on v2 [1], does xfs_refcount_find_shared()
still match its documented contract when find_end_of_shared is true and the
shared region starts after agbno?

Because xfs_refcount_find_shared_walk() exits early when *fbno > agbno,
one-shot xfs_refcount_find_shared() now returns only the first refcount
record's overlap in *flen instead of the longest contiguous run of shared
blocks.  Current in-tree callers are unaffected, but this contradicts the
doc comments on xfs_refcount_find_shared(), xfs_reflink_find_shared(), and
xfs_reflink_find_rtshared(), as well as the commit message's statement that
xfs_refcount_find_shared() callers keep their behavior.

Either updating those doc comments to note that contiguous runs are only
merged when *fbno =3D=3D agbno, or restricting the *fbno > agbno shortcut to
walk callers, would keep the API and its documentation consistent.

[1] https://lore.kernel.org/r/9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.c=
om

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217083311.2455=
975-1-zhangshida@kylinos.cn?part=3D2
