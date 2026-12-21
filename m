Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894040;
	b=S1/9kQNyUQFqNglyRhlXCHlZthjrqYA89KKUGJ20qxkJ7KOKDpRn4xZpIx/Ctex3eExW
	 qf8uqqCs9DnaQoKmMpiBOXcgQAtsWxTl0v7ecHTRsW1OLs6Jmx8tjJvQ0c5YaIzYAFvWP
	 WdW887SoqatdlnQm5grrw6jVEj3dFbkD7TYyqE1TliB2TRo2u6JbjTcWutOEEPtGvZsiW
	 T485T8lxcBvpErNJtGHI3BiQjSy0Ea+kokegcZarCvVQdLdps/G6FK4IGj93QobfaRCvM
	 trwYqQAbe1YwuDe/nkXfsIfFcTobIHgCiLDu80TcmosV5pYHcwF0frQWj6POZkeyHhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NhNajigDPRQm3h/CiCEqQqZMxc5MHQllRjkF+HNG8X4=;
	b=XFsyIvcA18RLIB524z3LAJahk3tCe3i6bpTSzZOCITJjKd44w3jC08sF/UNH+ELLDmxn
	 vwKXC6/Lwjzy9ekj0i49f8yIgzlesL/rCKZP5Ii8112YVD6aOS7Re8i2MuNnzuTyJpN87
	 4EFj0a9XFYsPnLwMj1g4qCDWj3MVkfq6eoB3qZ2KiCQ3yCjLmoPmnofrF3uIUrViZB0wI
	 n8wtibfZMC/u5x5c2ijyO02aEnvndQdkVMjzMG8yriTihxNlyG7m3nmAv5D9xM5V8/4uC
	 ifiRall0RWo5rttefvZ45iPusXI++zlGqBJyFUWJHX+pWuppaKJy9CkPalaH8OVFj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiY4USo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A08BA606A330;
	Mon, 21 Dec 2026 23:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RQiY4USo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32C81F000DA;
	Mon, 21 Dec 2026 23:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797894040;
	bh=NhNajigDPRQm3h/CiCEqQqZMxc5MHQllRjkF+HNG8X4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RQiY4USo7IoGZVnYvvDIME4N/0H/p+EUXwg5PNgHLwOXbJSUET1FlK+7cKUG9cP3R
	 2S+jVann9oEAFqzu0uxAD+W8Tbxr6MVg+bdcmAyaredbMNtAT0gF40qzGDT9ufAKS6
	 dE5ejkFZHSkXtqeKIA54cCd8K10GyWnQr4iKPqQFANUk6XU1qzBWcat47IWXdSh+cL
	 61pHibU0eBv2il+kfeW10Ba1sjO0qIsDPJZvJv4bu+FO2UPpL7JsjyYPAK9j9F9K9n
	 2Q2cx18CwJbj4CZxHyP+e3jxLf81TCaYdvjddFrOkmNdWgQTXmbRWNnUDZw/IrkhCk
	 tkzVRdIt+2dSQ==
Message-ID: <sashiko-outbox-283462@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [f2fs-dev] [PATCH v23 22/27] xfs: add fs-verity ioctls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn via Linux-f2fs-devel" <linux-f2fs-devel@lists.sourceforge.net>, linux-ext4 <linux-ext4@vger.kernel.org>, "Eric
 Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Carlos
 Maiolino" <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, linux-xfs <linux-xfs@vger.kernel.org>
Cc: david@fromorbit.com, "Christian Brauner" <brauner@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, dsterba@suse.cz, tytso@mit.edu
In-Reply-To: <20261221174645.47242-23-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
 <20261221174645.47242-23-aalbersh@kernel.org>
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
Date: Mon, 21 Dec 2026 23:00:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: mismatched bioset in xfs_ioend_submit_read() on S_VERITY
  race
--

commit a5eb207ed4a444086c4ba29d97282da25440ad25
Author: Andrey Albershteyn via Linux-f2fs-devel <linux-f2fs-devel@lists.sou=
rceforge.net>

xfs: add fs-verity ioctls

This commit wires up FS_IOC_ENABLE_VERITY, FS_IOC_MEASURE_VERITY, and
FS_IOC_READ_VERITY_METADATA in xfs_file_ioctl(), gating them on
xfs_has_verity().

> diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
> index fbec233a76ec9..5cd9e7d6e78cf 100644
> --- a/fs/xfs/xfs_ioctl.c
> +++ b/fs/xfs/xfs_ioctl.c
> @@ -1629,6 +1629,19 @@ xfs_file_ioctl(
>  	case XFS_IOC_VERIFY_MEDIA:
>  		return xfs_ioc_verify_media(filp, arg);
> =20
> +	case FS_IOC_ENABLE_VERITY:
> +		if (!xfs_has_verity(mp))
> +			return -EOPNOTSUPP;
> +		return fsverity_ioctl_enable(filp, arg);

[Severity: Medium]
Can enabling fs-verity via FS_IOC_ENABLE_VERITY race with
xfs_vm_read_folio() and cause xfs_ioend_submit_read() to write out of bounds
before an iomap_ioend_bioset allocation?

xfs_fsverity_end_enable() holds XFS_MMAPLOCK_EXCL around setting S_VERITY,
but read_folio callers such as uprobe_mmap() -> __copy_insn() ->
read_mapping_page() enter xfs_vm_read_folio() without holding
mapping->invalidate_lock or inode->i_rwsem:

CPU0                              CPU1
enable_verity()                   uprobe_mmap() -> __copy_insn()
  fsverity_set_info(vi)             read_mapping_page()
                                      xfs_vm_read_folio()
                                        xfs_get_iomap_read_ops()
                                          /* !S_VERITY: xfs_iomap_read_ops =
*/
  xfs_fsverity_end_enable()
    xfs_ilock(XFS_MMAPLOCK_EXCL)
    inode_set_flags(..., S_VERITY)
    xfs_iunlock(XFS_MMAPLOCK_EXCL)
                                        iomap_read_folio()
                                          ctx->vi =3D fsverity_get_info(...)
                                          iomap_read_alloc_bio()
                                            /* from iomap_ioend_bioset */
                                          xfs_bio_submit_read()
                                            xfs_ioend_submit_read(..., vi)
                                              INIT_WORK(&fsv_ioend->work, .=
..)
                                                <-- slab out-of-bounds write

On a block device with integrity checksums (bdev_has_integrity_csum()),
xfs_get_iomap_read_ops() returns xfs_iomap_read_ops before S_VERITY is set.
That ops table allocates bios from iomap_ioend_bioset (which has no precedi=
ng
struct work_struct), yet shares xfs_bio_submit_read().

When iomap_read_folio() re-samples fsverity_get_info() and gets a non-NULL
vi, xfs_ioend_submit_read() casts ioend to struct xfs_fsverity_ioend via
container_of().  INIT_WORK() then underflows the slab object by
sizeof(struct work_struct) bytes, corrupting adjacent slab memory.

Giving xfs_iomap_read_ops a submit callback that passes NULL for vi, or
sampling fsverity_get_info() once so ctx->ops and ctx->vi cannot disagree,
would prevent this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221174645.4724=
2-1-aalbersh@kernel.org?part=3D22
