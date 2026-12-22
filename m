Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941716;
	b=Q46/ukVnAERmb1JnyovzuV44EqDyQqsK5mFvJSEoY3dY716ZPLosb7JpQ7OChfkcbDdw
	 YLc8uJEwsmaXQBkl+pBHWASsf2RBuGRRsmyDhho4pDFPBfywi2QrhEYxhcFN69sRn232f
	 wK4AtGGHwvvHaykYJHxKNfW3SzSaDqkFgPUTvtVFpGlfG30kGUbfzDM2F/cnAFUXrQD1O
	 6OAHsXoCkTvF5iCxYVl7nb2X8FV0aCgFCYovvNa+GKNx3v+ygeCO1L1LlPeV7OQgMuwZV
	 vrbRVnHCki1pnB7o6y5psC4woygboJeELIG0LJdfJNJB7015hIh4Gi8pDFon/1fizkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bGUAyRkZ0xRcagRm+T6SFpNfVcrYkHuAjY2EZLydTME=;
	b=pNlXohKfprZ6OU0xb1KiyFup2zJRzKZLp8fW/eIduxz3ptWr8iMOo1ec2+kH2HrLIqt0
	 DSbdVfZ+HVKY047+D2oAaGp0g05SDnrILcOTzonnSHyDOl+Fu0i+VAqQUmU2GcQ35xJs3
	 NxJ1rMVFR/pNusycSV4bXDMhxC8pVNK3RLmmcd19mf4XkSHbbHmMS8DMDmlo8Uw80ABdi
	 C8hu1JoaC1VtjxLQnG6e184xHJ6fAIqPJ+xYy0lC93pgRljtKe4zpK+YotNvgPA/72+jR
	 A1/cKVaPKtk0OSbxFdpgPSgyv+KA4BHHR30uKNaqXxodK73SjwJHgw/rGcuaawjOsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7JbV5sF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0586C606A33E
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 12:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7JbV5sF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776861F000DA;
	Tue, 22 Dec 2026 12:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941715;
	bh=bGUAyRkZ0xRcagRm+T6SFpNfVcrYkHuAjY2EZLydTME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P7JbV5sFv/t1a7O8uP7vu4/M42s8Gvsq0rQ0tl1KUpMTqkroylHpbBekNzqih42qr
	 EKHMmMflcxqSLuLIAchJWMbYmnC8E5fz3ClXDIZOWqlzRyiBWA08shS/AcaJyUePcw
	 iVUmPYtk7J6gdQxcJjCuzkddqqWYbPzGbQ50MX5N2sj/FtCpK2ziUSu+PIU1VyEUIf
	 YPUJj72n8sZdvYQczEQ/WDmQ/b1lH1KM0VWtsLBnftdaMuPyWf2TO16k91TKj036NR
	 teC1D7kBNORBQrsaGfl8E6WVRtFqip7toOK/Gzc6XLiUT5SKv41adpv7a0hxBOKtWI
	 Fnl4YrxCb3WxQ==
Message-ID: <sashiko-outbox-284249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: test XFS_IOC_FSCOUNTS freedata underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn>
References: <20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn>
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
Date: Tue, 22 Dec 2026 12:15:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] xfs/843: sync does not flush XFS inodegc before reading
  counts.freedata
- [Medium] xfs/843: unchecked _scratch_mkfs_xfs can silently mount a
  stale filesystem
- [Low] xfs/843: comment inverts free block counter behavior during
  reserve refill
--

commit 50ae735c7dc6c980e0b5bd1718c9408e21fa97d1
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs: test XFS_IOC_FSCOUNTS freedata underflow

This commit adds fstest xfs/843 to check that XFS_IOC_FSCOUNTS does not
return an underflowed freedata value after reserving all free space and
deleting small files.

> diff --git a/tests/xfs/843 b/tests/xfs/843
> new file mode 100755
> index 0000000000000..db499916ebaa5
> --- /dev/null
> +++ b/tests/xfs/843
> @@ -0,0 +1,76 @@

[ ... ]

> +# Use a 2 GiB filesystem with 4 AGs and 4 KiB blocks and no realtime dev=
ice.
> +unset SCRATCH_RTDEV
> +_scratch_mkfs_xfs -d size=3D2g,agcount=3D4 -b size=3D4096 >> $seqres.ful=
l 2>&1
> +_scratch_mount

[Severity: Medium]
Can this silently run against a stale filesystem if _scratch_mkfs_xfs
fails?

Both stdout and stderr are redirected to $seqres.full and the exit status
is unchecked, so a mkfs failure (for example from conflicting
MKFS_OPTIONS) produces no golden-output mismatch and falls through to
_scratch_mount on whatever filesystem remains on $SCRATCH_DEV.

Checking the return status with "|| _fail" (or _notrun when the options
are unsupported) would catch this.

[ ... ]

> +# Free every other small file.  The freed blocks refill the reserve pool=
 while
> +# the freespace btrees grow, increasing the unavailable block count with=
out
> +# decreasing the free block counter.

[Severity: Low]
Should this say "without increasing the free block counter"?

When the reserve pool is depleted, xfs_add_freecounter() diverts freed
blocks into counter->res_avail instead of adding them to counter->count,
so the unavailable block count grows while the free block counter stays
flat rather than increasing.

> +for i in $(seq 0 2 $((nr_files - 1))); do
> +	rm -f $SCRATCH_MNT/s$i
> +done
> +sync
> +
> +freedata=3D$(_xfs_statfs_field $SCRATCH_MNT counts.freedata)

[Severity: Medium]
Can sync return before background inodegc finishes freeing the unlinked
files, causing a false pass on an unfixed kernel?

Unlinking queues inode inactivation per CPU in xfs_inodegc_queue() and
only flushes once a CPU exceeds XFS_INODEGC_MAX_BACKLOG (256) inodes.
A normal sync only calls xfs_log_force() without waiting for inodegc,
and xfs_ioc_fs_counts() reads the counters directly:

test script                       inodegc kworker
rm -f $SCRATCH_MNT/s*
  xfs_inodegc_queue()
sync
  xfs_fs_sync_fs()
    xfs_log_force()
_xfs_statfs_field counts.freedata
  xfs_ioc_fs_counts()  <-- reads before extents are freed
                                  xfs_inodegc_worker()
                                    frees extents, grows allocbt

If the rm invocations spread across CPUs below the per-CPU backlog
threshold, counts.freedata can be read before the freed extents grow
the freespace btrees and push the unavailable count above the free
block counter.

Flushing inodegc synchronously before querying counts.freedata (for
example via a freeze/unfreeze or xfs_spaceman prealloc -s) would avoid
the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222200223643d0=
wSft9x0T5aOZbZIaRgd@zte.com.cn?part=3D1
