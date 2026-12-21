Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838667;
	b=DEq1Y+sYgqG2vh8GHNOeWbfNTCYHP903F+kuc6fRBtolAXi2O9Ub5+wVE28R4pflAToH
	 qrMJt9cmN3PiIyATZvIJnz2LuQkjDWS7JtQLdPTCPe0CQcEDU1nzXovNbn+VRHBWsh+l2
	 je3n50UQMdy9O5a2IClyDdcNoM8pC7ewG/g/tNQ8icwyMVfMXVTBjcMRTf0g9eANxo8g0
	 TIWpkY9Xkp0LZd5TPbJTl+tXmaUasaeKyJXJDsC2/r5MPrSKB4hFslu4fKswq3JxZqxOM
	 gDAktHm4CJdNicGjXm2vIYLYbqSL50/lT0J/I5EY4RYOxJ/1dVBuS/pJoAcd/lYIcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/ke3iUZjNEIiY3skdA2kQi1xuDPVQTreFjNHffCc6oI=;
	b=By8RXEY0Simcck6HAWlSSEpXzA2f9tBlYrCDQc2Eb6FE+qISzUo9tHhtiY3bEW1krOmH
	 BcFF160MaoXSAez4iXs/RTEtDg/U5j6/C6vc/OO4AsJLWfx7zIk5oYyzHEsGN9rgyUkx+
	 E3fuULcNIMSlznHXbWilG/OxKBihrop77Xl7V5Pu/Gr0NJ1ihrBqlGRIHki1OLv/HS8mT
	 DvA06leDeCD/rT2vz7nrG6BYWcIjT6ht6xHD8c2UXOth6Nwq8oEuGwPGiUqgG850xGVxU
	 jJ1NtG5rfJeDilqufqxTIxH16c4jBRduAuposJ4dP2jLD3xX3RvF4Ho2zIEEq0uOBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNH4AXGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8879606A333;
	Mon, 21 Dec 2026 07:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNH4AXGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89FB01F000D9;
	Mon, 21 Dec 2026 07:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838667;
	bh=/ke3iUZjNEIiY3skdA2kQi1xuDPVQTreFjNHffCc6oI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oNH4AXGihGdht14WYCMJIamNo2BFT4VL1qjnasT6aeBm+V8sYHAwfZIJCNiIFD3Xv
	 wJFZQEomCeyrCnQzDn90V3ceEc9y6z+Y7AcsD1yAOzlhFba2OPZOxLJpkH36XIqEx7
	 zrJz6jy2aO4UjGCoRF7RDJCU3KWVhPRwfx0u/NMvkG9jcHx1788CT8oVpA3jC0JIZE
	 ajFBE3LiCimVv7saxemQUfQ1ouHObYdI3tRq1LQEPAah/xdl6cLq/x7+/MnOJz8dY1
	 LmS9ySnPJNXz9sxZeFsH3rD3K29hqvWIiiDrRPO6WFaA67jxEfQAz6JNvtSO7NX9wp
	 rjrekphmS3WSg==
Message-ID: <sashiko-outbox-281114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 19/20] ntfs: zero delalloc clusters that a failure
 left partly filled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-19-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
 <20261221-b4-ntfs-delalloc-fixes-v11-19-b474fb252ff4@proton.me>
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
Date: Mon, 21 Dec 2026 07:37:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ntfs: NI_DelallocPartial cleared early due to
  i_dealloc_clusters undercount
- [Medium] ntfs: missing NI_DelallocPartial when
  ntfs_attr_punch_delalloc() fails
- [Medium] ntfs: inode-wide NI_DelallocZeroing forces sync zeroout on
  unrelated writeback
- [Medium] ntfs: sticky NI_DelallocPartial degrades continuous writeback
  to sync zeroout
--

commit 62b4e9a0daa5eba66467b80c190cc844e7c5a31c
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero delalloc clusters that a failure left partly filled

This commit adds two inode flags, NI_DelallocPartial and NI_DelallocZeroing,
so writeback zeroes newly allocated delalloc clusters on disk when a prior
failure or in-progress cluster zeroing may have left a cluster only partly
dirty.  It also extends ntfs_uncopied_limit() to zero a cluster when a copy
has not moved past its first byte.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index efe7ad79c1108..0b783df61ee17 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -673,6 +674,9 @@ static int ntfs_write_simple_iomap_begin_non_resident=
(struct inode *inode, loff_
> =20
>  			ni->runlist.rl =3D rl;
>  			ni->runlist.count =3D new_rl_count;
> +			/* No delalloc cluster is left that could be partial. */
> +			if (!ni->i_dealloc_clusters)
> +				NInoClearDelallocPartial(ni);
>  			ni->i_dealloc_clusters +=3D max_clu_count;
>  		}

[Severity: High]
Can ni->i_dealloc_clusters reach zero here while partial delalloc clusters
still remain in the runlist?

When __ntfs_attr_update_mapping_pairs() runs with from_vcn =3D=3D 0, it
overwrites ni->i_dealloc_clusters with the sum of counts returned by
ntfs_mapping_pairs_build().  For every non-final MFT extent of a multi-exte=
nt
attribute, ntfs_mapping_pairs_build() fills the buffer and jumps to size_er=
r,
skipping the store to *de_cluster_count:

fs/ntfs/runlist.c:ntfs_mapping_pairs_build() {
	...
		if (unlikely(dst_next > dst_max))
			goto size_err;
		/* Update header byte. */
		*dst =3D lcn_len << 4 | len_len;
		/* Position at next mapping pairs array element. */
		dst =3D dst_next;
	}
	/* Success. */
	if (de_cluster_count)
		*de_cluster_count =3D de_cnt;
	err =3D 0;
size_err:
	...
}

ntfs_mapping_pairs_build() also skips counting LCN_DELALLOC runs on volumes
with vol->major_ver < 3 and on a first partial run.

If a partial delalloc cluster lives in a non-final extent, a mapping-pairs
flush resets ni->i_dealloc_clusters to zero.  A subsequent write into any
hole then clears NI_DelallocPartial, allowing a later partial-cluster write
to the surviving delalloc cluster to be allocated without zeroing and expose
stale on-disk data.

> @@ -682,6 +686,24 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
>  			iomap->length =3D rl_length - vcn_ofs;
>  		else
>  			iomap->length =3D length;
> +		if (lcn <=3D LCN_HOLE) {
> +			loff_t end =3D offset + length;
> +
> +			zero_first =3D vcn_ofs ||
> +				(vol->cluster_size > iomap->length &&
> +				 end < ni->initialized_size);
> +			zero_last =3D max_clu_count > 1 &&
> +				(iomap->length & vol->cluster_size_mask) &&
> +				end < ni->initialized_size;
> +			/*
> +			 * Zeroing dirties a cluster larger than a page folio
> +			 * by folio, and can fail in between.
> +			 */
> +			zeroing =3D (zero_first || zero_last) &&
> +				vol->cluster_size > PAGE_SIZE;
> +			if (zeroing)
> +				NInoSetDelallocZeroing(ni);
> +		}

[Severity: Medium]
Can setting an inode-wide NI_DelallocZeroing flag here stall unrelated
writeback on the same inode?

On volumes with cluster_size > PAGE_SIZE, NI_DelallocZeroing stays set acro=
ss
ntfs_zero_new_cluster() during normal unaligned or partial hole writes.  Any
concurrent writeback on the same inode then sees the flag in
ntfs_write_da_iomap_begin_non_resident() and forces zero_new =3D true for i=
ts
entire allocation (up to 16 MiB), even for unrelated fully dirty extents.

ntfs_attr_map_cluster() then issues synchronous blkdev_issue_zeroout() for
the full extent while holding mrec_lock and exclusive runlist.lock, doubling
writes and blocking concurrent readers, faults, and writers.  Tracking the
specific VCNs being zeroed instead of an inode-wide flag would avoid zeroing
unrelated extents.

[ ... ]

> @@ -826,11 +848,23 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  					     &zero_new) - offset;
>  		max_clu_count =3D ntfs_bytes_to_cluster(vol, length +
>  						      vol->cluster_size - 1);
> +		/*
> +		 * After ntfs_uncopied_limit(): a write that leaves a cluster
> +		 * partial sets this before it clears the uncopied range.
> +		 */
> +		if (NInoDelallocZeroing(ni) || NInoDelallocPartial(ni))
> +			zero_new =3D true;
>  	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
>  			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
>  					    NTFS_IOMAP_FLAGS_DIO), zero_new);
> +	/*
> +	 * iomap leaves the folio clean, while the cluster stays delalloc: a
> +	 * later write to one block of it does not bring the others back.
> +	 */
> +	if (err && ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK)
> +		NInoSetDelallocPartial(ni);

[Severity: Medium]
Can NI_DelallocPartial stay set indefinitely under continuous buffered
writes?

NI_DelallocPartial is only cleared in
ntfs_write_simple_iomap_begin_non_resident() when a hole write observes
!ni->i_dealloc_clusters.  After a single transient writeback error (such as
-ENOMEM or -ENOSPC), overlapping buffered writes and background writeback c=
an
keep i_dealloc_clusters non-zero until the writer pauses long enough for
writeback to drain every delalloc cluster.

While the flag remains set, every writeback allocation on the inode (up to
16 MiB) forces zero_new =3D true and runs synchronous blkdev_issue_zeroout()
under mrec_lock and exclusive runlist.lock before overwriting the same
blocks.

Unlike ntfs_uncopied_limit(), this path also sets and checks
NI_DelallocPartial without checking vol->cluster_size > i_blocksize(inode),
so volumes where a cluster is a single block hit the same penalty.

[ ... ]

> @@ -1163,12 +1198,23 @@ static void ntfs_write_delalloc_release(struct in=
ode *inode, loff_t pos,
>  				   "Failed to zero [%lld, %lld) of inode 0x%llx after a short write:=
 %d",
>  				   start, end, NTFS_I(inode)->mft_no, err);
>  			NVolSetErrors(vol);
> +			NInoSetDelallocPartial(NTFS_I(inode));
>  			/* the write returns the bytes copied; let fsync() see it */
>  			mapping_set_error(inode->i_mapping, err);
>  		}
>  	}
>  	__ntfs_write_delalloc_release(inode, pos, length, written, flags,
>  				      iomap);
> +	/*
> +	 * A copy that stopped before the first byte of a cluster can still
> +	 * have dirtied the folio there: iomap does so when the source page
> +	 * went away after it was faulted in.  The cluster then stays delalloc
> +	 * with only that folio dirty.
> +	 */
> +	if (vol->cluster_size > PAGE_SIZE &&
> +	    !(stop & vol->cluster_size_mask) &&
> +	    ntfs_pos_is_delalloc(inode, stop))
> +		NInoSetDelallocPartial(NTFS_I(inode));

[Severity: Medium]
Should NI_DelallocPartial also be set when ntfs_attr_punch_delalloc() fails
to remove uncopied delalloc runs?

If ntfs_attr_map_whole_runlist() or ntfs_rl_punch_hole() fails with -ENOMEM
inside ntfs_attr_punch_delalloc(), the remaining LCN_DELALLOC clusters stay
in the runlist with clean folios.  The check here only covers
vol->cluster_size > PAGE_SIZE with a cluster-aligned stop, missing
cluster_size <=3D PAGE_SIZE (such as 4 KiB clusters with 512-byte sectors) =
and
unaligned short writes.

The same gap affects failed punch-outs from
ntfs_write_simple_iomap_begin_non_resident() when cluster_size <=3D PAGE_SI=
ZE
and from ntfs_write_rollback() -> ntfs_write_punch_past_eof().

A later partial-cluster write then sees LCN_DELALLOC instead of a hole, ski=
ps
edge zeroing, and writeback allocates the cluster without zeroing it,
exposing stale disk contents in the unwritten blocks.  Setting
NI_DelallocPartial on error inside ntfs_attr_punch_delalloc() would cover a=
ll
callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me?part=3D19
