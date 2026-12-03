Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796336996;
	b=hCYiIcjdDelUJFWpj56bZtIB6NpisRD0OOdibo2qWSTUIn/uy78y8cAN33MaGI1Ml+6t
	 GXDh2UwLpgNY4t/5sU9AagixrsXb/SM9wAV8b71MDvERApqmeul9bkk0eIZYVT27A0vZI
	 X9Ev6JUDwX1LNXx9VjCulh0u5u0D1b+C45KGrPViw5iT1dXKO9wdMwAptzzmkT64Li8L4
	 vhmFhStx3jI4mENQrjGI/giIWf6OtfGOEXU+IdEO1b4BJtrPWzUoTYSS5F3IXaX+6KhKe
	 2AjFcW422mZjHyA17YYHBvVfMM6Tyr6sFYOdZVzPSo8famm7OHgy8g+QLyBxsHgV5DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
	b=jfWTixk6CFyAQARFVTtfk3mcsFoABNcOwItzqE9xOik3B/RNInnol07weGsmUoedEkmC
	 OoVCNutfKzLFnz0EM/bj+BAXIBbfI6KWzWzKHmGnN7sLxAnu+EpcccLxhidM22blKEsqE
	 06APCP51XqbE/q/VDbIYUk6C43jclgP1jlkH2nsS9J7oYRmgUdDlIlqDAXSyzrYhC7IdW
	 mE8CHdGLyhiShfkQKVvvjOYcaUIFAlPaVOKD1Avy+nXQQwGJK91JDwUGL9IB/6xS1wR1k
	 al1009/Kqdvo5od87OiWkoa46hVfk/3wLR2Rpvcxg9YwKOqWSpadyFB/m5UjDXjnChQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89EC606A32C
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 22:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuqW24Vq
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so329976a12.2
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 14:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796336994; cv=none;
        d=google.com; s=arc-20260327;
        b=YHMj6z/bIrBN6/sJZXTI9MnVWtAvqCtQ/poyYGVZ5PM4YiuJ4lp9U3a29u1/MWIa0K
         aTg5b5iDuQDCxfh5/csmuq/8hQc5Hs5LP7yh5lsw3buo/5i9jExzU+OvhFRJEGEZ/+Gj
         VxVh9QVyXk+WI7wGcp/hbVQYr8jAE1Y2yYo8ZaU0wqEXWE/uiRUaMXeutqFZc48q+Q39
         BmJmK8Pwbx2EucWr8Y4eAn84ff8q22IbnzbBDVFUXq43XcMOu1h4JlUuCGcSqlKSX9ah
         Ny557dxm44jLp4wePwPnQdOoSos0ZCyHdG6oDxnTSYY9FlCIARrDIx/XFbQpa+nJrY4m
         nXUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        fh=HxCwaqhHzlr8mM4anK3c/+2fkB/xIZMO3+FChqzsBPA=;
        b=dLjX5CPwvD7jlGm203NIkuRb7imB+4bxtUSy4e1MdJWhIk7dI4qE2MdDwuZf2S1uq5
         Sy2phmzCIhkNgJxFC5HWac2uOW3gwYGIrqWt2Ic43vo/w6kl+NRV0Y/72UvnTV7em6b7
         /mhlaHfQP7s2tfMPH63FRhGyhaH4Ji8GdVJ3LjQTCLEyRQNFR9Ob6LlJRxc03aepWg+i
         t8x5QxhGpXLYQkv1f/Lcltcov5T1NAfAasy86U1JsgRrzQjN6SaJg+VMglXhC5+htAjB
         AlGse7ouvdFb5ErRRNLEjUXE1pzAMdB/mIhCnR3ZEuZsCGZMBqvX3+1nmM5gND0aZHjc
         y5Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336994; x=1796941794; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=uuqW24Vq7Q/oJM3HAPuyMiSbyKmXaaM0VkIC5nOI/6khjXbMxxUOrgKdx3MAKgcLrU
         wOlREhi7CIOeecoXDuDZ98DGnf7Gpq7rfX3v6dUWXFj9lOL9a1NONWCEO6Ca2V9BUA+h
         r0NREZ4tOHRXuui0EjzushpfZROnedOBIBaIDXp89Pi1rDynSZNyMw0iJiuGAYz40sH0
         VEDrrIjtRNiznSMmCBjDk02RD2vWSqk/TRrtFdx1nwV6e2UTsgvUf7mECatwSHq2kMay
         VZEKhLzgYnX4aOmSm0ocWjW0fYOXO4chtOSGj493CqiY1cwyZgrgpFqYg3pevS0g558Z
         PR7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336994; x=1796941794;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SBSJAUI1e/4yqLAr7BKO87IybMSIAutkjMsHcAt3Dic=;
        b=rYWDW4NckMC1MIVJ7nan2Puh/RrRKxqN2p6vRSoZGjPc8mMb1pXdAXmRreLROV1MvA
         Fk3Z33tnw9z07w/NBkyP5w9MhAw4yaOnpqO9ST/Hw0OOiSSGmwtXiOwD7aLoIx/+sjdj
         9l/YXVyP2wYX9uQHJaZIN6nyepxCOiJx+Ji7nefpLqPq1fyEWl240OMv905ieA2HKTXA
         W/xR468ReIxkF92G+e2x+akJcVSHqyK2/tcCc/R+H7Qwwn+oQ7o1BX9ZV4E3LP/VJkUy
         xarGPzV7AcDHO9xpDTuThui9AMGl6R4icLvDSNYtbYiFNqDJHc9SWRnQz9YTGSa/N1hn
         2xwQ==
X-Forwarded-Encrypted: i=1; AL+hErGccXFZMQ1cgzChsLm1vi68KWi09z+pqAafOVbhJa3NJ1B90x3j7ieaPTNvgDxktwBU+UWtZXkJ+SE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WUdz+EWHugIxxHKVis5kJEnIOtvSAILflIdAw3LFG2qD3K2KS
	ZqcjM91n1yhJWUWg+a9v4vloY26bjZvOLjY5yCJ6huADgBZQUsGD653nZUqwvS8kVZaeqrTyXFM
	oawkMyc58ATHhYj0G9L7mmUftrk0OVVI=
X-Gm-Gg: AZFdTZeA3iCFuGeGsfUvXQRykUnUdjEaRGYKvj0FGzDAtjBSMiTXISDlwk5Uz+oYk4m
	q9g+q73ICXSpA8OCuAyvcBOTcEKcasJdLXiDHp9F5WVGaYb6BmsK22lCwNH8ZlNMhjYe5tKFYiA
	Yn4CRPk/tkFzfqaHoLaaHiQaTxKVNNAShuSrLwK1jt4quL3X4Smf7u1BN7f069MyH3nlgAd0h9q
	H6CYUL3b7egcnxyYhj9aTiH0XZTVT3weDhFpUGVrut8A6QIKqigtxXXumohXylT+KSfJdAXJj6H
	9zR2ESX1tvaGbvafp8SDd7CAE/qnWU9S5PNFRMjQNuFymhgxygmOW468yKOKINr+ZsTQLPU/z+v
	obD77wSAwqPBrmxSllgZHSSEDCCZRk6Et2c1EmORTYvX1PyQu8YECKVraKuMwSEvbkgnaVK687j
	xven3wikG43SDKIXc=
X-Received: by 2002:a05:6402:1941:b0:6bc:6bba:1e5b with SMTP id
 4fb4d7f45d1cf-6bcc0d6badfmr142019a12.17.1796336994124; Thu, 03 Dec 2026
 14:29:54 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com> <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
In-Reply-To: <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 23:29:43 +0100
X-Gm-Features: Aa3M54pbxisTPwmpy2035Buz2I7JAmJXU132WkIiYWZ2ql5VAedUmq8KzvgdZfs
Message-ID: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> >> and ntfs_fileattr_set().
> >>
> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> >> helper and use it in place of the previous checks in ntfs_fileattr_set=
().
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++----------------=
-
> >>  include/linux/fileattr.h | 31 +++++++++++++++++
> >>  2 files changed, 72 insertions(+), 31 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..44c025c7280a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>         return 0;
> >>  }
> >>
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >
> > I think you may have misunderstood or missed my comments about introduc=
ing those
> > in the prep patch, or maybe I missed your answer, so I will repeat it h=
ere.
> > Include the above and below in the prep patch...
>
> Ah, yeah, completely forgot about that.
>
> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
> >
> >> +
> >>  /*
> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
> >>   * @dentry: dentry to report the flags of
> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >>         fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> -                     FS_XFLAG_NOATIME;
> >> -       u32 readonly =3D 0;
> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >> -       unsigned int new_fl =3D 0;
> >> -       bool forced_immutable;
> >> +       u32 linuxflags =3D ni->linuxflags;
> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> >> +       bool forced_immutable =3D false;
> >>         int err;
> >>
> >>         err =3D ntfs_emergency_state(ni->vol);
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >> -               return -EOPNOTSUPP;
> >> -
> >> -       /* chattr passes the unchanged read-only flags back to us too.=
 */
> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               readonly |=3D FS_XFLAG_COMPR;
> >> -       if (NInoEncrypted(ni))
> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT))
> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO=
_XFLAGS))
> >
> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
>
> Personally I find it fine lmao, but I can see what you mean.
>
> > Why not has_unsupported_?
>
> I did it with has_unsupported_ originally, but
> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had

Yes it's a mouthful. If you prefer shorter something like:

  if (!fileattr_check_fsx_{flags,masks}

Is also fine IMO.

Thanks,
Amir.
