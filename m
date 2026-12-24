Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121962;
	b=k2EUtJInK5qDuTBMQwzPebq/zD6ynQ589I9N9ZeceRpfcCaRCvwdWgigvqvSD/VX3FDD
	 U+eC2kUjofeMKVNHhxN0RN3Nk0XusTMbYX/Tp2jY88vk66hLCFT5eLNkUSZ9olr9TQx5M
	 XT2FSfvCAfr2wmZjcb8aLy9/5rtDSTSKl+KJXg3kNgi4SVj4bHlCEDB6gBI/SZZlSVPsW
	 SfxVvCz6CJAAsHnD4gYZTM63aQQw6XyD0JX0IM09vfA/2tRO+qubmYytZA0Bd9AOG2ic3
	 cnCG9BLq6BS0Bkky/9cZnQPgIxi4cFHDI5jxlIVjcn6BGjHa2mPoPFMVvGwWspnPV3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121962;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o67E5xyWsNkh68Fq8LVuPrJfARaFRVRLWQvU/R1YEeI=;
	b=bkPXwUaYeLCk/+X7zdYIGWdj6kpV++nXljPeEVhyj6U20LreOSEjNU3vR/8kn3Tc9Yrb
	 QA/WUIiEfblTPly/QBStQbrPxf6JH0lVRYT+hi0u/jWivendToEeGpQ+NneY/iZS2mzxv
	 /maKAUgPF7hhiTPJT0sqzk1iWHRIOcgYNuGdIVN5umGlPL6m9U12eR7zSnwtOOCaUZP5r
	 hIvkpYnhAvQZ1GmBY9ywUa92WPZLK56PtsspOhIaHXGXLvdiCsdYtpR7Ei1nmLbTOBdD+
	 V4Fpcfype7MeEt0LQ7vi72AmB7ri9R9ojaneQZFrKl3WKy16Sot3vEv4UMYe5dyuA/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAfATCDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A617606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 14:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XAfATCDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABAD1F000DC;
	Thu, 24 Dec 2026 14:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121961;
	bh=o67E5xyWsNkh68Fq8LVuPrJfARaFRVRLWQvU/R1YEeI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XAfATCDC6fa05L/JDYh1ZqPs0zKl/P1tkz1QkRkjYZTbeP9hofBC5ZOhbWgfK/z0G
	 WYhenn6AV87VPep337hygvvZD+Pw55OdMpaHNNRoi2k6PP8afKH+U/+owrzX0XXj2U
	 9Pd0s/NbxY6OmMSPAfz9+65R54nwUDeLZ7WOa2jlU0LLYdV76sIbr+S5VmyFuMBsON
	 sLl3GV/lqTfyHrUnO2q6NNp0W/K473Gc5AcY6R7tkYs8o2l20P340n2FbI02cjlI03
	 9bUWEh9C/hhZY3ptRL4eftNtErHJhENCKBdaCgOfAH3RSLigqVl+/Hc3xtqTyumREn
	 LCxfxkgEiKrKQ==
Message-ID: <sashiko-outbox-287420@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] xfs: test XFS_IOC_FSCOUNTS freedata underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: shao.mingyin@zte.com.cn
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261224220436747C_h2XuUG52yHlZtXRwQEz@zte.com.cn>
References: <20261224220436747C_h2XuUG52yHlZtXRwQEz@zte.com.cn>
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
Date: Thu, 24 Dec 2026 14:19:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: SMP per-CPU counter drift can cause xfs/843 to
  false-pass
--

commit e2bbdb97ce848ce1f9cde443caf782dd17c22ad0
Author: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs: test XFS_IOC_FSCOUNTS freedata underflow

This commit adds xfs/843, a regression test that fills a 2 GiB XFS
filesystem with small files, reserves all free space with
XFS_IOC_SET_RESBLKS, deletes half the files, and checks that
XFS_IOC_FSCOUNTS does not report a wrapped freedata value.

> diff --git a/tests/xfs/843 b/tests/xfs/843
> new file mode 100755
> index 0000000000000..491e3664c5a16
> --- /dev/null
> +++ b/tests/xfs/843
> @@ -0,0 +1,85 @@

[ ... ]

> +# Fill the remaining space so that the reservation pins the free block
> +# counter at the unavailable count.
> +dd if=3D/dev/zero of=3D$SCRATCH_MNT/big bs=3D1M >> $seqres.full 2>&1
> +[ -f $SCRATCH_MNT/big ] || _fail "failed to fill the filesystem"
> +sync
> +
> +# Reserve far more blocks than are free.
> +_scratch_resvblks 100000000 >> $seqres.full 2>&1 || _fail "resblks faile=
d"

[Severity: Medium]
Can per-CPU free block counter drift on SMP systems prevent the underflow
and cause this test to false-pass on an unfixed kernel?

Allocations across CPUs while filling the filesystem leave negative deltas
in local per-CPU counters (up to -1023 blocks per CPU above
2 * XFS_FDBLOCKS_BATCH).  Below that threshold, xfs_dec_freecounter()
switches to batch =3D 1, folding only the current CPU's delta into fbc->cou=
nt.

Neither sync nor _scratch_resvblks folds those remote deltas.
xfs_reserve_blocks() computes free space with xfs_sum_freecounter_raw() and
subtracts it on one CPU, leaving fbc->count inflated above the unavailable
count by the sum of the stranded negative deltas.

Because xfs_ioc_fs_counts() reads fbc->count directly via
xfs_estimate_freecounter() -> percpu_counter_read_positive(), any stranded
negative delta larger than the small freespace btree growth from deleting
the files keeps freedata non-negative and masks the bug.

Calling _scratch_cycle_mount after sync and before _scratch_resvblks would
reinitialize the per-CPU counters and zero those deltas.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224220436747C_=
h2XuUG52yHlZtXRwQEz@zte.com.cn?part=3D1
