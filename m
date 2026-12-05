Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502341;
	b=bZ9k+uOpXNmlkI4V3s8INwOqsDTWwMyb1Qa+xf7Sj2uz7xMWbNyCoY+6JtdSVbazt5UM
	 S7NoEe/VuPscQ3glLIX7RpH1sBPrBn/atpcpFI3f7vNcp8AG4V32O77kAOY1WggzWDIQ3
	 XRHogoM06SIXaA3BGERuEzSGcim74PVXXKZkxK8v6cJwYO6qMICQf6WMUliNXXpJjgQcW
	 hrKn/gFMg30fFWaaFoDhIY8qnirXidv3KpQvjVqiR6MjChmABBahaxMsyXmktnNQBjtdX
	 dMtzU2CL4FL7rTGaMgCCPEmnbj8j4ixECAGfZIb85XGBd/XfwC5o9Bs5qcX1Ry2lIKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
	b=WEEeijSfvtQ3tDsYMsmXitsYbWU6Es4adflQcje4c+fDnAMZ4w6ztEmeHWyIUiAB437C
	 2nNbNGJo8+0qwlSjgf9tZeUG7A+0fw1kp5/WRizxKZ6Fr8opj59FNGpfmqJUbpjR2k7fR
	 XPiDz7yFntMU9oe2D+Tr93+nPmsEYUGVeVyZPDvT5UKkTAAN5o4c+e5gpsX5yxy27Xv5D
	 C3SkgKllKp1rEKANZczgAVGJGdi/hIasBlgQikpkI0oyFUS2v0lOLRG32WMpxc+BAnzR9
	 DohRXxlzlGDPWib8NbDXwoz53tMeLHvJIFpyLab0xmjvTIIzk8Oe9XTBdvWtGX/GNvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9Sd72hS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19A0606A32F
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 20:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19A0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9Sd72hS
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2686088a12.1
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 12:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502339; cv=none;
        d=google.com; s=arc-20260327;
        b=ss+gYfc9ZVNh6q5O9QnbMEIf+yB5XDmEBKJRWZFmDXYHjzTon30QDsTb/X7fcxSu8r
         W0V+gT74eayUdabEq/IBBtEGA+LxmnbQrFhPneYolu4wNjhTVVuRqtOHpbVuKviHRXiL
         MYXXxAE0qpRNPootAfRO9Xz6hAWu+LyfrkFxnqmFSjZRh0PD0L5BifLHsRBGAP7MEUgr
         R3YTCbpQO72w8VlMrPsBAkJ7qPL1ZTBjjV5U5ZGtEFrXYGyviCIiaWBcHECVoNpvKxZF
         t6WOF3AamVNumeO4TCtUjjTvX+2DVnaC7+Kew9YMqA+MjFp8/V88wWx4g+AmsJ9ETfUj
         8S0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        fh=b12AxeJsX6qlD/9V5o4aitNHMOIxzH8GjyA6M3meBXs=;
        b=Ucbxria4kFCWqOPks4C5PSf2DBJQ4dHLqRsRfzxDQeTEH09b1RoNAzQeso2YwlIBpS
         2IjIWk4/OANG0LJlKKazEgGKfQ//4PZxH5A9kuUj7hyduCwoGXqb+0PEeBSbl5Whk7E6
         ffPh2mIlPB3zYjHIVupzFXYXjEpWAB3mJrJV56z82UkDbtuCzKCi/bXhwMgQ/w7SOZq+
         2ZQ+XptkH3w4eqZh/ETCvpmmL4DKA806B4PM4cBZq6aZKDt8qVCCBV0/IOo3YAgB4Ub4
         hMsLXIMkdkpzNzk8Wea0j4XoL46XInkBkF5HQ47vj0Rto4gDdvu0DQV4MddhtB0GExGk
         1Rnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502339; x=1797107139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=m9Sd72hS9xu5WVZ1o9uRfK4S7OnWFkS3iKJogIqkQuBrMZdnTzKAnr8I0kHAXSA0s2
         GiaA24cZ+Ch9YDvI3MBltt1bs7eML/nP/yKg3qIcSbLy2ku6ZXK4N3dJ5pJNZSdbEA+k
         HCxZ/SFcBxNFlyZQVQ690LNkkPCL92qazk4R55WmES/H6aG4NgiBcQ5qUXGTWOzaTicF
         S0cb4KZsZUW82nbnUrcLlPRoabPkcX9Pt9nRRK2reVh69GU6KssuOFbSiRLS3Y7xlXia
         RT5M2fc7mlw+crxdJwvyyG2Zlx95DbWwvCKFDKu34O5XgthNQdqx1JFqcRQ8HV8lRwOj
         MJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502339; x=1797107139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=QORBVRFANOCKkmd+doAr10yNq31GiFM2PeN9TCfm7JYvieLdFMpiRly+fZsIuDsvTo
         PN+7RVh7yFpDPFMFkib/boLUNSlmN+fyxAFbZ5mY5zBn0uMeD7jh22hQ+nvlCiqKlMyZ
         BcmuMXKC69LqjFYbIE9qaTQR2EsLyeqyMDsfcfoYOb30shOePx3PpotShzjvvZgdEpsd
         jGTATsOuusjBkz9SBvtt8z2T8CgBWozNGXMttceWx+8Zoi/+YKGOnobLzC93Ym8KnKqD
         sTftG1bXOuNm62Tag81FBMZyS8l+VbSjQmjxozr9C7hVPmo/2qbgqNfyY2dPZyIa63iO
         cNIw==
X-Forwarded-Encrypted: i=1; AL+hErHv2K9vAyL3jPRWE6T8ztOicaXP0OogRJn0oKo3O8o4tvRlT8kVlG/CehdfCPxH2feO0Hl0dT8RV2U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvJ7LEqinvS3sunLZI7wsoKaT0rFJzF3peP/RbxAaD/sTFTg6X
	Ui/6JZPgQHNSaeaRKjmiO/Dxfaxtm+alxA03rbc9NWL9VJI2KVm9Ib5Yk9fP8QtxY44gq7bjFx0
	uT7374w23PGuM+8X/2eylycBYurUhigE=
X-Gm-Gg: AZFdTZdjOQWwApiVP12VBZ7V8VWDmqM8yNBiYX7uJf4Ot6kcLWMqNmeSpf6WOoJEAuL
	tAQZ8LX3R23nFeJ4c0gswXlgpSEsnDNLUOa6YLJbjIJRJUPbVvyvEzcnw1r+dNL8jQAtt8prqzq
	xELTb5H6v0EE/kIJRdkEJUWpLw1IZpCjVY4Cg27F24pBR21+q8nMVX7XP8p3aUj58jaYkNp/NFM
	SMRhV1HpkX1SfoW3foDVEaEbK5kixvDVAoBgEt/jUoA9ksC9zn4Pw44KQXgtIlV/M+Go2rebMXD
	roX9beWNbUdmDbKuKm/AhZkftBxO3w+SsypzEOcPn2EH0HEj7gTk96vN4h/VGEJ+CKxnx7dDWG7
	qklkI2KLCk46axF1sc/4bAdkigpuHTKjdw5ohovKBeFU3Uuf7c2SS/WdFQMWm/2A1U/cAVwQ=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id
 4fb4d7f45d1cf-6bcdf72b008mr1322558a12.12.1796502339260; Sat, 05 Dec 2026
 12:25:39 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-11-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:25:27 +0100
X-Gm-Features: Aa3M54qzTN2fyZ5QmZ34rEb_wUZfHEQQ3UD8UERuHaH5fGIsoJ5CsUB-S7zpnH8
Message-ID: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Add macros for NTFS specific RW and RO xflags.
>
> Add fileattr_fsx_ok() helper to let filesystems that support xflags
> check for unsupported xflags and value fields being passed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

This is nice :)

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>
> The robot suggested the _ok suffix and it works very well IMO.
>
>
>  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
>  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
>  2 files changed, 56 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 7882e256133e..68e66e7912ca 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>         return 0;
>  }
>
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D NTFS_RW_XFLAGS;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> +               readonly |=3D FS_XFLAG_ENCRYPT;
>         if (fa->flags_valid &&
> -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
>         /* Case folding is a read-only, mount-wide property. */
>         if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> +               allowed |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->fsx_xflags & ~allowed)
>                 return -EOPNOTSUPP;
>
>         forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
>                 return -EPERM;
>
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
>                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
>                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
>                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
>                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4779aaf81b9f..d62b1cafea84 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>
> +/**
> + * fileattr_fsx_ok - check if fileattr flags and values are supported
> + * @fa:                pointer to the input request
> + * @supported: bitmask of supported FS_XFLAG_* xflags
> + *
> + * Used in ->fileattr_set() by filesystems that support setting xflags b=
ut do
> + * not support masks.
> + *
> + * Return: false if @fa contains xflags not present in @supported or if =
any
> + * value field is non-zero while its xflag is not in @supported, true
> + * otherwise.
> + */
> +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> +                                  const u32 supported)
> +{
> +       if (fa->fsx_xflags & ~supported)
> +               return false;
> +
> +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> +               return false;
> +
> +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> +               return false;
> +
> +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> +               return false;
> +
> +       return true;
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
