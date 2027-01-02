Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885935;
	b=eEZZ9jcMGpC3k+8aFYMA99IHuGiKXHPkqyl7CODfhwDN8n50Yx5j4YvWEZWSwtCnyugH
	 KR3UGEYERZvQ8DIJyAo3p3jfUJnMEVjnC6yQbm99QMZEkmaMZxGIKDSIXSQcLDk3vhgGS
	 yrmFg9kOgZ8WW79TqP5lIncELAJHn1eHHtkCAg6QSUKG7DhMuQIyHyjcLlsWmscWWpys7
	 pNKSE/K/Ps4mAKJQgOPCBYX/in7yXkEP1JzaXmrPYq3TCja0T4UrI94NpSLB6JURMEc6d
	 haQgenhNmOjzMZNgJTkLDz1/2p9j0i8CybZ5pnQL3NyEjOn/9bA+j9xXHhX6Z8Jnysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VufRJz7Od/XqZtONcSUhLDi9mqgVdxfttsmaFm/0sFM=;
	b=G6eUnKOItla93FxMQ/p6lQRPXPRTblLvUhU+z3Myc2URzw7dkE/K1ZKFInkiMlL5I3KF
	 HZsUGEhDydKiyo0X2RcMy3SQfGKLxuu1IcrxuUyuK/4FG20kIL10rUm6PEUcBwf3AjibI
	 6yxTUfrMgt7Lg6XxTBsCpyYD/9jQ7M1cnNwDdPVt8R8DAa7i6LD6MJXhZAPXTFcqDCoC9
	 IM8SvyED931Mh+ghLiYhtp4pN8ayTJ8dyiMosPeH07/JAbvx8h6/Z+bVZ2os6tj9ORJ2J
	 BfESITsy4z63qVDFf6MZhEIy7lTzQp3Qr6qnKgYa3qpVi85cWzP1W1yNBAxdyfs7IeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGtpQjBx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FA6606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 10:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGtpQjBx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 930D11F000C4;
	Sat,  2 Jan 2027 10:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798885934;
	bh=VufRJz7Od/XqZtONcSUhLDi9mqgVdxfttsmaFm/0sFM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JGtpQjBxAQj00M9aJx/N5Ed/CUjIQ96bqR5tQf+K37TK4BxsMzeXiNLEduGasNtp5
	 K+8vq87ujzaHGpWiA3Ent09xtgjsqd8gPZjdFZm9gza3TjvcMj2O0Q3FtBtvr5AnsR
	 vTRzHqfZ+/1osiq/vBn3E+bvbXm6y6vGp91TAtr+c7/r/jvL84srYM70ivRqR5SGbR
	 /BLlOBgbpt3dPanqp8gr1ZPHJJRD1NbQA2I07wmE3058gcoG+zzIblWnWO1ax7qFH2
	 K69w8jx57r76pdtaoDPwrGdTLWVD2eg5pmoKS5M7dBIQnvm7esm+FMYZtiLBs6sDhW
	 aIdOyPQWXcAPQ==
Message-ID: <sashiko-outbox-295316@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] xfs: fix stale data and lost mmap writes after a
 direct write beyond EOF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karim Al Houssam al Jobeily" <karimjobeily@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20270102101244.533969-1-karimjobeily@gmail.com>
References: <20270102101244.533969-1-karimjobeily@gmail.com>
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
Date: Sat, 02 Jan 2027 10:32:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: XFS_MMAPLOCK_EXCL held across metadata transactions in
  DIO end_io
--

commit fe77b33dc54aa1467525c76be61cdf9ed13b14a2
Author: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>

xfs: fix stale data and lost mmap writes after a direct write beyond EOF

This commit write-protects and zeroes the folio straddling EOF under
XFS_MMAPLOCK_EXCL before updating i_size in direct I/O write completions
when the block size is smaller than PAGE_SIZE.  To make taking
XFS_MMAPLOCK_EXCL safe in completion context, extending direct writes keep
XFS_IOLOCK_EXCL and set IOMAP_DIO_FORCE_WAIT.

> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> index f55a2de84552b..0cad5e384c6c1 100644
> --- a/fs/xfs/xfs_file.c
> +++ b/fs/xfs/xfs_file.c
[ ... ]
> @@ -622,7 +696,10 @@ xfs_zoned_dio_write_end_io(
>  	XFS_STATS_ADD(ip->i_mount, xs_write_bytes, size);
> =20
>  	nofs_flag =3D memalloc_nofs_save();
> +	mmap_locked =3D xfs_dio_write_zero_eof_folio(ip, iocb->ki_pos);
>  	error =3D xfs_dio_endio_set_isize(inode, iocb->ki_pos, size);
> +	if (mmap_locked)
> +		xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
>  	memalloc_nofs_restore(nofs_flag);
> =20
>  	return error;
[ ... ]
> @@ -664,6 +742,7 @@ xfs_dio_write_end_io(
>  	 * task-wide nofs context for the following operations.
>  	 */
>  	nofs_flag =3D memalloc_nofs_save();
> +	mmap_locked =3D xfs_dio_write_zero_eof_folio(ip, offset);
> =20
>  	if (flags & IOMAP_DIO_COW) {
>  		if (iocb->ki_flags & IOCB_ATOMIC)
> @@ -694,6 +773,8 @@ xfs_dio_write_end_io(
>  	error =3D xfs_dio_endio_set_isize(inode, offset, size);
> =20
>  out:
> +	if (mmap_locked)
> +		xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
>  	memalloc_nofs_restore(nofs_flag);
>  	return error;
>  }

[Severity: Medium]
Does XFS_MMAPLOCK_EXCL need to stay held across all of the metadata
transactions in these completion paths?

Previously, mmap page faults took XFS_MMAPLOCK_SHARED without XFS_IOLOCK
and ran concurrently with extending direct I/O completions.  Holding
XFS_MMAPLOCK_EXCL across these transactions stalls concurrent faults at
unrelated file offsets behind log reservations and metadata I/O.

In xfs_dio_write_end_io(), xfs_dio_write_zero_eof_folio() runs before
IOMAP_DIO_COW handling, even though xfs_reflink_end_cow() and
xfs_reflink_end_atomic_cow() do not update i_size.

Both end_io handlers also keep XFS_MMAPLOCK_EXCL held across
xfs_setfilesize() in xfs_dio_endio_set_isize() after i_size_write() has
finished.  Likewise, xfs_iomap_write_unwritten() updates in-core i_size
on its first iteration, leaving the lock held for later extents.

Moving xfs_dio_write_zero_eof_folio() past IOMAP_DIO_COW and unlocking
XFS_MMAPLOCK_EXCL right after the in-core i_size_write() in
xfs_dio_endio_set_isize() and xfs_iomap_write_unwritten() would avoid
stalling unrelated faults across those transactions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102101244.5339=
69-1-karimjobeily@gmail.com?part=3D1
