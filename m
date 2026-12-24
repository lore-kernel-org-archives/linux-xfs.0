Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088237;
	b=5Dhjpd0lV87+1ubCQnR+PT9G91APbM3fQgRJbMiihQdKy4JXO3IB1dDMngH8aVa9fU+h
	 vSYyyXyV2/4gS94vGw2Or/KZMXJdRvoMdEiAArGQKyq2Vz9mXt5CajIMxfjrGtOHtyw5z
	 9qQaavBQqQeJJNtwZcTZYKqnLzWbEzpqhwKAw9cKOHfLvL4nUP9gv0BBwunkfwYw0VgaN
	 RNIDET6uTOIgA61SmfbG9AJQrLB9y88c9QciiSTUqkPM3EXt+sHaHfjdLiW8ohH/DHuuj
	 nNHNbwa4ZTsV5tjLyeYDwzpfiuLuTBtxvPHmt9AeZ77wyku5xlw/ib/7Mv2BD4L4Z8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AHq4c0iYq6MNx0hr/uKS87C7H/CkDbjoYy/FDcu8Bqg=;
	b=5LXpQF+uMwY8tVTYwgJHfc2SC5VifigWL3ThDYk1GJQlwZ8DZMpYgzrjRErhWlVNLtgT
	 Bs99wnYTldzhRdpt8O0ZxeIRIo8Vgtn0i3A9PQCb3rFV7UdN9Xv2v330TO0CK8JGM7c5l
	 iH+0Ay9RKFMJ+QrQAgfT4iEGH/8oOjEFfz4n2Xlpy6DTvhnTz9zqhkVD/vDlDmGnBO4pX
	 VeE3bHXhfN1JD7XkJqx5iDWvSgStAgvMcTT+9sJAaciAkzcqXshkR9WmHaqhOFrGXScbY
	 bIvYrrTzUgN4upTWhKgYadtazdV8GPgufHPPAsXvG4sC/WX9nc16Wd/di9kZAg5CZqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="izgMeB6/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D9A606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 04:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izgMeB6/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0901F000D9;
	Thu, 24 Dec 2026 04:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798088237;
	bh=AHq4c0iYq6MNx0hr/uKS87C7H/CkDbjoYy/FDcu8Bqg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=izgMeB6/Xmlo07TJAyV1gn3Q2WbZLewK87eNNr9HNTfn4nrmcOysGQc7xzesrFWhc
	 UimIHvPVVr1wc4yTso/A1m4TUfpMO5YbsBznC4tyg8waWxmHeAp591W0+8KaPThdyk
	 46TJBT7LI4GNiE5hQ+aT0JPLlqRqdzIU66ElmnDA8wivZzeyNRLhMS9zefLRtNNkVV
	 llR24Lq84qDahSLgi4x4N6xhbfOdm/Dc+siZnG3AnV3iMkxqjaJ9iwcZg7sgF2uWw6
	 ptG1gq4uqp6G+Z9C0ADb3eZZrDKwPsyKwkA7xO1qmDKEDGRRNqcXuM/mOWOi0H4zG4
	 8GBKACNcg13zA==
Message-ID: <sashiko-outbox-286886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: bound the blockgc scan on buffered write
 ENOSPC/EDQUOT
Reply-To: sashiko-reviews@lists.linux.dev
To: "MingTao Huang" <1037827920@qq.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <tencent_22A34DB957BD16B884900ED9ED0369D33207@qq.com>
References: <tencent_22A34DB957BD16B884900ED9ED0369D33207@qq.com>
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
Date: Thu, 24 Dec 2026 04:57:16 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] xfs: xfs_icwalk_ag() !processed check still allows infinite
  restart loops
- [Medium] xfs: xfs_icwalk_ag() -EAGAIN return skips xfs_inodegc_flush()
  on write retry
- [Low] xfs: xfs_icwalk_ag() -EAGAIN return discards prior last_error
- [Low] xfs: missing Fixes trailer for buffered write blockgc livelock
  fix
--

commit 51966b7e087619b5cb9f0eaf9b4eacb74c51f529
Author: MingTao Huang <mintaohuang@tencent.com>

> xfs: bound the blockgc scan on buffered write ENOSPC/EDQUOT
>
> When a buffered write fails with ENOSPC or EDQUOT,
> xfs_file_buffered_write() runs a synchronous blockgc scan before retrying
> the write once. The scan runs inside ksys_write(), which holds the file's
> f_pos_lock for the whole call.
>
> xfs_icwalk_ag() restarts the AG walk whenever an inode could not be
> processed:
>
>         if (skipped) {
>                 delay(1);
>                 goto restart;
>         }
>
> In sync mode, xfs_inode_free_eofblocks() returns -EAGAIN and keeps the
> BLOCKGC tag whenever xfs_ilock_nowait(XFS_IOLOCK_EXCL) fails. If another
> task keeps the inode's IOLOCK_SHARED held, e.g. a FIEMAP loop, every pass
> skips the same inode and the scan never returns. The writer spins in D
> state forever, and every other writer of the same struct file blocks on
> f_pos_lock in fdget_pos() until khungtaskd fires.
>
> This was hit in a stress run with stress-ng --fiemap on a full root
> filesystem. It reproduces on a 1 GiB loop-mounted XFS:
>
>   1. Create a file with 8192 extents and post-EOF speculative
>      preallocation, so that it carries the BLOCKGC tag, and keep it open.
>   2. Run 4 threads that loop FS_IOC_FIEMAP on that file, which keeps its
>      IOLOCK_SHARED held.
>   3. Run 2 threads that share one fd on another file and write until the
>      filesystem is full.
>
> Once the filesystem is full, one writer loops in xfs_icwalk_ag() and the
> other blocks on f_pos_lock in fdget_pos(). khungtaskd reports the blocked
> writer once hung_task_timeout_secs expires. The looping writer is not
> reported, because delay(1) keeps it context switching. Stopping the
> FIEMAP threads lets both writes fail with ENOSPC immediately.
>
> Add a private icwalk flag, XFS_ICWALK_FLAG_WRITE_BOUNDED, and pass it
> only from the buffered write ENOSPC and EDQUOT branches. When it is set
> and a whole pass processed no inode, xfs_icwalk_ag() returns -EAGAIN
> instead of restarting. The tags stay set for the background blockgc
> worker, and the retried write fails with ENOSPC or EDQUOT instead of
> blocking.
>
> remount-ro and XFS_IOC_FREE_EOFBLOCKS still need to revisit every
> skipped inode (see commit 089558bc7ba7 ("xfs: remove all COW fork
> extents when remounting readonly")), so they do not pass the flag and
> keep the unlimited restart. Non-sync scans never return -EAGAIN and are
> unaffected.
>
> Signed-off-by: MingTao Huang <mintaohuang@tencent.com>

[Severity: Low]
This looks like a bug fix for the buffered write ENOSPC/EDQUOT blockgc
livelock.  Should this include:

  Fixes: dc06f398f000 ("xfs: run an eofblocks scan on ENOSPC/EDQUOT")

[ ... ]

> diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
> index de8be344e987d..516dfe9d282c0 100644
> --- a/fs/xfs/xfs_icache.c
> +++ b/fs/xfs/xfs_icache.c

[ ... ]

> @@ -1820,6 +1823,7 @@ xfs_icwalk_ag(
>  				skipped++;
>  				continue;
>  			}
> +			processed++;
>  			if (error && last_error !=3D -EFSCORRUPTED)
>  				last_error =3D error;
>  		}
> @@ -1844,6 +1848,17 @@ xfs_icwalk_ag(
>  	}
> =20
>  	if (skipped) {
> +		/*
> +		 * Bounded callers must never spin here: an inode whose iolock
> +		 * is held by a long-lived reader would otherwise keep us in
> +		 * this loop forever.  If a whole pass made no progress at all,
> +		 * give up and leave the tags in place so that the background
> +		 * blockgc worker retries later.  The write(2) then fails with
> +		 * ENOSPC or EDQUOT instead of blocking.
> +		 */
> +		if (icw && (icw->icw_flags & XFS_ICWALK_FLAG_WRITE_BOUNDED) &&
> +		    !processed)
> +			return -EAGAIN;
>  		delay(1);
>  		goto restart;
>  	}

[Severity: High]
Can the !processed check still spin indefinitely when another inode in
the same AG stays tagged?

xfs_icwalk_ag() increments processed for every non-EAGAIN return from
xfs_icwalk_process_inode(), even when XFS_ICI_BLOCKGC_TAG is left set.
On a reflink filesystem, a CoW-tagged inode with dirty/writeback pages,
active DIO, or written real CoW extents returns 0 from
xfs_inode_free_cowblocks() without clearing XFS_ICOWBLOCKS.  On an
EDQUOT scan, any tagged inode in the AG that fails xfs_icwalk_match()
likewise returns 0 with its tag intact.

Paired with a contended inode keeping skipped non-zero, processed stays
non-zero on every pass, so the writer still loops in delay(1) forever
while holding f_pos_lock.  Without a cap on restart passes, concurrent
writers tagging new inodes in the same AG can also keep the loop alive
indefinitely.

Capping the number of restart passes (or skipping restarts altogether
for XFS_ICWALK_FLAG_WRITE_BOUNDED) would bound the wait regardless of
tag state.

[Severity: Medium]
Does returning -EAGAIN here cause xfs_blockgc_free_space() to skip
xfs_inodegc_flush()?

xfs_icwalk() propagates -EAGAIN from any AG to xfs_blockgc_free_space(),
which returns early on any non-zero error before calling
xfs_inodegc_flush(mp).  Because xfs_file_buffered_write() ignores the
return value and retries once, pending unlinked inodes in m_inodegc are
never flushed before the retry, leading to premature ENOSPC or EDQUOT
even though their blocks cannot be pinned by an open reader.

[Severity: Low]
Should this return last_error if an earlier pass already recorded one?

last_error persists across restarts, so returning -EAGAIN unconditionally
discards an earlier error such as -EFSCORRUPTED from pass 1 if pass 2
sees only the skipped inode.  In that case xfs_icwalk() misses the
-EFSCORRUPTED check and continues walking remaining AGs, and -EAGAIN
from a later AG can also overwrite an earlier AG's error in xfs_icwalk().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_22A34DB957B=
D16B884900ED9ED0369D33207@qq.com?part=3D1
