Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960169;
	b=x2UszTogaD+GavVqxQxXyPm+tRcC8Sf6WfAguIJoQD8gwJjCccMXpJh5BlmPamxCh6Nh
	 HbkRmbYVyAt2NXUF0pEatpguYsTj3T71HzD5kpAlqKmmeTGZacl4p/06HS5sJyGqH+mtt
	 4yR0ZwS/uh6IFDt5GSTKp0VougM3FAwc0eB38s5p+NMlcx2yCxlFWeH7yjhwi/RO8BJlp
	 Ah7oM3sfZaTRO9PeeE+5jkJwx8Juwqqy3NLs6RfdmguR1Q8RAUpeNCPNneeH8l4RGwplN
	 CFTT+M7tpf/+zjfM/a56TH0DqpH3EAGMn6CLCqB3s194voBsPywyjTfHI1jLhbSqcyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960169;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iYBQEjs9EeuOlpToGZwhstTz7ax9K6ifWptJWmIiMfI=;
	b=oqJA5m1Wwpy67v3NwFhDgMgKSqlEp0+CZ/B4yf4eqGVwNX1MBTMVmUNNIwC0fQAGHUuT
	 Qi9b0npVxq4L+FhmZD83ZvFkktmMsxPyv8fp7YzYe+KWGRUJCDLlgBsKSYQ/HdqT1f/0+
	 5ZzVsg2keB2P5PHlY0z7QQnSmh7pZYDiZ4ejUylUZ2y1TZY7Vty0bLT2sqwFU6toK4Sy9
	 4uX35bek6E4/0lIDFZE93/aofSSNMEct6ZbpP9A6f/XBHwlKAvLXVvtzKWM4cDdVR2Yng
	 iSVrruvpy9qnVacTopnF1YU774811W9sN7jgAOOm1fAq4INO5c1xQZaaU7O8AaELbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHnVZ7kp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC1F606A31A;
	Tue, 22 Dec 2026 17:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHnVZ7kp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2791F000DD;
	Tue, 22 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797960169;
	bh=iYBQEjs9EeuOlpToGZwhstTz7ax9K6ifWptJWmIiMfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hHnVZ7kpMOVPwypwKNObtLPOOaB1Y2LQE3K3xTjDFqXdqS6vn2SlNyNCheSpU2tt4
	 fJopWwp+UcCFlDj7w6z31l9dwrB/M9tb7diDoH/ZgLFOu9wsUAfmYx2Z0Mihf5jI72
	 EVh3OBxAC8vF54IwGKELCD+e2VRFlncsnO2OkoS8web4pqRa+SkVin3+XTVGfo6ndr
	 sEM85dp5HFk+nh539uzUhKiYOP9syKAtev5e8VaNROWT50ic64dbHy5J2pQ0I/IWoC
	 ev3CIFbTUxNKlBa2yjH+zzQuGDisCnTNjTmdnUxXPhtH3K4wXUyQTks9Na7n2oSZ3U
	 gfa3dkpXIVqIA==
Message-ID: <sashiko-outbox-284714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 15/23] ntfs: allocate delalloc clusters at writeback
 only for dirty folios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-15-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-15-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:22:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ntfs: stale uncopied range during DIO fallback flush and
  rollback zeroing
- [Medium] ntfs: per-folio write_lock_irqsave() on size_lock during
  buffered writes
- [Medium] ntfs: writeback holds runlist.lock and mrec_lock during
  synchronous zeroout
- [Medium] ntfs: ntfs_iomap_valid() permanently loses lockless
  validity_cookie fast path
- [Low] ntfs: undisclosed NULL guard in __ntfs_attr_find_vcn_nolock()
  missing from log
--

commit 8f8be3d9e2057399fc7d11fae9f591ca4cf4b32a
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: allocate delalloc clusters at writeback only for dirty folios

This commit records the uncopied byte range of an in-progress buffered write
in struct ntfs_inode so writeback stops before uncopied delalloc clusters or
zeroes a partially copied cluster on disk before exposing it in the runlist.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index c5c5f3daae145..40c2835162a72 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -482,7 +482,8 @@ struct runlist_element *__ntfs_attr_find_vcn_nolock(s=
truct runlist *runlist, con
>  	 */
>  	int rh =3D READ_ONCE(runlist->rl_hint);
> =20
> -	if (runlist->count <=3D 1)
> +	/* A failed truncation of the runlist drops it but not the count. */
> +	if (!runlist->rl || runlist->count <=3D 1)
>  		return ERR_PTR(-ENOENT);
> =20
>  	if (runlist->count - 1 > rh && runlist->rl[rh].vcn <=3D vcn) {

[Severity: Low]
Should this NULL check be split into its own patch or mentioned in the comm=
it
message?  The commit log only describes tracking the uncopied write range a=
nd
cites b041ca562526 ("ntfs: update iomap and address space operations"), whi=
le
this change fixes a separate issue from 495e90fa3348 ("ntfs: update attrib
operations").

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index bc7eb5cf3364b..b908e5d049b19 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1231,6 +1231,8 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, st=
ruct iov_iter *from)
>  	if (ret < count && ret !=3D -EIOCBQUEUED)
>  		ntfs_write_rollback(iocb, ret, pos, end, old_init_size,
>  				    old_data_size, old_alloc_size);
> +	if (ni->uncopied_end)
> +		ntfs_set_uncopied(ni, 0, 0);
>  out_lock:
>  	inode_unlock(vi);
>  	if (ret > 0)

[Severity: Medium]
Can leaving the uncopied range set until after ntfs_dio_write_iter() and
ntfs_write_rollback() corrupt pre-existing sub-block data?

When a direct write falls back to ntfs_file_buffered_write() and stops shor=
t,
ni->uncopied_start < ni->uncopied_end stays set while ntfs_dio_write_iter()
flushes via filemap_write_and_wait_range().  If that flush fails,
ntfs_write_rollback() zeroes from an unaligned old_init_size below
ni->uncopied_start using ntfs_iomap_folio_ops, which shares ntfs_iomap_vali=
d()
with ntfs_iomap_copy_ops:

CPU0 (writer)                     CPU1 (writeback / reclaim)
ntfs_dio_write_iter()
  ntfs_file_buffered_write()
    short copy; uncopied_start > 0
  filemap_write_and_wait_range() -> err
ntfs_write_rollback()
  ntfs_zero_range_unkillable()
    maps [zstart, ...) DELALLOC
                                  allocates VCN 0, bumps alloc_seq
                                  reclaim evicts folio 0
    iomap_write_begin()
      ntfs_iomap_valid()
        skips VCN < uncopied_start -> true
      folio_zero_segments()       <-- zeroes existing data before zstart

Because ntfs_iomap_valid() skips VCNs below ni->uncopied_start, it accepts
the stale IOMAP_DELALLOC mapping and __iomap_write_begin() zeroes the
existing bytes before zstart instead of reading them from disk.

Even when the flush succeeds, the stale uncopied range causes
ntfs_writeback_limit() to clamp writeback to one cluster and issue a
redundant synchronous blkdev_issue_zeroout() under runlist.lock and
mrec_lock.  Clearing the uncopied range before returning from
ntfs_file_buffered_write() and giving ntfs_iomap_folio_ops its own
.iomap_valid callback that checks from iomap->offset avoids both issues.

[ ... ]

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 407cc6cbd9fc5..2581bdbeee754 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -61,6 +112,19 @@ static void ntfs_iomap_put_folio_non_resident(struct =
inode *inode, loff_t pos,
>  				    offset2,
>  				    folio_size(folio));
>  	}
> +	/*
> +	 * [pos, pos + len) is copied and dirty.  Only the copy moves the
> +	 * range: zeroing runs inside ->iomap_begin() of the write too, before
> +	 * the copy reaches the cluster it zeroes.  Only the write that got here
> +	 * sets the range, so it can look without the lock whether there is one.
> +	 */
> +	if (copy && len && ni->uncopied_start < ni->uncopied_end) {
> +		write_lock_irqsave(&ni->size_lock, flags);
> +		if (ni->uncopied_start < ni->uncopied_end &&
> +		    pos <=3D ni->uncopied_start && ni->uncopied_start < pos + len)
> +			ni->uncopied_start =3D pos + len;
> +		write_unlock_irqrestore(&ni->size_lock, flags);
> +	}
>  	folio_unlock(folio);
>  	folio_put(folio);
>  }

[Severity: Medium]
Does taking write_lock_irqsave(&ni->size_lock) on every folio regress
buffered write throughput?

Since ntfs uses 4 KiB folios, this adds 256 IRQ-disabling exclusive rwlock
cycles per MiB written into holes or delalloc extents, bouncing cacheline 0
of struct ntfs_inode (where size_lock sits alongside state, flags, mft_no,
and vol).  Both readers (ntfs_writeback_limit() and ntfs_iomap_valid()) only
care about cluster boundaries, so with larger clusters (such as 64 KiB) all
sub-cluster updates are redundant.

In addition, because ni->uncopied_end is left non-zero when uncopied_start
reaches it, ntfs_file_write_iter() always takes another
write_lock_irqsave(&ni->size_lock) on exit.

[ ... ]

> @@ -109,7 +188,18 @@ static bool ntfs_iomap_valid(struct inode *inode, co=
nst struct iomap *iomap)
>  	    iomap->validity_cookie =3D=3D ntfs_alloc_cookie(ni))
>  		return true;
> =20
> -	vcn =3D ntfs_bytes_to_cluster(vol, iomap->offset);
> +	start =3D iomap->offset;
> +	/*
> +	 * Writeback may allocate the clusters this write has copied into
> +	 * already; only those from the one the copy is in on matter.
> +	 */
> +	read_lock_irqsave(&ni->size_lock, flags);
> +	if (ni->uncopied_start < ni->uncopied_end &&
> +	    ni->uncopied_start > start &&
> +	    ni->uncopied_start < iomap->offset + iomap->length)
> +		start =3D ni->uncopied_start;
> +	read_unlock_irqrestore(&ni->size_lock, flags);
> +	vcn =3D ntfs_bytes_to_cluster(vol, start);
>  	end =3D ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->leng=
th,
>  						  vol->cluster_size));
>  	down_read(&ni->runlist.lock);

[Severity: Medium]
Does returning true here permanently disable the lockless validity_cookie
fast path for the rest of the mapping?

ntfs_attr_map_cluster() unconditionally increments ni->alloc_seq whenever
writeback allocates already-copied prefix clusters.  Since iomap_write_begi=
n()
passes a const struct iomap, returning true leaves iomap->validity_cookie
stale, so every remaining 4 KiB folio in the mapping falls back to taking
size_lock and down_read(&ni->runlist.lock) under folio_lock and walking the
runlist while contending with writeback holding runlist.lock for write.

[ ... ]

> @@ -660,6 +758,12 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  		   (vol->cluster_size > PAGE_SIZE ||
>  		    offset + length < i_size_read(inode));
>  	down_write(&ni->runlist.lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK) {
> +		length =3D ntfs_writeback_limit(ni, offset, offset + length,
> +					      &zero_new) - offset;
> +		max_clu_count =3D ntfs_bytes_to_cluster(vol, length +
> +						      vol->cluster_size - 1);
> +	}
>  	err =3D ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
>  			max_clu_count, &balloc, update_mp,
>  			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);

[Severity: Medium]
Can setting zero_new here stall concurrent readers and MFT operations across
synchronous disk I/O?

When cluster_size > PAGE_SIZE (for example 64 KiB clusters with 4 KiB
folios), writeback reaching a dirty folio in the cluster currently being
copied enters the else branch of ntfs_writeback_limit(), clamping allocation
to one cluster and setting zero_new =3D true.  ntfs_attr_map_cluster() then
calls ntfs_dio_zero_range() -> blkdev_issue_zeroout() synchronously while
holding both down_write(&ni->runlist.lock) and mrec_ni->mrec_lock.

Because ntfs_read_iomap_begin_non_resident() takes runlist.lock for write a=
nd
ntfs_iomap_valid() takes it for read, concurrent reads, page faults, and MFT
updates on the inode block for the full zeroout I/O, on top of double-write
amplification and single-cluster extent fragmentation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D15
