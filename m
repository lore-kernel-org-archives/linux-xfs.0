Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900967;
	b=2yYAR931uJEfnL4WEBzdXxMTd1VHnIhx5Im4dSUYLCXfvBzHVTKtefpiGpQgpPkCp7Nc
	 ESD/Ey4zhrpluw/LkaZ04OEK7q5k4TGd6XEjLScIYv5h4IyMg0YNjzvNVBm+w71MxYDAS
	 wKvot5V06XWjnG0CVHHN6FUBNbdJAApTPf1NXFpQh1j6Btsmx5d5QleIZ1HRSSd5yRo5U
	 KRWe5PsAxm2el4vUGe4ut2y/IGqXsmlhDn0XU1wTdDrV4LTxvjnZlqdQAPEb+9u3scPgV
	 zTrLWrquA66JHNDxNt9GmLUovUNzmC2f0LvdZU9don/BGCWsN1dAdVBpS+aEeeLj5FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WyPF5viNKBMGdxUdiDco/h3MyHKVrWyiCsEk86FTiio=;
	b=XyRCAW1rT2lrk+GqD+Mq0/CX1B0u19+I05bKyBOyQFs9Ds6djs+4GSrDcekXGA+mpiPq
	 qyFRfQ+HZf+7X7sya3cS7UggYvBkFTxT1tZz1N08EZ4lmelGrWPvyiHguGFeIklhMfnKI
	 2Y//ylXXGxJGiTOp/pXmKiinkgzwdaE9261sgtwFervwzH80R4pYsVFmz0SO7JT68BBKK
	 Bq9SHVL5l7vuQvlwU0Ym4ALJ5wUGMkau6pzhJ4IUgcloKogxYK8fRrhD+XWmAVuPyRsjP
	 Qd/+FwNaFPkjMqRVSiV63Bv1olgrFhKERxa5tjdqyciSPJbnbNYcsp/s5i20pelAcMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdJjKds+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BDE606A31A;
	Tue, 22 Dec 2026 00:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mdJjKds+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0361F000D9;
	Tue, 22 Dec 2026 00:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900966;
	bh=WyPF5viNKBMGdxUdiDco/h3MyHKVrWyiCsEk86FTiio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mdJjKds+1keoqUHT8nAMPYiIQkBQMuqXRzSBAiF2vaCASJOwDOwA2RTnlsMvYKP5X
	 gjJsDfkoxt7PwAV7fsbCevA9+V2u16TNnZvGKPL5IwZ/ZCKvJB5AMsYOqLWfGBmvS6
	 UAxlVJJgQ4uNJCFF871wt4RDafbxt6jyykB3j5nu5X0fK0bTWCGsbHFKQ2cyZCXuHj
	 06Pc7YmY87XNUycq7k5REWS93ZZYQSKetRNRBt6k3weK9xyhj2us1Oq83kLk5Qv12k
	 d2kXChP2M4QmeYByI4lKz4BaD/dpGyQ6fEED6g+YzTxhD27cl0NLsz9/DmreZC9e1g
	 af6kKP9ms2Hyw==
Message-ID: <sashiko-outbox-283584@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 08/22] ntfs: punch out the delalloc reservation of a
 failed buffered write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-8-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v13-8-6c1c5ef47a43@proton.me>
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
Date: Tue, 22 Dec 2026 00:56:06 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: OOM or mapping error in ntfs_attr_punch_delalloc()
  leaks reservations
- [Medium] ntfs: unconditional ntfs_attr_map_whole_runlist() in
  ntfs_attr_punch_delalloc()
- [Medium] ntfs: quadratic realloc and linear scans in
  ntfs_attr_punch_delalloc()
--

commit 84ce8659c517e872de7ae1b4ec7e162125ed2f88
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: punch out the delalloc reservation of a failed buffered write

This patch adds ntfs_attr_punch_delalloc() and hooks it into
->iomap_end(), the ->iomap_begin() zeroing error path, and
ntfs_write_rollback() to convert unused LCN_DELALLOC runs back into
holes and release their cluster reservations when a buffered write fails
or comes up short.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 23963b75abda1..a5e6b8c88d155 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -4502,6 +4502,75 @@ void ntfs_release_delalloc_evicted(struct ntfs_ino=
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
Does ntfs_attr_punch_delalloc() need to call ntfs_attr_map_whole_runlist()
unconditionally?  LCN_DELALLOC runs only exist in memory inside
already-mapped fragments of ni->runlist.rl, never in on-disk mapping
pairs.

On a lazily mapped multi-extent file, an IOCB_NOWAIT buffered write
returning -EAGAIN forces synchronous reads of every unmapped MFT extent
while holding exclusive i_rwsem, invalidate_lock, folio_lock(), mrec_lock,
and write runlist.lock, blocking the non-blocking write and stalling I/O.

Returning early when ni->i_dealloc_clusters is zero and walking only
already-mapped runlist fragments would avoid loading unrelated extents.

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
> +		if (!IS_ERR(new_rl)) {
> +			kvfree(punch_rl);
> +			ni->runlist.rl =3D new_rl;
> +			ni->runlist.count =3D new_rl_count;
> +		} else if (vcn =3D=3D rl->vcn && run_end =3D=3D rl->vcn + rl->length) {
> +			/* A whole run needs no memory to become a hole. */
> +			rl->lcn =3D LCN_HOLE;
> +		} else {
> +			ntfs_error(ni->vol->sb,
> +				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
> +				   vcn, PTR_ERR(new_rl));
> +			break;
> +		}

[Severity: Medium]
Can an -ENOMEM failure here leak the vol->dirty_clusters and
ni->i_dealloc_clusters reservations for the remaining delalloc runs?

When a partial-run punch fails under memory pressure in
ntfs_rl_punch_hole() (which allocates punch_rl and new_rl with GFP_NOFS),
the whole-run fallback does not apply and break abandons both that run and
any later whole LCN_DELALLOC runs that could become LCN_HOLE in place.

An -ENOMEM or unrelated extent error from ntfs_attr_map_whole_runlist()
above likewise returns before dropping already-mapped delalloc runs.
Without dirty folios over them, writeback never allocates those runs and
their reservations leak until truncate, fallocate, or inode eviction.

> +
> +		ntfs_release_dirty_clusters(ni->vol, run_end - vcn);
> +		ni->i_dealloc_clusters -=3D min_t(s64, run_end - vcn,
> +						ni->i_dealloc_clusters);
> +		vcn =3D run_end;
> +		/* the punch may have given the runlist a new array */
> +		rl =3D ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
> +	}
> +}

[Severity: Medium]
Can this loop hit quadratic O(K * R0 + K^2) runlist reallocation and
linear-scan overhead when punching K delalloc runs?

If concurrent MAP_SHARED page_mkwrite faults dirty K non-adjacent pages
during a buffered write into a hole, the delalloc run splits into K runs,
and a short write invokes ntfs_write_delalloc_punch() per clean gap under
exclusive i_rwsem, invalidate_lock, and folio_lock().

Each call runs O(R) ntfs_rl_find_vcn_nolock() scans (including when
vcn =3D=3D end_vcn) and invokes ntfs_rl_punch_hole() even for whole runs,
doing two more O(R) scans, a throwaway punch_rl allocation, and a full
runlist kvzalloc/memcpy/kvfree while stalling concurrent I/O and faults.

Using O(log R) __ntfs_attr_find_vcn_nolock(), flipping whole runs to
LCN_HOLE in place first, and skipping the lookup when vcn =3D=3D end_vcn
would avoid this churn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v13-0-6c1c5ef47a43@proton.me?part=3D8
