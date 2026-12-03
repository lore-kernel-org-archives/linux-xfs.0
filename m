Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796341560;
	b=JjC1oYDYw+NbIe5dS21fB3+oTe5Tc+vxdLDF92DpUX/gZuoUcEG9Pl7mWYas+k93zxZn
	 1arvS8z/dTvpjVbnKN3WZ3tM5t2e5Xeic6E4mSt+KeogMP+szNTa9zpb3rnfPaTaeiRf0
	 ZviEJkFDVGpenKe2OGTy2QGa3PKyNA/MHUBiu59nPZciioCHuv0roWF8o9Exw12VVjyV5
	 gCUCTubvHBkTZWOWK4CSN7FeSy9lfhYeJGzPP7wq7foF5+khc9/vG8vq/X1dOLGMLSr/a
	 fSvvAQUalTNboqTAuxz6ihKG26+huVlzBU7xUEtlImpx/jP7++fPcRxQQDJlVSD3zJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
	b=3uLvn8vTQoewuxkfLnFzmfe0joDOnqgcYX4iY1rHqzbQ7hXJopOp3OC7LLbETgSfSwLa
	 63x4nt6Txb0QQcJLDuJ66eUA50aBaS71f/QyNTe+i4TL3Kq6cDX4lWKfemFOJ4d8468DY
	 dzOlU6H6E77Aie53NVmgHQmpQbS6kzUEagqBlEROkLgRyIG0zmDeZEywPbMYk+FGo3zip
	 kQYQFh3DIQcWObaXpxntgPKrJ7nHHkN06heAQeTaYIqifk0rXy+/kYxOOsX9avYp9P4Ms
	 08L/Yyh0CZ8EhWAXovr8/EUosy6hHgH8y8fldHK1tqizVhoL/SiLG+72SOwmXTQkrww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA+j+cC4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE275606A332
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE275606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA+j+cC4
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c51c294cef6so55130766b.3
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 15:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796341558; cv=none;
        d=google.com; s=arc-20260327;
        b=gieegkmxpVUb0UisA7p00/kT1Hg1ID0kyQVb6ovL+y2sFFV3oUJ9XrZ77Jc29hmE5v
         3mRDXmTmvP9NijdWmswaXnkfKYmNzYCCHRVOaCrzwTxKGIXumvrzw4r4gsppoW8i+QMk
         Kgkfa353hYpcTrZ3Cte+jzwIF1sCDpN2ilEoMotF6QnPoL07Szdv5PHpfsCqkL5XeWwU
         Mgt3sWY4WaY+Jxvh/BQN5XxRxJB3nGhnG+wt5N4x8Hm5CiAmr09QR9ucXvnmVZkWtbRw
         TqmNtWVIq+2/tjmZxCMI+I2cqxQJK/2kapa/fbEb+TZFXkLn/VqfeBHEiWD30QbzxA25
         wZHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        fh=W22UqFsj7ymWjymUbHha223AWuK12IwvLT3I4EY7QvA=;
        b=BKf8E0MqBfJlurwtorYjeVsQ144BrkdGmvClJ6Um/ygQbK7/nV9qwyvIwwv+EjLZKk
         xZVeUw+zDzQrCrZHZvLc8MEfZ1wEH92/bLnNHBOl3pOzSNsWcg0xMOXga754iTkF4iEE
         TLSNBRvFj3cYLlE44u81f8Ve+5f9r5hHxpNYcgqfK4114uaCWXiHYFOFTl5PXvVI99sv
         XZUQU2tBsEOC5tcGqea4mekURz95LMUTE6UqJr+9eL5jPXS8jhqYoVQEGhwIRSnuvYdu
         bBaiydAwdZ5YXkoeO/pewgwSja0XwmfGo4RES3FNPL1hZd3jae7kCgYPPn0pUWtkCWYA
         iNmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796341558; x=1796946358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=pA+j+cC4Gpn4j+6FROj5NtdbsO/5/VG1OZ8Yw+9rGzNG1uNl4NcU4Q7swj9USluQbs
         Lor5y7LPQiNeSuvMrWN15ncBVOK3449YeDv7UBb9C/SS1HOlEytUYy94c7IRzVizv9ih
         mxZTPK3d4uI1gbQ1RgwaXF7BR2Eb9dveMPfZXFXkQkXiMMHEvQDKFc+Vx+7G1g9EgJr9
         rEOLQ2YTH38S3JnoHCitLcN5mK4HIJ8zmav3gFNuSR3gUQja64cUUXVJoimeDM3hv5Tr
         047yiqIf73YIx/C3Yd1GSI7VWYNH1CDjFum/46M2t3qPnbnImYlAWufqJO3jr0QNqxvO
         qW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341558; x=1796946358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=DtXoVvlSuhkIhImsRXkGf54uGJReYJgo4Uz4SHXunLp/5BBmNAX0ZUw5KBQ0F0Wcge
         Bj6BzRynDvuh1g4KBFxXuf3REPA/UsmChLpLsPYWnByBQJYATrPIN6QtCZl4p7K9p510
         3Xh4QUOcEVZplpr/skVp+UdVJAgDnjIYNahNnRCusBw2hx9FnHGBf3sYhuEYOqBRcCn7
         Zy4MTiNE0AkmLfjFe7v5gEyo4XWU9dEVGsWuETwiI5Wj7W0NAxlpDBlT2ehvlNS7iufT
         Djn0SwbILrhEfpejB/erWEVoR2AlFe/O/chcGSlM//pI7fah1BalqsC8ZnIcwja1Of7W
         IZYA==
X-Forwarded-Encrypted: i=1; AL+hErFQGuwmL0QyQF+3OIB5UZJFbln/AInZykx+Bwvo1OSGldgtVLV5DhDYS7RySHUSvwm4UazDfSR4sE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+15zdkzXRzRE26RI+s+5Vrq2G2AZRc7Og4x+B4x3iNY8piRr5Y
	CbvBCUXbaxztbroXWcDfbk6bEQlWPIe79bdfqY9ugYzVh0MQUKIO9MqVRLIH1MoCrr7zFUcHPKP
	+CUxgFm6QkyUojN5xSAUFDhurwT133Wc=
X-Gm-Gg: AZFdTZfyLtwNHQlE0ZDDQCZyaBhrmvthumjNKAKLkEAY/RWHTQIDZ8kgctydQLNkAAN
	UOd5BjVKdJl9Zq4ofB5+zdHW1yokNE+wIAhv7c1s50gBx2USMYihzQphqBcz/p++R17OX1X23OR
	qf7NX+WsheP/xe8SfZxKNz1LH1PguslNS9tJLyIXMxX3Up2wwRu/bxhBI4xar5vXXcIFvQxJsnA
	PiVpd92yTnlxE6c9YutI/D2iEsRUfuyV5S5ZSktESG5cXAeeYfPEUtVDapdDRaP3ZhgAa5/yfQt
	isBVv289CstHcDfK8txwjFt1ntRTVllBtYwtCweqODK4sA2jSp403QoXXO39/D932MEBCWg0riZ
	drLP2WB9cUCBH4Sy1x6HIjO0R0Y8vfv1uVc98Tpe6zJ1wbgFucZqcCsULPrfnhugx14OlzA==
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c52624d20a6mr12024966b.42.1796341558133; Thu, 03 Dec 2026
 15:45:58 -0800 (PST)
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
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com> <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
In-Reply-To: <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:45:46 +0100
X-Gm-Features: Aa3M54oh-XtkiZ1_9Zkzi2rBbkLLsuDm--NOTqF8TrfU_sBCQq_9nBJma0TYwFY
Message-ID: <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
> > On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> >> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> >> >>>
> >> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gm=
ail.com> wrote:
> >> ...
> >> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >
> >> >>> > Still very much not happy about this section.
> >> >>> > How about merging only some of it with with XFLAGS table above
> >> >>> > For example:
> >> >>> >
> >> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | =
Flags mode  | Description and Constraints                           |
> >> >>> > ...
> >> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Cas=
e-insensitive lookups.                             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Cas=
e not preserved in directory lookups.              |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Pr=
oject ID value flag (VER1).                         |
> >> >>> >> +|                                |            |        | Updat=
es require ``init_user_ns``.                     |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Com=
pressed file flag.                                 |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encr=
ypted file flag (fscrypt). Read-only.             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>>
> >> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column=
 so we
> >> >>
> >> >> Yes.
> >> >>
> >> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) an=
d have
> >> >>> only 1 table instead of 2?
> >> >>
> >> >> One table, yes.
> >> >> Writing all the flags there like this and their hex values:
> >> >>
> >> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> >> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >> >>
> >> >> I think it's just silly and has no place in this doc.
> >> >
> >> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vf=
s-masks/fileattr
> >> > (don't mind the unclear writing in the note above it, I haven't read=
 it
> >> > manually yet)
> >
> > In my eyes it is ugly, because it looks like a page from a spec, which
> > is not what
> > this doc is about, but I can get over it if it means so much to you.
> >
> > How exactly is this:
> >
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >
> > Less informative than your expanded form?
> >
> > As a design/overview doc, what is missing to you when you read this?
>
> A way to see, at a glance, which flags already got converted to xflags
> and which not.
> While I like this because it's informative, thinking about it it would
> be pretty useful for the
> > Please document the rule that a filesystem should accept masks on set
> > only after all of its writable FS_*_FL flags have xflag counterparts,
> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> > EOPNOTSUPP. Until then, use get_only_masks.
> part from the first email, so developers can see how many of their flags
> need to be converted and decide if it's worth the effort or not.
>
> This way they don't have to grep around and still not be 100% sure (or
> they just make their LLM generate a table like this).
>
> > As a design/overview doc
> Personally I don't mind if it's in this exact doc or not, but if not,
> where would we put it?
>
> (I am also totally fine with keeping 1 general table like this
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> and have the table with only the conversions by itself (like in this
> patch).)
>

We are talking past each other.

I didn't mean to remove any INFORMATION that you included in your
docs, I just proposed a compact format for the same exact
information that was in two bloated tables inside one compat
table, so I ask again: what information is missing in the table
format that I proposed?

> >  | ``NOCOMP``       |   -   | RW  |  ....

is a non converted old flag entry

> >   | ``COMPR``          | RO | RW  | Compressed file flag.

is a readonly converted flag

> >   | ``BTIME``          | MRW | -  | Birth time.

a masks only flag

What information does it not describe that you want another table or more
columns to describe?

Thanks,
Amir.
