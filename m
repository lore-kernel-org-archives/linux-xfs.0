Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552915;
	b=hE33W/11lzHi1hjIPKMiyUaToLxpPNWrzRlZqabCUk46bQMIEDiS7D8LXTD3oh30uu8S
	 ZsVWWqCwy4QQZVSDphtqDDJGrkjYkfFI6xBpPtN6NYo8WUf7olIvXuVisFicejZm6wFP8
	 3gE7Qa/sXNwS26tShSs8X5s9vGcvDejenxndLf0eaacKsy04M3EUNS/+FHfv9wa+/b55x
	 MlbtdnxKExsnh/pJj8OVRhOp776IBSH/ZKpvd+FaDb3knX0h9vDMOvVAuuH5gb/Yd1TW3
	 hzRDSrbjS6vy9OabEiOqOHiA6hkza9MRfvdieWiyjQWlqqt6Eez4TEssZZe+PhNFyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FrqJozia7mJ+9MPagj5mQMSzQnM0rvFWPSQLQSZnno0=;
	b=kyXw1c+Ef5YkdXBbgZathY1JVljCHYFk7xDkGZuWT3keJd+lwqy71o0+wxOB7PpQITxA
	 QW7S1+r1xN6Y8Ay0oH8qDoDBKYmGkmRZF6UGAxp2qPVWhO1tZL9qUbKLGA6kc1wNkRcIt
	 KVZ623JG3sIfXp2qZN6tIVKQ0yGtEuSQ+VJ3jNwFrbohjzaHX9UAlPgTjWmcfM28TNxAc
	 1kiT7hJ4Rup9uFCTOZxuZfl/jPE8TeLmGDVS0KRdvWepruCaxVAix4ahy5jRoT9Ls1Mxr
	 nieVqQQ/+HyOhRyIA7xf6XETgnR4Jho08683v1NzuXSLmdqU6Ww7sXSgcI2geC/N0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8Kws69z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B2A606A335
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 14:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8Kws69z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2FA1F000DC;
	Tue, 29 Dec 2026 14:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798552915;
	bh=FrqJozia7mJ+9MPagj5mQMSzQnM0rvFWPSQLQSZnno0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R8Kws69zZM6ZWwjougZhGQKw83FIJ8emqRAxKyxmTZKFxVfFWuaVSHmIrpKEHLPR7
	 TaQdz8FvaN2Pbqc71Tk7dRZ8/vLjHbHaYEJob/uuh9Rr5FAZokT2Qdr1dEEp/9ByDK
	 3SboF6LBL4gnhzPMgtMdS3/KVgsnPK7XHOpYFystZMdXNVVsYJ8uC377eSx+XsCcdt
	 2XZiaZJRDBybzbJTom1nMVObiWXUiW4RT80dhITdKLzLzjWgtpKIb1eAy00Q/ZHL2j
	 RFl+7qbe2mn5NdPQ2l37OdDG5ZrEoJdjxgaGUxIEu5JfZ6+OWEqGAk3V7eJDsL2HIF
	 z8eODAAD8dKyQ==
Message-ID: <sashiko-outbox-291615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: check the source mapping of a reflink again
 under the ILOCK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyungjae Lee" <holyting07@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261229134840.562-1-holyting07@gmail.com>
References: <20261229134840.562-1-holyting07@gmail.com>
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
Date: Tue, 29 Dec 2026 14:01:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs: joining unmodified src in remap tx bumps iversion and
  amplifies I/O
- [Medium] xfs: joining src and dest in remap tx exceeds tr_write log
  reservation
- [Medium] xfs: holding src ILOCK_EXCL in remap stalls reads and
  triggers AIL backoff
--

commit 3937f706e8400e4b70922cc57a5974f14a8d60ad
Author: Kyungjae Lee <holyting07@gmail.com>

xfs: check the source mapping of a reflink again under the ILOCK

This commit locks and joins the source inode alongside the destination
inode in each reflink remap transaction, then re-checks the source extent
mapping under the ILOCK to close a race with writeback of GUP-pinned
pages.  If the source mapping changed, a clone retries and a dedupe
returns -EBADE.

Link: https://lore.kernel.org/linux-xfs/20260819001442.1451892-1-dgc@kernel=
.org/

> diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
> index 466415a2fec1c..791db3f5a0cba 100644
> --- a/fs/xfs/xfs_reflink.c
> +++ b/fs/xfs/xfs_reflink.c

[ ... ]

> @@ -1346,12 +1348,99 @@ xfs_reflink_ag_has_free_space(
>  	return error;
>  }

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
> +	xfs_trans_ijoin(tp, src, 0);
> +	xfs_trans_ijoin(tp, ip, 0);

[Severity: Medium]
Does joining the unmodified src inode with lock_flags 0 dirty it and bump
its i_version on every deferred transaction roll?

During xfs_trans_commit() -> xfs_defer_finish_noroll(),
xfs_defer_save_resources() unconditionally calls xfs_trans_log_inode()
with XFS_ILOG_CORE for every inode joined with ili_lock_flags =3D=3D 0.

On v5 XFS, XFS_ILOG_CORE forces inode_maybe_inc_iversion(), bumping src's
i_version (di_changecount) multiple times per extent even when src is
opened O_RDONLY or marked IS_IMMUTABLE.  Because xfs_vn_getattr() does
not set STATX_CHANGE_COOKIE, IMA and EVM falsely detect changes on src.

Logging a clean src inode also forces xfs_inode_item_precommit() to read
its inode cluster buffer via xfs_read_icluster(), insert src into the AIL
for writeback, and amplify CIL traffic on every roll.  This behavioral
change is also omitted from the commit message above the --- separator.

[Severity: Medium]
Can joining both src and ip in a tr_write transaction overrun the log
reservation?

xfs_calc_write_reservation() budgets log space for at most one inode
(xfs_calc_inode_res(mp, 1) in t1/t2, zero in t3, and only the rtrefcount
inode in t4), but xfs_defer_save_resources() logs both src and ip on
every roll.

Because xfs_inode_item_precommit() retains unflushed dirty fork bits in
iip->ili_last_fields, relogging src can use up to a full inode
reservation.  With 1024- or 2048-byte inodes, a worst-case rolled BUI or
rt CUI transaction can overrun t_curr_res and force a shutdown.

[ ... ]

> @@ -1557,8 +1655,10 @@ xfs_reflink_remap_extent(
>  	xfs_trans_cancel(tp);
>  out_unlock:
>  	xfs_iunlock(ip, XFS_ILOCK_EXCL);
> +	if (src !=3D ip)
> +		xfs_iunlock(src, XFS_ILOCK_EXCL);

[Severity: Medium]
Won't holding XFS_ILOCK_EXCL on src across the entire rolling transaction
regress concurrent reads during FICLONE?

Commit 14a537983b22 ("xfs: allow read IO and FICLONE to run concurrently")
demotes src in xfs_reflink_remap_prep() so readers are not stalled behind
a clone.  Holding src's XFS_ILOCK_EXCL across xfs_trans_commit() blocks
readers in xfs_read_simple_begin() and xfs_ilock_for_iomap().

It also forces IOCB_NOWAIT and IOMAP_NOWAIT reads onto -EAGAIN slow paths
and serializes parallel clones of the same source file.  When the lower
inode has XFS_LI_IN_AIL set (including the now-dirtied src), contention
in xfs_lock_two_inodes() triggers repeated 1-jiffy delay(1) sleeps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229134840.562-=
1-holyting07@gmail.com?part=3D1
