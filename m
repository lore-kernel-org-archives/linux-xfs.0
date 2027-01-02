Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798868770;
	b=Y+BytcGQ77w2HNQNz5JlUDfVU5IR15qouc3bZqW30wIqZTN4dvDdCkQuEQ3fVld78THp
	 l5is+yG8QFSoWOiQ/5fzRB/7w13SJjKB1V2litY/+YjTqDW1/TDt9+OOqZX7+PtvD6r8c
	 EJOyKbEyHgq1olBpBotecFTsZufwfJzYFmHCZ1dDouPW/ToWc0I7WD8fsahIlws3DfgKd
	 ffNYsAuqBnU+4PioufGvwNNI6DYG5WKhhp423CalpiwRcxDCtiOsXVMQOeFV/3nXGCyrr
	 NbfWl03VJ/QvpIv2jcem0cl9qhl0ypuAAo1N9rjkggJxA4RxvNpXwvZ26DpV6xH1T0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798868770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tV0yYecZ6E9dpfbFHFwIQknTuPHCxT32xYC2GI6t2jY=;
	b=wEhLhXi9H1Ltd11MjBUbOL5P7F4RqOVdjK22x5e93h1RHejfhdFhzc86rmt4vmgTpXK0
	 CLA13UosUiPdBYnvh5EKM3XmNDy5ZIiiH9zAoO4+aY4ltT95TOnnQ108/BUWidxFMxPnb
	 n7NkujU1hppiYmwtbbpRiMq/n6DcKjKih01vxbzg/1knd5h2eMKcqmtfInH7UYyPRMq7E
	 J8urUB7pUnR8pMhIA6ZrfF7Jnm4YPtIVqHUaKGABwC6GavbV+htGAj3qe1+32HHSKx6u/
	 N7wFX9Y5r8QNmU5wLKu5oxPaPT/qVxV01di3IfUf8L/NaNPtcKwlcmsWEI0eVPKfhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCn0ZCQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8926606A683
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCn0ZCQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F19E1F000C4;
	Sat,  2 Jan 2027 05:46:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798868769;
	bh=tV0yYecZ6E9dpfbFHFwIQknTuPHCxT32xYC2GI6t2jY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nCn0ZCQ93Bzd6XOjRn0oMSfQCYUY7nvOqcIFJuCTlA+9/mkMghdgH20Wh9wlJjHX4
	 qYk5XIMet62mlj5qsNi9iF2UHq+DdyYs75TIFySr4cOluZ+zeRBJmIuMCOEZ6xklct
	 uNE2VhoCyofGvPF6qKRSgZea3iJ1fU62FFthkVkNM+CkIEF1Dc72tmN3ih94/D/fmd
	 Vz/aS72IeERV9i2NWXRysbQdVR1TLCl2+5nFRrv4jt3N8C61+M/bIr3oEJ51xQUlo8
	 Dos1uaqMMm2z/1bbA+FlkWNeyngeFaGOQXBqrEPxyDYuNGXjjHtSyIpau/YpUimaLA
	 zFiwvQxi/HILA==
Message-ID: <sashiko-outbox-295201@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] xfs: keep direct I/O mappings alive until data I/O
 completes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eddie Susalla" <ejsusalla@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270102052739.343755-4-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
 <20270102052739.343755-4-ejsusalla@gmail.com>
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
Date: Sat, 02 Jan 2027 05:46:08 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Critical] xfs: fs_bio_integrity_free() in xfs_end_bio() corrupts
  split zoned ioends
- [High] xfs: i_dio_mapping_lock across xfs_trans_alloc() causes lockdep
  cycle and hang
- [High] xfs: reflink DIO mapping protection silently disables
  IOCB_HIPRI IOPOLL
- [High] xfs: reflink DIO mapping protection adds per-IO bvec alloc and
  wq offload
- [High] xfs: i_dio_mapping_lock contention, inode bloat, and
  whole-inode DIO stalls
- [Medium] xfs: commit message omits disabled DIO polling and pinning
  changes on reflink
- [Medium] xfs: xfs_file_dio_read() bypasses iomap_dio_read_simple() on
  reflink mounts
--

commit b16a7b951af534b446028dbf7403f010ca9622ec
Author: Eddie Susalla <ejsusalla@gmail.com>

> xfs: keep direct I/O mappings alive until data I/O completes
>
> CoW completion can replace a data fork mapping while another direct I/O
> still uses it. ILOCK protects the lookup but does not keep the mapped
> blocks allocated through submission and completion. If those blocks are
> freed and reused, the I/O can read or overwrite data belonging to
> another file.
>
> Count mapping users from before the first lookup until the last data
> bio and submission reference are released. Close admission and drain
> that count before normal or atomic CoW remapping, and before cancelling
> written CoW extents. Take the admission lock before any transaction
> reservation or ILOCK acquisition. The count is dropped before direct I/O
> metadata completion, so CoW completion does not wait for itself.
>
> Use NOFS allocation scopes, separate bio reserves for bounced reads, and
> release write integrity buffers before metadata completion. This avoids
> reclaim and mempool dependencies on the blocked writeback.
>
> Do this on all reflink-enabled mounts, because atomic writes use the CoW
> fork for files that have never been reflinked, too. Bypass the simple
> direct read path on those mounts, because it does not provide the
> mapping methods. NOWAIT requests return -EAGAIN if admission is closed.
>
> AI tools assisted with the discovery, code, and testing.
>
> Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork after=
 copy-write")
> Cc: stable@kernel.org
> Signed-off-by: Eddie Susalla <ejsusalla@gmail.com>

[Severity: Medium]
Should the commit message disclose that opting all reflink-enabled mounts
into mapping protection also disables polled direct I/O and changes
partial-transfer -EFAULT behavior?

In __iomap_dio_rw(), mapping protection clears IOCB_HIPRI and pins the
entire user buffer up front via iomap_dio_pin_buffer().  On default
mkfs.xfs mounts (where reflink is enabled), this disables REQ_POLLED /
IORING_SETUP_IOPOLL and causes a direct I/O with an unmapped page partway
through to fail up front with -EFAULT instead of transferring earlier
pages.

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f55a2de84552b..f890784a5ba11 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c

[ ... ]

> @@ -239,6 +281,7 @@ xfs_file_dio_read(
>  	struct iov_iter		*to)
>  {
>  	struct xfs_inode	*ip =3D XFS_I(file_inode(iocb->ki_filp));
> +	bool			reflink =3D xfs_has_reflink(ip->i_mount);
>  	ssize_t			ret;
> =20
>  	trace_xfs_file_direct_read(iocb, to);
> @@ -253,7 +296,13 @@ xfs_file_dio_read(
>  		return ret;
>  	if (mapping_stable_writes(iocb->ki_filp->f_mapping)) {
>  		ret =3D iomap_dio_rw(iocb, to, xfs_read_iomap_next,
> -				&xfs_dio_read_bounce_ops, 0, NULL, 0);
> +				reflink ? &xfs_dio_reflink_read_bounce_ops :
> +					  &xfs_dio_read_bounce_ops,
> +				0, NULL, 0);
> +	} else if (reflink) {
> +		/* The simple path can't protect the mapping against CoW. */
> +		ret =3D iomap_dio_rw(iocb, to, xfs_read_iomap_next,
> +				&xfs_dio_reflink_read_ops, 0, NULL, 0);
>  	} else {
>  		ret =3D iomap_dio_read_simple(iocb, to, xfs_read_simple_begin);
>  		if (ret =3D=3D -ENOTBLK)

[Severity: Medium]
Does gating the simple direct read bypass on xfs_has_reflink() regress
small random direct reads on ordinary unshared files?

Because mkfs.xfs enables reflink by default, routing every read on a
reflink-enabled mount through iomap_dio_rw() makes iomap_dio_read_simple()
unreachable on default XFS mounts, adding struct iomap_dio allocation,
blk_plug setup, and iomap_iter overhead to every small direct read.

[ ... ]

> @@ -702,6 +751,22 @@ static const struct iomap_dio_ops xfs_dio_write_ops =
=3D {
>  	.end_io		=3D xfs_dio_write_end_io,
>  };
> =20
> +static const struct iomap_dio_ops xfs_dio_reflink_write_ops =3D {
> +	.begin_mapping	=3D xfs_dio_begin_mapping,
> +	.end_mapping	=3D xfs_dio_end_mapping,
> +	.data_bdev	=3D xfs_dio_data_bdev,
> +	.end_io		=3D xfs_dio_write_end_io,
> +};

[Severity: High]
Does setting .begin_mapping on all direct reads and writes for
reflink-enabled mounts add per-I/O heap allocation and workqueue offload
overhead to every user-backed direct I/O?

In __iomap_dio_rw(), mapping protection calls iomap_dio_pin_buffer() on
every user-backed request, which runs kvmalloc_array(...,
GFP_KERNEL_ACCOUNT) and kvfree() per I/O, pins the entire buffer up front,
and adds an extra per-bio walk in iomap_dio_bvec_length().  In addition,
iomap_dio_unpin_needs_work() forces async direct I/Os larger than
BIO_MAX_VECS pages (1 MiB with 4 KiB pages) or using vmalloc bvecs onto
s_dio_done_wq instead of completing inline.

> +static inline const struct iomap_dio_ops *
> +xfs_dio_get_write_ops(
> +	struct xfs_inode	*ip)
> +{
> +	if (xfs_has_reflink(ip->i_mount))
> +		return &xfs_dio_reflink_write_ops;
> +	return &xfs_dio_write_ops;
> +}

[Severity: High]
Does selecting ops with .begin_mapping whenever xfs_has_reflink() is set
silently disable polled direct I/O across all default XFS mounts?

When dops->begin_mapping is non-NULL, __iomap_dio_rw() clears IOCB_HIPRI,
so iomap_dio_bio_iter_one() never sets REQ_POLLED or stores the bio in
iocb->private.  Because xfs_file_operations still advertises
.iopoll =3D iocb_bio_iopoll, io_uring IORING_SETUP_IOPOLL workloads spin in
iocb_bio_iopoll() reading a NULL kiocb->private and fall back to
interrupt-driven completions even for unshared files.

> diff --git a/fs/xfs/xfs_inode.h b/fs/xfs/xfs_inode.h
> index b16eee99b567b..63f7981effa82 100644
> --- a/fs/xfs/xfs_inode.h
> +++ b/fs/xfs/xfs_inode.h

[ ... ]

> @@ -41,6 +43,8 @@ typedef struct xfs_inode {
>  	struct xfs_inode_log_item *i_itemp;	/* logging information */
>  	struct rw_semaphore	i_lock;		/* inode lock */
>  	atomic_t		i_pincount;	/* inode pin count */
> +	struct rw_semaphore	i_dio_mapping_lock;
> +	atomic_t		i_dio_mapping_count;
>  	struct llist_node	i_gclist;	/* deferred inactivation list */

[ ... ]

> +static inline int
> +xfs_dio_mapping_begin(
> +	struct xfs_inode	*ip,
> +	bool			nowait)
> +{
> +	if (nowait) {
> +		if (!down_read_trylock(&ip->i_dio_mapping_lock))
> +			return -EAGAIN;
> +	} else {
> +		down_read(&ip->i_dio_mapping_lock);
> +	}
> +	atomic_inc(&ip->i_dio_mapping_count);
> +	up_read(&ip->i_dio_mapping_lock);
> +	return 0;
> +}
> +
> +/* Called at the last data/submission reference, before metadata complet=
ion. */
> +static inline void
> +xfs_dio_mapping_end(
> +	struct xfs_inode	*ip)
> +{
> +	if (atomic_dec_and_test(&ip->i_dio_mapping_count))
> +		wake_up_var(&ip->i_dio_mapping_count);
> +}

[Severity: High]
Can placing i_dio_mapping_lock and i_dio_mapping_count in struct xfs_inode
cause cross-CPU cacheline contention, inode bloat, and whole-inode direct
I/O stalls?

Every direct I/O runs down_read(), atomic_inc(), and up_read() in
xfs_dio_mapping_begin(), plus atomic_dec_and_test() in
xfs_dio_mapping_end().  Placing those fields right after i_pincount adds
48 bytes (an extra cacheline under SLAB_HWCACHE_ALIGN) to every cached
xfs_inode and causes false sharing with log pinning and cross-CPU bouncing
under parallel single-file direct I/O.

In addition, xfs_reflink_end_cow() and xfs_reflink_end_atomic_cow() hold
i_dio_mapping_lock exclusively across transaction allocation, ILOCK_EXCL,
and commit, stalling concurrent direct I/Os and failing IOCB_NOWAIT
requests with -EAGAIN even for disjoint file offsets.

> diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
> index 900e9593e32de..53e8d5283c27e 100644
> --- a/fs/xfs/xfs_ioend.c
> +++ b/fs/xfs/xfs_ioend.c
> @@ -311,6 +311,14 @@ xfs_end_bio(
>  		xfs_mark_rtg_boundary(ioend);
>  	}
> =20
> +	/*
> +	 * Write integrity data is no longer needed after device completion.
> +	 * Return its mempool reserves before metadata completion can wait for
> +	 * direct I/O, which may need those reserves to finish submission.
> +	 */
> +	if (bio_integrity(bio))
> +		fs_bio_integrity_free(bio);
> +
>  	spin_lock_irqsave(&ip->i_ioend_lock, flags);
>  	if (list_empty(&ip->i_ioend_list))
>  		WARN_ON_ONCE(!queue_work(mp->m_unwritten_workqueue,

[Severity: Critical]
Can calling fs_bio_integrity_free() unconditionally in xfs_end_bio()
corrupt slab/mempool state and cause use-after-free on split zoned ioends?

On a zoned XFS mount with an integrity-capable device,
xfs_zone_alloc_and_submit() calls fs_bio_integrity_generate() on the
parent ioend and then splits it with iomap_split_ioend(), which calls
bio_split() and sets split->bi_end_io =3D xfs_end_bio without bio_chain().
Inside bio_integrity_clone(), the split bio allocates a 0-bvec
struct bio_integrity_alloc via kmalloc_flex(), borrows the parent's
bip_vec, and strips BIP_MEMPOOL.

Because split and parent bios complete through xfs_end_bio() independently
in arbitrary order, completing a split bio causes fs_bio_integrity_free()
to free the parent's borrowed integrity buffer (using kfree() even if it
came from integrity_buf_pool, while the parent or other splits are still
in flight) and return the smaller kmalloc-allocated
struct bio_integrity_alloc to fs_bio_integrity_pool, corrupting the pool.
Conversely, if the parent completes before a split finishes,
fs_bio_integrity_free() frees the parent's struct fs_bio_integrity_buf and
data buffer while the split bio still references bip_vec for active DMA.

Zoned mounts are mutually exclusive with reflink and never call
xfs_dio_mapping_drain(), so skipping fs_bio_integrity_free() for split or
zoned ioends would avoid this regression.

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec1c..c2239f4169a2a 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c

[ ... ]

> @@ -759,6 +760,11 @@ xfs_reflink_cancel_cow_range(
>  	else
>  		end_fsb =3D XFS_B_TO_FSB(ip->i_mount, offset + count);
> =20
> +	/* Written CoW extents can still be mapped by another direct I/O. */
> +	nofs_flag =3D memalloc_nofs_save();
> +	if (cancel_real)
> +		xfs_dio_mapping_drain(ip);
> +
>  	/* Start a rolling transaction to remove the mappings */
>  	error =3D xfs_trans_alloc(ip->i_mount, &M_RES(ip->i_mount)->tr_write,
>  			0, 0, 0, &tp);

[ ... ]

> @@ -1017,8 +1030,13 @@ xfs_reflink_end_cow(
>  	 * have never supported this 100%.  If either disk write succeeds the
>  	 * blocks will be remapped.
>  	 */
> +	/* Keep old mappings alive until every admitted DIO has finished. */
> +	nofs_flag =3D memalloc_nofs_save();
> +	xfs_dio_mapping_drain(ip);
>  	while (end_fsb > offset_fsb && !error)
>  		error =3D xfs_reflink_end_cow_extent(ip, &offset_fsb, end_fsb);
> +	xfs_dio_mapping_resume(ip);
> +	memalloc_nofs_restore(nofs_flag);
> =20
>  	if (error)
>  		trace_xfs_reflink_end_cow_error(ip, error, _RET_IP_);
> @@ -1043,6 +1061,7 @@ xfs_reflink_end_atomic_cow(
>  	struct xfs_mount		*mp =3D ip->i_mount;
>  	struct xfs_trans		*tp;
>  	unsigned int			resblks;
> +	unsigned int			nofs_flag;
> =20
>  	trace_xfs_reflink_end_cow(ip, offset, count);
> =20
> @@ -1056,10 +1075,12 @@ xfs_reflink_end_atomic_cow(
>  	resblks =3D (end_fsb - offset_fsb) *
>  			XFS_NEXTENTADD_SPACE_RES(mp, 1, XFS_DATA_FORK);
> =20
> +	nofs_flag =3D memalloc_nofs_save();
> +	xfs_dio_mapping_drain(ip);
>  	error =3D xfs_trans_alloc(mp, &M_RES(mp)->tr_atomic_ioend, resblks, 0,
>  			XFS_TRANS_RESERVE, &tp);

[Severity: High]
Can holding i_dio_mapping_lock across xfs_trans_alloc() cause a lockdep
cycle with mp->m_inodegc_wq and a three-way deadlock under ENOSPC?

Both xfs_reflink_end_cow() and xfs_reflink_end_atomic_cow() hold
down_write(&ip->i_dio_mapping_lock) across xfs_trans_alloc() with non-zero
resblks.  When free space and counter->res_avail are depleted in
xfs_dec_freecounter(), xfs_trans_alloc() hits -ENOSPC and calls
xfs_blockgc_flush_all() -> xfs_inodegc_flush() ->
flush_workqueue(mp->m_inodegc_wq).  Meanwhile, xfs_inodegc_worker() runs
xfs_inactive() -> xfs_reflink_cancel_cow_range(ip, 0, NULLFILEOFF, true)
-> xfs_dio_mapping_drain(), taking the same i_dio_mapping_lock class:

CPU0                              CPU1
----                              ----
lock(&ip->i_dio_mapping_lock)
                                  lock(mp->m_inodegc_wq)
lock(mp->m_inodegc_wq)
                                  lock(&ip->i_dio_mapping_lock)

 *** DEADLOCK ***

CPU0: xfs_reflink_end_cow() -> xfs_trans_alloc()
      -> xfs_blockgc_flush_all() -> flush_workqueue(m_inodegc_wq)
CPU1: xfs_inodegc_worker() -> xfs_inactive()
      -> xfs_reflink_cancel_cow_range() -> xfs_dio_mapping_drain()

Under the same ENOSPC condition on an inode with post-EOF blocks,
concurrent buffered writeback completion and async direct CoW completion
can also deadlock m_unwritten_workqueue, s_dio_done_wq, and
pag_blockgc_work permanently:

m_unwritten_wq          s_dio_done_wq             pag_blockgc_work
xfs_reflink_end_cow()
  down_write(mapping)
  xfs_trans_alloc()
    -ENOSPC ->
    flush_delayed_work
      (pag_blockgc)
                        xfs_dio_write_end_io()
                          (i_dio_count =3D=3D 1)
                          xfs_reflink_end_cow()
                            down_write(mapping)
                            <-- waits for m_unwritten_wq
                                                  xfs_blockgc_worker()
                                                    xfs_ilock_nowait(
                                                      IOLOCK_EXCL)
                                                    xfs_free_eofblocks()
                                                      inode_dio_wait()
                                                      <-- waits for
                                                          s_dio_done_wq

Skipping xfs_dio_mapping_drain() for inactivating inodes would address the
inodegc lockdep cycle, but xfs_trans_alloc() still cannot safely flush
blockgc while i_dio_mapping_lock is held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102052739.3437=
55-1-ejsusalla@gmail.com?part=3D3
