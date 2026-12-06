Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564965;
	b=VHRZRLdxPP/o3Iy2fwILqwuW1UE3Hf5fK2nfrZSEECZrGOrMJSBYk1ps6m7Bq00MZqsu
	 AEm1XR06Ox9ab6m7StNY6QJz5A99ixQp6WKKKSuXvX5qRv5gUqFMUXvpJcokDkpJV0SOb
	 IYAXADOGk6jWat4c8dMyktRqljM6qZQwf9uv6fbAgFtLgs04nG5pJ1Encp/KbVm2qzyy5
	 c7DUMJQbalcOLrjyiaNdtEOwbAHGCoXwu58NQbdMmAegpQ8Q2AhfU2ck7bMEeZosyUhon
	 ca42pdIyDHrPmZTH5Z6cjfwFbeRMlRfguCyCJEeaylMIRGEBEvwRAVkeKvMhJhvzyvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=ukBWGzV7R58sFU5aiOF45z8jM1quS1VoMOf2kc6MUgs7j+ANb51rQwPEf5TykJtOJThM
	 eUNy/DU4m/jp7bwx5mneTQa8PTc7BycA/rmPeCe514AlnGUbKwisIRc8glA96AiO25buw
	 cbFn+fgkAeR7u+20v6/rMX1YaIMYz8/H+3Iqcw1ZIHSOEvs7bX7bdHwxNduToDydHxbnq
	 2qP2n1pbjJwC/EsRd+Bw5RqIvWj6y+pW0wttCGK1InXn/4cuDvOclHY7seMfb9LUIEUGv
	 +waODqfrJJRS7CTh2G46uIHj5nlnTaTr1KTiT/QtE+jk1PkcytXjJBhyodX+DN4/kFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B71E606A682
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B71E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso3067844a12.3
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=UnN1zOrApp48QuDMBMqqRaxEmtf8byDHj1Ef//p72ry7WMp/nYNOnP65Fh1i8y90Xu
         csAjw3VDIk23jUg4WX1sR99vP/kjcUa1gIjedP7LwJ1WBjOFJb0wUoTiD8ul3mEQnlYm
         hBMq5+vEM/K56oRBiXQG0kouNDwF2oQMfYYGs/RrVoV26NNF4FEFl1u/a/6Xsb4ZVFRI
         XuFRRbfDqi+ShAnMQE1vomZx1mZ7WVoJIvzUvXkTNjUAxAlIZk8xeONZExo8qYMEf2/4
         stZ01nYY+Ho3XN50YuCVTQF4PLVSDoxLZ4zgHflsSSeSelvhsWeCLufnV57DuAcKpWCJ
         Cg5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=5Wq+3UUWaCkhxS2EKPNQ1Ya0fAPd6CIAIe0S+mfMYQ4=;
        b=RFvmu+S1svCTQT2rfx2wLYT4df0BQYnt5KuZoH9id9KA/wsuEXOoyKpIjfcJzvOoH1
         Ir7f4qj5Qs+pQ/H2yAP/ti53YfjcW1sfQvr2M9OSKBUBZA7OKbEMJ8Fffp+B2QVgC7Dw
         lINDl8um+BpbSn616dQYW4rQNdpB5waJ/csIryPMq3QyRQZh+nTa5O+jDl5w6M8JMpt7
         tykJJRT9MDCTa5zrv+7SM+N1alXNuHjjndwAHXZIeEA2l0VJaFTKMP656saatWk2Ir4G
         iGg383LbNv3vWI+5e4ZP+GPVXgraYuKLsf7tlTPpq9rr8iyAeA0bY2LeTFjG/ZAWo5B+
         w6IQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=GMSQ96uD7RXx3nY5kKaID+FTltm80nlsFJ3vHRNUyz0AsoDymlsL58d1bKIOcTnx8y
         sasVkYcCtNElMpFS9AHPRuTR5GQ7pKu9CJXpEQYYmkEe8GS0sN9evJxiEJDdOw/ClgSw
         Rhn35XWV4GXduYzxsc+iImPCyeOEeqmHqGXfM08zxGpvnbwyUw9IguZQ1IvKvbWUWAj/
         DuRY/tcXvINAd8UYe3HSqBTDU0TeqJw7KmDdAZtUE15dyMZGsUNX/KWM2z6DNvDxB1cO
         4KAxUYnWFPrTpbMB2ECyNNeyoxfJ6bJO3h7tkcwDjuhwHBrIRI5NyyH5Z3xGzU96CfKx
         eiUw==
X-Forwarded-Encrypted: i=1; AL+hErGowV9i4pxSpr16X4hejFcu9pPQpYCs3FGGwHoHIsrdEOOESX2glRLOSNq+FCbsKIUTAPDVqYx9oeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhanBsseJhyy40I7MPFW1XWYm8zy2GtxnUPfnXeSeTIRFaZUcF
	vt+KPbi5nQSZ4ZMcebAjhjCbNtXxmUhqv6v9DoKM7tX3C6hHRiN1UMoN0vJaGmVEGS7D4R25mNs
	OgASDwSHkgk9B6XEy7XMK7vg2CgDCiDs=
X-Gm-Gg: AZFdTZeNLv82eRKWeoFvtdl+aaA263vMKsR+nmcrJldiz/PBtYF+Sz0r4xQtNsYtTew
	SK75E5EzgZYZ03MKJy3UBucBHWKU8Gab+abzxew6n+pdPzbPHfSq2tZDYQ/sqLlctrIaYvx4uV6
	7fgT8xdPwJtp7ibcZVVHvw/5bUQtv06nw8JK5IClAuimSDwDxchPmjmenkguZeSoD9L6fOKmG+1
	UkA2KwYUGnFbhFfreraLAZ4qkz427tKIZB32i2hNJkkOkd2/BK4chEYk1wZdhD03kDxH381jY1y
	2RCM1LRfk311KScBylZSjVvgGXKBCbOha7o/R7ZQtGcwGvfrWYPmmyT5sOLiM0Gb+Api6+kXU45
	MTNBiZ+nqIbR1RqE13zbkVgIqka1fyzd7iNXMP+N2noeXHU5blmKVy4VuDGg4gQEKmE8vCw==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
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
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
