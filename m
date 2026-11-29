Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=FHeWY4wKV3AmTUiBhvioAZ+KJVrn/CrlKdSKs3B0TpExxtBKLHfkLlxZMAnseX2773Mz
	 or/r9F5kcyve0Wsa5F3+WxnkWywTIX+7j2UCIJ3bTsOTiDl5eSW2L7MIzDKcAQwv8Puya
	 fVsT9Vwqbx5h685ZuIcWurvZW+/uwnpWSEu2UxCx+fprSiNZ3kV7yD7BJHQje8t/kd4Fy
	 3yckvVj5f2bY+QQwU5jtBQ429NXx1AjlLiRSBELweTKtkZfFfPJAjvonIJ/uqbcj3bdm3
	 w7Tzq2DJ10Xk1q4YuSoEo8TXsBS7plviwqR5gq7jSBA75/DSbuczL4ITZEykOpDV2Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=bnqp0SQLdH0ReoXyhiA85dEVSIxKWINTFww+XM1sx6SPI80Js+aEGDSCAZ9heCks6IWW
	 ebXHFanFbz7CMMTtIL8yqr6tKTFzTYqT3GB7P+Hb74IynKjkvqFmDH0J3PNQ7VB6SnQFS
	 Fx13ZT+k235eZq0W2qJBh9t+WJXkC6Kt7eci/5eXRyjElmdHaWJCdLfsnwGk/GTHtQxEd
	 ytVuMjOa3s9GnxYAARGbGJ6BtjdD8d+pk80uFcmshPB7YMdMsIsbMDEohkjRHixQqum+e
	 GCwhYuPvtqCnFyfPmSx0LIXMPYJFlVhMhMjMaP4MFplA7N/xWY/bkilMj6YRDuYueeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3307E606A323
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3307E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so12135473a12.2
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=MaK39J7rJwPskg3Q7rOK0XuBSCmiSb/pIEkIh6tpUPyFGc9W5uJ26h4YKKhsJc7uDH
         lVPKl35nxq4Anq68Ea8Lh3nIG9pgQFgwi2oK3pNBelBhuynuwu1uI7MgEHzUy05qKQxh
         YgPFlmVUYYJTSmGn/4BhfI1cbqoM5wmfsIq21NbY3WEfuG2lm5F76tfJqwPxBdkfflaU
         afmHoGdjNIn/RKJ72SR7dKfsjjqdt1XQ8pgurI68ApGH9RrPev+XjXweUTf7tN6yS4RM
         I+WQCJFj3iNujfxzEkcpYCxg9AErw5SFS5YXiQIeZcN4oiWuqidRtlE2eo/sWzbhnhyE
         RRVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=QOR7rNXC8IXLoe8Q59Mn9sjIh/krA/+phP4DzhAQTmA=;
        b=N0oR2s0D+YnjvR+b5RtXK3iQQnFHF3OK7qNNyNC7ec0VRvHcTySgJANLBN8UXQg1SO
         iwanDTit99zU3h21a7LiloUA5B12IpcRVHhfuzVqnw9SUnsPGZIfl+0ubbI3x4pXKztU
         yq/+psb5fUaoUSnQsCnXulkptYVe06L5ss6RbL5FZ5tjobT1H86XYWl0LwB86eGt3Dld
         mGfTD02hQsYoDPUjPEBCnYqaNWPBVWgOqoSFmaE8Vi28Zw52vW79hWZKkxevg24GeEWZ
         bdcBSIwVWWI3OFmVGuOu9EYPDlFMPDPO32PDKH5oFPnHMCfqfhCHZycu36j0YIIBP/hB
         IpLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=W2ySTxMVoHFoxL3ThyXb1Fs6nTaBuOSNw7NUMjvDIGE/Pbi4bHtAnGGHhglu+PcCLT
         vQ7gOhojo4eRPVlm5K9xI9Rc4/Tn8jdIYKcH70mghq576A+GGC1dMOJRy87cQOnYlOlR
         YFLs9Rzb+UVb3g/unTwHaGTL851kNT9dT3Ect+TqY9RjS+jlyO6LdCWwbcYqukv0Ercw
         MTR65rekCDgV35we2c8I/4+PsbKMiC3TZ0Mhwg7fldOVfORDO/OyRpAxWddijEHs7o1G
         sQ5fNsAtGbHHhYGeDJY9kgjZg3e2uZv1Wi5I5y5rGRK6Q42FSHwkpxyvVqv5GDhFsBj/
         16Eg==
X-Forwarded-Encrypted: i=1; AL+hErERXSq7ukD1wtSWGtpwBQDW8gACKcgJskJ77XxW/kVecMjnrdlg53mas5setr7LiNkbsS/QEueUsrE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c7avMH6Jml4xdcLC3cO1L3misgFqhW/pEq70ErpXmbl35H/X/
	zI0dDbi9HO6KzvYGgmCitS/0vPr8uI+e7EoNiRpc2CR/jtDBpRyh46SPQdWeGuQAIr9rYH4SsgC
	1MGZky3ubnIHy+iZNZfe3/C3UgJagG7A=
X-Gm-Gg: AZFdTZcGd4QZOpeldPXT2mpUrBv6rR9J1h/ePO8iDbXTnBYQRSmz9nxUi5ghEyn4d/3
	p3IdC/lECPd9tjoX56bHFuBdtmYgA2xQTw1bC7JPc/ja9HGJo0wagXntKf/mkGALe9alTfKB+lP
	c1mVehNkLWnI0fV2UNwH5txGtmizwTZFBVjjFMX+cJgYlQPChgutGVLpNcLeQybLVu+7GEiglVR
	jXfQUGEu1Bv4X6htkPTmJ81XwBnuG0GipZplZVnxaQ7w+c1UljM6u2Mc1AaYKsDhBGpZX4zsAyG
	WbvUUXgeqaq8WU9k4pjlc2Wn3l3GVuXjycQJ5bddY4aNvBKrYRVKHE8+Zrxo/9dZlugAf7ja6pX
	P22xta/1mRLXRDamPdiJMDPCIxms/cJjexgN1ttUt08/dl4xmFW7e5zr5W+ouIi64YINMqQ==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
