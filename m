Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418950;
	b=w7DWfA616EHqesdv4SuUoaRyI8IJaxz1UsiZEib8vKV4F95C0bPY0IbTv7bkteo4A13x
	 xr102qoVsgJhU1GE8cEBOgZXSyc5AAuZW+n6ECsJVgMCRpVOPxCINaFpguK0t6KdPTdNn
	 biJHGroBm6tShkDnxWgY5DAPt2GLzDAmfusyU5Z1pf3qzF5pJBkoUltZ+TR5E3DoRKvsA
	 r7B4sH5WjdS8XRvjCIxQpzIikgEaLuEqaL863iBaiCKc6ntGZuI6reczOP/34M90mPtK6
	 HAGh/WhyU9y3QXDIvhmaFWNiG8R6QgfjMGuOcWvBxC9ItTIA+HDCq4vyjeAvtMt/nvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sdu6hqUhDputLQIsS0GoUfGTwZV06/1tVJ1cpQmOZvo=;
	b=DMKMIyNWcq9OPS4VAHybY+wYPLs2+niy5KNUsgUlfF/k7A6qQ6GtTuOIn59b76FZ+2uL
	 FvFw++S425G9W8hT7b7S92uSSM468Br/m45Ntd3kWGzT3MG4EDWicnMMvivZedWu3/uFd
	 hnI0//7bhjSilDviP8er16boKJOuwtRgxToHlMTsctZckgOigYI7Z0hIKSBUGVxbp/m9z
	 b3nl4scH8Vg817RHiyLLHuNVYKmqO7Ob8/g4cPb6c+Z6QOxkBPTCf1wNneilSLmDJlZsJ
	 6o2enti5lM04HqDu7dla69OdSo+lgjRE9oNmCy5Bgnl7WnvDMw88ihn8E57mEbcWJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K59eVyN2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F96606A321;
	Wed, 16 Dec 2026 11:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K59eVyN2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCB031F00936;
	Wed, 16 Dec 2026 11:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418950;
	bh=Sdu6hqUhDputLQIsS0GoUfGTwZV06/1tVJ1cpQmOZvo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K59eVyN22c3imzAswZv6M24IfCMxVX4u4io4ZqM6AlkGAxYFswHrb1K3AdVVZwSlN
	 NFoI0IUYesP3Js68UD3DKocUNpypGHlK2U4T3Vv20k9VGYU0jRmUIW5HhBnNxWyL8c
	 4eU24u4Pm6oNKkgP7H31xy9eTQ9e/kZYS/oXKFTHf0RTlHTp5yKYw4f+HFSgZo96CT
	 HH6M/zbAVzDLF/NsXV1elKjgu6Ax+0vyPEOg3pA9VlkPt+M/RLk7wadYfkoRsUc/9S
	 pbUuAUi2GG2FblZXz6fu099mLT4cLzgjSpnvkHavx7bGvHXkXMbFXBqOxHm9cfFhaE
	 VxtMeL8zn6z8g==
Message-ID: <sashiko-outbox-272828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] statx: add STATX_PROJID to return the project ID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Dilger" <adilger@dilger.ca>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216105146.1375614-2-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
 <20261216105146.1375614-2-adilger@dilger.ca>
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
Date: Wed, 16 Dec 2026 11:02:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs/stat: kprojid_t placement adds padding hole and bloats
  struct kstat
- [Low] fs/stat: unconditional from_kprojid() in cp_statx() without
  STATX_PROJID
--

commit fce83816567f0ead3e9c3006814df90a2b187ccd
Author: Andreas Dilger <adilger@dilger.ca>

statx: add STATX_PROJID to return the project ID

This commit adds STATX_PROJID, stx_projid, and STATX_ATTR_PROJINHERIT to
the statx interface, along with a projid field in struct kstat and
userspace copying in cp_statx().

> diff --git a/fs/stat.c b/fs/stat.c
> index 3ab98f3486dce..a985f2ad8c6fb 100644
> --- a/fs/stat.c
> +++ b/fs/stat.c
> @@ -746,6 +746,8 @@ cp_statx(const struct kstat *stat, struct statx __use=
r *buffer)
>  	tmp.stx_atomic_write_unit_max =3D stat->atomic_write_unit_max;
>  	tmp.stx_atomic_write_segments_max =3D stat->atomic_write_segments_max;
>  	tmp.stx_atomic_write_unit_max_opt =3D stat->atomic_write_unit_max_opt;
> +	/* FS_IOC_FSGETXATTR and file_getattr() use PROJID from init_user_ns */
> +	tmp.stx_projid =3D from_kprojid(&init_user_ns, stat->projid);

[Severity: Low]
Should this conversion be guarded by stat->result_mask & STATX_PROJID?

Under CONFIG_USER_NS, from_kprojid() calls map_id_range_up(), which loads
init_user_ns.projid_map, executes smp_rmb(), and scans the extent table
just to write 0 into an already zeroed tmp.stx_projid.  Skipping it when
STATX_PROJID is unset avoids that work on every non-projid statx() call.

> diff --git a/include/linux/stat.h b/include/linux/stat.h
> index 9c57091328622..965fca0d8d43b 100644
> --- a/include/linux/stat.h
> +++ b/include/linux/stat.h

[ ... ]

> @@ -43,6 +45,7 @@ struct kstat {
>  	dev_t		rdev;
>  	kuid_t		uid;		/* This is logically a vfsuid_t. */
>  	kgid_t		gid;		/* This is logically a vfsgid_t. */
> +	kprojid_t	projid;		/* Valid if STATX_PROJID is set */
>  	loff_t		size;

[Severity: Medium]
Could projid be placed at the end of struct kstat after
atomic_write_segments_max instead?

Inserting this 4-byte field before 8-byte-aligned size adds a 4-byte
padding hole, shifts size into the second cacheline, and grows struct
kstat from 192 bytes (3 cachelines) to 200 bytes (4 cachelines) on 64-bit
builds.

vfs_getattr_nosec() zeroes the full struct on every getattr call, and
nfsd embeds struct kstat by value in struct svc_fh.  Putting projid after
atomic_write_segments_max fills the existing 4-byte tail hole and keeps
struct kstat at 192 bytes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105146.1375=
614-1-adilger@dilger.ca?part=3D1
