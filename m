Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=4WFAh0KA43PLQ2CVcEXgO8YosBbNiT5HmuHRtp6+UPtovqvcZsrWI5Ey8GLOjcP4h0nP
	 aMGZXaEtUuGJMp3TFfDlLo44Wo70nRVeZVPAH+0vEZIM6fvIXD0uZ0Bmcd5gNwECr3sX3
	 gKMqyfnTVsm67xtjvyghZiWFtkLf08CNEBOJlqMqjHoCmenDkWMQIqqwGJ7e//Go8ZU2Y
	 EWvSfs3EC7cRvoR1BFrTzB0EglsYFeFUZer31enuyfcK6qhZX5xCp89Wg+qAyMCRP5eH+
	 DnNga6Q2Zv6eSjeN5XSyMloimF2SGCyqI+dmB3JdnWU5SaiODSZ4akcVeJ5CYQDnPgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=HS7jk7+WlaBxgyWqr2nZ99fJKn4FWeAeA9UPdtfoAVla0lHin1R+6XU1g7i1Sz2PjkYH
	 OJdnnAv5KHwSiylrYbLDYM8I9IVXREuP3SeU+kG8AfnVAOo6pDxNRGiM14lz/2e+1qnJP
	 XgXYsIXq2RdZoEKy3ELDPLgKWPMzcShAM3iuLJmRXDfqc4ZIcVH0+IX/1D8Hiddjohov/
	 M+GPdrbn8oyXuRf/kGcXawKV4YUSWhGIF6sijC57fhyumxaSF2L32DfHNE8WBRJWVeLT5
	 aKXMkvWDd918N3EKHQWfFcHwGCyJC+ETI0wEZP4zBO1wAASMznprDzyUB2fwF6RWmLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FC4606A322
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9FC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so544873a12.0
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=i77xhU8puMsbnhxIXFvZx6xUX9CfACo3wnKdX8n37nGw472c6KuxKo8JIUGuveRvZl
         yQFsiDab2mPBVfUwVPiOxdHqzx865BDFJWc/XMmWcSVI5eqszxwtIX2z8r/pOGEbZh+9
         Qed+euJag0J7xDyUnEpLyvapdC9k/zLClzLcgeyAhaN1R/DAqc99YXbuN3X3OgUznQW4
         zTaLZMx9Wix9nyyYR/JCrY3Sez5vIZuiGooI3nVVbGETLHFpnc8zj1YXE47KlNUJuOeZ
         76Orh8Cc/gkWK/FRL+Gz/hWPubGnFN5rGocpXMnxJZ21z7WWEtMKbikJNeB+JRIjzXjQ
         N2UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=WYSX1x155yJBpXXRLk3zl5z1zc9Bm2uCwWuj6Z29jZA=;
        b=dFNx23gQ7QiH2/8QOZvyf3jdpDKzbmA6LPhhyqMA25ej8tu1RuamneH5aNmHB3iiUT
         Y4HKMTKWPgpBr5i43gP5DTecuIAsDlbM/Y0f1L3eVc78kAxi/EkdPoBfBLur+eOYOtQ2
         Qpy0BVEyPACHtse4/uLov98f1B0MeBkwHQa6bfHKUAHat4djv1knHe/viD9nhwgdcfyG
         oTXbHu2V8iSj4iQB1RHDHYtomViicxue5I6F82ZnxyX+o098/dHaDl033e86LWO1Wcw5
         D3N2UdaoCtCuhq0S5i8OGc3pI5b4jaTwq4EtBXfnAF/XJY+gYUpaw4O+LO34gTzPDkh/
         0tyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=HJwa/fhu6WlnuwveNKGWeX6PalsQof6L4CvB64+dbz6AxdE92OFa3kvYEXFBeP217K
         OmsLtOKtkuOBvd/pEnBTcLY1TZhHE77BVH/3Kf9xmtUpki54yJ6Cc4kY1a30xvWnTjrf
         TehczY45bYTrX8HCUdZdXslLzDOhZ/QdcSGPKYjqcExIc0HqtFOtGYxzSGsTwUX8PtrY
         BcfkqIaG28172QKXHIrUX895dEOkZkNfEPMlNxCgGECv9bPuSKPuEYwuLxpwHDVyBndC
         3kDDtuqzN4SkVNdI9eqIpFCfJoj6LcYh54bJb3UkjFVjwWLwtMjPlTyl8xCw5dMLYTn8
         Xv5Q==
X-Forwarded-Encrypted: i=1; AL+hErGjSnyLcbR6LRv2pvmT8TuxU0qINRcr8OX02a4OiEBg0E6kV2o5eLYEkb61uvr3fhv5BxviHNf00Z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LBXJ/d+QZdGojEbklD2g0qKFVDeWbkWn9euFyb8/YQ3t19Pyb
	cKIHvf8Yme48AYV4JkJX1l6vEqIe6ntZ72/jguje8y6EAxZ6yYKQ2Niq33rS5G1ptyDI/m66+UB
	2PQ/t3JLhfd/JiW3pOZ8HOfZA2ZJm+k4=
X-Gm-Gg: AZFdTZetXvdYYcVoXVV2my/dVAoV0ld5NpnFgC4OFs475hTXcU6X0kMUaMNYYwi2b/E
	bC6kMX4xI8v/z6xwEm9OKSSdIWMz2AvnEHuzOPa4/2xkVKUvKTF66q6fB+jc0hgDab8WQGRuhx8
	o2vgY3En630aUZywiAny5uRhTPPwHbWttJ30PvKoH/wuyaiy2qwP5e69O8XIshzTIqO6nwPvE6A
	LxzQgPfO0v4j1AhazZQFetgxjAgUwGvADnirRY4uhxUcKD/bRpWTNm0GLjMomotvMdJaw+qS6Iy
	qc8iJXQWlENc+HaLXzuYt150WZvXFt57I+twzS2jIHaccg2mupyuCKd9kz7ZRTV6zixakfdKGDz
	0LcwnJF+bgD8I0ixmhzhBzmhwqzHSOLnLiWrrB2/jNBYbKy2c4gNPbqP8/sl4+IStKoDKjA==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
