Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=hiakjd+TEVhHYQn0ETrPOM32AhbRpIEB1bqwALLpCRfKEWvNC7oeHpqQGsFFl/RDzOri
	 UVeiuzp/XQSQ7iLoMvu+wfgKvonYDyOQnnvH3RQ2jwmgIXegQ0dKY4ci6NqBLfWvFhn3y
	 VEwjbKi9DXx3eszcai0g5GrRdaHiNnh9LMCbXxun6Sp7j5nKXBNJTVSdChV7vLAn6/fIz
	 Do+jCSr2V42/Zot+i1Uej2aMTsCmdf4EVXGFZISEbQrwIkqF4wFcDkezdNVkjbe5EaZSc
	 99JlgocFSLBd5eLDico+zoTRroKiXfDLSzwISBOv1xFIW9JpzbePsqUoCAIvsjdIcBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=jCFJGhv0pVeMtMQcNXIPVYL2V79gzTuDIHQ86W7VLnRpCNsefl5gN4VPJ16XqbtIPO6j
	 HvhRy0ezvsOYZ3yShjqSmJ8ObyovQR99AwRbci0roKFLKGCXDDxN0Z1MavRtDb5mOb83B
	 GTVGyiwMiiQI3derCay6wHVR5Ds8B1EBQKDntZVYzSAz28XPaHWx/Dj2fQtYPGqF/8hDN
	 +c1PICFWyTgV4MAGW6hVuw2iYDEq5M7sUrIRYCefeDK23GtVkTWcAk65AUxFjd+0MtrPw
	 l6MjDXs0z8uZsvCj0TKtpYuBSpctKYD9fotjWhXjN+lb7w+PYw02mojJdfZ3gzQjJqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26391606A6BD
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26391606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so18330650a12.2
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=LVOJjAHfEw9JCwpMLqeZKSHEaU9UP2ltdCFEBu5VyU1JB//jQFJyh+BS/OqNCUHrkg
         bKSlLc9+O9iT26LqZY7Uf8FCCA6BcZ4JEYx4bjZiYs1jKsEytUSuUB74RsGG43iye9qU
         jimMWY3l9FUgUrYheleP36VgEoOWQzdeTwUnBueaU7TJQrJuHvwK9yHwR/f3jRAkyHvI
         MIn7DJt1E4ZNplP1rorp7yLhUGl1yQ/lkMLKwy5FUZ+GMogag/0qHFPK/rQI5tMyxVTa
         kBD0ScFzFxfJZ+NQqt1m4ZURrs7hXNrE5HkZIcb1zaXPihROKrvf9VkJ0OFl8Np/loLn
         ZCGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=ptkVYaZqGCIn8WxERsx8N6y6nwLfmV2i64DXjbOXvOA=;
        b=HCfevWJnrkLCUTBItzgQ9GcbZ7EuLJ5vDtXbhn1kUrNA2byqndhZoZg12nCSLBibsS
         eALItpFhlTAYG+gobmx/1PWytpO1OzXvVQ0efQQkuQlAHATOS2LdWPHqwQ2In9zfygyD
         xxPea/gnXCvFvjpsgH8iP505IvAuYlHZoUR/+9t5cVW60SqMrd9JnVHDFIxyZaxwbyRv
         qc+U1kDRZaDg1vkXjl16O7Mocm2om6YRsGUHdIXuyJ4vfdLtC+iEmKc/NpQaJ6ZWuKeN
         uT4CG0DdReENWbkOl56pdoJAPPY4H24zJ6b4uBRZFwJkxzNC/YW/qbHPvXY37mg2TzlL
         X6CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=xOPiOB1psx4z4WTbEt8msalo0o4oHviQHdHixNFbIQtfODDRHoOIlOkbGz5BPCujzR
         YpWvs0mTMWy1Oi2pRQcqDC+nCTJUrKZGpnH8yqJGTTt8D10aMLDXzWEcVwyy84MU4ovT
         ZnaRWR4IP3LUuGwhsNRyrcTLz677C9b3JYq7BJFYQkfxFhHrofcdQl+DzGXvlBowE1+f
         2jyDTvRryGUXxD/EPQ6k8Yjk4p0V7S/sJ8H8QxqasbbhQ1w/CP6WHx7izARm5Rz5Tzau
         UzOtatxfZilIWzd74joR/iVLXX+ND9AAe4PUjOV+t6hWkz2NhcR95mNLkw2a5cEIc3DY
         ubBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=Mz4ulySzI9BvLYfOhKKLIL4SF58h0ZSMpJ7gj40gYtlqBU1jQymyAjgUAJJpR4YCtr
         BYFq1pumxCVpnoicwmoySV00Hr5hPgJC6+/c29n3vYPaBfafwSY27qZywZpgN1fAP0ju
         KQtzk5dldcExVRhgjvIANMcYGL1O/4DCg3ZJC2fJmCf2HxfWDQBWSq7G6vQ2/wGZ6fPs
         ejgcK8YFdfcefh/64dfXVibUfxqFCPnqzo3RfSNOujz65qbavHhWIRf2TReqoEJxi6zt
         OX2ibmvGAY90EJ05bpk5S5/ONuMMH0YlBNT3kvZ6BcYREdNU4hFRv3DOmD1HG3W6MKcm
         i7EQ==
X-Forwarded-Encrypted: i=1; AL+hErEUnLAFP+hZvFk0uv6/lSgaLEuu1zaGjqCvibDqtHNmwK3m62rYQDmG3k5P+CWHwmxqzCDduqxHU4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tQktofpuqIzJtRgWBHcdE4FBxoNu8z/3mABpwAZ4TfCiN3sRd
	CWubNc4gu7RGAKW+ifNJv6lEONz2KKN/XZFKJCMd+ELAiuihoLcQNduqni+rSy7pJ8Ie9Tjojy4
	OE7cEmAUbyKWJPOytIxfSx1u3d6Mg2Ks=
X-Gm-Gg: AZFdTZcFLwno4t+B0tYNgZudBpZFOHwmkytEsdev5flT2k5nUIqch/7xnqLTRs8XtgM
	EUMLYU/EbIRJ6g3DeWUVIp0/wfwf3pFhPVWhFDOpV5nccGKu0SCrnYNePQjrx2SBqz2bQx6aI35
	yKEzlqhqla2kuS7xy3oNAMHZZzT1DvWYrodK4Xr/EPBlJBLA2f/Gp0yvR3v1zbJF/sldSnuSUf2
	3pw2mYO/w8Bc6Pe0olhimyR0qOF+CpMGB3gQejzXgkcFdqGQHJxiVu2M45NSWdIAsDwhjm3Uprn
	tJc7uZ+hiLq12eeOF7d9bOQpKUjSmsH46DsLkKWhi/1u5dryax0eqXszKBjHO9PBpXsc/6NMe2l
	8Sr+KppcS7xHPcT8vuGoxxyxjEHOGUYruIesqLrLsTIA5Jmez/Ga3NleUDe15apBBDePPkQQRxA
	hpuAIqidvW/8W5GpI=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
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
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
