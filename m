Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566145;
	b=1dz6dsNh9mrOLRAUBGDBLGLENKhTs6NrDlcAiEe5lcVvGn1vt+QIz2y2sb6LYitFqC89
	 SDAhbnPEK9HCY3HLubm/7dRBT5VIdvv+MS/CHrg0OpBR//VP9Megsxvx50UZMnUDaNWTZ
	 mwzbNg/3z+RpXAeT7W5QsAXNqcnzdhXP6t6CuoKx5OcHMWOTUKktALVTzLPFlF+fBWHG8
	 rVO0hKE47mmNNAeXwZc7ci9ZOehh01Z1Fli8nk8xgK0/Rp9NGFl77g/JEQDPum7iHfkiQ
	 eZYAomM0GwJzSPm6D34LbZ5UsU+1pwkNq2bi9Ke7ufa0xslgzyXW0KzG3STGjw4413g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
	b=HkNc/sAIQFEUO5HE0uf3jotyjDiO7q+ZVvsezThVhP+We51t2A1wIhkmXwABpvtU/K6W
	 LwLAgnvYMmNB38CxVcDMkOdvQZyw5xQ58f+pUIaYeBfWM1kIwmfYrNGukx3b+Xdltj8t5
	 T4LpWXMoLLkeHMh7/ZJmpVYQ2m8Lvsd49Z3bNCcpl0U7TBIjtspuuISH/vjdvT2v5CNMk
	 OD2GepO3D73+4p4lUZu0BP+SaMmFbgyer1AOtodNXTExS4hB8aOk3FGh/9CdFKODHzqvu
	 PfksawAAYNEMo07r8qY2OrRD9DdNZvUNK60T8gYXAx9Ky/Tpoqdove1ULFHXMMpUhaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07976606A324
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 14:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07976606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqd9Ygp+
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3377850a12.2
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 06:09:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566143; cv=none;
        d=google.com; s=arc-20260327;
        b=eOcDM5ov/pzAh3KQ+ItvNkzBYuyHqxdKl8C40+mbCcx09RrAx76EJe7bv+1AtW31KC
         5cdenRC2DDI744PHNvfQ4WTwU1QrW5gQE7B+wMFF0VcTJUf5rBHyLyqoQ8sJRdcrw2cM
         Ay59P+iujo9XpATGY+8DRbKchrHc4gLqGY+Iw38HgmRQXMwJ4E4SLI51EpyMnM1owVMJ
         O3vravLHUafuzkKGpjmcz61T6hDXWXEuV4Wnf444c5Foha0AgiCDNdbnRuDGPIKeOxsl
         NKe2PQmqqrJgHYbyo+/tGZJ0QkZXm8pPleBRY69f+Z7dZKtljDe1r8V7Fn02idKoYJZq
         0u5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        fh=WIMFsADs7w4N/mPonIfxrevAEz9rK/sK3dbTSOzuRaE=;
        b=jVcmikHQRVN47WXL8/kspyQ3wvV6zrT3sxvoSqdCDv8fwVcZDnwt68Ztc3QWkKqR/F
         SvMJ+7vlkLZgULZRZnrhRDXgQwZGNTbJZUnImDDOGmbiJN5GD7bYDQa0RVDVpjCA670t
         2GgKmUp7dLJ5v3Q2ZJNzcndwYOo+tZFPnDM6dkAOIYbIKS/lizp4MJKsGUvn6q8QPP8I
         EE4UDaUdsq7X6dcmSlcXGTsJNm5P3INlZA0qWQuV9Jg2hu+UCzLUqnwP7d4j4Yic56OU
         /4PDHAVX2cgCTayzLZBQpEbLyuxy/63/f60z39FlMf4ZZJ4caFlVR7FN6pb1A6em4WQU
         grZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566143; x=1797170943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=cqd9Ygp+MHM31dgK0mRb5YGO1K7Svi690LHFESA9ouBBhEMiKy7jQU3FGjMEDAvFBq
         KaTELCq2cRTcHRnMPusKZcdmSphMnPGvc7FkHZ9fqUOIxSjsEQFw52WCgnb9RIVrKjNS
         FTRLHP+LBENDPoVCLEFMaGVmcnJRLxQNFLz0N6KhGJV7UfKB9E94ubneyLohsnMWfJPT
         oHn4rVJth2JNxdaH6M5IGoR8+7bPOXJe4XAZHkp94Cpu+56DibyNiaxsg7B4ap18gATT
         ZQMgs29P6R7C/YtiwNlpxSqxhto/wHnsKiVdbCLptVwbbiddA/UhYQIqrhlbWvZWTTsS
         kGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566143; x=1797170943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ihfXsyUJ81GR7J2KZSY0+TZ6CC6LpY+x29hRbDnOAEw=;
        b=QEFCmrD0PkMjvZvW9Z2Yz1V14QIxMcAmDiMLNkaBXLYe+PG6eIcYZews/c++jE60uF
         odGo6mBh7eLlg+zFBieVraWKbM2NrCXTm2oaFsdoAFBOS5OwwgMxGatwXeqpPQnP3bcI
         jq69YqxE0itucRvx4L+adhu8R6XKiwiBWpbpCGJA2ss8pZfazSX73dGy2d0o9VpXJe7W
         F3b+KEGwrikUGhTzb8qPX8+lBVgAl77PtyplJzLYAV27/R52OvGZOC0Q/Fuked5gx5qk
         hPepnOjZX9K0bCrJyjGH2qWEWCKGsZOcK0v2UhUDYjvkYUygKZWeT+DdgKn5+kN66/em
         6cKA==
X-Forwarded-Encrypted: i=1; AL+hErFI0QxMoYw2yViN9TuIO7xKlJDST6VuNh28bV3vGNA2tIU8TtqEzbAIeBCMwHy616YBON8XDmIGA1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvmmdTIc+LrBsLwmPoauLTIzN3iEqFFfYSTq4Nu0XT9PV0T9pI
	AczfNOOd3b3jVA4ymuAO1N8KruBjjYTKhc88q8zE38XDXfP1tPnQffkw1rGH3fvMHSaHJmt86jB
	B18NXn8Fx3qMJ+LU22ybskZt8y1SVCJY=
X-Gm-Gg: AZFdTZer8QEEFP6eTorAQIj9xxi0Ct1B+1az1BHvcbSwBVL5Hb4MVJjcF18BYMO4WKf
	m01vt2lgqiaF4GeA+GV5ZFt5tydcCnbxJQIChS8C44CU5uKrBercooiWVxot/zG6s3/U4OC4EfM
	HeUDHAHn1v3eySIyM+sshCc2yyUvj97omncMEvA8VajypTnw8UuEBm5ff6406Cx6J+zqlZEwWyU
	9KfBpE/pGgDblg+BudPlZ/2HQm1B6cHz3vZJ1WkJglGuRGCKG4KBwOc9l/ZmOyHHwsCBFts7GM9
	P4R9bDjJ/4g3Q0oS8Yr2qkxMYO9ZqYXXcVAXq8yuplMJy8WeEurGVWg6ev2jxB12h4vnI7Z/onv
	Dl1+455Ot+nw3Qd79luAjHPqsA4aQKxGFo5dmgboufgN6SYcXJGF2GPsA4E4Q9e5KbU4BVg==
X-Received: by 2002:a05:6402:4441:b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6bcc2252c8bmr4692805a12.36.1796566143330; Sun, 06 Dec 2026
 06:09:03 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
 <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com> <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
In-Reply-To: <DND5GOIOHJU9.1BMA9RXXZL35F@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:08:51 +0100
X-Gm-Features: Aa3M54ocJqBJ7cnj9FKqHQ_WaHMapGItpS40Cv5iO58BVwf4nq28l5kv256rrYY
Message-ID: <CAOQ4uxjYcggYvcAsWUFOTfu6dFXSPMgu3NS+ffCwK10x4s040A@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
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

On Sat, Dec 5, 2026 at 11:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 10:14 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 465 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  3 files changed, 477 insertions(+), 8 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..dc52edee0ecf
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,465 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way to query and modify file attri=
butes and
> >> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> >> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2cons=
t)`) and
> >> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> >> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> >> +
> >> +The "file attributes" that this document refers to are an overlap of =
the ones
> >> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g.=
 immutable
> >> +or append-only). Not to be confused with "Extended attributes", which=
 are
> >> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`=
.
> >> +
> >> +.. note::
> >> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> >> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> >> +
> >> +Userspace API Summary
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +struct file_attr is versioned by size:
> >> +
> >> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> >> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` =
fields,
> >> +  see :ref:`Masks <masks>` for more details.
> >> +
> >> +.. kernel-doc:: include/uapi/linux/fs.h
> >> +   :identifiers: file_attr
> >> +
> >> +.. _fileattr_flags:
> >> +
> >> +Flag Reference
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``F=
S_*_FL``
> >> +flags.
> >> +
> >> +.. note::
> >> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_=
FLAG``
> >> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> >> +
> >> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handl=
ed,
> >> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> >> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> >> +
> >> +   - ``RW``: Read-write.
> >> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> >> +   - ``RO``: Read-only.
> >> +   - ``-``: Not supported by that API.
> >> +
> >> +   Filesystem support may still vary.
> >> +
> >> ++-----------------------+-----------+------+-------------------------=
-------------------------+
> >> +| Flag                  | XFlag     | Flag | Description and Constrai=
nts                      |
> >
> > Flag |....| Flag |
> >
> > That's weird. Maybe | Attribute | ....
>
> Ah, yeah, definitely.
>
> > Also I wanted to say last time and forgot - might be good to add a Valu=
e column
> > where fsx_projid and friends are documented (?)
>
> Yeah, I agree, something like
>
>  | Attribute | XFlag    | Flag   | Value Field | Description  and Contrai=
nts |
>  | IMMUTABLE | FS_XFL.. | FS_I.. |             | .....
>  | PROJID    | FS_XFL.. | -      | fsx_projid  | ....
>
> so empty value (or maybe - as the other columns?) for no value field and
> the name of the field if it has one.
>
> Or would it be better just as X if it has a value field and empty (or -)
> of it has none?
>

- is good

> > Either way feel free to add
> >
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> Thanks, btw I forgot to update the live html, now it's updated:
> https://koraynilay.neocities.org/vfs-masks/fileattr

Looks nice!

Thanks,
Amir.
