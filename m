Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890405;
	b=ysmnLmE1mgNSU3PLyiJeY5lMpIxPU5EbEqvOxObW+UPthZ8B4+0W5kWIqkgPxLbIK2YB
	 8vs+Dlw9O2xhz52q1oPEof71kIJ2gVr9N5DhWwGNS6Vr/d1BZki4V4SAsC7NepJQSFMy0
	 Rfw9LcXNYIny+g4QXc0/GIebCvW3x5k6aCvPUKfoJuCal97VHNHK7EWdzVCi5KZ1EK8yL
	 yRV432omCT+Jyk7/Ev9kYTY1DaJzehL0YWV2Wg2/2o5dUqVrWVWPKsa1TMM4lzJ1P9dmr
	 wF3FFm6fzJknVmfk6/jBCL4ZGjSDB8TowZrxZGX8JXM0NyAIeFeOnxNzouoGekm9m5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890405;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XkiG5JdJuMceG3UAaz8iINDcDUmjSiydY/GuVxHf2ZA=;
	b=V0VpTYX9aqgJfviBbaA8Fyj8zFdAbe49rp6ef0xTl5DJS6ar7kLvQGEMVqvSo6JnhCLR
	 TBDA4FZ3LFW8Aw/2QoAL8daqWkbUGpdYfWCrYy2AdL93i4rOXeQ+ZJeb3HglckrxLpU7I
	 PhKBbE9aSHYaODJOso7ovAJnZsjXPB3cPUCIxm8F4en1m5pRcXmZke3CQmDSD2nUWvvm2
	 MKHLeLziUkjBcii5U+eo+NaPf8XZLRopW520TJDBUMMeZlWphf1q/nSXL+DDtWId0Ps+J
	 Cof14okie1i8HyxWeVYR/4t80syMAI/tT0lZcS0Z0hdD+dhLRI8QNE8kqIjKUK3ry2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJewXsTM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114D0606A31A;
	Mon, 21 Dec 2026 22:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJewXsTM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E05041F000D9;
	Mon, 21 Dec 2026 22:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890404;
	bh=XkiG5JdJuMceG3UAaz8iINDcDUmjSiydY/GuVxHf2ZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AJewXsTMhWQ8wrOGkJZIbQPXGWiG+9johcR3M1QVkCR7mY1k0q2myiDNIXyFc3xKH
	 1MBcwblV+J3QfZF/nkDCOz6JnasjZdDJ4NTP1OZ+LihwSEXlPFDzZ+UeijgwEGKXKe
	 tCbPUeW5dAPMJFszWeuN9EL28502clLXrEuk23z2OZFxpegOPEylp4NUgQcLvByJLp
	 qbw7zSbJSSKVQX5mZsaG7dvNno5A+TZ89z78E1DO0PnrMgmypc3qeinlfdcLBY9vlQ
	 D/ujQIQ54PY0E3sJc9QieoHVnm78Jc5lFeuuKYCxiKgTLpNWsjzukxXkh9C3BCvc/a
	 uVhcyCYHNsjBA==
Message-ID: <sashiko-outbox-283378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 17/27] xfs: use read ioend for fsverity
 data verification
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-18-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-18-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 22:00:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] xfs: slab underflow in xfs_ioend_submit_read() on
  uprobes/fsverity race
- [Medium] xfs: xfs_fsverity_exit() destroys bioset without draining
  read ioends
--

commit e708b9ecd8da158ae4a0b8c2cf09b5c42ebf0d75
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: use read ioend for fsverity data verification

This commit routes buffered fsverity data reads through a dedicated
xfs_fsverity_bioset and read ioends, offloading fsverity verification to
the fsverity workqueue on completion.

> diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
> index 7f4a4a95afe50..6ffd86ee019fc 100644
> --- a/fs/xfs/xfs_ioend.c
> +++ b/fs/xfs/xfs_ioend.c

[ ... ]

> @@ -139,10 +180,31 @@ xfs_ioend_submit_read(
>  		return;
>  	}
> =20
> +	/*
> +	 * The fsverity ioend and its verification work item are part of the bio
> +	 * allocation.
> +	 */
> +	if (IS_ENABLED(CONFIG_FS_VERITY) && vi &&
> +	    xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
> +		struct xfs_fsverity_ioend *fsv_ioend =3D
> +				xfs_fsverity_ioend_from_ioend(ioend);
> +
> +		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
> +		ioend->io_private =3D fsv_ioend;
> +	}

[Severity: Medium]
Can xfs_fsverity_ioend_from_ioend() underflow the slab object here if the
bio was allocated from iomap_ioend_bioset instead of xfs_fsverity_bioset?

xfs_iomap_read_ops allocates from iomap_ioend_bioset (which has no
preceding struct work_struct), yet shares xfs_bio_submit_read() and passes
ctx->vi into xfs_ioend_submit_read().  Because xfs_get_iomap_read_ops()
checks fsverity_active() before iomap_read_folio() fetches ctx->vi, a
caller entering xfs_vm_read_folio() without mapping->invalidate_lock, such
as uprobes via __copy_insn() -> read_mapping_page(), can race with
FS_IOC_ENABLE_VERITY on an integrity-capable block device:

CPU0 (uprobes read_folio)         CPU1 (FS_IOC_ENABLE_VERITY)
xfs_vm_read_folio()
  xfs_get_iomap_read_ops()
    /* S_VERITY not set yet */
    -> &xfs_iomap_read_ops
                                  enable_verity()
                                    fsverity_set_info(vi)
                                    inode_set_flags(..., S_VERITY)
  iomap_read_folio()
    ctx->vi =3D fsverity_get_info()
    bio_alloc_bioset(..., &iomap_ioend_bioset)
    xfs_bio_submit_read()
      xfs_ioend_submit_read()
        INIT_WORK(&fsv_ioend->work, ...)  <-- slab buffer underflow

INIT_WORK() writes before the start of the iomap_ioend_bioset object, and
xfs_end_io_read() then enqueues that out-of-bounds work_struct onto
fsverity_read_workqueue.  On non-integrity block devices, the same race
picks iomap_bio_read_ops and skips fsverity_verify_bio() even after
ctx->vi is non-NULL.

Giving xfs_iomap_read_ops its own submit_read callback that passes NULL
for vi, or checking bio->bi_pool =3D=3D &xfs_fsverity_bioset here, would av=
oid
touching struct xfs_fsverity_ioend on non-fsverity bios.

[ ... ]

> diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
> index 2f6999b6947e6..5295fe4af3c91 100644
> --- a/fs/xfs/xfs_super.c
> +++ b/fs/xfs/xfs_super.c

[ ... ]

> @@ -2763,6 +2770,7 @@ exit_xfs_fs(void)
>  	free_percpu(xfsstats.xs_stats);
>  	xfs_mru_cache_uninit();
>  	xfs_destroy_workqueues();
> +	xfs_fsverity_exit();
>  	xfs_destroy_caches();
>  	xfs_uuid_table_free();
>  }

[Severity: Medium]
Can xfs_fsverity_exit() destroy xfs_fsverity_bioset while an in-flight
fsverity read bio is still completing?

xfs_end_fsverity_io_read() runs on the global fsverity_read_workqueue and
calls iomap_finish_ioends() -> ... -> __iomap_read_end_io(), which unlocks
every folio via folio_end_read() before calling bio_put(bio).  Once the
last folio is unlocked, unmount can finish evicting inodes and drop the
module reference before bio_put() runs:

CPU0 (fsverity_read_workqueue)    CPU1 (umount + rmmod xfs)
xfs_end_fsverity_io_read()
  iomap_finish_ioends()
    __iomap_read_end_io()
      iomap_finish_folio_read()
        folio_end_read()
                                  evict_inodes()
                                  xfs_unmountfs()
                                  module_put()
                                  exit_xfs_fs()
                                    xfs_fsverity_exit()
                                      bioset_exit(&xfs_fsverity_bioset)
      bio_put(bio)
        mempool_free()  <-- NULL pointer dereference / use-after-free

bioset_exit() frees and NULLs bio_pool.elements while leaving min_nr set,
so mempool_free() hits a NULL pointer dereference (or accesses unmapped
xfs.ko data and text once the module is freed).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D17
