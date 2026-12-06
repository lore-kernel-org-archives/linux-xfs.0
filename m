Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566353;
	b=FwPq5NUfecNn5WwEzuFQbCH8zBkv567uR3wlItCir4TsX+C80C0DdOWflr2hadfyXVQO
	 L6eHdE/4/DVHvGSDgrr9EzOC8Xg4rlYOI92juu5sp689zpIvtm1v9n4tAsUKjkEVcXNXa
	 HgXUe1tDgBLwOMskM8Wf1dQB9rb1u0rjjit29lxjv0DH6OB3Y9+M9ejwCU4XUtOowS5lN
	 v90fTUDVn97PnG9V/Pz8eozyRXHl4Ack6EukT8jHmO8hRQhn0H6zmSx+zrF22Wi6DDfVD
	 zd4I72fGzjUsUB7RX6r871Cabg9WEvL91c5YshNu1tdjuACBiu4Ba7CXd8tIMlKcAuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=LT0SzUnwug+Dp6OGE9jnmIJmV5WbxAq+wprm2BTAilFa0DLbH3NJj0G+inhMbJ9oI9Xw
	 ua1drNeSlnifSYljl04MB+aFiq0T3abGC/DiR4YNJzUIvgptK0cb7mgLpltr2k5QVSxe1
	 /igYtH/TdQfJ7XQMhqivWioHZjRh102IdESJ/a90DaemFFZ25GfNsz+EbonNeaQ0/MFC7
	 F+e5x47IbfIv7W4QSMlZGV6/KCF5g9UZZIyiTUOrDtMFxaUX1EggtBmmr75FK5WsskgQv
	 iRptALyZ8y4PZpJXlM+JGTG6n/Yd95HccUWKh1eEP5R5bIHSgnqtUOautkxSyaZN0oA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37751606A33F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37751606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3538237a12.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=PJbXGXkkrtIbFiuKOHVtqRZFl4UPlxneF95zuf23wENzslus6hKcfrQWtxCwTOC4kv
         f6gQ+W167FVushjsAONTr9RUwIUNiSxVvPW2VAYCRK/GDM/VOhlmH/lRJoOXsgwpTRN5
         rShQ0XMX8ioZ3qd5f5CvwBWcDrCrHd9cZ8fTgeIMb25QiZBKPUVlfFMTI5EjeVrsONi8
         JnH2AlF/W6EX807z8Um9UmKD2yh3JCq6uEdTfOQW4QUx4fBaX686ncLplkxJCU0cFqRC
         4Wgt0NgCYZhI15cQFLsvbhqoPpK92U/8eN9O0HiISVvvq8NoRVMPbLcZpHJkN0Sa1Evh
         BKZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=gF8X1pFUSk6ukyMI1DgJiIN7UxU51tqiXCsVnRX1tmg=;
        b=GW5ZWn8QirkzcuZcprM4CNTIFPc1UdeMksRf22eMM87omPENZoehPjxd+Ma8uw8fN9
         onsyEyM+iAbn6cuG1aeoIY8fGt+t2pr8FUbDWnBLEfoQ6t7/fDkBsGE8K/53QWLKT15k
         UnnViODX107Rs1NLDnygNdBQTVsmDQzd9e+t1I9StrSuB6QEMW2wt4WjwAVeYOWLeHaC
         sSvfh4YNUkxqoncY5enjyQYksK3nYti33VY9MdJb51NZP6NeXJDj4qo2X6IHtG1ASSRj
         Ya9L+VkBpiJ2K5X3U8DjhjLhdqRIZyutds0zZ0KjH1e1NLJKcqsRpC/vR9EAAL/eQLWE
         JIvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=z220qIK1pIdI+Qw5ZB7CxGlwKonTYbgW4Yt/5yIIvnMwpM+7CfsdOvSdFRGkwbl3so
         JIpGG+DQiVOousnfaruYDG4cCAMXgPfEaLcdveV57pQPMzkHwhicf00cbHSk/WLXA++6
         iTaU05ggWJY3hVqO5flKpRV+CNDpm2AM5Aj+JDFIx4TcUWhwtlbQrPQSst5i5EaD4Deh
         Swxm9Iwmfv3faTQfKyGNICgh592Gmdd3rcyqbmtg6dwTHvegbIltHw/R4mjLbXcMV1Xi
         s95XY7eqx8usadZYBKr7/o9Lbi/J6/uBJQytQCIbxyP9d/qTkxEkt4i0eQKxwkMQyKWH
         GdIg==
X-Forwarded-Encrypted: i=1; AL+hErF9bSrGN34NqGe4K1wztkFcf7z97nncVGBxclvLFvL6gQwlUZ5/FrJB7j6qXOTBhFSN7ztPJSQTb2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfPkWUsH034xHNrgki1Z86SfN2OAd5LQ2RxUTnJW1xz9fr53pd
	06DMhKq1v63EHZd5HORMNOfVx+vNsFflIxxKMRV6wEZKyTITwW7EUNNXvpWxJqqLU1b5fDbGtgx
	iUZ7pAKUCg6Ykkyp2UuG3z49XRn6rGmg=
X-Gm-Gg: AZFdTZeNPp05OKlG4x/MquQ3D5YOPYJavWd6n/C5fgjJnTcK11MlWZZ0UnMPXrR4mwJ
	pWMrhtcuSbm66+MGbzqJ6qS+aGbGUL+k7Dmw014thkB3TOoZF5xyka4Vji5BoRGcdKY2YHjwDKf
	WK+KoBVbWdTLKRVtP4tTObcTwvxK3QBBY6JNcf/dTy2xRvAtt45/aiSo+5KNvdtWJcHxe2rGmx5
	CIOvnR1Zs7CdFZ0+F3bZin7WCJXE4ptFHUOZiZLyPMnn6Y2PMivCQ6/LoPuaVVx3PgYQNpapd4f
	QGM66n8lxKDgFpYgjMXOuaIxEejo2j9oetSiqnQSaxqIe0IMLn1F2eTYkAh2hQxHh3LNefoKY5M
	czm346tx6nzl99peVqs9Fnx6Rd5/epPFy3hxlDwdPCW9CLJdAQ9P4sQu5RAPefTafpHtgog==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
