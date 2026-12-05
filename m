Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506327;
	b=QKL8dl74f0IaB+CCsiYeJ9OcewOv++PZLP2oQKxR7tT9+93qC+K4ctGsrJXWt1vR1uUL
	 p0Ug2NwzQ+LwdUEN9wZcNnDCBQ/Z4t+tT9I17APtoWvo8I2BkWvICod9On4AysxCjpaxd
	 qa4BuX1YA2mSiwADKnX++3Cj2ZgHkcAjewZd3b7cuP9IxL7fYx27gUM+zEVd5wPRORWtE
	 1E/6Za4RzTaBfJzZL0ePsvkQhqWb+ifUGUqs3iyKaTP5dfgnIvfk22Rf155VDNvcZi0Fj
	 vMN3BrJpiG1J4Rjux9nJpNzgSV7B+/SbNNN/esn5STsOAjMEyIA5FyLKEK3ZY3wE19w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
	b=03ILmaxUzle/TEhkmT1mWaXQ0oouxYojjlF3XTOIlIpB4TbWZnHvsBo10qbXjLarmn5E
	 ZUcejZ5q7LXYerVwko/AxF4/1mzEMrCra4jpnHBExkB3HexHMKoA3xXLZFRNeQAg6sZCs
	 v6iZzK3A3oJnzw5P9H0KyuaMX6T/WKoBgg+oAiZWAoUiurlzZiD6fNPDM1nxgkS4Z9k26
	 pxj7ujjp12yW89n6ZxiSDvDE3RUd87u7I9xfg9bSux7zwwqZs7yhqGFGgO2gejLq5f8Sv
	 CLWtGClAXg8bEiLehFqLbqnux23QotEMiihvE+uv7kghei6WDmSQ10njN8nBPviz9XA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82888606A337
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82888606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so2553495a12.0
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 13:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506325; cv=none;
        d=google.com; s=arc-20260327;
        b=pIXZkNgAQss+ikygscQrZsEjCUQ6WqEyb3nYF8L9h3cNuTt/nw2uXzvlHp/jrIeXeT
         tmLaptKyXiu8Fim0Z2o5esl5Z1DLtRb0vnw6na9ggmXoG6ODOgndld8dq6TSLnQLm6H7
         pRZLECAwW+Xgx3Da5EnECiNrkD6wX9bzS3B75vDU/2Zc/WacblPdEx3p08X25rRY+788
         pNBTRbqyJTB5K5H3DNtbxq2zK8k1yTewqI43PHAk2NnJBfin9YL4e1n4xPnaLcreTbVk
         2WVCG4+Y+snWEf0TgZuv3Y85T7DzFBrN4JbuYN5eyWrPkYMqUB9FZ9EaGfna6iiKuKQY
         Giig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        fh=9J3aYoLC+qQoxBW5jvk27kLAulsXlXgPVSgsYavDw4Q=;
        b=KKmuJ6KW+J9Qoc9p98esUa2exuvxkuqKcxRW3DCRGz+jqJocsMbhWDa0U5Fy15Od3e
         eGObfbkOaFx8ZABd1WN1IkriU49gLHpcnuK0VkDMB5f3GzrD7dFbMaz78pWhWNXOYXzo
         Yg8hjhsG2+LnKjYDMBitE9TvC46yPi+hLTmojYi8JCRb1iVjpY7XnLDoGeQxZ/ekz/H0
         Sc7YsHJ7e1rLfI0wzwMzgY62lAUvH1tx2t+pkxYyEUFkpQSvwnbHQedFZs/UZyxNKuPP
         wkTCDE3cwlaHM+hQjHrzlEIcvMAtPVAg9SeX+2BigxiVzIUIicD3eCmH+IYwnW4W3LGS
         I5jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506325; x=1797111125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=WDlL3JVYJP9yprNV8Jw9wXCrf4BxJYj704XyPbk1ov8cDPkL50qPXW39b6JSTeUXxN
         ukjqrRDOa4RLxEfViE1Di8aE+BwJVsrHNP2Ar5E8u7PoaJ59pfc3jB8VQaCtiLCD/qpz
         nsn3QV8G1/kVopTTsNhrP+G0mTwEydfGQTtwatZ4NnpiBZhl1OIuoNtjOGLtp6JP5KON
         qCD+eA7pLcI5rCfN4Y3Qq2wlRSDxFi3TLtVEPBTbznCzd4tXRuj1/XeXaW4sX2WQH+hV
         ImVCHreC2EeWjNKdKi1Bz77Cc7FnlO2PKcCGacyHviDLvXn+Q9+Oa+FbZdm1f7BjbJUn
         fz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506325; x=1797111125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=n18Z8zKFPaHv6/8S4RLOD/IJD3TUnkdQwVEI6304IPDEiSccuHd1xm1xS1w/gjkeN2
         4mZULIkPF4CTn/Kt7uHeDXsTbesBhRhhxllDgN8OAPr5D9+mhWEq8bqUnVHZVBJW7N8Q
         Ov14d/fSQnqs5hte4crg6Cgy23TXY7qOJMzW1FiNK7tdvnRgFCsQ0dqvgnA8OO7ddrlH
         1SPhDUeEXKCN8hkDOfdXenkIRtC7jAfeQppOUjPwu4KHRRTFXY9Bv9Onv60gB0oVRnUv
         VfimQwneqXGAERn7O+YNTV0jxvPMX8Gi7SpclYy4msCxn41b4xjwwLvLSfXOVcgzrKkr
         rGnA==
X-Forwarded-Encrypted: i=1; AL+hErEEHX2tNHY9WWwtwIS5vk5KZPR9j4btA3BMPAgNG6V0L+WWTG4O8QOQn/PGgm0JbRsU9CXIXvkvPXc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgXHOg0QDyO1/PqOEjWtCMET96yhna6xldgZBVFqJoESDcsnpF
	RdJhUQW0zDvio10Gw53XcmjNFZW3UmJc3MHe/IGN3TOTBKrv7b6ZTPQRhnpnr9Ml4KiK0fRV+kX
	IpFeRCbU/CrRqAFlgUAbQb2WGOgkmJK0=
X-Gm-Gg: AZFdTZcePi+5GN713eE02OlMhIqzwhVxTDahm92iQOXvfQP+C4UszC645kA/xCVjGoQ
	vGqPC2X43CQs75CPK+rLAfdJ3thICLhq2Wo3nBGfMKtULrJspZUP92Whjw941sZnggMCDsjfskg
	Xuj1+/Hzpr9hnjZM6yd2qBAgCKmOtNloPTZ50ICNNXBJPZiAqM4e77TJwrm6Ek6Vz8JPyNxNMBI
	A063ijNfU/S+H5rTTZnSTr6f3Oa9fR50UOuDixc5JnGYchBapMLT3ZqTnn5x0mqInygvCUkV7LT
	90CvMsluJtXO+SK941duCYeR34xCcdSi3A15ix0cvhlFApsHVwONkCATVlVGvyPjBw3XmMi21oL
	fhwxaLymfegJQxXimxIFFJZzDOVrsr5lfA7nJ2xZ91yKymMhCKhGkdSXy/nyl3VfgvKMOPbmPvl
	eD/gogLGb22jI3ajs=
X-Received: by 2002:a05:6402:2488:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6bcc192c281mr3552454a12.20.1796506324754; Sat, 05 Dec 2026
 13:32:04 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-11-koray.fra@gmail.com>
 <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
In-Reply-To: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:31:53 +0100
X-Gm-Features: Aa3M54qoJJRt8T2vGYbfmUUqylYVqMGBprPCoYYP0NjcnnSlXQfCr_PxbMVb834
Message-ID: <CAOQ4uxizqz_7VeveQ84=GFEKsP8uR_3wY+udA7L4fu1n_p6z8w@mail.gmail.com>
Subject: Re: [PATCH v5 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:25=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> > xflags instead of FS_*_FL flags.
> >
> > Add macros for NTFS specific RW and RO xflags.
> >
> > Add fileattr_fsx_ok() helper to let filesystems that support xflags
> > check for unsupported xflags and value fields being passed.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>
> This is nice :)
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> > ---
> >
> > The robot suggested the _ok suffix and it works very well IMO.
> >
> >
> >  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
> >  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
> >  2 files changed, 56 insertions(+), 22 deletions(-)
> >
> > diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> > index 7882e256133e..68e66e7912ca 100644
> > --- a/fs/ntfs/file.c
> > +++ b/fs/ntfs/file.c
> > @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fil=
e *filp)
> >         return 0;
> >  }
> >
> > +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> > +                       FS_XFLAG_CASEFOLD)
> > +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> > +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> > +
> >  /*
> >   * ntfs_fileattr_get - inode_operations::fileattr_get
> >   * @dentry: dentry to report the flags of
> > @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 flags =3D 0;
> > +       u32 xflags =3D 0;
> >
> >         if (NVolShutdown(ni->vol))
> >                 return -EIO;
> >
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               flags |=3D FS_COMPR_FL;
> > +               xflags |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               flags |=3D FS_ENCRYPT_FL;
> > +               xflags |=3D FS_XFLAG_ENCRYPT;
> >         if (vi->i_flags & S_IMMUTABLE)
> > -               flags |=3D FS_IMMUTABLE_FL;
> > +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >         if (vi->i_flags & S_APPEND)
> > -               flags |=3D FS_APPEND_FL;
> > +               xflags |=3D FS_XFLAG_APPEND;
> >         if (vi->i_flags & S_NOATIME)
> > -               flags |=3D FS_NOATIME_FL;
> > +               xflags |=3D FS_XFLAG_NOATIME;
> >         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> > -               flags |=3D FS_NODUMP_FL;
> > +               xflags |=3D FS_XFLAG_NODUMP;
> >         if (!NVolCaseSensitive(ni->vol))
> > -               flags |=3D FS_CASEFOLD_FL;
> > +               xflags |=3D FS_XFLAG_CASEFOLD;
> >
> > -       fileattr_fill_flags(fa, flags);
> > +       fileattr_fill_xflags(fa, xflags);
> >         return 0;
> >  }
> >
> > @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> > -                     FS_NOATIME_FL;
> > +       u32 allowed =3D NTFS_RW_XFLAGS;
> >         u32 readonly =3D 0;
> >         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >         unsigned int new_fl =3D 0;
> > @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >         if (err)
> >                 return err;
> >
> > -       if (fileattr_has_fsx(fa))
> > +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> >                 return -EOPNOTSUPP;
> >
> >         /* chattr passes the unchanged read-only flags back to us too. =
*/
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               readonly |=3D FS_COMPR_FL;
> > +               readonly |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               readonly |=3D FS_ENCRYPT_FL;
> > +               readonly |=3D FS_XFLAG_ENCRYPT;
> >         if (fa->flags_valid &&
> > -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> > +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT)))
> >                 return -EOPNOTSUPP;
> >         allowed |=3D readonly;
> >
> >         /* Case folding is a read-only, mount-wide property. */
> >         if (!NVolCaseSensitive(ni->vol))
> > -               allowed |=3D FS_CASEFOLD_FL;
> > -       if (fa->flags & ~allowed)
> > +               allowed |=3D FS_XFLAG_CASEFOLD;
> > +       if (fa->fsx_xflags & ~allowed)
> >                 return -EOPNOTSUPP;
> >
> >         forced_immutable =3D ntfs_is_forced_immutable(vi);
> > -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> > +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> >                 return -EPERM;
> >
> > -       if (fa->flags & FS_IMMUTABLE_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >                 new_fl |=3D S_IMMUTABLE;
> >                 /* Do not persist an immutable bit derived from the mou=
nt. */
> >                 if (!forced_immutable ||
> >                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> >                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >         }
> > -       if (fa->flags & FS_APPEND_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> >                 new_fl |=3D S_APPEND;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >         }
> > -       if (fa->flags & FS_NODUMP_FL)
> > +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> > -       if (fa->flags & FS_NOATIME_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >                 new_fl |=3D S_NOATIME;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >         }
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 4779aaf81b9f..d62b1cafea84 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa=
, struct fsxattr __user *ufa
> >  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> >  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> >
> > +/**
> > + * fileattr_fsx_ok - check if fileattr flags and values are supported
> > + * @fa:                pointer to the input request
> > + * @supported: bitmask of supported FS_XFLAG_* xflags
> > + *
> > + * Used in ->fileattr_set() by filesystems that support setting xflags=
 but do
> > + * not support masks.
> > + *
> > + * Return: false if @fa contains xflags not present in @supported or i=
f any
> > + * value field is non-zero while its xflag is not in @supported, true
> > + * otherwise.
> > + */
> > +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> > +                                  const u32 supported)
> > +{
> > +       if (fa->fsx_xflags & ~supported)
> > +               return false;
> > +
> > +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> > +               return false;
> > +
> > +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> > +               return false;
> > +
> > +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> > +               return false;
> > +
> > +       return true;
> > +}
> > +
> >  /**
> >   * fileattr_has_fsx - check for extended flags/attributes
> >   * @fa:                fileattr pointer
> > --

One more small improvement:
Please use fileattr_fsx_ok() for fileattr_has_fsx() to get rid of it's
awkwardness:

and also add that same "used by whom" part to its Kernel doc:

* Used in ->fileattr_set() by filesystems that do not support setting xflag=
s
* which are not converted by vfs to FS_*_FL flags.

static inline bool fileattr_has_fsx(const struct file_kattr *fa)
{
        return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
}

Thanks,
Amir.
