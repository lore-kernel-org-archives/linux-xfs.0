Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405724;
	b=r54r34Me8HFsWj4XaG0CBS7QX6YcPjHMpcwm8sTtWnWyWQ/X3f+3z8qwp6OX4DMk/pNN
	 hw3jjh/Q2nDYnSP72OHFAvu6qhDfSFzg4D0DGuKiEPPtz254JUxidP+dVmxPLf6r3DZ+h
	 Amp/Gs4JJJutN6XXgo4z0Z3DmE2akvWPMx47UPZurtWgWwZBjzOXJhd8PYVKy1dG49w3M
	 uyz0fe/Ma/IMyC9UX+mG8ra4BKHdBAWoAkHk6KJptCR19DYbB03oa6ItaeDj7ZNu3gb/e
	 aJHfo1NtjMN5+pvPV9hPJSfb7UWysv/QYNm9v+lWkdC7DqPjJ0lWAN4DM77wiT+VsFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ziIzHtsiuGOyjmRhi2S8LBmOM6O8/OBdNyXMEMxTukw=;
	b=uDa1UpS/dWeUUsURD9DYfNwTuOlnxPLoOPaewVi2rvYDfZgDTnE9gugqzNUvzTxM4CPK
	 2LDF+xragA+8Zdte9lwcRFzSF5LmdUhHyFLgfgbHYeYD//BHuW0BO/mBwJlzQkQLCLt6V
	 2UwrKQ/D6u4uX4kI0GfBcZp7lQcU65IIUEv8yo+cn/AWtdhSAALR1zmMUEFH31UgCSfGW
	 ffAsQRowPzvaq+m5gf/RLn2zpNLAVm4iYxScro/ZNFalLco3E+Guhex5r2GARiKkoNyA3
	 Rv8fdefX7ZBV/A2kCaoRlFEGGwqjw6T1n3rtx1eFjfh29kpuOZiCOexybQqa/2FWUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nj+Jdf3t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD9F606A31F
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 21:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nj+Jdf3t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F03D21F000D9;
	Sun, 27 Dec 2026 21:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405724;
	bh=ziIzHtsiuGOyjmRhi2S8LBmOM6O8/OBdNyXMEMxTukw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nj+Jdf3tNOj1/m/8CvB8O8TjAlO5n2Rh14Mwm7uLFZGIqpqKolbGLo1y0CFFcLWx1
	 ZO7EkNRdsJK7ZVoqvef2/oNuzY5iTWVqPrcEr06ROB9YWsM6aqJfIMjVy9jf6JW1IN
	 JCeYsCw26tYrk+oDAiVVhJqyuSMKwGxD85H81VH40NIaypuWqFQFE7D4qLhIgurgGn
	 aKOObnLWVZTD3t16lsHshTns/u9weVml+P8n4tl235ONV6XKRnUgUGMvdhegBR9oQp
	 W5qx1tM49kV7VkTxfAny9nqm21Sap/yjI6qTwsFWuKbC3BYJhpBdYiJQqek++/wnfE
	 0CKQWXDP+CTlA==
Message-ID: <sashiko-outbox-289801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] xfs: discard device range before growfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Sandeen" <sandeen@redhat.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261227205522.1136213-3-sandeen@redhat.com>
References: <20261227205522.1136213-1-sandeen@redhat.com>
 <20261227205522.1136213-3-sandeen@redhat.com>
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
Date: Sun, 27 Dec 2026 21:08:43 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Critical] xfs: xfs_growfs_rt() omits sb_rtstart and zone gaps when
  discarding
- [High] xfs: unconditional linear discard on zoned and ZONE_GAPS RT in
  xfs_growfs_rt()
- [Medium] xfs: missing bdev_max_discard_sectors() check in
  xfs_growfs_discard_range()
- [Medium] xfs: xfs_growfs_discard_range() ignores SIGKILL and commits
  growfs
- [Medium] xfs: unaligned 128 MiB chunks in xfs_growfs_discard_range()
  drop discards
- [Medium] xfs: serialized QD=3D1 128 MiB discard loop amplifies growfs
  latency and stalls
- [Medium] xfs: xfs_growfs_data_private() discards while holding
  transaction and perags
- [Medium] xfs: growfs holds m_growlock and freeze write ref across slow
  discard
--

commit 658253eae12c31ecf90682849d063018d8fff860
Author: Eric Sandeen <sandeen@redhat.com>

xfs: discard device range before growfs

This commit adds xfs_growfs_discard_range() to discard newly added device
sectors in 128 MiB chunks before growing either the data or realtime sectio=
n.

> diff --git a/fs/xfs/xfs_discard.c b/fs/xfs/xfs_discard.c
> index cdf660344c281..bc6aaa3b12333 100644
> --- a/fs/xfs/xfs_discard.c
> +++ b/fs/xfs/xfs_discard.c
> @@ -75,6 +75,14 @@
> =20
>  #define XFS_DISCARD_MAX_EXAMINE	(100)
> =20
> +/*
> + * Chunk size for opportunistic growfs discards.  blkdev_issue_discard()=
 waits
> + * for the entire range it is given, and discard can be extremely slow o=
n some
> + * devices, so bound how long a single call can block before we recheck =
for a
> + * pending kill.
> + */
> +#define XFS_GROWFS_DISCARD_CHUNK_BB	BTOBB(SZ_128M)

[Severity: Medium]
Can a fixed 128 MiB chunk size silently drop discards on devices whose
discard granularity is larger than 128 MiB or does not divide it?

Because each chunk waits in blkdev_issue_discard(), the block layer cannot
merge across the 128 MiB splits.  On dm-thin pools with a block size above
128 MiB (up to 1 GiB), process_discard_bio() sees every chunk cover less th=
an
one block and drops 100% of discards.

On MD RAID5/6 arrays whose stripe width does not divide 128 MiB, or when
start is unaligned, stripes straddling each split remain undiscarded.
Aligning chunks to bdev_discard_granularity() and bdev_discard_alignment()
(like bio_discard_limit()) would avoid dropping them.

[ ... ]

> @@ -894,3 +902,37 @@ xfs_ioc_trim(
>  		return -EFAULT;
>  	return 0;
>  }
> +
> +/*
> + * Opportunistically discard a device range we're about to growfs into.
> + * We do this in chunks, so that the operation is killable on a very slow
> + * device.
> + *
> + * @start and @len are both in units of basic blocks.
> + */
> +void
> +xfs_growfs_discard_range(
> +	struct xfs_buftarg	*btp,
> +	xfs_daddr_t		start,
> +	uint64_t		len)
> +{
> +	xfs_info(btp->bt_mount,
> +		"discarding sectors %llu through %llu before growfs",
> +		(unsigned long long)start,
> +		(unsigned long long)start + len - 1);
> +
> +	while (len > 0) {
> +		uint64_t chunk;
> +
> +		chunk =3D min_t(uint64_t, len, XFS_GROWFS_DISCARD_CHUNK_BB);
> +
> +		if (fatal_signal_pending(current))
> +			break;

[Severity: Medium]
Should breaking on fatal_signal_pending() return -EINTR so callers abort the
growfs?

Because xfs_growfs_discard_range() returns void, killing xfs_growfs during a
slow discard skips discarding the rest of the range and then proceeds to
format new AG headers or RTGs, commit the grow, and rewrite all secondary
superblocks for a dying process.

Returning -EINTR on a fatal signal (while still returning 0 on device disca=
rd
errors) would let callers cancel cleanly before modifying on-disk metadata.

> +		if (blkdev_issue_discard(btp->bt_bdev, start, chunk, GFP_NOFS))
> +			break;
> +
> +		start +=3D chunk;
> +		len -=3D chunk;
> +		cond_resched();
> +	}
> +}

[Severity: Medium]
Does this need a bdev_max_discard_sectors(btp->bt_bdev) check before logging
and entering the loop?

When discard is unsupported or discard_max_bytes is set to 0,
blkdev_issue_discard() still allocates and submits a discard bio per chunk
and converts the -EOPNOTSUPP completion back to 0:

block/blk-lib.c:blkdev_issue_discard() {
    ...
	if (bio) {
		ret =3D submit_bio_wait(bio);
		if (ret =3D=3D -EOPNOTSUPP)
			ret =3D 0;
		bio_put(bio);
	}
    ...
}

As a result, non-discard devices log a false discard message and spin throu=
gh
every 128 MiB chunk across the entire grow range instead of returning
immediately.

[Severity: Medium]
Will issuing one synchronous 128 MiB blkdev_issue_discard() at a time cause=
 a
severe latency regression on large high-latency devices?

Devices such as NVMe, cloud block storage, and SAN arrays commonly advertise
2 GiB to 4 GiB max_discard_sectors.  Waiting synchronously on every 128 MiB
slice forces 16x to 32x more sequential round trips with no pipelining (unl=
ike
blk_ioctl_discard(), which chains bios with bio_chain_and_submit()).

> diff --git a/fs/xfs/xfs_fsops.c b/fs/xfs/xfs_fsops.c
> index 21114bb6d4ff0..b9db8fb7b02bb 100644
> --- a/fs/xfs/xfs_fsops.c
> +++ b/fs/xfs/xfs_fsops.c

[ ... ]

> @@ -161,6 +162,10 @@ xfs_growfs_data_private(
> =20
>  	last_pag =3D xfs_perag_get(mp, oagcount - 1);
>  	if (delta > 0) {
> +		/* opportunistically discard the range we grow into */
> +		xfs_growfs_discard_range(mp->m_ddev_targp,
> +			XFS_FSB_TO_BB(mp, mp->m_sb.sb_dblocks),
> +			XFS_FSB_TO_BB(mp, delta));
>  		error =3D xfs_resizefs_init_new_ags(tp, &id, oagcount, nagcount,
>  				delta, last_pag, &lastag_extended);
>  	} else {

[Severity: Medium]
Should xfs_growfs_discard_range() run before xfs_initialize_perag() and
xfs_trans_alloc()?

Calling it here holds an open transaction (with permanent log reservation,
XFS_TRANS_RESERVE emergency blocks, and sb_start_intwrite()) across unbound=
ed
synchronous discard I/O.  It also widens the window where uninitialized
perags are published before bt_nr_sectors is updated on commit:

CPU0                                CPU1
xfs_growfs_data_private()
  xfs_initialize_perag()
  xfs_trans_alloc()
  xfs_growfs_discard_range()
                                    xfs_ioc_ag_geometry(new_agno)
                                      xfs_perag_get()
                                      xfs_ag_get_geometry()
                                        ...
                                          xfs_buf_alloc_map()  <-- WARN_ON(=
1)

An unprivileged XFS_IOC_AG_GEOMETRY call on a new AG during discard trips
WARN_ON(1) in xfs_buf_alloc_map() and returns -EFSCORRUPTED, and if growfs
then unwinds via xfs_free_perag_range() while CPU1 holds a reference,
xfs_group_free() frees the perag while it is still in use (use-after-free).

[Severity: Medium]
Can holding mp->m_growlock and mnt_want_write_file() across a slow growfs
discard stall the rest of the filesystem?

Both xfs_ioc_growfs_data() and xfs_ioc_growfs_rt() hold SB_FREEZE_WRITE and
mp->m_growlock for the entire discard loop.  A concurrent FIFREEZE sets
SB_FREEZE_WRITE (blocking all new userspace writes) and waits for discard to
finish.

Meanwhile, xfs_ioc_setlabel() and __xfs_qm_update_secondary_sb() block
uninterruptibly on mp->m_growlock and can hit hung-task warnings.  Unlike
mkfs.xfs -K, there is no per-filesystem opt-out; setting discard_max_bytes =
to
zero disables discard for the entire underlying disk.

> diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
> index 31d90828b4e9e..734bb1929582e 100644
> --- a/fs/xfs/xfs_rtalloc.c
> +++ b/fs/xfs/xfs_rtalloc.c

[ ... ]

> @@ -1475,6 +1476,11 @@ xfs_growfs_rt(
>  			goto out_unlock;
>  	}
> =20
> +	/* opportunistically discard the range we grow into */
> +	xfs_growfs_discard_range(mp->m_rtdev_targp,
> +		XFS_FSB_TO_BB(mp, mp->m_sb.sb_rblocks),
> +		XFS_FSB_TO_BB(mp, in->newblocks - mp->m_sb.sb_rblocks));
> +
>  	if (xfs_grow_last_rtg(mp)) {
>  		error =3D xfs_growfs_rtg(mp, old_rgcount - 1, in->newblocks,
>  				in->extsize);

[Severity: Critical]
Does this discard live data-section or RT-section sectors when sb_rtstart is
non-zero?

For internal RT sections, xfs_setup_devices() aliases mp->m_rtdev_targp to
mp->m_ddev_targp, and RT addresses on disk are offset by mp->m_sb.sb_rtstart
(as done in xfs_rt_check_size() and xfs_rtb_to_daddr()).

Passing XFS_FSB_TO_BB(mp, mp->m_sb.sb_rblocks) without sb_rtstart discards
live sectors in the data section (starting at sector 0 when sb_rblocks is 0,
wiping the primary superblock and AG headers) or in the existing RT section.
When XFS_SB_FEAT_INCOMPAT_ZONE_GAPS is set, linear sb_rblocks also ignores
inter-group gaps and lands inside existing RT groups.

[Severity: High]
Should xfs_growfs_rt() skip linear REQ_OP_DISCARD when xfs_has_zoned(mp) is
set?

On ZONE_GAPS zoned RT volumes (has_daddr_gaps), each RT group occupies
(1U << g->blklog) physical blocks rather than g->blocks usable blocks, so
computing the start from sb_rblocks lands inside already-allocated live zon=
es
even when sb_rtstart is 0.

On host-managed zoned devices such as NVMe ZNS namespaces that advertise
NVME_CTRL_ONCS_DSM, max_hw_discard_sectors remains non-zero and
REQ_OP_DISCARD is sent to sequential-write-required zones, violating the zo=
ne
contract (unlike xfs_ioc_trim() and xfs_submit_zone_reset_bio()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227205522.1136=
213-1-sandeen@redhat.com?part=3D2
