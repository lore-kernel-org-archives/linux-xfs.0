Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796563348;
	b=Fpt4SInLu3JhOLN9uNjsotet6Ca9LpGDDIlJetTUlEuy2yIwFmQtEhExBmG6DmozxIu4
	 64wuC9jQ3CQ0sT0dTtg9kfixSVxmgdUrEn6ApB1yTY8bVSxtdMn0yTFCd5pjpYMXuACch
	 pVP9yz8Js0I9hbWM1hTSvZqIWR9U6iropBSsiC3+Y94TyWqqa1Yw9DOw24P00gQpY3MbM
	 Cf1bz4Gz+n0Nc2x9uQJGQ6hbyibWDZbION5j9DwtHQvIyl7Rd/chepsEs+M1M7cFY4NBZ
	 3C7DiMSCanTlYZsgtFjTy9w6iXYvtM0oEsTP9K0fE9jgz83sG1cpvZt5dt/TFB8AazQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
	b=pQ87MmK3UV1lG5xw2WxZhmjn8nNhRBAwlv0UFNF+ejEyEyVcHt0joqzbzKBN8Jld97uQ
	 USnzg31zUD9a9gQxdsbaAd1Lx3MiZUgw2VbydOR2zcMOwKXxtPtM7xSa0OgcJ2FM06jZl
	 NYceSu+1AIlzVrndWoKU/on/XfLAmE00YNiSqNPH6zmPPYm1xb7XkWQzA0ZDuUDf8XK8G
	 4jhoJhmywlR+3aDprCU2bZz/lD0/It7h7KG9oseuPieLSlz/frFakYCK34CFnIAEaWRud
	 soyI693oW2aziTwazoaI3zl8gHQNXerCQdDC51FxqBcP7SCNGO9KAeJ+VZ0uEe7g3+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjCQhL;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A185F606A330
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 13:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A185F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjCQhL
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3427737a12.2
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 05:22:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796563346; cv=none;
        d=google.com; s=arc-20260327;
        b=MQsKhsDEdL0vbbk1J+ko5v5wrR7ZkVlGWKI1Z88D+duUBYelBuACbUoNy6MxBIiV0Z
         aZL292Q1Xsp0HVWmLcCcwMwO+vdrUY27eM2Jjm9ymC0AM09JCr6MQENoD76DhoFnQT8G
         kJQmzU2nfBGQg8kg6RpO5gK7E9RsR/62S1RLyobwxsYLc6PIeNouhjnCq7oG1cJPFueF
         MqPiOnsmRsuRjBcrMU281RpdmbQQGvnScMtQcMFLbx/3tnbAc+eMg7k11DGI8Fkrr9Lr
         0ojWzSep8O63CHfuKtlQrC3gMUW1tGHIYH6fLsXFbq+H8BbSIOKeW+QVKjMNd3n6LyDC
         Hnkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
        fh=iOY9ounkz7OvD9YCB5aNPfJUWvAL8Uj9mQx/z4uLC+0=;
        b=Zkk3CVuBPwhgNH9vJKwnUd8DOSOdQ39rU2pdpJXBw/ymasLGX3Hw0s8rdhshUq2nGi
         j2vByDgVsxPEfqa7WDKrC6C/0H/PMjiEdUFH7603yonP3DE5cVQXd6Uricbz7Dqmlm8r
         +F4WZoUDDkKEKTPC5zwXEZgQNmBRLFOdFxFLb75hGm250bgtPhfL1bxZaRB6imnoRLzb
         yrBrLT+IjnABP8l7T6Gy0q8an2/jmj8f1voJ2aoMbOWmk0KJZHBJCISLiX7BogTm6Qgf
         56vzLfNinu7m5qatdtkYJ7jQNJMDTXFweYr+Un5PjumygUmtbmvcLGrtptoNiUvP1UcB
         9KWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563346; x=1797168146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
        b=nlDjCQhLczoO+rC1V5KH0I9VsNIvgiCjoLKLwYEHFUwFfHOUFUYwtT7YjNGHdeNoZz
         HBnrszSypvrawMkP2v921mxGqK4V/i+TI3oy6t4F3h9X/LVWtEFF97uPNQJVAeTqzVCt
         0McqTJTfjrX/pathshpUIieL3sFREvJlnYl+fT7/CB0SmRqZRJFvUxT6QcRZkfK+BEx8
         t7ZaMS/9ymMRQl0a4TQxPk/MGa7VApL8YRdUfaSjUzYZl4bIz+zxEFYlkAoqWmpc0FQy
         nDa6q1kQ6NZhuRboI00NtMK/CHIl50rJAd88qZltmuQ0Oy++lcecJ0YNmysBhQupdCkr
         wt/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563346; x=1797168146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GxKyt+3fHMBKGzlPICUMsOyJZ8pZV/M3+bIov3z638=;
        b=naFOvS177tlqIN/glx1l4DlekRp5SM6n9WfTOH9cCwNNAnkxD6M0KBQCHezdjJg7tu
         OWC/cQ/YxoeY1F84QM293c1CXVtQPDZjFHjilwxtx33IEmEYzbGNm3dbMhhuXcZY81qS
         YhOxJlDoXNQFfUIC0in5HGsFKreb/21Ooe+foxWUdQE2Y1skicaj4wvZQuKkbqBTGQ2p
         suqMQwsCDpvWQMISE+4hmbsZL/ipqDaAMTN7lmU1Pr7qqHOwwnxq8zbbuRydhS0dFvNv
         BeMhMAO//QZniMMCgn3d5nBVgLqZranT+/5tsu/rhrApqbkvmOGUI4a8GwKPD5U4JxqC
         ZHLw==
X-Forwarded-Encrypted: i=1; AL+hErFtcqzLIy5ffJGOnpBwB5tTHVA7Ed5BYsWersPI0zPH+XCTNvH+ppUk3LbBunZyu5zijUMXccEBp0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr2C8k9oVbpylAWUbEHQ3GbuYeSmKZCgZD88CQB1O10MfzhRLS
	SbFPe/r4QbE/EYFF/aYf8fgbsjESKAHsfOCHH8G1mndtjpMJpJru53hbqIyw+Oz99pNUtJOQ7sz
	EtTtbrwzIOQTZNWjYY7XHr2dDAgAxwAE=
X-Gm-Gg: AZFdTZczGSD627RqY5TSAWv+rkzySQo5zGpgwYtocylZeHroSbggXuT+TnW99duPDUR
	Dfd7MSRLlc9BnVKW5vI6kD+kogMO+rA2HGmYdfbjd643EdPN0fAkIvZn0RQvWeTjO4rGUkXj8vO
	imDSFsuvIkwkt5Y0NYOUJozibK+bkdJevOs4YkF2xIVOyhlR9VZaFTXvH9+Kt/blkxCvM87L4sz
	wC5GzxSbbKme1ev9hCyJbDGuNE0Um9zgSPqwpSQe0F5hwcY+hEl1VszuRoWRqnsYKKywkDQqgHf
	6M7E4LecJrtgmEs9QF4HJgH4ckeMqXTE/EmkEgCbwxH8DIpqkwJ6dQFZxzf6hotokUzxN1USuoA
	pqndKJjlah9+djKFNEUzSP1CLvgDMxp5pMbSF2UnlVLM1fcpnCNKGj59ne/xB+F7Kkue0Bg==
X-Received: by 2002:a05:6402:5111:b0:6bc:4863:570f with SMTP id
 4fb4d7f45d1cf-6bcc1641c61mr5294154a12.11.1796563345881; Sun, 06 Dec 2026
 05:22:25 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:22:13 +0100
X-Gm-Features: Aa3M54rDkc7zsnxz01cFVm77ZdrSh9XYCTgHtfd_vqUwP6fgEzEeNhAmaG0amk4
Message-ID: <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>

fs: add initial implementation of xflags masks to fileattr API

"initial implementation" is too vague, this patch implements
the vfs parts of the fileattr mask api so just say so

> Add read-write and read-only masks to the fileattr API to let

to the vfs fileattr API, to avoid ambiguity

> filesystems advertise their support for specific xflags, like
> statx.stx_attributes_mask, and to let userspace specify only which
> xflags it wants to change without needing a RMW cycle.
>
> The masks have the following semantics:
> - read-write mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace:   specify which xflags it wants to modify
> - read-only mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace:   ignored
>
> And they should be filled according to the following:
> - GET:
>   each filesystem that wants to implement this new API fills the masks
>   according to its supported read-write and read-only xflags,
>   then:
>   * for boolean xflags: it fills fsx_xflags with the current on-disk valu=
e;
>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
>     xflag value in the struct field;
> - SET:
>   userspace fills the rw_mask with the bits of the xflags it wants to
>   change, then:
>   * for boolean xflags: it provides the xflag value as a bit in fsx_xflag=
s;
>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
>     provides the value in the struct field; if the xflag bit is set to 0
>     instead and the value is 0, this informs the kernel to unset/clear
>     that value (if the value field is non-zero it should get rejected
>     with -EINVAL).
>
> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
> selectors to struct file_kattr, so we can know when a user of this API
> (userspace or filesystem) supports them.
>
> To eventually make both non-masks and masks programs interact correctly
> with both non-masks and masks filesystems, add:
> - fileattr_set_{from,to}_masks(): convert between non-masks
>   read-modify-write API and masks API;
> - fileattr_set_convert(): handles calling the above helpers as needed,
>   then calls fileattr_set_preserve() if neither userspace nor filesystem
>   has masks.
>
> Note that this is only the initial internal VFS implementation: it

Drop "initial"

> doesn't include any changes to UAPI yet, nor does it include
> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> project ID using masks.

odd remark - user cannot set anything with masks yet.

>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 197 +++++++++++++++++++++++++++++++++++++--
>  include/linux/fileattr.h |   6 ++
>  2 files changed, 197 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index c1a0272f1a83..2cc06b5117f8 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 flags_to_xflags(u32 flags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_flags(&tmp, flags);
> +       return tmp.fsx_xflags;
> +}
> +
>  static u32 xflags_to_flags(u32 xflags)
>  {
>         struct file_kattr tmp =3D {};
> @@ -103,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>         if (error)
>                 return error;
>
> -       return inode->i_op->fileattr_get(dentry, fa);
> +       error =3D inode->i_op->fileattr_get(dentry, fa);
> +       if (error)
> +               return error;
> +
> +       if (fa->has_masks) {
> +               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
> +               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
> +       }
> +       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
> +
> +       return 0;
>  }
>  EXPORT_SYMBOL(vfs_fileattr_get);
>
> @@ -189,16 +207,165 @@ static void fileattr_set_preserve(struct file_katt=
r *fa,
>         if (fa->flags_valid) {
>                 /* FS_IOC_SETFLAGS */
>                 fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
>                 fa->fsx_extsize =3D old_ma->fsx_extsize;
>                 fa->fsx_nextents =3D old_ma->fsx_nextents;
>                 fa->fsx_projid =3D old_ma->fsx_projid;
>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>         } else {
> -               /* FS_IOC_FSSETXATTR or file_setattr */
> +               /* FS_IOC_FSSETXATTR or file_setattr without masks */
>                 fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>         }
>  }
>
> +/*
> + * Convert FSSETXATTR input format without masks, coming from userspace,=
 to
> + * input format with masks, for filesystems that already support masks.
> + */
> +static int fileattr_set_to_masks(struct file_kattr *fa,
> +                                const struct file_kattr *old_ma)
> +{
> +       u32 changed =3D 0;
> +       u32 new_rw_mask =3D 0;
> +       u32 new_xflags =3D 0;
> +
> +       if (fa->flags_valid) {
> +               /*
> +                * Assume that if the filesystem supports masks it suppor=
ts its
> +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> +                */
> +               changed =3D fa->flags ^ old_ma->flags;
> +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> +                       return -EOPNOTSUPP;
> +
> +               changed =3D flags_to_xflags(changed);
> +       } else { /* if (fa->fsx_valid) */
> +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +       }
> +
> +       new_xflags =3D fa->fsx_xflags;
> +
> +       new_rw_mask =3D changed;
> +
> +       if (fa->fsx_valid) {
> +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> +                       new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
> +
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> +                       return -EOPNOTSUPP;
> +
> +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> +       }
> +
> +       /* Make sure we're only setting the wanted bits. */
> +       new_xflags &=3D new_rw_mask;
> +
> +       /* Mask aware filesystems shouldn't use fa->flags, but just to be=
 sure. */
> +       fa->flags =3D xflags_to_flags(new_xflags);
> +
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
> +       fa->has_masks =3D true;
> +       fa->use_masks =3D true;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Convert input format with masks, coming from userspace, to FSSETXATTR=
 input
> + * format without masks, for filesystems that don't support masks yet.
> + */
> +static int fileattr_set_from_masks(struct file_kattr *fa,
> +                                  const struct file_kattr *old_ma)
> +{
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       u32 new_xflags =3D fa->fsx_xflags;
> +       u32 new_flags =3D 0;
> +
> +       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
> +               return -EOPNOTSUPP;

FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK is open coded 3 times in this patch.
Please define FSX_FSXATTR_SET_MASK here and add FS_XFLAG_PROJID to it
in the PROJID patch.

> +
> +       /* Do RMW. */
> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
> +
> +       /* RMW filesystems only expect writable fsxattr xflags. */
> +       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +
> +       new_flags =3D xflags_to_flags(new_xflags);
> +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +
> +       /* User didn't turn on any flag for extsize. */
> +       if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
> +               if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
> +                   !(new_xflags & FSX_EXTSIZE_MASK)) {
> +                       /*
> +                        * If the user wants to clear one of them and nei=
ther
> +                        * is set after the RMW above, clear fsx_extsize.
> +                        */
> +                       fa->fsx_extsize =3D 0;
> +               } else {
> +                       /*
> +                        * If the user doesn't want to clear either of th=
em OR
> +                        * the other flag is still set after RMW, preserv=
e the
> +                        * old value.
> +                        */
> +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               }
> +       }
> +
> +       fa->fsx_projid =3D old_ma->fsx_projid;
> +
> +       if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
> +               fa->fsx_cowextsize =3D 0;
> +
> +       fa->flags =3D new_flags;
> +       fa->fsx_xflags =3D new_xflags;
> +       fa->fsx_xflags_rw_mask =3D 0;
> +       fa->has_masks =3D false;
> +       fa->use_masks =3D false;
> +
> +       fa->fsx_valid =3D true;
> +       fa->flags_valid =3D false;
> +
> +       return 0;
> +}
> +
> +/*
> + * Handle converting between FSSETXATTR and masks formats based on users=
pace and
> + * filesystem support.
> + * Preserve unchanged bits from old_ma.
> + */
> +static int fileattr_set_convert(struct file_kattr *fa,
> +                               const struct file_kattr *old_ma)
> +{
> +       bool fs_has_masks =3D old_ma->has_masks;
> +
> +       if (fa->has_masks) {
> +               if (!fs_has_masks)
> +                       return fileattr_set_from_masks(fa, old_ma);
> +
> +               /* Both have masks, pass the request through. */
> +               return 0;
> +       }
> +
> +       if (fs_has_masks)
> +               return fileattr_set_to_masks(fa, old_ma);
> +

Suggest symmetric and nicer on the eyes:

       /* Pass a masked request as is to a filesystem that supports masks *=
/
       if (fa->has_masks && fs_has_masks)
               return 0;

       if (fa->has_masks)
              return fileattr_set_from_masks(fa, old_ma);

       if (fs_has_masks)
              return fileattr_set_to_masks(fa, old_ma);

> +       fa->fsx_xflags_rw_mask =3D 0;
> +
> +       /* Initialize missing bits from old_ma. */
> +       fileattr_set_preserve(fa, old_ma);
> +       return 0;
> +}
> +

Otherwise the patch looks very nice and clean
and is the correct logic step for review.

Thanks,
Amir.
