Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795990819;
	b=I5Ov2NYUUhXhSyd0nO2nIFyElLme+CncJeAJjKNsCIeoOHWec2p6EIl4p6B8S684s0lv
	 XEi2lyWyxCL2O6E5XMJJR6sqD2ch9rw1KOWYcFVmo31ALG/OGhyrEClGsh8kJgoWNc0tB
	 /14S5Ip2VMgBZipIch8Q90L4ixhIpK4PHFqri8iBSgj/vCEAx7o7NlbxJY/XMlN6kKlNi
	 6Az4X4mUWpRKq8wy1v3oC1sRppNZwutwjgU9vdI+YTzoL8z5FWBjSzpSRVLvNcySs9OcM
	 f/DxfjP8JHBLkYH1/NvNANMVVGOaJU+uop2dxplI+ravBItGp/C4g70ynw2KQoVqYWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
	b=zxJ9+Me81U7XG6ITH2re3nhMXm7vXmxRXyQ/EBSJc9btJX4NlQue630etFYsB9MkHEDc
	 SyaWGJ2bIrL3sPTpkgu3gbtevaOuOmI3eS3BGA8OfUqdt8a1qWo5fH4/6+toGaHJ/Y6Ov
	 xvxP2zr67tLmxoyse2Ctu6+iHaDQvMxdzjRg/qq83xg/G6rjFXxb2ewpv4Uwq+ED3KE8x
	 N+25+fW2KJ1fVuvtamj00+roXBBn3uQ3FeWexOkYhRq1sKHHsA1kRpKkmSmhWFw5T7Shc
	 F8QdbnuYs5dSwT5ps9K2gTDNpc6EyjAHC/BDZ9OuM3h1BtOIPHvnW+pSAxSGo2iWp0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYoEuNDr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9F5606A32E
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 22:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9F5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EYoEuNDr
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so15317824a12.1
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 14:20:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795990816; cv=none;
        d=google.com; s=arc-20260327;
        b=TIzMx7uX6RMfmkCrSx2GXiVnfWRaAxpIevCvZgp1wJ15u1qmyqckV58DdLhfcnofkq
         Rqdg7NPzDcBabfD5b93gKi29Dp/J6If+8lNWWzmZ3tQ0YW7ZCW0ozhNYuXDYGG3LIQnX
         zlpKNJ3ElE7YhgmI7JijkJxU7lTEk1WVNBtqksw93JaOGQdIIb3Nb+XrifPeJxXK3QXd
         FRNt6F+7675Q8j/GBN8jCsu+RsZ8uQ2oD4M2d95br3ggfnxpG4U4rf2HVE8/Yj2E0Qh0
         qr/kF6zDnlpi0IDZw28enbo7yAhW6OpRJ8o9bOmK7zc5Xi7rHJNDJ4Qw2yYpLqKyOKV3
         UhOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
        fh=TIXmeTOKmfgCnpmQqG7jFI/ybSITVDbtyEWpp444UWY=;
        b=oaUFLZDoeG+Ig0cMhAmkMhIMpgZ7CE6Our2C+5Ugb5mhhz5GgAnGXaBtNqDXd1xpJm
         vv1FbiXbVjvqoNOPymh/Tu+PEInV3yLuuJQMLDR+F7f2o+4jCQfES62A8bG4ofcu5gr2
         3b5n0TXFnSDGUmv9Lbma7R9/fQq2tX2UMlxM3FcVcHRpCADlogG16/CuQUGjoSQCUNYZ
         jqT+ji5r9gFoBExO1WjTmgC4+wDYzu3VX83UrrmyOTrNf402k/SSPU4DcoOTthb35cO+
         J09DoflE/WSal9JgUr6OLgZlfN3KwRSY3krpNgaW6UcDmEaK0ZFAnplLlOK4J9oJ+q1P
         Zy/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990816; x=1796595616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
        b=EYoEuNDr3eKipSFoY0qMKaoQQG9vanifEGwC+KxAfThsWvDklbykPfybdcqGcb4YBu
         IFY2ShikLqDYaK/kpR1+F4Ij9qL62+Bio7CPGP9KLZ0vC+VSsR+Q+xA3mU9PgK0l/1Lx
         AZOHRp9/pupGN+Aw+zk0UL6cJsTDxec5YZFXBbem/tvjZmkyg+MEnainkWCdChS+gTys
         xSqodQHiLxmHXFiq2V7oB7vsx6I6NIT5NqmwfHgucZFL4UKB9x9YfDt7sL7/Fbixl+hC
         rCmcFA+OvI2WYApTVdD26+i8KYoSme6/jdcBaZRFGKyCHlf7V22jO6tKrbrdcyfvAYJU
         qdvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990816; x=1796595616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lK46hgPHs87WImHDHk4tlijpfNHEisvCGIdjpb5UY8E=;
        b=r1Vtf40P8l6uBHYoYp1mJQFxRn4/KnQoLnKUc6FPOQM4cewXH+aG99Sz06EHYsjH9s
         WzjeU6GMILluOIr+7JQGTFKfOSyy2RUBWlROaD5AQPkgj8ssO3c7Qly4mYngAYl8W+aI
         l3ygm5TDAM7CdWQbCuDcIzITkuaXM3OxdUK4S77x4+cxCdqvw6gZ/qV4V9p8K6xhdI7j
         xsoV9KWY2kq6eTS3/0Jd5bQAwDWh6gVkbTGvL3FNXOnaVy8J80hqdLZCTvmu/O5etBE8
         JmgLydQjO6756iBC1YmPOtYQnnr08cucky6hcyC/ymjFj1HGRH46mOI4nsXRDkqdBUDJ
         lxCA==
X-Forwarded-Encrypted: i=1; AL+hErF6+XN9/yrfpL2kYxS3zVGbRETe1TzQN9pqNRWxcwFMTiWuCi4tjDE7ID3sWiwb1f7zCwDQAHf5g28=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g/PSo/ewl95A8Fc2FlBZYmqFZNhI8FZ0waWJj6EyLlDUlMS5U
	VfChYGl3x5G9086DZXxktXV55NRaozbWuz7eFvcEnFX4IJ4Ma8T7YOCgqoodpJX7coWK7EPdFHj
	ZUu1FE0fRnFZbpgGvNVpy2iWiALaAwIA=
X-Gm-Gg: AZFdTZexw1n8/01EXncfiY0JEButf4mtxIs2H4ypqfdeN8DczdqYavynRAUZjYHhwn/
	8O/zlDo5pPL9jIJh9gyusW+yiWjasx6sYeavxdSGbmEj7agaMhmtcFYP8dItGwYRCtHG0YPakiw
	QMj+Gd7YTKDnDje6PuTuSaydcmnuQmaaZNarNWd0zI+ZXnEADWyqo4YcU5E3ab11u/Lf49L4zaq
	cJKj618h0IJH06G8ukpRZ2YLTkOrhNdDowBQ9x/M4lTD+1tOGMBNdDRaJgO2f9Jq1qtgTnKaGnJ
	pOngXYulS06kHf/0wpv+wwvSlTKE2JYCIeA7W0n+/rLfZvDNtXUHoj8OIRGRlREhojBYzTJCmvu
	uapoDcrkU7GBXbyNCRYB+FnNKt1S7ahmnHegFzEfIRDXQJ0PZT/FT6oCRDkESdDZx7xJz5g==
X-Received: by 2002:a05:6402:2403:b0:6bb:aaf:5d94 with SMTP id
 4fb4d7f45d1cf-6bb0aaf5f7emr13298134a12.25.1795990816258; Sun, 29 Nov 2026
 14:20:16 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
 <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
 <DN7VVT4M4YY9.4EUUP2I5N322@gmail.com> <CAOQ4uxiP8yEV_t5LdnBA8OMcgbt5f1qXbaL_R=fF38t3Fcr4yQ@mail.gmail.com>
 <DN81AVT49T15.1RYDUYZ7F15B4@gmail.com>
In-Reply-To: <DN81AVT49T15.1RYDUYZ7F15B4@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 23:20:04 +0100
X-Gm-Features: Aa3M54qElD3c8OqjVYobMxE1Gt2FMZOKCqUT3F2z0Ik2_Tch5hkVu6r6FaE2ifg
Message-ID: <CAOQ4uxiftQsbaQfH_ckE3uahd90zkS73uE_ZkprAagOe2AvM8w@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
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

On Sun, Nov 29, 2026 at 11:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
> On Sun Nov 29, 2026 at 10:18 PM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 6:51=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> On Sun Nov 29, 2026 at 10:12 AM CET, Amir Goldstein wrote:
> >> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.=
com> wrote:
> >> >>
> ...
> >> >>
> >> >> -       if (fileattr_has_fsx(fa))
> >> >> -               return -EOPNOTSUPP;
> >> >
> >> > Something about this feels wrong, meaning that the filesystem should
> >> > protect itself
> >> > from getting called with the wrong fileattr and not fully rely on vf=
s
> >> > to do that.
> >> >
> >> > This over trust is probably part of the problems you see with overla=
yfs
> >> > and also creates problems with ksmbd over ntfs.
> >> >
> >> > We discussed at some point a replacement for this helper - I am
> >> > not sure what exactly it should be called or exactly doing and maybe
> >> > it even needs to WARN_ON_ONCE() if an internal caller passes
> >> > unexpected fa format, because this function now expects a certain fa=
 format.
> >>
> >> Hmm, I'll think about the best way to go about that, if returning with
> >> -EINVAL or WARN_ON_ONCE() or both.
> >>
> >
> > I will answer this below..
> >
> >> Actually, inode_set_flags already does something like this:
> >>
> >>   void inode_set_flags(struct inode *inode, unsigned int flags,
> >>                      unsigned int mask)
> >>   {
> >>         WARN_ON_ONCE(flags & ~mask);
> >>         set_mask_bits(&inode->i_flags, mask, flags);
> >>   }
> >>
> ...
> >> >>         }
> >> >> -       if (fa->flags & FS_NODUMP_FL)
> >> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> >> >> -       if (fa->flags & FS_NOATIME_FL) {
> >> >> -               new_fl |=3D S_NOATIME;
> >> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >> >> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> >> >> +               mask_fl |=3D S_NOATIME;
> >> >> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >> >> +                       new_fl |=3D S_NOATIME;
> >> >> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >> >> +               } else {
> >> >> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> >> >> +               }
> >> >>         }
> >> >
> >> >
> >> > It's a bummer that email review has so much diffstat for what is ess=
entially
> >> Yeah and that's why I love the --word-diff and --ignore-all-spaces opt=
ions.
> >> > indentation. Sometimes we need to accept that but I have a proposal
> >> > If you like it, maybe the diffstat will become even smaller.
> >> >
> >> >       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> >> >               mask_fl |=3D S_IMMUTABLE;
> >> >               linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >> >       }
> >> >       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >> >
> >> > [ no change here and no else ]
> >> >
> >> > ...
> >> >         err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_=
mask);
> >> >
> >> > consistent with inode_set_flags(vi, new_fl, mask_fl);
> >> >
> >> > Whether fa->fsx_xflags check should be logically in the nested scope
> >> > is a matter of taste. I personally like better the smaller patch whi=
ch
> >> > is easier to review, but it is not a must.
> >> >
> >> > Using linuxflags_mask instead of the else is definitely better IMO,
> >> > because it makes S_ flags and LINUXFLAGS handling consistent.
> >> >
> >> > WDYT?
> >>
> >> I tried it and with a preparatory patch that only switches ntfs to use
> >> xflags it looks very clean [1].
> >
> > The separation looks very nice indeed!
> Nice.
> > but I would do this a bit differently. see below.
> >
> >>
> >> While I logically prefer to have them in if blocks, the new approach
> >> also makes sense because it's now 1:1 with new_fl (since set_mask_bits
> >> called by inode_set_flags does the exact same ((old & ~mask) | new).
> >>
> >> Thanks,
> >> koraynilay
> >>
> >> > Thanks,
> >> > Amir.
> >>
> >> [1]:
> >>
> >> commit ccda307355008ba86354128d934f7ab97be62a96
> >> Author: koraynilay <koray.fra@gmail.com>
> >> Date:   Sun Nov 22 00:17:29 2026 +0100
> >>
> >>     ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
> >>
> >>     Add support for the new fileattr API with masks in ntfs_fileattr_g=
et()
> >>     and ntfs_fileattr_set().
> >>
> >>     This also allows us to remove checks for unsupported xflags, since=
 VFS
> >>     will take care of that by using the rw and ro masks returned in
> >>     ntfs_fileattr_get().
> >
> > Not enough that this is "taken care of by VFS" filesystem needs to
> > call a helper that asserts that the interface contract is respected.
> >
> >>
> >>     Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c | 73 +++++++++++++++++++++++++++++++------------------=
---------
> >>  1 file changed, 39 insertions(+), 34 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index ca088e7d636b..0a45359f3a2a 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -155,6 +155,10 @@ int ntfs_file_release(struct inode *vi, struct fi=
le *filp)
> >>   * @dentry: dentry to report the flags of
> >>   * @fa: filled in with the flags of @dentry
> >>   */
> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> >> +                       FS_XFLAG_CASEFOLD)
> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> >>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >> @@ -179,7 +183,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
> >>         if (!NVolCaseSensitive(ni->vol))
> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >> -       fileattr_fill_xflags(fa, xflags);
> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> >> +       fa->has_masks =3D true;
> >>         return 0;
> >>  }
> >>
> >> @@ -207,65 +213,64 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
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
> >> -               return -EOPNOTSUPP;
> >> -       allowed |=3D readonly;
> >> -
> >> -       /* Case folding is a read-only, mount-wide property. */
> >> -       if (!NVolCaseSensitive(ni->vol))
> >> -               allowed |=3D FS_XFLAG_CASEFOLD;
> >> -       if (fa->fsx_xflags & ~allowed)
> >> -               return -EOPNOTSUPP;
> >
> >            if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS,
> > NTFS_RW_XFLAGS))
> >                    return -EOPNOTSUPP;
> >
> > Reviewer can see that all the open coded cruft above is replaced with a
> > generic helper that does exactly the same.
> >
> > I don't care if it's _supported_ or _unsupported_ or some other name.
> > In any case, SET should not assume that the caller called GET
> > and did all the checks. It's just too much to assume.
> >
> > I am not sure that vfs is always going to do GET before SET.
> > It simply does not make sense to do that IMO for
> > a caller that only asked to set one flag/value.
> >
> > I am not asking you to make the GET before SET conditional
> > now, but asking to prepare for this eventuality.
> >
> > All you need to do is that a converted filesystem set method has
> > some entry check for valid/supported fa.
> > This is both more readable and prepares for SET without GET.
>
> (Answer at the end)
>
> >>
> [...]
> >>
> >> commit 347c2201ae065d608e9aee9bac2e93f9b9418156
> >> Author: koraynilay <koray.fra@gmail.com>
> >> Date:   Sun Nov 29 18:10:31 2026 +0100
> >>
> >>     ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
> >>
> >>     Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG=
_*
> >>     xflags instead of FS_*_FL flags.
> >>
> >>     Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
> >>  1 file changed, 22 insertions(+), 22 deletions(-)
> >>
> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> >> index 50be49f4c913..ca088e7d636b 100644
> >> --- a/fs/ntfs/file.c
> >> +++ b/fs/ntfs/file.c
> >> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, str=
uct file_kattr *fa)
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 flags =3D 0;
> >> +       u32 xflags =3D 0;
> >>
> >>         if (NVolShutdown(ni->vol))
> >>                 return -EIO;
> >>
> >>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> >> -               flags |=3D FS_COMPR_FL;
> >> +               xflags |=3D FS_XFLAG_COMPR;
> >>         if (NInoEncrypted(ni))
> >> -               flags |=3D FS_ENCRYPT_FL;
> >> +               xflags |=3D FS_XFLAG_ENCRYPT;
> >>         if (vi->i_flags & S_IMMUTABLE)
> >> -               flags |=3D FS_IMMUTABLE_FL;
> >> +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >>         if (vi->i_flags & S_APPEND)
> >> -               flags |=3D FS_APPEND_FL;
> >> +               xflags |=3D FS_XFLAG_APPEND;
> >>         if (vi->i_flags & S_NOATIME)
> >> -               flags |=3D FS_NOATIME_FL;
> >> +               xflags |=3D FS_XFLAG_NOATIME;
> >>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> >> -               flags |=3D FS_NODUMP_FL;
> >> +               xflags |=3D FS_XFLAG_NODUMP;
> >>         if (!NVolCaseSensitive(ni->vol))
> >> -               flags |=3D FS_CASEFOLD_FL;
> >> +               xflags |=3D FS_XFLAG_CASEFOLD;
> >>
> >> -       fileattr_fill_flags(fa, flags);
> >> +       fileattr_fill_xflags(fa, xflags);
> >>         return 0;
> >>  }
> >>
> >> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
> >>  {
> >>         struct inode *vi =3D d_inode(dentry);
> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
> >> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL =
|
> >> -                     FS_NOATIME_FL;
> >> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLA=
G_NODUMP |
> >> +                     FS_XFLAG_NOATIME;
> >
> > opportunity: since already changing this line, define NTFS_RW_XFLAGS
> > in this patch and set
> >             u32 allowed =3D NTFS_RW_XFLAGS;
>
> Hmm, won't this be too much since there is concept of RW/RO masks here?
>
> >>         u32 readonly =3D 0;
> >>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >>         unsigned int new_fl =3D 0;
> >> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
> >>         if (err)
> >>                 return err;
> >>
> >> -       if (fileattr_has_fsx(fa))
> >> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> >>                 return -EOPNOTSUPP;
> >
> > This open coded check looks a bit random.
> > Perhaps we could start with a simple variant of fileattr_has_fsx()
> > which takes a single mask, as we discussed before:
> >
> >            if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS |
> > NTFS_RW_XFLAGS))
> >                    return -EOPNOTSUPP;
> >
> > And later, in the next patch, it is changed to a helper that takes
> > two masks and verifies more based on the masks.
> >
> > I don't have the exact recipe but that's the general idea.
> > Does it make sense?
> >
> > Anyway, not insisting on anything w.r.t the two steps, just that
> > the end results checks the input fileattr are supported by the fs.
>
> Ok yeah having an helper would be cleaner and better, I'll add back a
> fileattr_has_unsupported_xflags() helper.
> Would it be fine to have it in fileattr.h like fileattr_has_fsx() is
> (and like fileattr_has_fsx_mask() was in my ptime series) or should I
> put it in file_attr.c?

For the first step, like your old fileattr_has_fsx_mask() sure makes sense.

For the second step, I am not sure what the helper that verifies
that the ro flags are not changed looks like.

Maybe it is just as simple. I dont have the full picture yet.

Thanks,
Amir.
