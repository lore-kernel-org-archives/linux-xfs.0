Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796508925;
	b=g0UXz88X8Ipf6Q4Z5nopcr4THAlBtayXqSbkUQnplRtd53R1r6enBt32+J13VtZb8QTt
	 /e74pJ+GHTbDBIRKJFake6fdg+TtMN0KMW1i/4TvPlz25IbmkFItsO2UGs1ub6KNnLrTU
	 NjT1golfLf3hz+sMEOktS5pFd7pBdPAs8w4Fi9tS03Otmz20fyttWb4J/GsEHQe5obb9x
	 beHGEY4MjLpUNy6tfQJD/vO1RG+Ifx51LI3lf4XFAjXKVESpUhx52pPbGxB8Z8Sp0erhj
	 akC4rLKWjvfbfuyUIhLWvE5zZ7Zt3IiesZgKSx24U2TokGinHJrXXALawLS4dfXjPig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=OngH3wsqYtKVtf9TPZBqWLPae8Ev5jj9/n6zvcvM+tadnYylMAWvpLyqys/DiKssk+Da
	 Y8ZEgQhixrioWb6ic8a/Tdunc7g+IurDg3Q/sSI/dgDA21jARa2+e67/xKSqo9+0Hf+Wo
	 iZh7pDH+1zFkqCM1jCBR8suDORIuUeh0O2YLyhQcCr6WeyVKXJaHonKaUWiWLihLp2pmO
	 no4mrhUTlGxhY2mnOnl8v13dK9P02Iul6CsOEl1nmVfsB5K2vOVJWcGBCE5WKPGHteoTd
	 6rkJDkfrQ4OOXM4kQYYal+FUvi+4weo2VjGQ4OdszO0HnzD70M0GgipbAdFxTK9wyPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA594606A32F
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA594606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2482347a12.2
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=IROSBCKX6gOLfTTHV58Ppc6bTS5KuVULsiKa74zT6cDgWriXgApnozG8+Bw/2OMEhv
         +tdDV7W7jJC5Iz6FBD0QVO3d9spL+X7gERpeAGHs+P+vg77vcDODKYWAGAeqfDWbsjCw
         g2stbVzueVa5LaJJJCYikMt4zz7+YHv2d+PRncC4/a9dWkKgGiP+o4vXjEnCx5krav+E
         WZdiltcEMWvN+/klhydOcBZtA4T+l3czIyyPT0XCoBk4hnytrXoEv1yIFImwelwXtAVx
         nigYOp3se11mcknam+gJM8ZEOL9f1pPpCy+E3/isDdTiPow3umWxGDz8xu+hDJ3LYbqz
         aGrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=S3iOFOmiRYAT7bxXBXauiO+ZqRtxj/7bTB3IikQ6hgk=;
        b=PicjhyTVRG2t+yzGDPAcwZ/AsGRoCPq70nH+J+2cc+Igx1Nl5aBbIEffDOEgdZjx2b
         ysXlc63SWNWURcW1Ck2kZlthuWxlB/j0D5cAvryzMPWC37Dpt6exOrN7A1SE2GfrD2mm
         9OVBET6AvJ3t9ko39T2ggyJeEp7SZvy2PW+KoId4Um3kh0ILWhaT4d+L5DZ6viyw5a5G
         NWkwIrTSh4SfSyF22QaiMG/MV1WeNg3jdaRyFjs+PYzVUZ1YeBHJetyrNeqip03rNVEH
         opdkSWjnC8ggfbs67I4tnh9Q9L5t6SprbZSZBKVvL7YpI0gHo+z9RXFDZmtnUxhlEJY7
         rLmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=kXi6Y93Y6z+JvZlFg5wC60g8SGQ2p4TcxmcFnSQbaE6Qfs2t7nalMw0om92OD2SVec
         UqA9rnTQrTqw/NXhP2DArjvvU66khWDGVhmn0Fzycf9ueOYy2/pEsydlLkKlEkVFSpMQ
         yTbyWc+e7dHvAVDM7241nhkclSrb9+ynyO1czNVyFWgqBlTn4rZjZBrYfGLRVXxZkw6s
         qULI3j+18UmiVH0dSorFlPrDCf+e1aF5hsPZtFTgkrUfNPbOTMQwzm/LTUxAFwJ1WKl3
         bZdd28WiI3H8wundvareHl22rJUDP+0DS8e5uezQPmhNm9pAMnTrFZHwVkCONEHzGyhv
         ToAQ==
X-Forwarded-Encrypted: i=1; AL+hErH/ISFj7MWL14VRfXbSZvEyw9P50UeLDcSQjqgVvdMZcxe37XO9cBHd8ivZ0CUbQ+0LJC9edrMM7Vw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJLRP0YAJohBIc5LXjg6FOjSA/k9al1nBmGzYxlMRXC6CQT15i
	4cayBWE/I8m1+sgwD3zpuwEiYS67tO6S509wRca+2ZjAPGAaYqpS6aMxpIXKjTOEIg5uA22M1Nm
	ZaHoDmLcb1cE7w47e0S/+VQ/q0a3QViI=
X-Gm-Gg: AZFdTZcmrGVDa4K5msA0YLQgtPGr0r+oHR8crtE4QCy3OwzGuj9XK1h2+4+sayK4KHC
	01lNAs1AgI1Qi+jkoT3o/GcWxNItwt27DNFJ+31N2pMiXD9w0jN+PqHs0ehpG4ly7r8kfWMUFDG
	dTp4UUMBTvo0FoDrhuIu2tkykBt4f88/wDMZip10B0L6wospIs/FaO+Eg6cRVQLT4DoF4V0sa96
	18q7JpQC6t4NZmbud+YzjchslQJPlmAYr3fi0FfVBNpGuHF7Zi4v7XNdVSOExBOWXcXd0koogWs
	DH9GAkzgaemwyOzGwrWypcSZGuTKCVsjPEtrf0E2db4Igz6Y/1cIGWUzuV/jmNxqKuS/3Uo0ZgO
	EtrL7ihohOC363ESJnwX54cL/uaoQW5VfYe/23ZrFAZQCpSZ/RhjZF10gmy9noK3+NmmGGg==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
