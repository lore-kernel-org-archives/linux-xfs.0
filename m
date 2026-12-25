Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185635;
	b=b5N+MykM3FHjknVlaf+VbwUOOH5cqlVSCwd4Vhg7AoYQz2gHPVflZroe78XHiMDrFS9X
	 a6MD7bZtRInWVo9MB5fdtKECAlMBIJSuxk53cOLNv+zKc66Rb0AChWPeGeKbSTfX9oZ7g
	 9UFycDcXCF9yPPpB6gDsSNmMpE8l0QCR++IlCGiFgNqbeZeVzSvitVkKiQigmtKsYw5az
	 4kjqQuDxpDK7AnRN+EPjIz3lkkLMCNg8Kz9yU8A0QbXhsYYb/WXnHpiBNFLjS+OlXHliS
	 O35fxnOs/r0MkX65ECnCoHJXpOVfVjpSSeGlYUilAxYwY1SjXVRfn/8/XuHiPIP5+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185635;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GH25hNBOqqyJTlKJUGO8t+YAFLa8PmTPSEOqkwwPVk8=;
	b=4b3gIqWRSwumF0si/5W/8ndtst9hvseVsZkX+B0K2yTR3O5MLKg2tgYveYbBsoqZ+5/u
	 kOYSpAtgsuc/v0v845wWpAgC5xZRRiBkRjIC4OI2Z3cniaBeh3irl+1Did6cZiPrWU5ql
	 kQdO0ieVy/bixciSyrKN/sXmtHUdEjN7wU2+2xmHun34B4S2C3vObajbCN+hRyV86CQLB
	 KCSMMvAHqdGOy19qMpp5u/LwNhGnqRpFbLFNfkfpvZuWFO7xEEd3KfFD03WotnhTib/lS
	 py8hYbLpQ+tXcOjnpbKMHJjO5sNI0v5j+4I5TMtBL8MwX+vR2IawqiKVQebO3gtHxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=degzWc90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80FF606A320
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 08:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=degzWc90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324C51F000D9;
	Fri, 25 Dec 2026 08:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185635;
	bh=GH25hNBOqqyJTlKJUGO8t+YAFLa8PmTPSEOqkwwPVk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=degzWc907XppZzDMo7Qh7TEKOtJqR1YZmaER6yslRhblODw9fMQU7CeqYXP/rUqLS
	 HYBtcAVapjK4DkjicTCqBTpRL+kOFTah/BMIxce2FjZm0/3YhAasNmk0bkJXp10wiU
	 g0ldA9Tx3+du2ZQ+3/RrBXHo7nOrjy63HH0eA2CKfCnCmpbBuOlZV3kcFQt5DSaLTI
	 mZqDQdlTmVfTF8UQ5svyzE+4S//Q/I9ORIHvhdWcgwfFC/U3zuOpMBRx4o6JTlSEcI
	 9nThsiYGF+G+5rC9hrzGLeiAnQxNRL0pdTK7FRxY1SX3AXTNwTTgyv3mRsYJMXlP7r
	 ie94S1CVPiMtw==
Message-ID: <sashiko-outbox-288037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: check the source mapping of a reflink again under
 the ILOCK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225074416.2028101-1-holyting07@gmail.com>
References: <20261225074416.2028101-1-holyting07@gmail.com>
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
Date: Fri, 25 Dec 2026 08:00:34 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] xfs: blind -EAGAIN retry in xfs_reflink_remap_blocks() corrupts
  dedupe dest
- [Medium] xfs: joining src in xfs_reflink_remap_trans_alloc() bumps src
  i_version
- [Medium] xfs: logging two inodes in xfs_reflink_remap_trans_alloc()
  exceeds tr_write
- [Medium] xfs: holding src ILOCK_EXCL in remap stalls reads and
  triggers AIL backoff
- [Medium] xfs: joining unmodified src in remap tx amplifies logging and
  bumps iversion
--

commit b8b467de6cf866029688dd2db6fce94c161d238d
Author: Kyungjae Lee <holyting07@gmail.com>

xfs: check the source mapping of a reflink again under the ILOCK

This commit locks and joins the source inode alongside the destination inode
in xfs_reflink_remap_extent(), re-checks the source extent mapping under the
ILOCK, and retries in xfs_reflink_remap_blocks() if the mapping changed.

Link: https://lore.kernel.org/linux-xfs/20260819001442.1451892-1-dgc@kernel=
.org/

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec1c..48ba55a560765 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c

[ ... ]

> @@ -1346,12 +1348,99 @@ xfs_reflink_ag_has_free_space(

[ ... ]

> +static int
> +xfs_reflink_remap_trans_alloc(
> +	struct xfs_inode	*src,
> +	struct xfs_inode	*ip,
> +	unsigned int		dblocks,
> +	unsigned int		rblocks,
> +	struct xfs_trans	**tpp)
> +{
> +	struct xfs_mount	*mp =3D ip->i_mount;
> +	struct xfs_trans	*tp;
> +	bool			retried =3D false;
> +	int			error;
> +
> +	if (src =3D=3D ip)
> +		return xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_write, dblocks,
> +				rblocks, false, tpp);
> +
> +retry:
> +	error =3D xfs_trans_alloc(mp, &M_RES(mp)->tr_write, dblocks,
> +			xfs_extlen_to_rtxlen(mp, rblocks), 0, &tp);
> +	if (error)
> +		return error;
> +
> +	xfs_lock_two_inodes(src, XFS_ILOCK_EXCL, ip, XFS_ILOCK_EXCL);

[Severity: Medium]
Does holding XFS_ILOCK_EXCL on src across the entire remap transaction and
xfs_trans_commit() stall concurrent reads and parallel clones?

Blocking reads in xfs_read_simple_begin() and xfs_ilock_for_iomap() wait for
XFS_ILOCK_SHARED behind destination btree I/O on every extent, and
IOCB_NOWAIT / IOMAP_NOWAIT reads fail with -EAGAIN.  Once either inode is in
the AIL, contention also triggers repeated delay(1) sleeps in
xfs_lock_two_inodes().

Since xfs_reflink_end_cow_extent() takes XFS_ILOCK_EXCL, taking
XFS_ILOCK_SHARED on src without joining it to the transaction would still
serialize against CoW replacement without blocking readers.

> +	xfs_trans_ijoin(tp, src, 0);

[Severity: Medium]
Can joining src with lock_flags 0 bump src's i_version on every remapped
extent?

During xfs_trans_commit(), xfs_defer_save_resources() logs XFS_ILOG_CORE on
every inode joined with ili_lock_flags =3D=3D 0 before each roll.  On v5 XF=
S,
xfs_trans_log_inode() then passes force=3Dtrue to inode_maybe_inc_iversion(=
).

This increments di_changecount on an unmodified read-only or immutable
source file, causing false change detections in consumers such as
ima_detect_file_change().

[Severity: Medium]
Will joining the unmodified src inode also amplify CIL traffic and force
spurious inode cluster I/O?

Because xfs_defer_save_resources() relogs src on every deferred roll,
xfs_inode_item_precommit() reads a clean source inode's cluster buffer via
xfs_read_icluster(), inserts src into the AIL, and schedules writeback of
the unmodified cluster.

The repeated i_version bumps also invalidate NFSv4 client caches for an
untouched source file, and putting src in the AIL activates the
xfs_lock_two_inodes() backoff path when I_INO(src) < I_INO(dest).

> +	xfs_trans_ijoin(tp, ip, 0);

[Severity: Medium]
Can logging both src and ip in a tr_write transaction overrun the log
reservation?

xfs_calc_write_reservation() only reserves space for one inode via
xfs_calc_inode_res(mp, 1), but joining both inodes with lock_flags 0 logs
both on every deferred roll.  In xfs_inode_item_precommit(),
iip->ili_fields |=3D (flags | iip->ili_last_fields) also re-includes any
unflushed dirty fork fields on src.

With a large inode size and a worst-case bmbt split in a rolled BUI
transaction, the unaccounted second inode can push tp->t_ticket->t_curr_res
negative and force a filesystem shutdown in xlog_cil_insert_items().

[ ... ]

> @@ -1617,8 +1717,9 @@ xfs_reflink_remap_blocks(
> =20
>  		/* Remap into the destination file at the given offset. */
>  		imap.br_startoff =3D destoff;
> -		error =3D xfs_reflink_remap_extent(dest, &imap, new_isize);
> -		if (error)
> +		error =3D xfs_reflink_remap_extent(src, srcoff, dest, &imap,
> +				new_isize);
> +		if (error && error !=3D -EAGAIN)
>  			break;
> =20
>  		if (fatal_signal_pending(current)) {
> @@ -1626,6 +1727,13 @@ xfs_reflink_remap_blocks(
>  			break;
>  		}
> =20
> +		/* The source mapping has changed, look at it again. */
> +		if (error =3D=3D -EAGAIN) {
> +			error =3D 0;
> +			cond_resched();
> +			continue;
> +		}

[Severity: High]
Can this blind -EAGAIN retry silently corrupt the destination file during
FIDEDUPERANGE?

generic_remap_file_range_prep() verifies that src and dest match only once
via vfs_dedupe_file_range_compare() before xfs_reflink_remap_blocks() runs:

CPU0 (FIDEDUPERANGE)              CPU1 (GUP writer / writeback)
xfs_reflink_remap_prep()
  vfs_dedupe_file_range_compare()
    src (B_old, data X) =3D=3D dest
  demote src locks to SHARED
xfs_reflink_remap_blocks()
  xfs_bmapi_read(src) -> B_old
                                  unpin_user_pages_dirty_lock()
                                  writeback CoW -> B_new (data Y)
                                  xfs_reflink_end_cow()
                                    src now maps B_new
  xfs_reflink_remap_extent()
    xfs_reflink_check_src()
      -> -EAGAIN
  retry: reads B_new (data Y)
  maps B_new into dest            <-- silent corruption of dest

Before this patch, CoW wrote data Y to B_new without modifying B_old, so
dest kept data X when B_old stayed shared.  With the retry, an unprivileged
owner of src racing a CAP_SYS_ADMIN dedupe daemon can overwrite another
user's or root's destination file with uncompared data.

Passing remap_flags into xfs_reflink_remap_blocks() and returning -EBADE on
-EAGAIN when REMAP_FILE_DEDUP is set would avoid remapping changed extents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225074416.2028=
101-1-holyting07@gmail.com?part=3D1
