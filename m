Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796052308;
	b=CdyCYZ/OQg3g8Z0EQIgFzYPWVexE+VyDW2CR8GyRE7UWNnfUoOnTyL+bvpUSrlN0ECgo
	 KDdqFBTEBgPHVMqzBjHXp/udostP+SqiF1gssbZZ0jvkJlm6SCtQ83NCuT30JTNXjzHTC
	 /jmRfDTRJRi/4SrPz4ofjpv/lBxMu/JJPblM+owN51kOOZLvS0kCVQo7moskYiKNbdQ46
	 KJSLdtzQujqHhKPmUO9Y5Lz+UgwAx09hwHjBzXvep+GW5bREdM7KLWH8VXPVXH2X/rtNQ
	 jPjCj7k080pHfkioBlj2TYwMBVb77sqrErjh0KtFGasqpai9t1k9zwCYv0wMJsZnzNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=TNlLYMkZ3LA2hSkp2NiYbAKYU1jlu3hjgnaeD9oQeL28inyCSiP8vdNea+DgdbK0Fw0X
	 OIo+YlJPe0Z6JnNO7fj7vAQw6Grhonr5ZU4WaHxLo3OLEThyw3M9bxT9RARmix62p9lr0
	 2stnQ89Ok4lKPkJTdprK5boqXaZhww3MXTrKQidgIcxAQ8Qx0fRbZBVp2TpU6gKBQ5MZC
	 8oIab4XwuHJdwknSqUblRP47VZY+Rt++6g6N66VQC4aRcsjJWhe60z80jvpLvbljyBbiI
	 yCHTk61z3MJh7Ks77XG3Gtc7gYV87QS5/6tEG/IgsNJM4MR0UTjjdGNvV0Zm7YG8krQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=fail smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3FE606A31C
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3FE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so13383530a12.2
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=biO2Uq2NA9VtPIhvo+r6NMNmrBELfVw99K2Ba5mz+dQJF4yqnQR0QrRG+ukJIbCErt
         i0vwdYXPyemsU965YvLn7vkrrsRoTN6Tp/7Sk/27G9czDhcT7llXM1FtNUFaSp49Sd26
         2JKwiptz01a/+3cTIH+pGDAYvVf2aTxClwZAjypwTgf2fHAuSqdHBVUoczSaQ5jqgOg2
         bUzM6iOont3mEnShxJjEQqgEScyY+RBDNvem5zSmZLJQNGEm67rRRSedYAwmNB5wiWAA
         8dVWsgFmtGaK7jdmdU7fEuqOTDeJMZFyqWUCkdwuiyKyLVklolM+Qpveo7+JWQTKL4Z5
         fdhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=vjzR0vO3BuZDdftfe9fVEqrLdScaWrE8wNoG0wMeUl8=;
        b=HG1oI+Ytbght+spVghkh6YJd+a0KL1s8rs+7mKOV7xNA7FictFw3VWApWoOvDZ75UA
         pPqu5JpGhzLepVO87MZV6Yt4Dgm0ypWfWo6eGU2n05hrjF6PwX12OQ3snlggNyEy8j0K
         ZoWRAB9yFaKRn83cGjQbZp01Au4veF5vpj26iEwiHXcXdIdAs3w64W9h81sbMD7XBoJP
         x2p3lkm3vTsBlowpS30ILJe8qiacjDmPnF+3EzZyOn3T/O9iWUOIDyvziYM2QzWgdcKL
         ymnKQYHSl7l0cvKLhzH9eqZclw+p7zI63ht9hRe0K5LOtXT7Bos5pbNxCj6ksImY2OuF
         okbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=X/NOU9jXgrzyYnhpblk3hF9JBusfoZoulhHYql4IqD4jyLl0VI4yhRlvr97F3mzGMK
         K7P1m3gaaljTRg3oWDeD2Cfxx7EJUHOiAzuDTNUgT7OjHsBwnsR/brg3df+GSW/nX/xk
         4bZWeFqRiJ+xJFBb1DCDPmOoJG2uzsHCYfDfHRXMjceqkptfvrn/LtKHMM+sSJtJP0tl
         W23jYxKkeT9Ek5UdN9DJBlb181O4eHzWQ4l9rAbg8d6i0u4EI9yw7W0lZwKRoh0dkmwa
         yDg5kNtspQ4XcfaAC+2qs20AYEPBNLubuiujywe4aAWBaJgRguRHUA4u3h74huU6/7uz
         9OHQ==
X-Forwarded-Encrypted: i=1; AL+hErE3C1YSiDvbgqAUvI/MfiZNPt0nTmqOs1MGUKdKdfvFA/neQuRLJR9/aFuEsCQX4IhOiDJqS1sP56A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FRMe32K0xLQqQGOn3Nh84NIIqFkyb8xYvXA+z9BzWvHUQJCiK
	l17OYFdQ5HNK2+AQ8l0CVdwf9BHnPwXheQXdoZgtwWIRHlTO8o1iTjIazXFFbLHLe6aIZqqikJK
	uU1dfY4am5vlw563axKB4hNqaMVKdXiI=
X-Gm-Gg: AZFdTZcsQJjL2rGDVdh2eKfCbtC6FjAQ6dP1SMw3lNq6M7VOC+2cyd+XU8G5bsLimJ3
	2Rsa+LnwUy7WmLl8tYxUHkOVZxGfFqm7Tt1GBSEPUmOR1/0cHtJtObo8YfoBWn5dSnVJTVzHtTj
	k3DDGOr8NT5xXrk1Mjgi07ie0tFHNJEh1uITIkQMPVNKOWYdQIx9gbZN/JBnbVpOiMwzHBB/jG8
	/DjQZYmSla6z3p3pf09q20NweJDf6RxrOMdsIZtQBaFKuZd7kGrDPPWrvczCSwVIDBgIFhGJ5zn
	/w8kwWBiRlxhJQFW+oFXb75nYQdXv04jrQfokk7WdKVmlvW7//6vxPjYZYJYPFu7uq8m7dpKfbb
	31MXY/2soTaqru2rgglAWv8LvhH89xzt1ah/8eIjh3mXNmdq6PGURVjM/w49nb97Z4+LFFKXGJf
	n0
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
