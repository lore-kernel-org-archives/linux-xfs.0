Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842615;
	b=KFrCHFgDCl+gCmxv4uaDZU6FFaQDx+n9OYyhsAi2Ye984iWXz8kKwMMSxTpwT4Crp7eD
	 x+9BGUcEbdAJza7yA7TfEt6ZskJ9LHR0xJv+ybTUxldEWmE73BQJKuiS+7AZDE+BX7kIC
	 nN4DbJnVA0yswoJhoTKaLqL0Ac/eVdso1R4hfHukftTDPDD5Sk+BdUZUKV8FouNpbVSEF
	 Gd+Ba4dU796mZU28Xp89Y6QoZwyo0BvmYdaysWO2arNr/fJyHR82luC2dWzVE0Uozw39G
	 BJ1R52WL3uECjbhJz9fx1GFWbfAJEc6ZB2XYJ6CiMONb4mXuYOT64Y0W9ME7AJSQaew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ay9vUiH8SwshzxSE6D1Kxm2VOHEzh5vJ5UjNnhMRVsE=;
	b=3QRx0njK7zsdwOycOX63rT+v3MEmPh0mBDWCVwp97v2jizzOEhhFouZZy3LeD3pW9hpl
	 iZvOkgLjwJ8NmGzrAp8kjSEPecMDUWoxXpw8oiWL0hA4wnWsJWJ7prW+F6teB29g9NHa0
	 WvC/xwt+uS+0rUPxtozqT2atB3Ct22Dva2lmgGO7nCqt3ks/R8b9/v2TJttI6b0/pBT3N
	 JI1dUEKEZ8ICCW4LYE6TvWFMMOFlnPuwIzTr8imVsKhz3jFDj42s/W27E9HzEgev1PjHQ
	 qK55vojzPu1NrBMNRVYApXVKf542XqpJGWwkfQs3JvFKSalYINB0ggpMDKr9cJE8MvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ4GMH6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2AB606A31A;
	Mon, 21 Dec 2026 08:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJ4GMH6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E5291F000D9;
	Mon, 21 Dec 2026 08:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842615;
	bh=Ay9vUiH8SwshzxSE6D1Kxm2VOHEzh5vJ5UjNnhMRVsE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TJ4GMH6qPkNYjtw4hLpFJ6W5XsDdAvFf+fa9qNp5XDtFMd2SwfmpeWLpNTObKdz87
	 hP70D37eWUtwEs/uoFsidD2Fpwls7AXTCoVfe0Zo71hxDSSxZFPd7aZCZlDC02QLFv
	 SCyCcj1INxkMnV+C3Z4OsfNSHwDJjaWV3NpSgdIpS4oxc+Zsm2vLr8qFll6T0e412B
	 X2gUwdHFBNPTCM3E1DH22vH0sshCZ46wZwMjLYpHS1qAhuRe88Mr5yDP1PfZnCiwlE
	 kqn6fVlhMarMSQh4InPb0a8x3CRT63Uesoe+rDlU0ReyG+INR1nMgM3+2oJtsE4ZoX
	 X2l0JzhQG6bLA==
Message-ID: <sashiko-outbox-281254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 08/21] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-8-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v12-8-a08e6c1855ee@proton.me>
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
Date: Mon, 21 Dec 2026 08:43:34 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: OOM in ntfs_attr_punch_delalloc() leaks delalloc runs
  and reservations
- [Medium] ntfs: unconditional ntfs_attr_map_whole_runlist() in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: quadratic runlist realloc and linear scans in
  ntfs_attr_punch_delalloc()
--

commit 01946f38d5c68b3ac8e625bb5405f2b4b411458a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit adds ntfs_attr_punch_delalloc() and wires it into the buffered
write ->iomap_end() callback, the ->iomap_begin() zeroing error path, and
ntfs_write_rollback() to turn unused LCN_DELALLOC runs back into holes and
release their cluster reservations.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 32361ab9b5b0f..8ecaecec2a34f 100644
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
LCN_DELALLOC runs only exist in already-mapped in-memory runlist fragments,
not in on-disk mapping pairs.

On a lazily mapped multi-extent file, an IOCB_NOWAIT write returning -EAGAIN
or a write rollback (even with ni->i_dealloc_clusters =3D=3D 0) reads every=
 MFT
extent while holding i_rwsem, invalidate_lock, mrec_lock, and write
runlist.lock, stalling concurrent readers, page faults, and writeback.

Checking ni->i_dealloc_clusters early and operating only on already-mapped
runlist fragments would avoid the full-file disk I/O and prevent an error on
an unrelated extent from aborting cleanup.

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
> +		kvfree(punch_rl);

[Severity: Medium]
Can an allocation failure in ntfs_rl_punch_hole() leak the remaining
LCN_DELALLOC runs and their vol->dirty_clusters reservations?

ntfs_rl_punch_hole() does two GFP_NOFS allocations per run even when turnin=
g a
whole delalloc run into LCN_HOLE needs none.  When unwinding an -ENOMEM from
ntfs_zero_range(), breaking out here leaves unpunched delalloc runs with no
dirty folios to trigger writeback.

If fallocate(FALLOC_FL_PUNCH_HOLE) later punches that range,
ntfs_cluster_free_from_rl_nolock() skips negative LCNs (rl->lcn < 0) and
discards punch_rl without calling ntfs_release_dirty_clusters(), leaking
vol->dirty_clusters until unmount and causing premature -ENOSPC.

In addition, calling ntfs_attr_map_whole_runlist() from
ntfs_write_delalloc_punch() acquires mrec_lock and locks MFT metadata folios
while iomap_write_delalloc_scan() holds folio_lock() on a data folio, which
violates the iomap_write_delalloc_release() punch callback contract.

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

[Severity: Medium]
Will this loop scale quadratically on fragmented or sparsely dirtied files?

Each iteration uses linear ntfs_rl_find_vcn_nolock() lookups (including an
unconditional trailing scan even when vcn =3D=3D end_vcn) and calls
ntfs_rl_punch_hole(), which runs two more linear scans, allocates a throwaw=
ay
punch_rl, and reallocates and copies the entire runlist array.

Because iomap_write_delalloc_scan() calls ntfs_write_delalloc_punch() once =
per
clean gap between dirty folios, K gaps over an R-element runlist cause
O(K * (R + K)) scanning and full-runlist reallocation (spilling into vmalloc
above PAGE_SIZE) while holding i_rwsem, invalidate_lock, and folio_lock().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v12-0-a08e6c1855ee@proton.me?part=3D8
