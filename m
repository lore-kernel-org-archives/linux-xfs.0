Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299330;
	b=qYqu/nWrD5DKRHfrKfoPr9roYqKlD1tXB9toR7pPq1HdAO4H18uW+lRBvwTOG+9CPEie
	 roN0sImxKp2uN1L1/1D8rLdEdrk7MlumKd6UNIscNN51r89lSknlBMt15R+By75bXrmcy
	 7A54oMdp21X4T+K7s8oTjoGFD+OqtmvT2IlMrVEd8/GlDc3LpBoyyRiJP6dG5V9mqkO7f
	 bsmHaPtr4aEdi6DQbK82nWqYhIUG5jgSwleb/180RWR9thyLtXALrc+WUdHtJai1gol/c
	 K9EAJufvQKp3F8Ohvhb3cKpEdyVIytC4Uo+CgxHaQhR8kgcu9R5/rChIPrePVUPnK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299330;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7KR36VAhUnPA6GYvSP9cfhRDwpv/TYUmZjImiz/cb7Y=;
	b=rtY9lBrz+fqbjEyzfbgh6Wq7NBHTW7N0g1JwYE/JjC1364gdL+tHYYAAdTPr0qhqXkwq
	 RvzVVYZXS38hlWK3jXCFZ2rlP8dqr1PyP9b/xzjnv8YApBo9xFAeLWn8lpsB3N6lvqhTo
	 VtqqgFqSRteH4a/UjmtF222599s2mPYJyWvSlbaDTqU3uTJYfuldscguxguR0VASQ1h9K
	 Gvw44mfmbAYyDv+RoyxEZrKY5f0LkNwWlsX3fwZ37DahtLVLVwiYElcSBlslBKnLohOCl
	 xyiVK9JP5eS/HSJrPp+RoRtZKK5mUhtcUZcwvdq7OQS8mf5ixulSfjbSYScgviHheow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zknh95cy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1E0606A31D;
	Tue, 15 Dec 2026 01:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zknh95cy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3691F00936;
	Tue, 15 Dec 2026 01:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299329;
	bh=7KR36VAhUnPA6GYvSP9cfhRDwpv/TYUmZjImiz/cb7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zknh95cyOHn1IUJmZYtZCuo1xWr1F+vo+zxmRioEc2HCxxGKBe7oTKPZ1sIFj/kAV
	 RK8jwFA0UlRv81+w2JCg5jb1ALfyuMcCS+cWrP4X48/wCqdZ6ERbG6AivnbbD08uOR
	 NAKouezAnAfr90fXsSqYPx/ee6Ajnoj8skOEuBDejAqR/YEYLCTaoK9yzu9DPDTMn8
	 t47mQ/obpEqZsu7losywr00tCda68RqNq42S4DdVopagVdGCXPCukc7S8HTgl9VHfy
	 q5fqT+y+E8jO7IkqloPgz3YBGBtlB/ntjXLImMu90qi5soW/cYWDp4+YOYbIPtcCR3
	 5V9NKG3S9xpfw==
Message-ID: <sashiko-outbox-269802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 08/18] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-8-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
 <20261215-b4-ntfs-delalloc-fixes-v10-8-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:48:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: unconditional ntfs_attr_map_whole_runlist() in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: quadratic runlist realloc and linear scans in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: OOM in ntfs_attr_punch_delalloc() leaks delalloc runs
  and reservations
--

commit 83999d9098d930dcbf78060c85dfc3c07a05e945
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit adds ntfs_attr_punch_delalloc() and calls it from the buffered
write ->iomap_end() callback, the ->iomap_begin() zeroing error path, and
ntfs_write_rollback() to turn unused LCN_DELALLOC runs back into holes and
release their dirty-cluster reservations.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 3f42d1cb788fa..6afce8bea8abf 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4502,6 +4502,71 @@ void ntfs_release_delalloc_evicted(struct ntfs_ino=
de *ni)

[ ... ]

> +void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 =
len)
> +{
> +	struct runlist_element *rl, *new_rl, *punch_rl;
> +	s64 vcn =3D start_vcn, end_vcn =3D start_vcn + len, run_end;
> +	size_t new_rl_count;
> +	int err;
> +
> +	lockdep_assert_held_write(&ni->runlist.lock);
> +
> +	err =3D ntfs_attr_map_whole_runlist(ni);
> +	if (err) {
> +		ntfs_error(ni->vol->sb,
> +			   "Failed to map the runlist to drop delalloc runs: %d", err);
> +		return;
> +	}

[Severity: Medium]
Does ntfs_attr_punch_delalloc() need to call ntfs_attr_map_whole_runlist()?
LCN_DELALLOC runs only exist in memory inside already-mapped runlist
fragments, and ntfs_write_punch_past_eof() can also reach this path when
ni->i_dealloc_clusters is zero (for example during a failed IOCB_DIRECT
rollback).

On a fragmented multi-extent file whose runlist is only partially mapped, a
short buffered write or an IOCB_NOWAIT write returning -EAGAIN forces
synchronous MFT extent reads from disk while holding i_rwsem,
invalidate_lock, folio_lock(), mrec_lock, and runlist.lock, stalling
concurrent readers, page faults, and writeback.

In addition, if ntfs_attr_map_whole_runlist() fails on an unrelated distant
extent, returning early leaves the already-mapped LCN_DELALLOC runs in
[start_vcn, start_vcn + len) unpunched and leaks vol->dirty_clusters and
ni->i_dealloc_clusters until eviction.

Returning early when ni->i_dealloc_clusters is zero and updating the
in-memory runlist without requiring an LCN_ENOENT terminator would avoid
both the full-file MFT reads and the mrec_lock dependency in
ntfs_write_delalloc_punch().

> +
> +	rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +	while (vcn < end_vcn && rl && rl->length) {
> +		run_end =3D min(rl->vcn + rl->length, end_vcn);
> +		if (rl->lcn !=3D LCN_DELALLOC) {
> +			/* runs are contiguous: the next one starts at run_end */
> +			vcn =3D run_end;
> +			rl++;
> +			continue;
> +		}
> +
> +		new_rl =3D ntfs_rl_punch_hole(ni->runlist.rl,
> +					    (int)ni->runlist.count, vcn,
> +					    run_end - vcn, &punch_rl,
> +					    &new_rl_count);
> +		if (IS_ERR(new_rl)) {
> +			ntfs_error(ni->vol->sb,
> +				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
> +				   vcn, PTR_ERR(new_rl));
> +			break;
> +		}

[Severity: Medium]
Can an -ENOMEM from ntfs_rl_punch_hole() here leak delalloc reservations
during error unwind?  ntfs_rl_punch_hole() unconditionally allocates both
punch_rl and a full replacement runlist with GFP_NOFS even when turning an
entire LCN_DELALLOC run back into LCN_HOLE does not grow the runlist.

When a buffered write or ntfs_zero_range() fails under memory pressure,
breaking out on -ENOMEM leaves the current and remaining LCN_DELALLOC runs
in [vcn, end_vcn) unpunched with no dirty folios covering them.

If fallocate(FALLOC_FL_PUNCH_HOLE) later punches that range,
ntfs_non_resident_attr_punch_hole() removes the stale runs and frees
punch_rl without releasing vol->dirty_clusters (ntfs_cluster_free_from_rl()
skips lcn < 0), leaking vol->dirty_clusters until unmount.

> +		kvfree(punch_rl);
> +		ni->runlist.rl =3D new_rl;
> +		ni->runlist.count =3D new_rl_count;
> +
> +		ntfs_release_dirty_clusters(ni->vol, run_end - vcn);
> +		ni->i_dealloc_clusters -=3D min_t(s64, run_end - vcn,
> +						ni->i_dealloc_clusters);
> +		vcn =3D run_end;
> +		/* the punch gave the runlist a new array */
> +		rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +	}
> +}

[Severity: Medium]
Could the repeated ntfs_rl_punch_hole() calls and linear lookups turn
delalloc cleanup into quadratic work under the inode locks?

For each LCN_DELALLOC run, ntfs_attr_punch_delalloc() does an O(R) linear
scan with ntfs_rl_find_vcn_nolock() at entry and after each punch, plus two
more inside ntfs_rl_punch_hole(), while allocating and zeroing a throwaway
punch_rl and reallocating and copying the entire flat runlist array.

When a short write leaves K clean gaps between dirty folios on a fragmented
file, iomap_write_delalloc_release() invokes ntfs_write_delalloc_punch()
once per gap while holding folio_lock(), invalidate_lock, mrec_lock,
runlist.lock, and i_rwsem.

Each interior punch splits a run and grows ni->runlist.count by 2, so total
work scales as O(K * (R + K)) and spills to vmalloc/vfree above PAGE_SIZE.
Using __ntfs_attr_find_vcn_nolock() and updating the runlist in place
without punch_rl would avoid the quadratic reallocations and rescans.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me?part=3D8
