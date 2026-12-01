Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=p17yAxCHS+RXwu9v2oOnqxno6PRktVevuvpiDTUesfbVG3zSm9qAT99wxyl41xdnSHt1
	 joC1Qtg0FYdYXBncjALgNWARZovKx6YeHl2Kcfm7XSKUGHY/UGGuCsHRsFsfGl6WK9Ejy
	 S9wszVoCcoEXaRHGrs900/6dwl+2e9ab7wW+V1Uh1KgjrjVrHL8Em1TnpqaJ9f+NoBZC6
	 ToJvy3SOgmeAW0eQb2eldaKsqxLJrWkjfG6MHPfkYiNGIUr5ep5WmFwStEh3QcbQZApBF
	 WHHX3/n3BqzeHJRvwIpv9X0hQI5tnk9a4W+S4zxhbtX5tB74FkrYmYYmcGlLe7J8iQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=BL90JJ4RT0APcz9tuJrC9irdkuOZm/fZ9xqOkTj3AjX6WQu6LOZgSAAdQso+Ora2GVvF
	 a/GyDNrBZzVXmDm0l9XI0/2wt/Z0vNwlT2YCA+aOeK3uoTI+EzepMC8wHR85z5RykDbQH
	 m/ki7yZpUO9L7F5jGCo0lJLGWPAMbQGYM169VJ/S9ZWLHh4BjJOvCPjRl767OAlUA1G0W
	 Gbvf61TREh5JMa2/MOjMkVAMnRwknJmQfdZxtxe8V9fyU6UhNN6oZnKv1u1aS6T8FAEpP
	 wwUMw2Fv7sLkryZQYKVn21xtT7gypp/rqD5b2U2VaWFiw7HG9yWbfBRDn3IQzGUWHpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09820606A325
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09820606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8222049a12.2
        for <linux-xfs@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=L6BaTQJtJ7xEb6RyGl8YY/bOBYps+GeVti8yyeWdqqmA637bw2jVffp81Hq4RXvwLx
         +VuMKrjCx6upGQKBRqsqNYAG4lPBE108M4nrFYULJrBPOuepIyp5FrQOi7y0A5hpVP73
         KbmZ+4dht5a4dQ6m1s/wgUo1Awj8kusw9BlBLYSVZelUddNrU/uQ2c29N3GqgCOvE2Sa
         ZVvo0MSs/bRAWVqnSqSB0++FPTUADePHDNc/LIFXi+tVLx5tVf1uOdr69zq0k8fQCmuc
         0lcbFyQXJB25ik1GXXnxhUOs7zKw+FMFy+u6BXBxPU6kaz2rVziB+nJunvziUUs9pe61
         pz8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=UKMy7BXU1Vf6boCKhNDdjc/1PoMFy2SABOR5VaNgX1c=;
        b=mHjObURgRTwFIAdS9TGSlfz38bG/FmAl8lCGH7FHRrbWRijrHXatrNbXgVaF2O3PuY
         K0PhcZWhxzDxsL+0Dsvu20Sik+1LwiZxVsP8cV+EaWDVXznDbp4wuoGjn74hszIB3734
         R8N0zQ/9nIHqkCsAzLHE5w0W/dE74CGykfGjgesIeOmjtYW+wbtOqmA7x3eWqx8Y7R4L
         Nu2dvdfaW+dFN2CY4FrZiW8njMJ9ocDFCIXaQ6ubWvROwBBTwaNS8DFx6ZbAWQeN97BD
         iclLvVTj5DPy66eX1/y1ckWoDhqSQunJxC83BFTp1CdmibS4qPWKLLBISzytPSIqVEqO
         kuYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=j3paG/YRaZzcf9ZiDqmzSCslX2JDRjTMMZTNnZitacTUDdxHzaivqWgt9DyMjv0VTk
         5h2n0xMLJ7XLUmD1jU74VjFwtqlOw8hh9baeyPWClx3vfzSZuylXIhdq0MKf2+BxpyaX
         ArE+0Nxspi6ipezzg11dCezWCJEKRZMuQkQPcjeVwHyTyUjDYsLEDY4+sstBDIELZsCo
         CxXujB9PnY+ojDPV/+KqCAf6xRFAZSbcpIX0ucSkBa0IYdU8Y6yNa8x563jRyoQCCqLR
         pB8t6jCGn61kGzGKD/IvUSgIW6dpNhMvyE943k016KLFuPH6V7htdUdPNEMftkF058Bn
         yWZg==
X-Forwarded-Encrypted: i=1; AL+hErF7n09T+H2u0hxQMftTaaH+INGV++AyJvWpJ3noditE4Ys6QsUdnDvVZUrOI9NRqM5MY038bayF6as=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BSE3S48KwWBoAkcHp4Gmug8O6QTJJw7ePCUoJ2mGj6GoBI6Pk
	3mFRzmtWh1g6IRjCrS+Bl0qLVglfF099CojYlILW5WAjCJaYGr/L9iZHCu7Tmu7ygf/oI89nwVi
	paJRDBhYPlQOAVtDgqlirwLbsPQm6wLI=
X-Gm-Gg: AZFdTZdLs1UpfXV0sM98snIZ07VqTqectDnf0XpI0+kPQnuqEims+zfyoEHl1slLXKn
	6tTIcRyXDvTkJcnAQoNk54chjRAkWETbwGS0kszFgh5xTNOh0HytwoPVfuT/OX//APRD9hdMiDT
	F+XkJX3BtEzEfE7jzsQRTPz7tCeVsyw6Xo81RAY1N1tblSsUQRGQdomk8DZArDxhilHH8YXWilc
	J52PmzIg8PJHWQ/OGgeg1HeAJZJ7saTqnaQdRIGgz4fUWIDAQloE8KcInyyGZGsFbnP4a20/zHf
	q6/R1SkvExxuw/QTbUuaBnCVT7elmyera0dOVio1FODAJ+8DF2w/71+UbdKFTarGG4C4hBiny4f
	JTGNpOA2L7t/RJN6Lo8U875uX+tKhWWWXYw1J7ei0lSItwf9NSUyZyZCBg7sYXVlt63qYrQ==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
