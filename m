Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989953;
	b=dO84mAONqM0kPNugBf5AkCPFx/H1+CH8mH/DLJYuLFJAK8hc8hLiMMCdUad9m0ab8Nnr
	 VkXFoXMLtB7nG9uo4dufrwKziEdvsAQCGbbW+SwN06bYHW8je55pFcL/5vVdPXBR2CIe0
	 TijPadnNVQ2pGW43/vdLTDvHO+VCJJGT9N2exgJmsyDlpKqwlBSNIECAdNMvPZZ5109fs
	 Wry/H74JOe3AvVFO5wSKGb0azZDJrepm9Q6KTKj3gU2CVwLIGYGuCEkp3Olc4z8Ay6lcq
	 lk+Wj7n7OBWIGTn3ESl8fWyVxVV0Iv4LxbMAcnp9prE5IkoR5H3E9t2LMjykp2+iAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=BleKf495XUOWXtBjBMXdMp9OkFW7F7PfRczxud91eBg=;
	b=jjVZe9qsVOGbJbtUHueVodYQP8/Q6sqRFd4GqekN0KhOZEAu5sjZ+um1i0GeYRadHMuy
	 bEqMnbtkkTiYxg1w4QzliraNs3VTPxtvFLBhUhkPk1lJ2ukuzNUs2L6AVUJOE45jYTnnn
	 ZakKBUWUlIO8M3IJ2ILisyholcZLh3/P31QN002dfIQRp7MAAeQMfFz3ha/42bgH6gYhw
	 8QbgGa0O2z+4nXZu1ly7CJ4KB4Qpy1mnf/MauB2M9pdrb/6oJUpvFowzk0pNEAkHKfZdq
	 6eNTH5vds7gqVHRAxdii+ZpxvhFoaB24c6ZXX+iFE5/fwgO1Nk+x0ZewD7wnszBU2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmUlXV4x;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03E8606A33F
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 22:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03E8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmUlXV4x
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso8639176f8f.3
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 14:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989950; x=1796594750; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BleKf495XUOWXtBjBMXdMp9OkFW7F7PfRczxud91eBg=;
        b=EmUlXV4xzKwA6uy63LkjJObLEYH3d+Wdz6G2PBY0DIjYLWfKVewsOV26OOjyZldHeV
         WOpFFz6OeHi5iJEuvjJwT5+2nABpV7fHwixpfqjq4dOs1z/76Hk9dMvgFhzLEI30eno4
         gGZ9Ldu22omAQIq36PlpISv4WV3d5HiNPIfAVD3lRrb/nGNLpRM3LE/OzAb1dYYHNzM6
         nmXmAcyzJmRaJ/mMxaEGZx3OfnNVGM2jfyQGK4sZJEP7WIGDoBtXRMnM3u2/fb1fwQOx
         CHnzRu/Gr823uC/u+MwDITWQoU52//DpWkEUwHWJgwSDnsbIwEytsHJRqNq5rBWtMC63
         huGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989950; x=1796594750;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BleKf495XUOWXtBjBMXdMp9OkFW7F7PfRczxud91eBg=;
        b=B2qH6DvsuH9oMfaMPiSZ9w4FBx1WRuJDTbk5eT/rKDyqxiwdlA2Gz2DdxLDODUtscz
         sy9QSOpGjh6eoUFKFsYkVZEMnc3V8pXneP2LBsobFP43NJRik0apX6WHkoktEIGWK0lB
         Naw7mRW+KHMsWxIj4rIe1lu4xHjtYHsvdjMV1GENyQLSRAXs9pAklXsR8E0epuCLAjeZ
         RPibXmfirIaChgUxMXN1fkn0KNeDgnBcHvLRKqW9XpQ2iYFRjmqAlM1L26aBUMnAVOd3
         8Y2x+hf5jDg8I3U8vBb0UgXKbC8/SWSIZnjBGXAVBdQ/nWdg4y4+pnfcU1SV6x/vgoT7
         JoRw==
X-Forwarded-Encrypted: i=1; AL+hErFzzkvZQiouCimuOXRoaAVSEJE4ToF+XXwF0gQxxDcbaV76w9izQaPwhS7c5k8v+cZF7c9zFRfSeZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/226nsF2TLUOusna0q+Ta/9T/mB2+kisNC2wuBXJpfMHIu1eG5
	HDf74u6DIf0eXw+qxFawr5+2jtlkqCY2aYoISvS/7a3JqV205jSZ2aaF
X-Gm-Gg: AZFdTZc8lCIHCNZTkP+7Fbf5RkK0vSgETxVdmfnBt7CKpjx5YryARp/fe4/zzd3d/EO
	/fWvfnZyjO3dD/pwwyUWE6YUIc26kQp+ftP0ctxYdjR8K2ArzutQ8ngYHGYFomXHrG4HSYJ3/N8
	uCEiOrBFln5IkP4EA7Lmd8UzvvbYQQoD54DEnf0+F5PdmIbyVgurRkU+/M+DTeB2nK8WMIMMl9s
	IuQicn/QMkzwj5hNRtkgYm09rH1uPzreqchIxF+PQlQITPuQM65w3Wfe1YOUusHTGMEUAqkmRG/
	SmG/kgEfuTAUUqlNiL5zzvWWA42C1ZslvI6qXxd3C+oQtKWDjvrOQdcoG+F+1NnvLvuAFdBzR8Y
	+ZXaJ6x1R+O7quUnwWAJE7E4EMT9vifXdiw2YdrrNhrS+1bDxbdVU7zZzxHXXQZVR3U26VFBc0w
	LGfa0cN5zQ3e1KrSZgCXDtYgH+H/JG0bDMk/k67vsgsiIQuHhdWs8QozK52YYiGy2bLwmFzFxfF
	dL9lSJBm1RP7BgYgdfXcO+2uTrAHCDv6uH9VX5a7HaQ7vBdlHL8Fp+WCwnOlBPMJMzCFBcVZhem
	TZNJ44RYXa0rQFcKfrpfRDGG64I=
X-Received: by 2002:a05:6000:310c:b0:487:27f9:844 with SMTP id ffacd0b85a97d-4abb627ed47mr75736443f8f.57.1795989950014;
        Sun, 29 Nov 2026 14:05:50 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm60465191f8f.10.2026.11.29.14.05.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:05:49 -0800 (PST)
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
 boundary=dbf10884e0e6aa5c68bf3a94dd515559b8148c4a391ada9bcd02b79e160d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:05:47 +0100
Message-Id: <DN81AVT49T15.1RYDUYZ7F15B4@gmail.com>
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
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-5-koray.fra@gmail.com>
 <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
 <DN7VVT4M4YY9.4EUUP2I5N322@gmail.com>
 <CAOQ4uxiP8yEV_t5LdnBA8OMcgbt5f1qXbaL_R=fF38t3Fcr4yQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiP8yEV_t5LdnBA8OMcgbt5f1qXbaL_R=fF38t3Fcr4yQ@mail.gmail.com>

--dbf10884e0e6aa5c68bf3a94dd515559b8148c4a391ada9bcd02b79e160d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 10:18 PM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 6:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Sun Nov 29, 2026 at 10:12 AM CET, Amir Goldstein wrote:
>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
...
>> >>
>> >> -       if (fileattr_has_fsx(fa))
>> >> -               return -EOPNOTSUPP;
>> >
>> > Something about this feels wrong, meaning that the filesystem should
>> > protect itself
>> > from getting called with the wrong fileattr and not fully rely on vfs
>> > to do that.
>> >
>> > This over trust is probably part of the problems you see with overlayf=
s
>> > and also creates problems with ksmbd over ntfs.
>> >
>> > We discussed at some point a replacement for this helper - I am
>> > not sure what exactly it should be called or exactly doing and maybe
>> > it even needs to WARN_ON_ONCE() if an internal caller passes
>> > unexpected fa format, because this function now expects a certain fa f=
ormat.
>>
>> Hmm, I'll think about the best way to go about that, if returning with
>> -EINVAL or WARN_ON_ONCE() or both.
>>
>
> I will answer this below..
>
>> Actually, inode_set_flags already does something like this:
>>
>>   void inode_set_flags(struct inode *inode, unsigned int flags,
>>                      unsigned int mask)
>>   {
>>         WARN_ON_ONCE(flags & ~mask);
>>         set_mask_bits(&inode->i_flags, mask, flags);
>>   }
>>
...
>> >>         }
>> >> -       if (fa->flags & FS_NODUMP_FL)
>> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>> >> -       if (fa->flags & FS_NOATIME_FL) {
>> >> -               new_fl |=3D S_NOATIME;
>> >> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>> >> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
>> >> +               mask_fl |=3D S_NOATIME;
>> >> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>> >> +                       new_fl |=3D S_NOATIME;
>> >> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>> >> +               } else {
>> >> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
>> >> +               }
>> >>         }
>> >
>> >
>> > It's a bummer that email review has so much diffstat for what is essen=
tially
>> Yeah and that's why I love the --word-diff and --ignore-all-spaces optio=
ns.
>> > indentation. Sometimes we need to accept that but I have a proposal
>> > If you like it, maybe the diffstat will become even smaller.
>> >
>> >       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
>> >               mask_fl |=3D S_IMMUTABLE;
>> >               linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>> >       }
>> >       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>> >
>> > [ no change here and no else ]
>> >
>> > ...
>> >         err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_ma=
sk);
>> >
>> > consistent with inode_set_flags(vi, new_fl, mask_fl);
>> >
>> > Whether fa->fsx_xflags check should be logically in the nested scope
>> > is a matter of taste. I personally like better the smaller patch which
>> > is easier to review, but it is not a must.
>> >
>> > Using linuxflags_mask instead of the else is definitely better IMO,
>> > because it makes S_ flags and LINUXFLAGS handling consistent.
>> >
>> > WDYT?
>>
>> I tried it and with a preparatory patch that only switches ntfs to use
>> xflags it looks very clean [1].
>
> The separation looks very nice indeed!
Nice.
> but I would do this a bit differently. see below.
>
>>
>> While I logically prefer to have them in if blocks, the new approach
>> also makes sense because it's now 1:1 with new_fl (since set_mask_bits
>> called by inode_set_flags does the exact same ((old & ~mask) | new).
>>
>> Thanks,
>> koraynilay
>>
>> > Thanks,
>> > Amir.
>>
>> [1]:
>>
>> commit ccda307355008ba86354128d934f7ab97be62a96
>> Author: koraynilay <koray.fra@gmail.com>
>> Date:   Sun Nov 22 00:17:29 2026 +0100
>>
>>     ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
>>
>>     Add support for the new fileattr API with masks in ntfs_fileattr_get=
()
>>     and ntfs_fileattr_set().
>>
>>     This also allows us to remove checks for unsupported xflags, since V=
FS
>>     will take care of that by using the rw and ro masks returned in
>>     ntfs_fileattr_get().
>
> Not enough that this is "taken care of by VFS" filesystem needs to
> call a helper that asserts that the interface contract is respected.
>
>>
>>     Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/ntfs/file.c | 73 +++++++++++++++++++++++++++++++--------------------=
-------
>>  1 file changed, 39 insertions(+), 34 deletions(-)
>>
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index ca088e7d636b..0a45359f3a2a 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -155,6 +155,10 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>>   * @dentry: dentry to report the flags of
>>   * @fa: filled in with the flags of @dentry
>>   */
>> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
>> +                       FS_XFLAG_CASEFOLD)
>> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>> @@ -179,7 +183,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>>         if (!NVolCaseSensitive(ni->vol))
>>                 xflags |=3D FS_XFLAG_CASEFOLD;
>>
>> -       fileattr_fill_xflags(fa, xflags);
>> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
>> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
>> +       fa->has_masks =3D true;
>>         return 0;
>>  }
>>
>> @@ -207,65 +213,64 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_=
NODUMP |
>> -                     FS_XFLAG_NOATIME;
>> -       u32 readonly =3D 0;
>> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>> -       unsigned int new_fl =3D 0;
>> -       bool forced_immutable;
>> +       u32 linuxflags =3D ni->linuxflags;
>> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
>> +       bool forced_immutable =3D false;
>>         int err;
>>
>>         err =3D ntfs_emergency_state(ni->vol);
>>         if (err)
>>                 return err;
>>
>> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>> -               return -EOPNOTSUPP;
>> -
>> -       /* chattr passes the unchanged read-only flags back to us too. *=
/
>> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               readonly |=3D FS_XFLAG_COMPR;
>> -       if (NInoEncrypted(ni))
>> -               readonly |=3D FS_XFLAG_ENCRYPT;
>> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT))
>> -               return -EOPNOTSUPP;
>> -       allowed |=3D readonly;
>> -
>> -       /* Case folding is a read-only, mount-wide property. */
>> -       if (!NVolCaseSensitive(ni->vol))
>> -               allowed |=3D FS_XFLAG_CASEFOLD;
>> -       if (fa->fsx_xflags & ~allowed)
>> -               return -EOPNOTSUPP;
>
>            if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS,
> NTFS_RW_XFLAGS))
>                    return -EOPNOTSUPP;
>
> Reviewer can see that all the open coded cruft above is replaced with a
> generic helper that does exactly the same.
>
> I don't care if it's _supported_ or _unsupported_ or some other name.
> In any case, SET should not assume that the caller called GET
> and did all the checks. It's just too much to assume.
>
> I am not sure that vfs is always going to do GET before SET.
> It simply does not make sense to do that IMO for
> a caller that only asked to set one flag/value.
>
> I am not asking you to make the GET before SET conditional
> now, but asking to prepare for this eventuality.
>
> All you need to do is that a converted filesystem set method has
> some entry check for valid/supported fa.
> This is both more readable and prepares for SET without GET.

(Answer at the end)

>>
[...]
>>
>> commit 347c2201ae065d608e9aee9bac2e93f9b9418156
>> Author: koraynilay <koray.fra@gmail.com>
>> Date:   Sun Nov 29 18:10:31 2026 +0100
>>
>>     ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
>>
>>     Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
>>     xflags instead of FS_*_FL flags.
>>
>>     Signed-off-by: koraynilay <koray.fra@gmail.com>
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
>
> opportunity: since already changing this line, define NTFS_RW_XFLAGS
> in this patch and set
>             u32 allowed =3D NTFS_RW_XFLAGS;

Hmm, won't this be too much since there is concept of RW/RO masks here?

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
> This open coded check looks a bit random.
> Perhaps we could start with a simple variant of fileattr_has_fsx()
> which takes a single mask, as we discussed before:
>
>            if (fileattr_has_unsupported_xflags(fa, NTFS_RO_XFLAGS |
> NTFS_RW_XFLAGS))
>                    return -EOPNOTSUPP;
>
> And later, in the next patch, it is changed to a helper that takes
> two masks and verifies more based on the masks.
>
> I don't have the exact recipe but that's the general idea.
> Does it make sense?
>
> Anyway, not insisting on anything w.r.t the two steps, just that
> the end results checks the input fileattr are supported by the fs.

Ok yeah having an helper would be cleaner and better, I'll add back a
fileattr_has_unsupported_xflags() helper.
Would it be fine to have it in fileattr.h like fileattr_has_fsx() is
(and like fileattr_has_fsx_mask() was in my ptime series) or should I
put it in file_attr.c?

Thanks,
koraynilay

> Thanks,
> Amir.

--dbf10884e0e6aa5c68bf3a94dd515559b8148c4a391ada9bcd02b79e160d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawyhuwAKCRDmj22qf5IG
XMTYAQDCNEfdwKqiwBzVzNDpqRyuLcBFrVLXfGXHNAVWcj7Y7wD8Co7c0UGqcigs
82m5rumlJS7OwLZX6C99Vbx84B7SfQY=
=1YWF
-----END PGP SIGNATURE-----

--dbf10884e0e6aa5c68bf3a94dd515559b8148c4a391ada9bcd02b79e160d--
