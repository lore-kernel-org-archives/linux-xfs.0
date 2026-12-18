Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590511;
	b=sdRV656zFVkPo8pYhN9UCaeZj/0TJsHdxwUl/9vhIgg/1x89u0qfR9U/qnHkOG5vjDaB
	 YFEckwew99VQSvzCDQH6KMWsLZw0jyvHWJluwb2ESF0wUEAFaqzGhCAumECs0g4mEjGoT
	 TOOI3PdKBNZ/mmeYjGWXMQRBlL8o0d8ePWR3uScyZxLuRymogzmVPq2+0nczgaNJGEWMW
	 4nkxt589Mx8E6UwKx7c4nC1gKPSAgOPSUkhcVRkF/Ztt6U28/LCHVPyPHN60vIfV88/ft
	 n7L0cU+gtoVDiF1UQqiQUOgQ3nqzRgRx0XWX533tSSyNES/HJcUDfkMi6YqLb+a0ZTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590511;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=96uqeQwAbZbpJ0y8YuaG/SIWJwf1IBp7A+33F7LIHlM=;
	b=wlUFLoG+myjoWO8BNkkpR6mTby3+zLZ+HP2EAsIHmRXr2pE+Ik9dO7IuFs3PB9qSXlfO
	 DuB4nAmSOnzuETtvzwDAPfhcbz61XHTsgJTjcEKV94VXz98kFUaDgu7tvd4MmE2XIcjd/
	 jqwuPVV6XqODRmNSILoOP6YOWFTdhW1zZ/tk9LSllh7F9mbbK5dYSdzDA6Mgx8UWbQmv0
	 KtgEhZKyz0IeDAym9rjFIwzLaYdCfOXkN4pIqXU4wMGfo/NTNcg5uqJAFklwf0DfhjQf2
	 NZRdqBHf72d1b7hhM07EFD4risW9b0eZyg6guFViTzT/4hVEodI+nSvKzLenMboTL9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6vT6KZh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B876606A32D;
	Fri, 18 Dec 2026 10:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q6vT6KZh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E185C1F000D9;
	Fri, 18 Dec 2026 10:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590511;
	bh=96uqeQwAbZbpJ0y8YuaG/SIWJwf1IBp7A+33F7LIHlM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q6vT6KZhHQ9Micu49lTIkh06/tVA3e+L1ZX0DZOLLQWqyExUyKmoBG9HHMZN07dSM
	 L6y+ivq26VH7GR7trTGwKIJCE2yLSEoXRkawLslq62Gg2lrGrDkipB24Q9h0ERJp/v
	 RqAwV3iGeWi87QJzu2i73Rg0zHdKqinCpbrgxsuMpDv70AvanywFpbHfbBcO9pmeVa
	 8+5FPvMPJR2hQLPYy/vDkEMP8HoLjKmdH3+WGtFdIQEkl/uzDficQmeR8oIDYHZ+Qo
	 R63tyqwjGpW48vUq6RwLhs3AkyxE/W6sp64rShzwPGX4KdqtNhyNo0mTI6nV1oj/h0
	 ihuFc4XVhrWRA==
Message-ID: <sashiko-outbox-277354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ext4: clear dirty folios in ext4_writepages() on
 shutdown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Sun" <sunjunchao@bytedance.com>, linux-ext4@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261218102353.2641547-3-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
 <20261218102353.2641547-3-sunjunchao@bytedance.com>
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
Date: Fri, 18 Dec 2026 10:41:50 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ext4: race clearing BH_Dirty on data=3Djournal checkpoint
  buffers on shutdown
- [Medium] ext4: mmap read faults return zeroes/stale data after
  shutdown folio discard
- [Medium] ext4: per-folio writeback cycling in
  ext4_shutdown_writepages()
- [Low] ext4: unbatched per-folio ext4_es_remove_extent() on shutdown
  writepages
- [Low] ext4: missing Fixes trailer for shutdown writepages dirty folio
  bug fix
--

commit a30f142a601359097d43faacc1fd1a607f91dde1
Author: Julian Sun <sunjunchao@bytedance.com>

> ext4: clear dirty folios in ext4_writepages() on shutdown
>
> When an ext4 filesystem is shut down (EXT4_FLAGS_SHUTDOWN), read entry
> points already return -EIO, so pre-existing dirty folios can neither be
> written back nor read out for backup. Currently ext4_writepages()
> returns -EIO immediately without clearing dirty state, leaving those
> folios pinned and unreclaimable until all open file descriptors are
> closed and the inodes are evicted, which can trigger memory pressure or
> OOM for other workloads.
>
> On forced shutdown, discard dirty folios in ext4_writepages() under
> s_writepages_rwsem before returning -EIO, clearing folio/buffer dirty
> state and delayed allocation reservations so the folios can be
> reclaimed cleanly. Handling this in ext4_writepages() rather than
> ext4_do_writepages() keeps the normal writeback path and the jbd2
> commit path (ext4_normal_submit_inode_data_buffers()) untouched.
>
> EXT4_FLAGS_EMERGENCY_RO is intentionally left unchanged so users can
> still read and back up dirty pagecache without kswapd reclaiming it.
>
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

[Severity: Low]
This fixes a bug where dirty folios stay pinned and unreclaimable after a
forced shutdown.  Should this include a Fixes tag for the commit that
introduced the early -EIO return in ext4_writepages()?

  Fixes: 0db1ff222d40 ("ext4: add shutdown bit and check for it")

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 07a62d8569d31..f076c757a06ed 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -3227,6 +3227,64 @@ static int ext4_do_writepages(struct mpage_da_data=
 *mpd)
>  	return ret;
>  }
> =20
> +/*
> + * Discard dirty folios on forced shutdown so they become reclaimable.
> + * Called from ext4_writepages() with s_writepages_rwsem held.
> + */
> +static void ext4_shutdown_writepages(struct address_space *mapping,
> +				     struct writeback_control *wbc)
> +{

[ ... ]

> +		if (head) {
> +			struct buffer_head *bh =3D head;
> +
> +			do {
> +				clear_buffer_dirty(bh);
> +				if (buffer_delay(bh)) {
> +					clear_buffer_delay(bh);
> +					clear_buffer_mapped(bh);
> +					has_delalloc =3D true;
> +				}
> +				bh =3D bh->b_this_page;
> +			} while (bh !=3D head);
> +		}

[Severity: Medium]
Can clearing BH_Dirty here race with JBD2 checkpointing in data=3Djournal
mode and drop an uncheckpointed transaction from the journal?

In ext4_force_shutdown() (for example under EXT4_GOING_FLAGS_LOGFLUSH),
EXT4_FLAGS_SHUTDOWN is set before jbd2_journal_abort() acquires
j_abort_mutex and sets JBD2_ABORT.  During that window,
ext4_shutdown_writepages() clears BH_Dirty without locking bh or checking
buffer_jbd(bh) or is_journal_aborted(journal), while checkpointing runs
without folio_lock:

CPU0                                  CPU1
ext4_writepages()                     jbd2_log_do_checkpoint()
  ext4_shutdown_writepages()
    clear_buffer_dirty(bh)
                                        trylock_buffer(bh)
                                        !buffer_dirty(bh)
                                        __jbd2_journal_remove_checkpoint()
                                        jbd2_cleanup_journal_tail()
                                          jbd2_write_superblock()
                                            <-- advances s_start

Because JBD2_ABORT is not set yet, jbd2_journal_update_sb_log_tail()
writes the updated journal superblock to disk, silently losing committed
data=3Djournal file data that was never written to its home blocks.

> +		if (has_delalloc) {
> +			ext4_lblk_t lblk =3D folio_pos(folio) >> inode->i_blkbits;
> +			ext4_lblk_t len =3D folio_size(folio) >> inode->i_blkbits;
> +
> +			/*
> +			 * Drop non-shrinkable EXT4_ES_DELAYED extents and
> +			 * release delayed space reservations while the fd
> +			 * remains open.
> +			 */
> +			down_write(&EXT4_I(inode)->i_data_sem);
> +			ext4_es_remove_extent(inode, lblk, len);
> +			up_write(&EXT4_I(inode)->i_data_sem);
> +		}

[Severity: Low]
Could contiguous delayed-allocation folios be coalesced before calling
ext4_es_remove_extent()?

As written, every delayed folio takes i_data_sem for write, updates the
extent-status tree under i_es_lock, and releases delayed reservations
through ext4_da_release_space() -> dquot_release_reservation_block()
(bouncing inode->i_lock and shared dquot->dq_dqb_lock) while holding
s_writepages_rwsem.  Since writeback_iter() yields folios in ascending
index order, tracking contiguous runs and calling ext4_es_remove_extent()
once per run, as mpage_release_unused_pages() does, avoids O(N) lock and
quota churn on large dirty files.

> +		/*
> +		 * Record -EIO before ending writeback so concurrent waiters
> +		 * see the error; cycle writeback state to clear xarray tags.
> +		 */
> +		mapping_set_error(mapping, -EIO);
> +		__folio_start_writeback(folio, false);
> +		folio_end_writeback(folio);
> +		folio_unlock(folio);

[Severity: Medium]
Does cycling __folio_start_writeback() and folio_end_writeback() on each
folio cause unnecessary lock contention across sibling partitions?

Ending writeback on each folio before starting the next transitions
PAGECACHE_TAG_WRITEBACK from empty to non-empty and back on every
iteration, acquiring sb->s_inode_wblist_lock twice and wb->work_lock once
with IRQs disabled, queuing wb->bw_dwork, and accounting discarded folios
as writeout via __wb_writeout_add().  Because partitions on the same disk
share disk->bdi, discarding a large dirty pagecache contends on
wb->work_lock and skews writeback bandwidth accounting for healthy
filesystems on sibling partitions.

Keeping one trailing folio in writeback across loop iterations (starting
writeback on the next folio before ending the previous one) and hoisting
mapping_set_error() out of the loop would reduce those transitions to once
per call.

[ ... ]

> @@ -3239,9 +3297,24 @@ static int ext4_writepages(struct address_space *m=
apping,
>  	int ret;
>  	int alloc_ctx;
> =20
> +	/*
> +	 * On forced shutdown, reads already return -EIO so dirty folios cannot
> +	 * be read out for backup; proceed to discard them so they can be
> +	 * reclaimed. Under EMERGENCY_RO, keep them pinned for user recovery.
> +	 */
>  	ret =3D ext4_emergency_state(sb);
> -	if (unlikely(ret))
> -		return ret;
> +	if (unlikely(ret)) {
> +		if (!ext4_forced_shutdown(sb) ||
> +		    !mapping->nrpages ||
> +		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
> +			return ret;
> +
> +		alloc_ctx =3D ext4_writepages_down_read(sb);
> +		if (!ext4_inode_buffered_iomap(mapping->host))
> +			ext4_shutdown_writepages(mapping, wbc);
> +		ext4_writepages_up_read(sb, alloc_ctx);
> +		return -EIO;
> +	}

[Severity: Medium]
Do pre-existing mmap() reads actually return -EIO on forced shutdown?

ext4_file_vm_ops uses filemap_fault() -> ext4_read_folio() ->
ext4_mpage_readpages(), and neither ext4_read_folio() nor
ext4_mpage_readpages() checks ext4_forced_shutdown().  Once
ext4_shutdown_writepages() clears dirty and delayed state and memory
reclaim evicts the folio, a later mmap read fault sees a hole for
discarded delalloc writes and zero-fills it in ext4_mpage_readpages()
(or reads stale pre-write on-disk data for overwrites when the device is
still readable), silently returning bad data instead of SIGBUS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102353.2641=
547-1-sunjunchao@bytedance.com?part=3D2
