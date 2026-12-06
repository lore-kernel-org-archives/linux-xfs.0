Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565896;
	b=P5cV6nqT1BPh4YqQtOjTjz85UXSiAu5Q2kZ3YxzCpXrU3h+G29tw7c0g9e+JbUr2sSmr
	 qZR/++fhqJ/NnkcZeHKJgQJCiftwd6tBkJK/84jRSKLwwqM1ZxqIi3ha05ZQHaAKzPO+c
	 7sv9wCOQC+Ov14qXVulz4yh4fDMzujGlGc4HgfMVzUCLB4ETQ549npCPHpo18S2aIA5/4
	 IKOB+gtzhXyX+hwqDu7HbEAFNThLKYa0SB+5rIiUZPeAEC/YH+dgZqwZVnM6W1x4RSjIZ
	 /c19lgAZHLFkC/4v/tZdDusSpSGKYLbtcYLwtacdAoJai2St+Jht9ZBWcbIIFHExiOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=jou7SOnoG4IQaHHfP4Jlov9iZ/9gC23QSaWfeEnIWXuJPi6FjTHPELR8O6uRdp8CIsSi
	 Iy+MzWocc2QFcoJ83iaQHkZGQGyJ/8soaJX8sbgGN3/ewjaQea4XdeNBTCbIlNXjQRIyv
	 t8GVsO7YhveFDV96ZCfkMYresgareXcAN5Cy/CMVcV6fvnPxs5bUYFmDgHjuPxuUl/ihC
	 sA9sA3c/yS7udiKlN0/TYOUi8oJ7wKOCwIOFSZonG1Et1EZYy0nSCpZ9OLsSp2/7UtLFG
	 HqDzQfdYvl57ntdUfiKnMQQaofcOgddIQX3V1lUjYeMdB+BvtdELTyMReKtvwffmWJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DD8606A322
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DD8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5639230a12.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=Trkz4rppvM3ub6FHWpbTgFzLkuSXpI6g3Gl2GdG0Z0sVyfl+RW/DyI7cyHbB+O0WSD
         V/3tDWBHFCw4Emfmbvt2TjrQeRd2JH+VVfytFPJR7As58stbGzUa/Sa5NFkFqDdHipQF
         PcuEgkD3XauN0sRSJ23KXBq5NtyF851Jywt4BhTr8ZyinsfNcmARlMj3XdaUP7m1R8Xo
         niRXhgpIDgIE/Jag/Bn5zkEj+wfEBA6h7xf+Rv9The1xwgOvYzrs8f6t+oe0uHCHlrST
         Rede1Byk9+fTBWYd9b54fqEj8IdtlcmPZpVE7sj2nLD3ffAbpM8KRiKD5RlI/lsjHqfa
         bxOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=HVNLitUcivuC812GKTZzEW1etU5ljuhAiMtO4eE8zS0=;
        b=UOWOBuH7uTc99mHP0i67NWhbmjBNoGaFzgCZc3yH95o6A4iFWtSFZr2QWelhxtasUs
         gZl3qZOiyU1i6hObp6KWoLIozYbP0WGQNabvdTR1dcBatL3TwbDyZE7RhiIqeYkWVJNy
         zCn+NqO9XS74WOKPGFp8ASGHBjlVzLyXBNp2GRpYuzqGVFdWuEdAo7x6ZLmqQW7aWds5
         /URZTYJia16/JKiDbjKYa12qNfxhmbbYiMuQoZO/QLVs6GR93OTgTrjJolvFA6FtS39P
         BqEbnmTa2fjlmtWw41Rkiz1hZ/7NUkHmJ92H5pT8pePftmmGyVBJOu+C8os04LW123gG
         aZsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=jcOJoDoNaV7yF5pmNjKpTdREgDj2YTTym/GI6IuSm1w1cz+6z9Qdmnxugd87bGzypr
         v/Lhl21HliliWxv08V6thZbprxENT7vy8aRboHuS3xDCNt5NZ0IgWxHMLT1rmvVrgVO6
         eHN0MMA8HHVrVfBdP/zJ/GN+p0+D2ZARmLoE92NCnoSh50qfIDveGXFLanmUtUflzO/P
         PzLYA1Hg57KjhnOFwGl0m+AyLszXW6IzraXX9lDDAQ7PDe/h1Ig+RxSjme5o86MbhagZ
         C3SkrH/903fHoDunrenSYa49pz65GlGbOVDWIvToJNQTvStx2C9uNA9c4MpGPUUClhml
         F1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=uYfsW/vhPcTZcAqMzAgirWkyGnK7nQjPxyhD0YA27RP144FvWqQx/cB1WuDaWKRrkK
         q7avZF3cu4FHU3lc4CXk/s1AsxzEYPgkiMQXBK/o/ijx5H11sAbWZyJA+HAnF6LvDOgQ
         EmI+RFB0pZtPCXNSnWSBJMZ9au68fFdunDQm0OVNGmfSun8wNy7oudu8h/vEwrL9KXXt
         IZscbgQYpWKNxJhlfI+gQe81vs//A7X5zS1pnn3A3DUr45ZepsIeuCYJdSSeSBKh7N2N
         0lRn+XctVoxGZNVZBEBnjaudfRrA67yf/WrrO7A+jDWhpNVU+IplfOv9VaHV0uufdLb4
         9KSA==
X-Forwarded-Encrypted: i=1; AL+hErGZCyX2uFelQuztY5XBPlk6fd7Fs52tvdzuCzwONrb2L52PczMHBHxSAkoc8ZGjm0Pflw3+BZtdbfY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVY+marw4MkYAEsUts/z/jW04eGIbJKUuW4GZAc8P7ioU+v+38
	42r0K33pUEnHLJg2SOVBVUSbVLbD4OqI4/in5roea1cEXEYlFe2RyhEpM1IbiHFDq+ZHsL+gfne
	whxumVcYsbt/c1Aiqj+W1QSnArPFEU5o=
X-Gm-Gg: AZFdTZdzD4ttE3L7xRfTb20PoraN7hqrgqa+FK0l5e/5LMKsFqmWC9ZbjCvEcCcOby2
	zTbamP7L2YNokPORvPYnEffElZ+3xNnlWPiPmWE1NEIBq2vvnIYw0KX8eeoEcaG2KsEgmIrLp8g
	cCivalNlPMBmiXqjwnG0WLpr60HwYUzGzYj5pbjLr3HtFCZzOLOLDHy8VRcnqA9a2eZp+e9+d0n
	qZlC0R4+sGyxFZUdO6NP0q4qM/vxkxEYoGwZhW6xZUrpa8HJGVGsMD10T1pNjnpss7mMIg/RjON
	ES0A54UzsI6A9tRboolyJD0Hbbx9KuJ7lhU95/7I0JN5u/TwOhJdUGvE2DvmODYJVueWX1prCqx
	KIUfszxcULVx1Owi4156oCvO3/XtQxJfbJLFt/ZKFaHbDg6jzLXfyIm5kIuIzE4tFDcksOw==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
