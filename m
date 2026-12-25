Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798199191;
	b=mTkeqZoGR17m9xaps0M3pFYGLLkPyk4SOGxDTnhPrzoOMt//CYQ753DlbTB2kprVWM75
	 MN8WvMRiOvxnRLBMrt0TMTlgAe+/12oQ6vEu0RLpf9ylZD4nZ4fPXS5wd4gE3IBc3PZu8
	 zXCemjwhubhnhQv/tmvfMktL603h7A1XPijiw+QW+vsIElY95uiMxZhUJi0aJlN87uoJ5
	 kmR94o5+doAHxv2xU+XsDIkw4skhadx17KPmTsQ7pwRaBo01oMRycFAWgfzreLoXre0B6
	 5pgDPxkbvjsCddG9QcLvozqeHXxk2GlFpC9C06LL/iOaYLOOgX5+Ek2jpNEZsDZdFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199191;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iKIgnfVgqEEAwxA7myU1ScIyaqzEOmNLhlDBvMU7q7Q=;
	b=xQ/8s2+6e1YvtcKmvts31KZlKOsJRgBsyIp3nHeKJbG6VEDXQnPd9mM7ugjgloyyjWF+
	 kr+LMYFMnZGnpav85iGTJbpjCmM8SYyIIoj+hIYBCK2yVnJ+5vpezsGcv2fgIwtoMPhNi
	 sYcf0WdMPZrqDOIE8Fi77fFojPE9TjyDvVqIIYlqz7GAz7xpDCgo+D9vsBShLksve4cob
	 kKuWsPb2uqXpllJuQpv7OuJ2RzRQkhsYYTRKeDK92vRhdC3v0rqERnNKbGjZVpXS8z6hX
	 8uiqZ8aOAcTD4rLKlm0wR5jEKfytSgiSY2AyUIdD1XS/hDmyQVdPz64E1JR68oUziqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZIbnAsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C71C606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 11:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZIbnAsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132C01F000D9;
	Fri, 25 Dec 2026 11:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199191;
	bh=iKIgnfVgqEEAwxA7myU1ScIyaqzEOmNLhlDBvMU7q7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QZIbnAsDgMly15Utkwh/PdXR38o6HPReoM7iCJUb0oOu3eOndN9kpjuOygE9pbnrW
	 /tzkyESRj5LqD6egF7dTY239CLVCN+QzmI/EM1eCxwRikrnMYGmgq4JuN+6d+ot2DZ
	 p4nzWXKjDh5QGd/4VtmWrwNhbVw6olWT6gLUhcio9oSRfliap1NqHjbHBm5/FpIDDv
	 IAgtmPu/gDz9nVIgHNKPd2MTszur71OXub51J1jhm3wZZP7Jc4E43jxFROznBVc4MN
	 MviKCXSyoTGPZCmGg/umadNosO+NLabN4j48bdWRkfCemxxSu63NIg0GJtn/f1ghM1
	 36K8LDwRjKuvA==
Message-ID: <sashiko-outbox-288198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] xfs: test XFS_IOC_FSCOUNTS freedata underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225193247602ZB3D905hxfP4pNsivJgwQ@zte.com.cn>
References: <20261225193247602ZB3D905hxfP4pNsivJgwQ@zte.com.cn>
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
Date: Fri, 25 Dec 2026 11:46:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: _scratch_cycle_mount can still strand negative per-CPU
  fdblocks deltas
- [Low] xfs: unchecked _scratch_mkfs_xfs status with redirected stderr
  in xfs/843
--

commit 0885acc6a5ea25d82bc7c6704ba97f07f3186bd6
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs: test XFS_IOC_FSCOUNTS freedata underflow

This commit adds fstest xfs/843 to check that XFS_IOC_FSCOUNTS does not
underflow freedata when free blocks are reserved and freed extents grow
the freespace btrees.

> diff --git a/tests/xfs/843 b/tests/xfs/843
> new file mode 100755
> index 0000000000000..062dbf9dcf218
> --- /dev/null
> +++ b/tests/xfs/843
> @@ -0,0 +1,90 @@

[ ... ]

> +# Use a 2 GiB filesystem with 4 AGs and 4 KiB blocks.  The requirements
> +# above ensure that all allocations come from the data section.
> +_scratch_mkfs_xfs -d size=3D2g,agcount=3D4 -b size=3D4096 >> $seqres.ful=
l 2>&1
> +_scratch_mount

[Severity: Low]
Should this check the exit status of _scratch_mkfs_xfs?

_scratch_mkfs_xfs returns the mkfs.xfs exit code without calling _fail,
and stderr goes to $seqres.full.  If mkfs.xfs fails (for instance on a
device with sector size > 4096), _scratch_mount can mount a stale
filesystem on $SCRATCH_DEV and give a silent false pass.

[ ... ]

> +# Filling the filesystem on multiple CPUs leaves negative deltas in the
> +# per-CPU free block counters.  Cycle the mount so that the counters are
> +# reinitialized from the on-disk superblock and cannot mask the underflo=
w.
> +_scratch_cycle_mount

[Severity: Medium]
Can _scratch_cycle_mount still leave negative per-CPU fdblocks deltas
stranded on SMP, masking the underflow on an unfixed kernel?

Unmount returns the per-AG reservations and the 8192-block default
reserve pool to fdblocks, so sb_fdblocks stays above
2 * XFS_FDBLOCKS_BATCH (2048).  On remount, xfs_mountfs() calls
xfs_fs_reserve_ag_blocks() and then xfs_fs_unreserve_ag_blocks().

For each AG, xfs_ag_resv_init() reads cold AGF/AGI buffers and subtracts
XFS_AG_RESV_METADATA (about 915 blocks with default reflink and finobt).
Because that is below XFS_FDBLOCKS_BATCH (1024), xfs_dec_freecounter()
leaves the negative delta in the local CPU counter.

If the mount task migrates while sleeping on AGF/AGI I/O,
xfs_fs_unreserve_ag_blocks() calls xfs_add_fdblocks() with the smaller
percpu_counter_batch on the new CPU.  That folds the positive blocks into
global fbc->count while leaving the negative deltas on the earlier CPUs.

Because XFS never calls percpu_counter_sync(), global fbc->count read by
xfs_ioc_fs_counts() via xfs_estimate_freecounter() stays inflated by
about 915 blocks per migrated AG, exceeding the roughly 38-block
freespace btree growth from deleting 1500 files and allowing a silent
false pass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225193247602ZB=
3D905hxfP4pNsivJgwQ@zte.com.cn?part=3D1
