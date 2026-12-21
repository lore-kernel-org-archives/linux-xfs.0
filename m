Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837918;
	b=gTx9j4U6r/sMWVZq7YG6m8/y5ORylLDQoiekoCaopIWk80kAN2eYJ6vDWkNkZIbOtaJB
	 Yu8VSH2T7UwSXLK92hGpEE706rcTN/imKQrc1P6Ql8nPdktKA1csWQRZIr0iUfGe9KePm
	 ZKAgm6mtrkL1MDtkhkGMgskjRAvSKU8+CduCn6wi1Yatunbo/q8w7akc22Gs5AsfRmKhH
	 VsBQ2543xopFCyd070qeQbm1RWI6zsGA/7RrvnS/Xelj2spgfiVa+QoLBSZ9apUqqUIKh
	 OvHg1hjTjVpODQui++O5aikV5OVQixNQfbHjYlLpnIMAYaa7TdyZr3Zni5tQlwqUUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837918;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=R4zuIlRnKWSpk+1j/00vYbMFMcKOdqCaneM+0tG23rY=;
	b=EV/vLwGvK9ByoNu5pspWEuh1PFq7I2aUGaXgMwHIkZJk/w67l3PCbAh3V32dVKxJD+0e
	 JjutWurVW1KP0MiMs4jwhTsDx7Nd/0GkDR8KnsI4uRF87zjGjfRGwjmAJoKEAIg8SpcvQ
	 HJkVFSIGxEz3Ydrr0pstXylNJiayMiVovanS1V8RBmEVCmGL+A0XwtC6OrdB5rA15PSG7
	 p4akXhrusLqPAjs3+uQNMQ2c4jHz9e9qdxniL2+FjnH360GFuwIv2r1B6lDjvZCaPIaK0
	 PSnXb1KBP3jq0xmblKnaUR4GF0NySuik5Xm5iNMpgOBk9NR6E+kHQEjT+HtAXL/I0nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuDj1ROO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E43606A31A;
	Mon, 21 Dec 2026 07:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuDj1ROO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC8771F000DB;
	Mon, 21 Dec 2026 07:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837918;
	bh=R4zuIlRnKWSpk+1j/00vYbMFMcKOdqCaneM+0tG23rY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CuDj1ROOs2CntDncHesL/cEE9oQvPuM84aZkEZpxbO7pF7jHzBw8y41eTAEfaiW2b
	 A/MLcv5g/96I8LaB8ePiQAuiQRnYQlhC6PA/5avQcdh+FLdw+V8YEtMTpNzvcANryV
	 lagX6VNz5YU3EzRiDRu4GTCfsCWnrVvNKzs1KAZAG75dl2sOH95+ZtK3r5YAvu0bYc
	 xXakIVhht8j20Oau+zBN7nyn9V6hjj+mK9mBh3EjBBZbZR3IVG//JpGoTn8lH30Au4
	 DtyIhm8D18SujbTfh3ODTLpqPK9gfcNQ58jyFoV3/+SZlwcI3JYGcsHO+qzlMgMU1K
	 aGKHDXAn0Yj9g==
Message-ID: <sashiko-outbox-281096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 08/20] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-8-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-8-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:25:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: OOM in ntfs_attr_punch_delalloc() leaks delalloc runs
  and reservations
- [Medium] ntfs: unconditional ntfs_attr_map_whole_runlist() in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: quadratic runlist realloc and linear scans in
  ntfs_attr_punch_delalloc()
--

commit 471c6b18aa0de9ca0aae479465e5b6e691a46a8c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This commit adds ntfs_attr_punch_delalloc() and hooks it into buffered
write ->iomap_end(), the ntfs_zero_range() error path in ->iomap_begin(),
and ntfs_write_rollback() so that delalloc runs without dirty folios are
turned back into holes and their cluster reservations are released.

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
Why does ntfs_attr_punch_delalloc() unconditionally call
ntfs_attr_map_whole_runlist() here?

On a lazily mapped multi-extent file, a routine IOCB_NOWAIT -EAGAIN write
or a failed direct write rollback reads every unmapped MFT extent from disk
while holding i_rwsem, invalidate_lock, folio_lock(), mrec_lock, and
runlist.lock, stalling concurrent readers, page faults, and writeback.

If mapping an unrelated distant extent fails, this also returns early
without punching already-mapped LCN_DELALLOC runs in the target range.
Since LCN_DELALLOC only exists in already-mapped fragments, updating those
in place (and returning early when ni->i_dealloc_clusters =3D=3D 0) avoids =
this.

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
Can -ENOMEM from ntfs_rl_punch_hole() leak the remaining LCN_DELALLOC runs
and their vol->dirty_clusters reservations?

When ntfs_zero_range() fails under memory pressure in
ntfs_write_simple_iomap_begin_non_resident(), ntfs_rl_punch_hole()
allocates both a discarded punch_rl and a replacement runlist with GFP_NOFS
even when punching a whole run back to LCN_HOLE needs no allocation.

Breaking out on -ENOMEM leaves the unpunched runs reserved until eviction.
If FALLOC_FL_PUNCH_HOLE later removes those stale LCN_DELALLOC runs,
ntfs_cluster_free_from_rl_nolock() skips rl->lcn < 0 without calling
ntfs_release_dirty_clusters(), leaking vol->dirty_clusters until unmount.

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
Does calling ntfs_rl_punch_hole() and ntfs_rl_find_vcn_nolock() in this
loop cause quadratic runlist reallocation and linear scan churn?

Each punched segment does four O(R) linear scans (including the trailing
lookup even when vcn =3D=3D end_vcn), allocates a throwaway punch_rl, and
reallocates and copies the entire runlist array.

On a sparsely dirtied file, iomap_write_delalloc_scan() calls
ntfs_write_delalloc_punch() once per clean gap while holding
invalidate_lock and folio_lock(), splitting runs and cycling mrec_lock and
runlist.lock for O(K * (R + K)) work.

Using __ntfs_attr_find_vcn_nolock() and converting LCN_DELALLOC runs to
LCN_HOLE without full-array reallocation per run would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D8
