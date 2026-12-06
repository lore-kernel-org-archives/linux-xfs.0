Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564434;
	b=lSSY+AcYz5A//D5yP26KPN1ewLd9KE3yjbSNwsbuqqAOEtRpZg0p+FYqVzFp7NPSn6bO
	 FK4teTu/kozth4rQYwuDAZWCl3kGiuAvol7pOmt6oNjhcYM/qPE6M41jO2GYyx27RmhMZ
	 b2IsRDPnZIoX8eWbK4e+GAlgDxrG0mh1krYnkCey6MTRWHmcD+8o68pEsG848KS6WSDrx
	 Qjg21gaSaUHq2aFVlT0SEF0QOTjcoXyNXauT1S5Cu3wH5ULpA5RGmXefwvIpGNt6KpIXF
	 iGgYcmszWqkN6QnqKDInmZxGiRK6f/N5KUhKkQ7i8OeLwYRhyaQDdBLE4Qiq/Re2VSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
	b=dWP4dcMObjW6/MLs21+fk39o+YjU8pnDySdxSo8bivPwW8XZyXRBN2ah5J0NXnWWdlzE
	 8JCqBv2eMzoRe7Px1iUAD/m46pqiY18UZcIgZV19bRBoJLu1DM6RQgjxvllEp0oX6SRJN
	 3DvnJkjq+7nIWPwEWkSszzlZpGNMQ5DngTl9AVHVCO2QCWpHyGg2RLb5d6+K1DpjwL0VW
	 e0320dqJxrk71yWdmAwRKQ0KKFda5wfmoFOsqluDWJb8pR2iUiK/nH3rdnyxGgReN+m68
	 0MB6WEUjZ/ZgtmsMCPrQn8mGp+qLDu/7XVU8waYzr9vX1aRRqLt8hBu3yOOgYnKwdMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5UfAbjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC542606A324
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 13:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC542606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5UfAbjH
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso2924818a12.2
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 05:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564432; cv=none;
        d=google.com; s=arc-20260327;
        b=l60UHXf1mjmCJylEkKxXXIMfHOi4ZHAcPOY2oZV20su+an3eVug5Zvtkg8+4YfbcDg
         1U8omyT+3yHsg6lnkkFhmtmtPQDDggjj/cutusuVn/sGrmgb7pbDL6DJJqQo9GZBr/4c
         mx86+zMNMd7VvJtQCgUFeYbdExpmkK+uViSWKOrRBmU4VODIp3zbHMDM51hYMwUFA9Az
         liSZML0dz9P/IF2j51wS4c6wGRXgB601D2AgZSjysFjQHfLCO5YbxQ6Wrpm85a4tyylM
         jG4oY6aqAZZ//kRgSfHggKL9sJ+Narz8+uVhXgZx3pm/s5FnXcA1+RRfE1+Ji5BW+4G/
         1emg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        fh=lVopMMAEZOCB7WWfaRZqR71b7dnrGtzCnfWN1KMsgT8=;
        b=OdcuGAoduF8ynXkDkojXTRQBNzB8hjTE5RijFd7STa3mATSQCCI6AZlFMpWcoM2Xcx
         0+8vBx1Ad14Ps8nuGjFArfN1cP8Q2yZW44/bn/em4WQgqhEOnHraVV/K/Y94C3cbHZh5
         SbJP+z68kBE8F/Du4LXpF/ucDR9Y7+IDjC+1CR5rVow/ABbLZQwbEbjLLFCu1kvW5CRV
         YIQgOGR3xXZwMko6tlmWFUx7OTq5buQoEOkF93zznjAMYNNgzPnVvyqs6+cDxGcI81uc
         F87zIzdVgY5mMqabr6QhK+Q4UE86408Bkgqz+Z+PWF5cBbG4SkNlv9wsqQVB5Yt1ouE3
         PZIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564432; x=1797169232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=r5UfAbjHMYGsJK5a6+PpaAraZIkwBZ88kaBw0bnk78DLH5qNjFWKsLyX2l/HVtjrC3
         w9MmZXp2x/g3eZIHKbz2jtZlcCj7On/Ypx9X+V+d+zJK7QXVfVpOtgwib0CCQTm/aVBS
         axEGsNqlyZlNdsxEfjTH4xBwMRl0ehkriy8mJFWCknSurRWFWxSSSACWU87xpMR7LEGw
         dHAgEdPq+KYXVDrkkFX6NQpcK/PVJV03uTAjnmvgSPNpT3ACuRCkQxJ6U8rt13FgzuZu
         JHEq1NIN3jROdkXNxj6UVgMZn8iTsJjSJ342hP621YH9elXiwu8sPBUjCsqfSaB8BiVt
         pOhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564432; x=1797169232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqIiFYN06of2UV6bOc9XHu7fW8HostUmcsHyEcghIYs=;
        b=Zf02LaqQNCq3V6hWohnF0sB+z0hxqL/IlNM4EnoMIVnmiprAgV+HJUrKg2Rs5p9zjE
         xyn75uG0zk+a+bIoAym+Eu7wqx1AYM0ZwBoqJwcVp/4NH2whIc2GM4c1snZPNRBcMCZB
         mz9NlTyqg2TpA8rE7XM5Fctj/fqF9zFYMU6mm9d6EDcxWyKNLAA47gZkrhXKA84tng7E
         ur77eNYLZHxwNK+48GXCY1nMRmx/rx4NS6J54ycRpnwZW8bU5btDwP/+ikh/pYNyZP07
         AtEGjPvl3xTEPK2pSzVOT7BLpQTM3gbuQGGDlu3uh1JNPmZccX/VS9vg5zn7iCEBiswp
         tdug==
X-Forwarded-Encrypted: i=1; AL+hErFOe04+d47mb4qzvjJs1CKyQwkseSXZdx/niRLiUtqDFiQxgurWNOZmsJD9ovjj9LyHu/AxZQQqCtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFscoE3KFJRvR0FTpfLWXiFZQ6wk53FTY0jsDUJBfFRSNKa6JZ2
	fPnQelDBdgF8w6+4F4GVuLlx5IyDmG7GlzTb0gqlWx0J+jR7+8mmSL7rX1zSrecwlFd//mPXXJO
	mfTfDNb1JxHE3Eh+2ez9cUWB7SpSPaQk=
X-Gm-Gg: AZFdTZe+Ujg9GkyW+8u1S266AAB2qSyPrPtuX78TsZLzLyS6lKqh2iTNGqw8R7Bb+rH
	yIeV511R2ewqJuAUAecFYYhTjOOSOliuI9YyFWCe9sSb42DkIPY1XtgldFymMp84CBL0aFzw1Gk
	K01fEB2D8Cd9yrXbBFaVB4HwrRa2itq12lMFJX2Y8DvTmNGJkj5VBTfyCGrKmKw2nqimEwDd6x7
	Lr0JxgeiYa1SQrj2Gklmn72JGoA8ZfEoApNKbjXv6OyU/t/wNbHv/ptat3mzGlrdq5H5NTIU76g
	sy+t9zLVZZwvJlLvfhAmcCsyco4vkoxwmTJj4FgdNebsJ2dML7URpCGJxZbRVoOL4zGgPclZKOK
	QZyJ1P5UGtVl9DpaQ3FTqJHTiP3x/3hN5Fq3iuYoEyKpSiiQIK1PBXm7u4FDdLWAeVmQKDQ==
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr4606244a12.38.1796564431653; Sun, 06 Dec 2026
 05:40:31 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-7-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:40:20 +0100
X-Gm-Features: Aa3M54ogDOtkmMr4lnfbcFNx_i-9ntLRQXyuw17fR8o56BNrH6LO6peENQbHy-Y
Message-ID: <CAOQ4uxg00KrZjvDTOiA16treyPU2cqGVERD10+fOj8TJzcgFQA@mail.gmail.com>
Subject: Re: [PATCH v5 06/12] fs: add UAPI implementation of xflags masks to
 fileattr API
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add fa_xflags_rw_mask and fa_xflags_ro_mask to struct file_attr, both
> __u64 to match fa_xflags' size, and bump FILE_ATTR_SIZE_LATEST to
> FILE_ATTR_SIZE_VER1.
>
> Add FSX_FILEATTR_MASK macro to define VER1+ xflags, even though we have
> none yet, since it makes the code clearer.
>
> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use masks,
> otherwise normal FS_IOC_FSSETXATTR semantics are used.
>
> Without AT_FILEATTR_MASKS:
> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip new
>   xflags added in or after VER1, so older programs doing RMW don't pass
>   them back on SET;
> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input as
>   necessary for masks filesystems or do normal RMW for non-masks
>   filesystems.
>
> With AT_FILEATTR_MASKS:
> - on GET: if the filesystem supports masks, they will be filled,
>   otherwise they will be zero, either way return the full struct;
> - on SET: convert the input as necessary for non-masks filesystems or
>   pass the input directly to the filesystem if it supports masks; if the
>   rw_mask is 0, reject it with -EINVAL; also reject with -EINVAL if a
>   value xflag is in fa_xflags_rw_mask and it's cleared in fa_xflags, but
>   the value field is non-zero.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c             | 104 ++++++++++++++++++++++++++++++-------
>  include/linux/fileattr.h   |   9 +++-
>  include/uapi/linux/fcntl.h |   6 +++
>  include/uapi/linux/fs.h    |  31 ++++++++++-
>  4 files changed, 127 insertions(+), 23 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 2cc06b5117f8..8b9785447e72 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -116,10 +116,10 @@ int vfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>                 return error;
>
>         if (fa->has_masks) {
> -               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> -               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_xflags_rw_mask &=3D FSX_FILEATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FILEATTR_MASK;
>         }
> -       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +       fa->fsx_xflags &=3D FSX_FILEATTR_MASK;
>
>         return 0;
>  }
> @@ -128,10 +128,13 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FSX_FSXATTR_MASK;
> -
>         memset(fattr, 0, sizeof(struct file_attr));
> -       fattr->fa_xflags =3D fa->fsx_xflags & mask;
> +       /* Pass the masks to userspace if underlying fs uses them. */
> +       if (fa->has_masks) {
> +               fattr->fa_xflags_rw_mask =3D fa->fsx_xflags_rw_mask;
> +               fattr->fa_xflags_ro_mask =3D fa->fsx_xflags_ro_mask;
> +       }
> +       fattr->fa_xflags =3D fa->fsx_xflags;
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> @@ -167,15 +170,50 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FSX_FSXATTR_MASK;
> +       bool use_masks =3D fa->use_masks && fa->has_masks;
> +       u64 mask =3D use_masks ? FSX_FILEATTR_MASK : FSX_FSXATTR_MASK;
> +       u64 rw_user_mask =3D fattr->fa_xflags_rw_mask;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
> -       fa->fsx_extsize =3D fattr->fa_extsize;
> -       fa->fsx_projid =3D fattr->fa_projid;
> -       fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       if (!use_masks) {
> +               fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_M=
ASK);
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +               fa->fsx_projid =3D fattr->fa_projid;
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +               return 0;
> +       }
> +
> +       if (rw_user_mask & ~FSX_FILEATTR_MASK)
> +               return -EINVAL;
> +
> +       /*
> +        * Pass xflags clamped to the rw_mask, so the rest of the code ca=
n
> +        * assume that if a flag is not in fsx_xflags, it isn't being cha=
nged.
> +        */
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & rw_user_mask);
> +       fa->fsx_xflags_rw_mask =3D rw_user_mask;
> +
> +       /*
> +        * For value attributes, clearing the xflag bit in fa_xflags whil=
e
> +        * selecting it in rw_mask requires the field value to be 0, to p=
revent
> +        * accidental resets.
> +        */
> +       if (fa->fsx_xflags & FSX_EXTSIZE_MASK)
> +               fa->fsx_extsize =3D fattr->fa_extsize;
> +       else if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> +                fattr->fa_extsize)

nit: this line break seems unneeded and break the flow
FS_XFLAG_COWEXTSIZE doesn't do it

> +               return -EINVAL;
> +       else
> +               fa->fsx_extsize =3D 0;
> +
> +       if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
> +               fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> +       else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowext=
size)
> +               return -EINVAL;
> +       else
> +               fa->fsx_cowextsize =3D 0;
>
>         return 0;
>  }
> @@ -377,7 +415,7 @@ static int fileattr_set_prepare(struct inode *inode,
>                               struct file_kattr *fa)
>  {
>         u32 rw_user_mask =3D fa->has_masks ?
> -                          fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
> +                          fa->fsx_xflags_rw_mask : FSX_FILEATTR_MASK;
>         u32 changed =3D 0;
>         int err;
>
> @@ -593,7 +631,8 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -602,7 +641,10 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
> @@ -627,6 +669,17 @@ SYSCALL_DEFINE5(file_getattr, int, dfd, const char _=
_user *, filename,
>                 return error;
>
>         fileattr_to_file_attr(&fa, &fattr);
> +       /*
> +        * Caller doesn't know about masks, so it also doesn't know about
> +        * xflags added in or after VER1.
> +        * Zero out the masks and strip VER1+ xflags.
> +        */
> +       if (!(at_flags & AT_FILEATTR_MASKS)) {
> +               fattr.fa_xflags &=3D FSX_FSXATTR_MASK;
> +               fattr.fa_xflags_rw_mask =3D 0;
> +               fattr.fa_xflags_ro_mask =3D 0;
> +       }
> +
>         error =3D copy_struct_to_user(ufattr, usize, &fattr,
>                                     sizeof(struct file_attr), NULL);
>
> @@ -646,7 +699,8 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         BUILD_BUG_ON(sizeof(struct file_attr) < FILE_ATTR_SIZE_VER0);
>         BUILD_BUG_ON(sizeof(struct file_attr) !=3D FILE_ATTR_SIZE_LATEST)=
;
>
> -       if ((at_flags & ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH)) !=3D 0)
> +       if ((at_flags &
> +            ~(AT_SYMLINK_NOFOLLOW | AT_EMPTY_PATH | AT_FILEATTR_MASKS)) =
!=3D 0)
>                 return -EINVAL;
>
>         if (!(at_flags & AT_SYMLINK_NOFOLLOW))
> @@ -655,7 +709,10 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>         if (usize > PAGE_SIZE)
>                 return -E2BIG;
>
> -       if (usize < FILE_ATTR_SIZE_VER0)
> +       if (usize !=3D FILE_ATTR_SIZE_VER0 && usize < FILE_ATTR_SIZE_VER1=
)
> +               return -EINVAL;
> +
> +       if ((at_flags & AT_FILEATTR_MASKS) && usize < FILE_ATTR_SIZE_VER1=
)
>                 return -EINVAL;
>
>         error =3D copy_struct_from_user(&fattr, sizeof(struct file_attr),=
 ufattr,
> @@ -663,9 +720,9 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char __=
user *, filename,
>         if (error)
>                 return error;
>
> -       error =3D file_attr_to_fileattr(&fattr, &fa);
> -       if (error)
> -               return error;
> +       if (!(at_flags & AT_FILEATTR_MASKS) &&
> +           (fattr.fa_xflags_rw_mask || fattr.fa_xflags_ro_mask))
> +               return -EINVAL;
>
>         CLASS(filename_maybe_null, name)(filename, at_flags);
>         if (!name && dfd >=3D 0) {
> @@ -682,6 +739,15 @@ SYSCALL_DEFINE5(file_setattr, int, dfd, const char _=
_user *, filename,
>                         return error;
>         }
>
> +       if (at_flags & AT_FILEATTR_MASKS) {
> +               fa.has_masks =3D true;
> +               fa.use_masks =3D true;
> +       }
> +
> +       error =3D file_attr_to_fileattr(&fattr, &fa);
> +       if (error)
> +               return error;
> +

What is the reason to move this call after the path lookup?
It changes the user visible error for invalid input, e.g. invalid
fa_xflags on a non-existing path now returns ENOENT instead of EINVAL.

I see no reason to do it and it is inconsistent with the get syscall.

With those monir comments fixed you may add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
