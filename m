Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961249;
	b=p0o8tOPAorefdFPzaUrFRa9ya5v9kCbRulG1bfMhcyCjZP69HAgqpQHLyQhmC71/Pcng
	 RhS9ifOEfaNl8ZSYZwkltgh8ueWwYRjsTjXNJ+k4WyjhOkTFmBlWLZdAX0y7Zt/PrXTHw
	 S2U8EjJQO/wPexM3N2ErO+MMXRnD4EEow4RwQhH8p0qsxXPLhOFO3bFjto1paJ/QtdmU1
	 9ilZjXqejc44vL+pjfcJe0lqOEXuJ0wL5Ns9EWpW+rGeqTyD+q0xUysMn4gcxt8tQ7i5j
	 KoRtupN/X67+6+pTjqwim/BjY5FedOl0JR/RZ9H5iykN7vSrAqlGkDZLf/qhAcu7wHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961249;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d0yyoxQnipO6nRJZXftWDk9vlY9w4Bpx4FMrBgctq7E=;
	b=GyASg1ILBSaxcHn2hB2AgGPtW6b1C6Q0iXVp6EBCz/OWJt5lRXb0HtZ8EHovuWmWEMdC
	 pQQrz34D6vFcskVxRbW3Jq8Oa0PCOG2iXUvkM/ohkuu1ppWH5tQZ0MODCW1soTXjzWIuw
	 +DgeCnDWB1mZvDs30of3IZMnklEoyotHkXE31fYcIEaBCPg0kiPeFJtBV4HLQqiXiZMPE
	 zZzI77S+TC630E8CZmusH1UcDi+uXEOz687LhJKTQoMj8ON15CzOw4o2hntkTWGes2BZn
	 PedKvHuU1iBOSCDaFyebMN76drgFozdQ/c/AbPfErqCiRpA+tAXzBppJlQ+riBPG10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwrLwoql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464A4606A337;
	Tue, 22 Dec 2026 17:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwrLwoql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048851F000DA;
	Tue, 22 Dec 2026 17:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961249;
	bh=d0yyoxQnipO6nRJZXftWDk9vlY9w4Bpx4FMrBgctq7E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YwrLwoqlaBorbKPAmPjgP3Waf37/rufWPTv9K/iQESRL/uv9fmSwWaL8krNgk+i7C
	 VH7QLDbIB1Xl+KL9W/P7AGQpRzDus51yzOtFLs2dXd0ULuBtNUQ6FoVtNjdGTfHwCt
	 b7D8zXPObxjZjCu4DW0v9RUBeJCzgub+VINFTvHjWRmmG2+RDSw3AELP+1V3xx/QmY
	 JLmrLON9ztBy1u+YQ5goFsHhYcYRXieD2EYRNF0lBmIDid76vEMb0Z7bdagWIDXqsy
	 fMCN2hE33TKIlWsXvs7ZwLOm+ZVWy8wntClAWEJzp+UNBuS18ie0ZfA0vaSo8qsdok
	 2MW78zNDkmJFQ==
Message-ID: <sashiko-outbox-284746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 21/23] ntfs: zero delalloc clusters that a failure
 left partly filled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-21-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
 <20261222-b4-ntfs-delalloc-fixes-v14-21-bd44bfa84fa7@proton.me>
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
Date: Tue, 22 Dec 2026 17:40:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Critical] ntfs: loff_t overflow in
  ntfs_non_resident_attr_insert_range()
- [High] ntfs: late ntfs_set_partial() races with writeback on MKWRITE
- [Medium] ntfs: race between ntfs_error_remove_folio() and writeback
- [Medium] ntfs: signed loff_t overflow discards ntfs_set_partial() near
  EOF
- [Medium] ntfs: 32-bit i_dealloc_clusters wrap resets ni->partial_end
- [Medium] ntfs: unbounded-below ni->partial_end forces sync zeroout
  across [0, partial_end)
--

commit 7411221252fa1b6ea1a5789fc08aaa203dd6a5e6
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero delalloc clusters that a failure left partly filled

This commit adds ni->partial_end to track an upper bound below which
delayed-allocation clusters may be only partially dirty, and instructs
writeback to zero those clusters on disk when allocating them.

Link: https://github.com/xerrni/linux-ntfs [1]

> diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
> index d0d1a8402bc4d..733c6f44a8424 100644
> --- a/fs/ntfs/aops.c
> +++ b/fs/ntfs/aops.c
> @@ -364,6 +364,14 @@ struct folio *ntfs_read_metadata_folio(struct addres=
s_space *mapping,
>  	return folio;
>  }
> =20
> +/* A delalloc cluster loses a dirty folio here, but not its other ones. =
*/
> +static int ntfs_error_remove_folio(struct address_space *mapping,
> +				   struct folio *folio)
> +{
> +	ntfs_set_partial(NTFS_I(mapping->host), folio_next_pos(folio));
> +	return generic_error_remove_folio(mapping, folio);
> +}

[Severity: Medium]
Can ntfs_error_remove_folio() race with concurrent writeback that has alrea=
dy
allocated the delalloc cluster without zeroing?

CPU0                                CPU1
iomap_writepages()
  folio_lock(folio 0)
  ntfs_write_da_iomap_begin_non_resident()
    ntfs_writeback_limit()
      /* partial_end =3D=3D 0 */
    ntfs_attr_map_cluster()
      /* allocates unzeroed */
                                    memory_failure()
                                      folio_lock(folio 1)
                                      ntfs_error_remove_folio()
                                        ntfs_set_partial()  <-- too late
                                        truncate_inode_folio()
  writeback_iter()
    /* skips removed folio 1 */

memory_failure() invokes error_remove_folio() holding only the poisoned fol=
io
lock, without i_rwsem, invalidate_lock, mrec_lock, or runlist.lock.  On a
multi-page delalloc cluster (or a multi-cluster delalloc run), writeback can
evaluate ni->partial_end and allocate the physical clusters before folio 1 =
is
removed, leaving folio 1's blocks on disk unzeroed and exposing stale disk
contents on subsequent reads.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index e7d45ef403310..91e9960e48e44 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
[ ... ]
> @@ -6125,6 +6128,10 @@ int ntfs_non_resident_attr_insert_range(struct ntf=
s_inode *ni, s64 start_vcn, s6
>  		up_write(&ni->runlist.lock);
>  		return ret;
>  	}
> +	write_lock_irqsave(&ni->size_lock, flags);
> +	if (ni->partial_end > ntfs_cluster_to_bytes(vol, start_vcn))
> +		ni->partial_end +=3D ntfs_cluster_to_bytes(vol, len);
> +	write_unlock_irqrestore(&ni->size_lock, flags);

[Severity: Critical]
Can this addition overflow signed loff_t ni->partial_end and wrap it
negative?

Neither ntfs_non_resident_attr_shrink() nor
ntfs_non_resident_attr_collapse_range() reduces ni->partial_end, so
ni->partial_end can remain larger than ni->allocated_size after a truncate.
ntfs_insert_range() only checks ni->allocated_size + len for signed 64-bit
overflow, so a sparse FALLOC_FL_INSERT_RANGE near LLONG_MAX can push
ni->partial_end past LLONG_MAX and wrap it negative while a partial delalloc
cluster below start_vcn remains untouched.

Once ni->partial_end is negative, offset < ni->partial_end in
ntfs_writeback_limit() is false for all valid offsets, disabling writeback
zeroing and exposing stale unzeroed on-disk data to normal file reads.
Clamping ni->partial_end on shrink and collapse and saturating this addition
at LLONG_MAX would prevent the wrap.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 1aa7db3263054..31f8a681790c2 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -30,16 +30,32 @@ void ntfs_set_uncopied(struct ntfs_inode *ni, loff_t =
start, loff_t end)
>  	write_unlock_irqrestore(&ni->size_lock, flags);
>  }
> =20
> +/*
> + * A delalloc cluster up to the one before @end may be dirty only in par=
t, after
> + * a failure or a store through a mapping past initialized_size.
> + */
> +void ntfs_set_partial(struct ntfs_inode *ni, loff_t end)
> +{
> +	unsigned long flags;
> +
> +	end =3D round_up(end, ni->vol->cluster_size);
> +	write_lock_irqsave(&ni->size_lock, flags);
> +	ni->partial_end =3D max(ni->partial_end, end);
> +	write_unlock_irqrestore(&ni->size_lock, flags);
> +}

[Severity: Medium]
Can round_up() on signed loff_t overflow to LLONG_MIN near MAX_LFS_FILESIZE
and cause max() to silently discard the update?

On 64-bit kernels sb->s_maxbytes is LLONG_MAX, and with sub-page clusters
(such as 512-byte clusters on 4 KiB pages) valid data can sit in the final
folio.  On a writeback error there, round_up(offset + 1,
mapping_max_folio_size(...)) in ntfs_write_da_iomap_begin_non_resident() (a=
nd
folio_next_pos(folio) in ntfs_error_remove_folio()) wraps signed loff_t to
LLONG_MIN, and round_up(end, ni->vol->cluster_size) wraps any end within a
cluster of LLONG_MAX the same way.

Because max(ni->partial_end, end) compares signed values, LLONG_MIN is
dropped and the partial delalloc cluster near end of file is allocated
without zeroing on later writeback, exposing stale disk blocks.  Saturating
at LLONG_MAX (using unsigned arithmetic) avoids discarding the update.

> @@ -61,6 +77,10 @@ static loff_t ntfs_writeback_limit(struct ntfs_inode *=
ni, loff_t offset,
>  			*zero =3D true;
>  		}
>  	}
> +	if (offset < ni->partial_end) {
> +		end =3D min(end, ni->partial_end);
> +		*zero =3D true;
> +	}
>  	read_unlock_irqrestore(&ni->size_lock, flags);
>  	return end;
>  }

[Severity: Medium]
Does tracking only an upper bound ni->partial_end without a lower bound cau=
se
unnecessary 2x write amplification and lock-hold stalls across the entire
[0, partial_end) prefix?

Any writeback allocation below ni->partial_end sets *zero =3D true and runs
synchronous blkdev_issue_zeroout() (up to 16 MiB per step) inside
ntfs_attr_map_cluster() while holding mrec_ni->mrec_lock and
down_write(&ni->runlist.lock), blocking concurrent readers, writers, and pa=
ge
faults before writeback immediately overwrites those same blocks.

This happens even without errors when a page_mkwrite raises an unaligned
ni->initialized_size, and after a single writeback or delalloc-punch failure
at a high offset the failed clean cluster pins ni->i_dealloc_clusters >=3D =
1 so
ni->partial_end never resets.  Tracking a lower bound alongside
ni->partial_end (or per-run partial state) would confine zeroing to the
affected clusters.

[ ... ]

> @@ -663,6 +684,12 @@ static int ntfs_write_simple_iomap_begin_non_residen=
t(struct inode *inode, loff_
> =20
>  			ni->runlist.rl =3D rl;
>  			ni->runlist.count =3D new_rl_count;
> +			/* No delalloc cluster is left that could be partial. */
> +			if (!ni->i_dealloc_clusters) {
> +				write_lock_irqsave(&ni->size_lock, flags);
> +				ni->partial_end =3D 0;
> +				write_unlock_irqrestore(&ni->size_lock, flags);
> +			}
>  			ni->i_dealloc_clusters +=3D max_clu_count;
>  		}

[Severity: Medium]
Can 32-bit ni->i_dealloc_clusters wrap to zero and prematurely clear
ni->partial_end while partial delalloc clusters remain in ni->runlist?

ni->i_dealloc_clusters is a 32-bit unsigned int, whereas max_clu_count is a
64-bit s64 and ntfs_reserve_clusters() reserves against 64-bit atomic64_t
counters without a 32-bit cap.  On a volume with at least 2^32 free cluster=
s,
accumulating 2^32 unallocated delalloc clusters (for example after repeated
writeback failures leaving clean delalloc runs) wraps ni->i_dealloc_clusters
to 0, resetting ni->partial_end and letting later writeback allocate the
remaining partial clusters without zeroing.

[ ... ]

> @@ -800,6 +831,13 @@ static int ntfs_write_da_iomap_begin_non_resident(st=
ruct inode *inode,
>  			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
>  					    NTFS_IOMAP_FLAGS_DIO) && !dio_append,
>  			zero_new);
> +	/*
> +	 * iomap leaves the folio clean, while the cluster stays delalloc: a
> +	 * later write to one block of it does not bring the others back.
> +	 */
> +	if (err && ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK)
> +		ntfs_set_partial(ni, round_up(offset + 1,
> +				mapping_max_folio_size(inode->i_mapping)));
>  	up_write(&ni->runlist.lock);
>  	mutex_unlock(&mrec_ni->mrec_lock);
>  	if (err)
[ ... ]
> @@ -831,6 +869,9 @@ static int ntfs_write_da_iomap_begin_non_resident(str=
uct inode *inode,
> =20
>  	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
>  	    iomap->offset + iomap->length > ni->initialized_size) {
> +		/* The cluster of the old size may be delalloc and not full. */
> +		if (ni->initialized_size & vol->cluster_size_mask)
> +			ntfs_set_partial(ni, ni->initialized_size);
>  		err =3D ntfs_attr_set_initialized_size(ni,
>  				iomap->offset + iomap->length);
>  	}

[Severity: High]
Can calling ntfs_set_partial() after dropping runlist.lock and mrec_lock ra=
ce
with concurrent writeback and leave the tail of the old initialized_size
cluster unzeroed?

CPU0                                CPU1
ntfs_filemap_page_mkwrite()
  /* holds invalidate_lock_shared */
  ntfs_write_da_iomap_begin_non_resident()
    up_write(&ni->runlist.lock)
    mutex_unlock(&mrec_ni->mrec_lock)
                                    ntfs_writepages()
                                      down_write(&ni->runlist.lock)
                                      ntfs_writeback_limit()
                                        /* partial_end =3D=3D 0 */
                                      ntfs_attr_map_cluster()
                                        /* allocates cluster 0 unzeroed */
    ntfs_set_partial()  <-- too late
    ntfs_attr_set_initialized_size()

ntfs_filemap_page_mkwrite() only holds filemap_invalidate_lock_shared() and
the faulting folio lock, so it does not exclude writeback.  When cluster 0 =
is
LCN_DELALLOC with only [0, 512) dirty and initialized_size =3D 512, writeba=
ck
can allocate cluster 0 without zeroing in the window after runlist.lock and
mrec_lock are released, and ntfs_attr_set_initialized_size() then exposes t=
he
unzeroed stale disk blocks in [512, 4096).

In addition, ni->initialized_size is read three separate times here without
mrec_lock or size_lock, creating a time-of-check to time-of-use race with
concurrent page_mkwrite faults advancing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-b4-ntfs-de=
lalloc-fixes-v14-0-bd44bfa84fa7@proton.me?part=3D21
