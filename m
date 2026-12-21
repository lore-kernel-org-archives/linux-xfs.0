Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892826;
	b=Gpx+p5vFGCwys2LHp2WiMLXSDHWOif3Ec0tTG8VJZZnMPIVq+mux//XDXbLnbShaWvsW
	 Waxf4UnUGUYH0e7d0+agHRQbQsXd7hzCDjNK4bd+EdoTWBMXrx8nzwC8K4jksMvKneH64
	 ByayFLXGqtxWc/eOE+8kzRemn2Jyejc8aKB71MDIHSdQxfL1VBxwFJJeawuEhhj7wmNIz
	 tLDloD8666QtOySrB+gRvCwRYM4x5JMzrsjiE5Pkk3yS6iRdpD6KzhI26Baya8gv/4Nb6
	 zQRQkba1zCnF9okWoKYZYoYU6iMurl4JTVy1TLG6BM3fFCekbChkRNvcKTwDpABNwvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j5Jf6hsCgLmA+rH7/09jGKDpa08MQi4faW8C06GXaxo=;
	b=KeUQonbCcjpQrb5Ui7UMet4lJjVZ2/YMGZEZT5usisuUETEQ2wOdThNSxSHjFhwR6LR4
	 zz/5S0lF7UpQH3iJjcwIq59HPrqbdD0ehhfpDXKFycdh5f3ETfaATZtnpMcI1+I6Xh+cO
	 0NQ9ZgCPIHlN7z9ZoCtm7ZTxMsuMmBJ6OuHiHQpTRMMX3UbKJQKShkYtJI0MNP3emK6Ow
	 r2c5XlJSRK7GS3kdWqlPsoDs3Ybpk8bvGNWki39Hsw9twKLuK9tRb0OB/RSQUKSDCSdtz
	 8JVbMLMRvuUYfhg2jmI+t+WfXf5Cd1zXHk6iCtaAA0IwAsy6YfDqmtv6uLwR3GG6B9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyfBrlxr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B133606A31A;
	Mon, 21 Dec 2026 22:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SyfBrlxr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19CE21F000DB;
	Mon, 21 Dec 2026 22:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892825;
	bh=j5Jf6hsCgLmA+rH7/09jGKDpa08MQi4faW8C06GXaxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SyfBrlxrudKLdc8/LA/p6HeDgT2TXhlhw1/Qmq1RPWuelIhKfOB2fUPrDM6wI0ULe
	 8Bab4ox2tR5j3ApfedRlRRNAO7Drj8WW/jicVAkGVW3RqnvAFdqOx4ILRQbh3pWI1h
	 +5rUxShOgMNfSvy994q5piNxn8MI2cFbZ+2W8mkRck9EPUVr7Iet+uhqyzVK25IAgX
	 UfV4Hb1gFlQ9hIFMbMavYucb/R75P6zMR9kPXrEN3QLeAkkG4AHhB3mM4Pn1RQ3rdE
	 nqRG0NUWbscerFzkIaeBCHn53ve5njWplszygMQCZSVBc/LahydAi0MgC2TrhkRw+O
	 7r50MEBxR5M8A==
Message-ID: <sashiko-outbox-283426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 20/27] xfs: add fs-verity support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-21-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-21-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 22:40:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: xfs_fsverity_get_descriptor() returns -ERANGE on corrupt
  metadata
- [Medium] xfs: xfs_fsverity_exit() destroys bioset without flushing
  verify work
--

commit ff0163f855a7165edf3634aa1190e853ed99cf07
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: add fs-verity support

This commit implements the XFS fsverity_operations callbacks, wires them
into the superblock, and blocks incompatible operations such as pNFS
layouts, reflink destinations, and certain fileattr changes on verity
inodes.

> diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
> index 289095619680d..251aa704c6434 100644
> --- a/fs/xfs/xfs_fsverity.c
> +++ b/fs/xfs/xfs_fsverity.c

[ ... ]

> +	desc_size =3D be32_to_cpu(d_desc_size);
> +	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
> +		return -ERANGE;
> +	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
> +		return -ERANGE;
> +
> +	if (!buf_size)
> +		return desc_size;
> +
> +	if (desc_size > buf_size)
> +		return -ERANGE;
> +
> +	desc_pos =3D round_down(desc_size_pos - desc_size, blocksize);
> +	if (desc_pos < xfs_fsverity_metadata_offset(ip))
> +		return -ERANGE;

[Severity: Medium]
Should these on-disk corruption checks return -EFSCORRUPTED instead of
-ERANGE?

Per struct fsverity_operations::get_verity_descriptor, -ERANGE means the
caller's non-zero buffer is too small, while corrupt descriptor metadata
should return -EFSCORRUPTED (as ext4 and f2fs do).

The desc_pos lower-bound check also runs after the !buf_size early return
and does not use XFS_IS_CORRUPT().  Moving it before the !buf_size check
would catch a corrupt desc_pos on the initial size probe in
fsverity_get_descriptor() before it allocates a buffer.

[ ... ]

> +	/*
> +	 * Take the MMAP lock to serialize with page faults and readahead.
> +	 * Readers pick their read ops, and thus the bio set they allocate
> +	 * from, before submitting I/O.  Once S_VERITY is set every reader goes
> +	 * through the fsverity read pipeline and allocates from the separate
> +	 * xfs_fsverity_bioset.
> +	 */
> +	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
> +	inode_set_flags(inode, S_VERITY, S_VERITY);
> +	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);

[Severity: Medium]
Can xfs_fsverity_exit() destroy xfs_fsverity_bioset while
xfs_end_fsverity_io_read() is still running on fsverity_read_workqueue?

__iomap_read_end_io() unlocks all folios in the bio before calling
bio_put(bio).  Once the folios are unlocked, nothing pins the inode,
superblock, or xfs module, and exit_xfs_fs() does not flush
fsverity_read_workqueue before tearing down xfs_fsverity_bioset and
unmapping xfs.ko:

kworker (fsverity_read_workqueue)   CPU1 (umount / rmmod xfs)
xfs_end_fsverity_io_read()
  fsverity_verify_bio(...)
  iomap_finish_ioends(...)
    __iomap_read_end_io()
      iomap_finish_folio_read()
        /* unlocks all folios */
                                    umount evicts inodes
                                    exit_xfs_fs()
                                      xfs_fsverity_exit()
                                        bioset_exit(&xfs_fsverity_bioset)
                                    /* xfs.ko unmapped */
      bio_put(bio)
        bio_free(bio)
          mempool_free(...)         <-- use-after-free on bioset
  /* return to xfs.ko text */       <-- unmapped module text

When the worker resumes, bio_free() dereferences the destroyed
xfs_fsverity_bioset and returning from iomap_finish_ioends() jumps into
unmapped module text.  Flushing fsverity_read_workqueue before
bioset_exit() in xfs_fsverity_exit() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D20
