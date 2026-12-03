Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335830;
	b=HhEWXMnst7M9J/mldgz9+31vQnaUs9om1V3+aEp6lOat/aAINKfaQfmIKSVyd04oAg6S
	 kV174bjb64L73/BeaArplSLj3E7AFdGs/677tT8MVpIVxhY9hGK/sywfFWhIAACG0vk9e
	 guSJ2c8H9GTf6shhPpUNcwv1C4eORZyk5vkUjVQmPtlZqPEv87iSAdN8nOwR1yh+kolHr
	 E8+ALpSTV+GVG0eHqK0fgZR+dXyksE6nLkWqfTARoj7215XV2XqtOmr1qNMok4LWPYyZy
	 fDnG8pRlxUH6EtAvkqVfUPKnM6dVooDRjXs0mbZDZ9Qfqj+fdnUyG7rMZY2K4wS8yzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
	b=AhpoKlgXcEB46shHpfzykn2cdWItYlRhm65M5176eQg36R0/r6PWacU4o+0nZt7gmvqE
	 F71yHQ9trT4hZxkKvpZb0zKj3jcorThWqVw2+IHx7i5g42jW6YJpEmng/GxTHJrsaTqMN
	 u+wuL1wtesOSvRSb8v/+f9Kjtye4UmHJXPeHQ0L4488jgCLIrQnID+oEI8NCfgpqeIjYu
	 /89AR0CbQUutOLFqBAvMMcz4y/wMzuXw63Yr45sOnmxaAFsIzSNj4yChJaZm5QSnR5cB9
	 1xXgY13do+b15OrllM6ym7wGVVbDjvGxKb7uBPT49OmJv2334py5zTdayEx41eAAA5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNWA98pI;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8E7606A32D
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 22:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wNWA98pI
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1727685e9.2
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 14:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335828; x=1796940628; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
        b=wNWA98pIJ2n8QD8mJUVHQXDqaerOUhCOArUZM7w1eeQMmZtWGnydj1GYhc+S8hyqzU
         pXKU1/k3w5Li/TwTCQJbbEBsRxn8KLfCnJFStUbtkkdLrZmZcwUNxRuCN9hjzfdCwgDM
         89cigE7RnOa760c1FwOdocYfN8RleXGEr1UcIXN6mric+yg7ZGFSarpvUu+EfAbcMoH+
         l2a9EGQaqzzLP86HFnNKwRCW3TWUzJNVxQSIUEI/uwT4e0UPkQnGlVRRnMDPU6Cruu2m
         pNbGL3HsZUyFpDvvWlWtSMf3bMFZjoXDlwV5FWUtB/tRdDI/qXjf1Z+s1/FrpD2AM1Kr
         0czQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335828; x=1796940628;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
        b=Kc5WpLgheMD4SVkHKUpiJxGcXNHW+p/0momBw5eu+p50GSRyuYx68SU9NGZaBZNbQU
         IXje0wa9wXUuWiSaOt0W3NWqbpKe7sETwLGEugCseAHh4fsG7OVphNdPw1ZB3zgmdcoc
         o3VXLAz607m93r2WbkZtKC6+IxcNn1pEqeXBGMyq2VcQNJazoC9/DQpnTUms6kF6KBMt
         wHmM9QyWJtKXV+JhpmOy4wTNrMUHKDETtq33MLCYNQVD281IfoEPULeso0bc4S0slI9J
         bWBqbtZRpZOaqfC2GJeINn+cEaooMbtTZM1o8QHrQVgFLK/6Nv9j59s9NDZJ3itU2AJV
         AENQ==
X-Forwarded-Encrypted: i=1; AL+hErHD4LDdQcrKLiuNqlNTxpJR4YL0kM1HKZH/58+N9EGBOQKJZeBwP59yqGGTm42UmS3YHV/d0U3WzT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Clw6hdFzPA+/xK5Jk5BKkbf22b9SeeREee1snQeUgT1VD03BV
	AREPu//7hEp/4OWuJBElvHvPv2YgqqWEktGL4mDkkdlh6d6IdA/8yD85
X-Gm-Gg: AZFdTZdCSP+hNtkKYPvxMqbmuqZD+3GLsYpOdnVT38pBOGSINIp0SGcUJcnrklJTFbn
	TNCFZLKuaUxb8wQd7JXDuFY2KLhksJ30YSlp+oAfp7sfnmE00LFAPikUNVgYEpaECr9/yzpJWX/
	scvnvFuYgTxhABL17uO/Vu94v29xDGxHBGJErnDbrN7H4/R5bY9BgHhvFwEi6dwgeyHJZh5w4+V
	MbHpvlQBelXDVfZ5PUmQR7UFD/pktH09R10R/cKaTTc9McQr2ygoaMojtjPuO/cbagTO6qIRtJb
	SUAlaM0NlN/E5LFoLWuITuaZ5RIIz8EyDnu8Qm42xs/kqggdML8oqkoPhAVqKkuhsKxvPEHRAuR
	1xcV9QV+9B8FrdxesvW6nvz9E17aZhM5HVUVKud6XDnhEOQTuo5ZoIK3Vq1UMWlbvXHWdY46NrW
	IrP355scsVCY/ZO2QJ6zqmxMeJLOgCTvBI2vIy6aaqz+9k/kHlcikhUBwcewpf01t/myDuriyyl
	VdxOXf++hNi7d9rkgYO6y1hvqHwL0c1OjDa4Bwh2VbzQha1UFVUvHIqiFhkZ/yLszDkwwdlqz1R
	3IHzUBl/7i2ri09D8gfQiHTAvg==
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr475325e9.11.1796335827849;
        Thu, 03 Dec 2026 14:10:27 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm97128175e9.15.2026.12.03.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:10:27 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:10:22 +0100
Message-Id: <DNBFWKOJXRPJ.3J332ARBW4J01@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-6-koray.fra@gmail.com>
 <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>

--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 6:03 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
>> xflags instead of FS_*_FL flags.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>>  1 file changed, 22 insertions(+), 22 deletions(-)
>>
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index 50be49f4c913..ca088e7d636b 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 flags =3D 0;
>> +       u32 xflags =3D 0;
>>
>>         if (NVolShutdown(ni->vol))
>>                 return -EIO;
>>
>>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               flags |=3D FS_COMPR_FL;
>> +               xflags |=3D FS_XFLAG_COMPR;
>>         if (NInoEncrypted(ni))
>> -               flags |=3D FS_ENCRYPT_FL;
>> +               xflags |=3D FS_XFLAG_ENCRYPT;
>>         if (vi->i_flags & S_IMMUTABLE)
>> -               flags |=3D FS_IMMUTABLE_FL;
>> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>>         if (vi->i_flags & S_APPEND)
>> -               flags |=3D FS_APPEND_FL;
>> +               xflags |=3D FS_XFLAG_APPEND;
>>         if (vi->i_flags & S_NOATIME)
>> -               flags |=3D FS_NOATIME_FL;
>> +               xflags |=3D FS_XFLAG_NOATIME;
>>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
>> -               flags |=3D FS_NODUMP_FL;
>> +               xflags |=3D FS_XFLAG_NODUMP;
>>         if (!NVolCaseSensitive(ni->vol))
>> -               flags |=3D FS_CASEFOLD_FL;
>> +               xflags |=3D FS_XFLAG_CASEFOLD;
>>
>> -       fileattr_fill_flags(fa, flags);
>> +       fileattr_fill_xflags(fa, xflags);
>>         return 0;
>>  }
>>
>> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
>> -                     FS_NOATIME_FL;
>> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_=
NODUMP |
>> +                     FS_XFLAG_NOATIME;
>>         u32 readonly =3D 0;
>>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>>         unsigned int new_fl =3D 0;
>> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
>>         if (err)
>>                 return err;
>>
>> -       if (fileattr_has_fsx(fa))
>> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>>                 return -EOPNOTSUPP;
>
> This open coding is ugly see my comment in patch 6 about
> fileattr_has_unsupported_fsx_flags().

Right, so this was the reason to introduce the helper and then change it
in the patch after, I forgot and the robot didn't notice it :(

>>
>>         /* chattr passes the unchanged read-only flags back to us too. *=
/
>>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               readonly |=3D FS_COMPR_FL;
>> +               readonly |=3D FS_XFLAG_COMPR;
>>         if (NInoEncrypted(ni))
>> -               readonly |=3D FS_ENCRYPT_FL;
>> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
>> +               readonly |=3D FS_XFLAG_ENCRYPT;
>> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT))
>>                 return -EOPNOTSUPP;
>
> There is a mid series regression here, which is fixed by patch 6:
>
> Setting xflags for compressed files fails with EOPNOTSUPP
> because vfs clear COMPR and ntfs does not allow clearing COMPR
> on compressed files.
>
> There is already a regression in patch 4 for encrypted files.
> vfs clears ENCRYPT and ntfs does not allow this.
>
> AKAICS, ntfs is the only filesystem that enforces those restrictions
> so it is the only filesystem regressed by patch 4.
>
> The fix is to include in patch 4 the fix to ntfs:
>
>          /* chattr passes the unchanged read-only flags back to us too. *=
/
>         if (fa->flags_valid &&
>             ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>
> The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Ah, thank you, I'll investigate and include it in v5.

Thanks,
koraynilay

> Thanks,
> Amir.



--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHozgAKCRDmj22qf5IG
XEN7AP9Cxev3Jw9jNIjhGlTFG7TocA5qbrM7HLJvAcjs4N2QEQD/Vi7qn0JLBYZI
Bg0Hep3bs46MsA3IW/pWw+CP8eV3wgI=
=EKXm
-----END PGP SIGNATURE-----

--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f--
