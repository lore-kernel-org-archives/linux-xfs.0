Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959497;
	b=HMcrgV3qYW7OyOaBz+oWqySgOCYEP0w9y0niWHc5w92sjRiIpjP0aJDxhUQaeXjrLsB1
	 m8Cq2FyWjQLicXmA2qmAdy3QHBDHlHOoBrgWmFuja9Wz1PkZuAF8ZGIAauRLhAco/yc/F
	 T4i1Du3z+dF8oL1C0pJ1/rQn8tGg29br5dg+6fVlOszRB7LlCcREUiiRHd2ClySgqX+gF
	 0v608YhuPBjJm2Pqo/ZbbmRVAu3YH5ioZdKs5dLJkcYrjgdYG99Z+yzvi1ZMaYvRBxe1v
	 vCHf25xF+oBabVh38+NvGCI4Qb7KR5IE1LA7wEGG39jUcvVuAbzMjLlY/0YbAOVzEag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7r/AOYrB5F8anNfXaifmYPmkweII2zK537pqWcNLo4s=;
	b=TzA1eMcSFsdUWg+xmRP4CXAbsEnZD/gVft3BHBWwNhDcTyUbSGZuY2Zfoom2A1Op2Pqt
	 zKjeOEqu35fd2QD50/MRkr8qHLEHXd8uYICjG6XmoBa2P0sb9ELHiQ85blaPLztX/9fRG
	 JFpnnLPprPEp3hM7hKCu/GQSGVYGLebC+dcLWiebwH0+2AriDQFYsuNhyR7nWGFm0gGfT
	 xQ5I5OTihiay3qhusErhQn0CCphprGt4tRFaKnUjjpkUmxstwCNhtMMpalGf8aP3BfFXD
	 XjDyAgnzDGcapw6pj/sv6Se6mOCS82fXLMB63bpbj6FwQfZ2y7D4nrxz8b5lk9+bpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGL6Ehd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FCB606A31A;
	Tue, 22 Dec 2026 17:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGL6Ehd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6892F1F000D9;
	Tue, 22 Dec 2026 17:11:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959497;
	bh=7r/AOYrB5F8anNfXaifmYPmkweII2zK537pqWcNLo4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YGL6Ehd3ip2Shg4UE32jsod68QiJ0e73P8xv8/t/HYdB0o8U/V4AJI0Rg8YlcZJYo
	 ojsQJXex8rnrXs7JU5NJ6ggSIOOzi0mQzYysEWoSu9PiS6lQ/XMGfBekj4tDxC7S+t
	 7AO2I39wvjrIrOXArM8ZwnN4kztI38yikjbIencAorLA7bUKU+VwQ4y/IF+t5THolV
	 Ha5xUKO02oqT4LM7m88cKIeaRmUyJIZzqJRXiN6KQaM+Ojm0r6ABmY/2Yuk/S89UnA
	 XU9AXPeQN9dXJ/qBlL2ODqS/Qtl0I+w5SJqcOE3avCZFZoB1BcrGVCNjgHoecIDd1h
	 P9mPpiWoaQpEg==
Message-ID: <sashiko-outbox-284691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 09/23] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-9-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-9-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:11:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: OOM in ntfs_attr_punch_delalloc() leaks reservations
  and aborts loop
- [Medium] ntfs: quadratic scans and reallocs in
  ntfs_attr_punch_delalloc()
--

commit e88ac68544e5e52c619ae1e3b102783113a6b0cb
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit punches out LCN_DELALLOC runs that remain uncovered by dirty
folios after a failed or short buffered write, both from ->iomap_end()
and from ntfs_write_rollback().

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 23963b75abda1..5a18906892037 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4502,6 +4502,84 @@ void ntfs_release_delalloc_evicted(struct ntfs_ino=
de *ni)
>  	__ntfs_release_delalloc_from(ni, 0);
>  }
> =20
> +/*
> + * Turn the whole run @rl into a hole and merge it with the holes next t=
o it.
> + * This needs no memory. Return the element that has the hole then.
> + */
> +static struct runlist_element *ntfs_rl_run_to_hole(struct runlist *runli=
st,
> +						   struct runlist_element *rl)
> +{
> +	struct runlist_element *end =3D runlist->rl + runlist->count;
> +
> +	rl->lcn =3D LCN_HOLE;
> +	if (rl[1].length && rl[1].lcn =3D=3D LCN_HOLE) {
> +		rl->length +=3D rl[1].length;
> +		memmove(&rl[1], &rl[2], (end - &rl[2]) * sizeof(*rl));
> +		runlist->count--;
> +		end--;
> +	}
> +	if (rl > runlist->rl && rl[-1].lcn =3D=3D LCN_HOLE) {
> +		rl[-1].length +=3D rl->length;
> +		memmove(rl, &rl[1], (end - &rl[1]) * sizeof(*rl));
> +		runlist->count--;
> +		rl--;
> +	}
> +	return rl;
> +}

[ ... ]

> +void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 =
len)
> +{
> +	struct runlist_element *rl, *new_rl, *punch_rl;
> +	s64 vcn =3D start_vcn, end_vcn =3D start_vcn + len, run_end;
> +	size_t new_rl_count;
> +
> +	lockdep_assert_held_write(&ni->runlist.lock);
> +
> +	/* A part of the runlist that is not mapped has no delalloc runs. */
> +	rl =3D ni->runlist.rl;
> +	while (vcn < end_vcn && rl && rl->length) {
> +		run_end =3D min(rl->vcn + rl->length, end_vcn);
> +		if (run_end <=3D vcn || rl->lcn !=3D LCN_DELALLOC) {
> +			vcn =3D max(vcn, run_end);
> +			rl++;
> +			continue;
> +		}
> +
> +		if (vcn =3D=3D rl->vcn && run_end =3D=3D rl->vcn + rl->length) {
> +			rl =3D ntfs_rl_run_to_hole(&ni->runlist, rl);
> +		} else {
> +			new_rl =3D ntfs_rl_punch_hole(ni->runlist.rl,
> +						    (int)ni->runlist.count, vcn,
> +						    run_end - vcn, &punch_rl,
> +						    &new_rl_count);
> +			if (IS_ERR(new_rl)) {
> +				ntfs_error(ni->vol->sb,
> +					   "Failed to drop delalloc run at vcn 0x%llx: %ld",
> +					   vcn, PTR_ERR(new_rl));
> +				break;
> +			}

[Severity: Medium]
Can breaking out here on -ENOMEM leak reservations for subsequent whole
LCN_DELALLOC runs as well as the partial run?

ntfs_rl_punch_hole() does two GFP_NOFS allocations (including a discarded
punch_rl), so unwinding an -ENOMEM from ntfs_zero_range() can fail here
under memory pressure.  Breaking abandons later whole runs in
[run_end, end_vcn) that ntfs_rl_run_to_hole() could drop without allocating.

Because no dirty folio covers those clusters, writeback never allocates
them and their vol->dirty_clusters and ni->i_dealloc_clusters reservations
stay leaked until truncate or eviction.

Advancing past the failed run instead of breaking would still reclaim later
whole runs, and trimming a prefix or suffix next to an LCN_HOLE could merge
in place without allocating.

> +			kvfree(punch_rl);
> +			ni->runlist.rl =3D new_rl;
> +			ni->runlist.count =3D new_rl_count;
> +			rl =3D new_rl;
> +		}

[Severity: Medium]
Does resetting rl to new_rl and scanning linearly from element 0 make
ntfs_attr_punch_delalloc() quadratic on fragmented runlists?

When a short buffered write leaves interleaved dirty folios and clean gaps
(for example from concurrent MAP_SHARED write faults),
iomap_write_delalloc_release() invokes ntfs_write_delalloc_punch() once per
gap while holding i_rwsem, invalidate_lock, and folio_lock().

Each call cycles mrec_lock and runlist.lock and scans from index 0 instead
of seeking with __ntfs_attr_find_vcn_nolock().  Whole runs shift the tail
with up to two memmove() calls in ntfs_rl_run_to_hole(), and partial runs
reallocate and copy the entire runlist in ntfs_rl_punch_hole().

This turns cleanup into quadratic CPU and allocation churn under exclusive
locks, stalling concurrent readers, page faults, and writeback.  Checking
ni->i_dealloc_clusters =3D=3D 0 up front would also avoid full linear scans
from ntfs_write_punch_past_eof() when no delalloc clusters exist.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D9
