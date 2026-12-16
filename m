Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418966;
	b=a0YiS3XA3ty2AZSYIdq7ozaPQhfFGVn5ZKGyO4XAyQUiHSfWQNg9ZpkjcI6IYTS2F+7b
	 hMfa4aHIGCu3Aofup0L9cO5bjDFgMRghFYJGw7qgxdtMsNKWo4hYxACFjZilzQW7eHX/k
	 3LuFhLjrCMGlqZjIyqdAHUMXyeLmEFiBfg+nkm03V4Ia9R/4Ot3ggxZWHf5lmUDSaVddc
	 aykeh9JT++IraJGAQVWL7IQFNarAYd9wrZeIuNA+IsTTyMfHsuShu53aVMs+oq/DnKoxM
	 npL4sN4T3x8/sebPDe1NPoliNpCvSKWdZpUmHPXKmDJbC1m3Hcx/4vgvxLYapzAFXEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418966;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RSoLAyDRn0EwRxVxR6I9WYf+9Q5hBgnEit8jUyfgBVU=;
	b=C7hW+8NW6dkCIKT4U7GhAwFGt7cyZAAtBveeuGi7CiU/QHeZ5gTVgBQjmJHfbP/q6QRH
	 46f6AaPZDV1rrwvxtUMu7/ZOBTookpG33KNuQ2wtGZoITE+qqgCYTB5uKQ132m4utO7l0
	 wSzbZ7gl3jxDM+J16qQyGYPCxa0JlDx/awyIbLvSzcaC36nezV2jjlgu/F6etYA3kic4G
	 zr+J/9sRoqAd5erji+zxuTFnrJ/4q0X0q3Wi7F8aVTwOCgu3t1xDKNiOIG1xCYPZCNxvS
	 2pMXp8EfuE91LShpODob/c8RYF3B1cAf6pjezhjJeB37wNsDe8SkMStujQtUZiCYREg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4k63TMe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29905606A31F;
	Wed, 16 Dec 2026 11:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4k63TMe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C1CD1F00936;
	Wed, 16 Dec 2026 11:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418965;
	bh=RSoLAyDRn0EwRxVxR6I9WYf+9Q5hBgnEit8jUyfgBVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E4k63TMeW3nigxu56Lky+F/jTvU3y5vfQvMlOHXmPEwYQixaeQX84OWXhChA7Ufap
	 OIiVUGr5wiysIhrySXEEGAMpsQDim9rwz7tcCmY1nfiwgQmTRiSw1H3ysWEOWpRqwE
	 y9gjp7ynjUdFNmWUhV3S/L1C5YAmAZvDI3JxQRZ8FXU+eDpSorXXnHkW9Kspfka7xY
	 A1y7fM4XVE7OQokQz/U/rPBM5Akk11dytqGlSgP6tpLvQRk1afeJZ+hZiJlt0Jz6Zy
	 ARLBajinI0DJWRk0YUu5hgFbkVcXN5Je8cdSQGK8JpgUWLcarxjf5Uew8HxPSq5sSS
	 PZXJoJGOF6/hA==
Message-ID: <sashiko-outbox-272830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] ext4: report the project ID and PROJINHERIT in
 statx()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Dilger" <adilger@dilger.ca>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261216105146.1375614-3-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
 <20261216105146.1375614-3-adilger@dilger.ca>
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
Date: Wed, 16 Dec 2026 11:02:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: ext4_getattr() reports STATX_ATTR_PROJINHERIT on
  non-directory inodes
- [Low] ext4: ext4_getattr() reports STATX_PROJID on 128-byte inode
  filesystems
--

commit 0fb201c60b72fbb1c500679bd686a509f3eea0bd
Author: Andreas Dilger <adilger@dilger.ca>

ext4: report the project ID and PROJINHERIT in statx()

This commit updates ext4_getattr() to report STATX_PROJID when the project
feature is enabled and to map EXT4_PROJINHERIT_FL to STATX_ATTR_PROJINHERIT.

> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
> index 10cd85d4c721b..2461a901d7efe 100644
> --- a/fs/ext4/inode.c
> +++ b/fs/ext4/inode.c
> @@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, co=
nst struct path *path,
>  		stat->btime.tv_nsec =3D ei->i_crtime.tv_nsec;
>  	}
> =20
> +	if ((request_mask & STATX_PROJID) &&
> +	    ext4_has_feature_project(inode->i_sb)) {
> +		stat->result_mask |=3D STATX_PROJID;
> +		stat->projid =3D ei->i_projid;
> +	}

[Severity: Low]
Should this also check EXT4_INODE_SIZE(inode->i_sb) >
EXT4_GOOD_OLD_INODE_SIZE before reporting STATX_PROJID?

EXT4_IOC_SET_TUNE_SB_PARAM allows enabling EXT4_FEATURE_RO_COMPAT_PROJECT on
a 128-byte-inode filesystem, where __ext4_iget() forces EXT4_DEF_PROJID and
ext4_ioctl_setproject() returns -EOPNOTSUPP.  In that case statx() reports
STATX_PROJID even though project IDs cannot be stored or changed.

[ ... ]

> @@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, c=
onst struct path *path,
>  		stat->attributes |=3D STATX_ATTR_IMMUTABLE;
>  	if (flags & EXT4_NODUMP_FL)
>  		stat->attributes |=3D STATX_ATTR_NODUMP;
> +	if (flags & EXT4_PROJINHERIT_FL)
> +		stat->attributes |=3D STATX_ATTR_PROJINHERIT;

[Severity: Medium]
Can this report STATX_ATTR_PROJINHERIT on non-directory inodes?

Regular files created under a directory with EXT4_PROJINHERIT_FL before
commit 7ddf79a10395 ("ext4: only set project inherit bit for directory") can
still have EXT4_PROJINHERIT_FL set on disk, and __ext4_iget() loads i_flags
verbatim.

Unlike ext4_fileattr_get(), which masks FS_PROJINHERIT_FL on regular files,
statx() will report STATX_ATTR_PROJINHERIT on those inodes, and restoring it
via ext4_fileattr_set() fails with -EOPNOTSUPP.  Gating this on
S_ISDIR(inode->i_mode) would match ext4_mask_flags().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216105146.1375=
614-1-adilger@dilger.ca?part=3D2
