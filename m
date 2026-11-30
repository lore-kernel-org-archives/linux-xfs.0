Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054034;
	b=TWpsXTlSGX8x9KAYLMPFNZG2jE6zWnIQnGEqNj/pcJK+z7k74c7QBzR2sqnh7go8L2g6
	 gkWqc9P4NqD+gjxcVYMiSy9kZYjEvU3bNfhuoHY0TwrTUHsXG6gYoYkX0jznHSrDCq0ns
	 UKm33NR/hTtunkr5EbqtbSs5JKpCft6fa2ApwxVmgYjHCNB33nzFqmy4oW0hr+s111SPc
	 Lc169pLQsIi69WhKe0dTpB/DE0lZHDL5SZHSHxGDspZFCTqmt83E0pFTHWV0LibNlg+fw
	 0KUcAXpSJpXt++MfH/9WHK2m8C33pFpW0yyyu2AwoX3nRX4Oan6KWINbNxa+waxRTxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
	b=BH462pn4ix+6q+nuxGum5EoB5NIATLVLfhGYGIND3K+vPZTlVpU3hxRWJG3jzLj5FgzK
	 hDiKAkeLHUgYlikQVLfwttBhw6d+S1pIeaVrqJ/j8C3sPB6B9Sxwv4xP8pN3Byj+S4XTQ
	 r9W+BQT7zVx9bimG5SFSk/a2EZj0NKTzzzawwm5RonwyNfjyfKnZnGCJ+0Hee6Dbkl7Q2
	 waBv/7hZNMZXQrYNYs0ule5KhbgPhyt5PjxCETLggCHMYlNk0StzZbQbaZDqtE5DN0Ntv
	 HNW+OS0sGBOXyPMWFZb4HDUIL1V2BTvcWSd8IpJSKAGRCsMOMvod8ByC9wT4P/f10kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIDQFfvR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECD8606A325
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 15:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECD8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIDQFfvR
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so16717959a12.1
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 07:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054032; cv=none;
        d=google.com; s=arc-20260327;
        b=JuLqi0SI7kBiHeXiHGEW3lFPOS/FkpgLqJmOmSN7StIoroXpJgEnlUkT65b9kCFtv7
         ibYDvgTCq3t3MbjL8Q+SDxkoDbUX6zo7CoSuRukBOlPE9YebmIoY6gNb4D2W4aQjFXRs
         FG+VmewKBucY9AspJUqcuNCyFBIRuntdHzbsuJYGlGvWdpZ2Nge3DgWe7Vb33+yj+81K
         92whbPOWAl6NFxTl576V2KmY0p+xeB4RV76cnThQMEF/VRBWnzYgXHZNdx1byTIV8t0e
         MZIhHmAW/s8NzI9lod2zmO1V1TtLR33veyqzYH9XbDg9Ttise5SeybbPnJ6hahe3aCSQ
         p8yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
        fh=SzCBLQA1EuskWRT+bLmKhbUmTtRTRGKgelRHpkEBG18=;
        b=HPLp2yz7nWVJ/SVySskiJreRgdzEC4+6+377hQ/OIXB7Naf1Qg2ItqrRG7Txo5PzdC
         bs3zeD7qk9eBLUcKpIeFykqAQJIJ3u7cidLdtn5GwugizX7a2htE/RL37TjqcJ391Zh7
         WeJO4rygMxAFEqEAGDAhTjDDeOyhq/1OJroLmMRsejJtTAuxCBfsoA+3rM3scnwaPoBB
         KlHfdkpV9ywYKNp98EGCkyen/uwRjXZZTi4HXAkHXNGd14eGZqRX4McSpuppVtm7fjAG
         aTjmq2y3UA0rZJJ1YJ+Fs1hl8fe3JNa6cGeCb+5/usXdio91lg0PB4dQlJ5W2NQicUhb
         JkVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054032; x=1796658832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
        b=zIDQFfvRh/0b71CLfZ5Ocsll2OKXTRl+F4p9kveBpQITRRnablNcGuQt3qNiZorozo
         EhM5uiFtvYQT5PhVkDqlc3ZqjOdaA9dY72XDDxBF3OwVS6OahtLXoWECW7BZp6oq39bq
         8S64QOq97G5hCjn6UT2CWF4zseR7coroEVvgefD4bq+3MZK5HUKq1zYXtB1Zi3ypGlol
         1xQqon9APloQKa3MsdJC7ooLGbpaQWs0JmGFOQGxwSKS15+1InTlRx+XR7aw7aogkNqn
         A2knGDtc4t3S/KQ+hebcZJZioatGLzuNTjif1GoUipuJlROGMSG/SYflWHjWXL25sw90
         kfPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054032; x=1796658832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9wqjxWIF86Kgc3IGdpyHJ3Fjn+WmiMh90U0/D3AskCU=;
        b=b6GBHhIutcuWPKI4/9/qzz7fL4lnHopU1cbxEhEazhfQhsZTzO2fDPVw48tLHblgqW
         u0nHcOTvYvkyNYbqzFUrc1J1Y/Qq9SSZikumNuHHfIkIeiRnGD85f/aF2Lk0li8v1FjO
         3u9zYOyhyg7IVRQsi/guhBs9rubcsY5Q0onB/TZpNAC4mhD5g+Cy3N5RoAjZ/ipT5llp
         sHQ3GJqvdSo0UPqtNFXPEKl5wtomDlp75f/Ocpm++va7DykXjD6t8nYRcUcflQ6Ptn2i
         p9SGxz0vqqU1kxLWhJAM06RqZrEl8X+6USqbaQ6vuAKJ1gY1glJ076Hkc78O2MXme3om
         LwmA==
X-Forwarded-Encrypted: i=1; AL+hErHCSzwx5Za61FXxh7jSE1mrVEavzPIpz2boiRy9N7qn26i03ayALUNnLRzOCgG28HvwhTA/SKEj58M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9FP6mMWC93Oip3V5OfxrfhEp980C6Y5muTDsMh/XxN3Vz5Vac
	nWPmmg6TGVWHZp16tGG6UBtGElYBh09U5OQmoheCvzmMxzeawrFFFk496adwthWuEk69NdMqDS9
	QPrigleFnIqkkCHBIe23nyy2DgtgJMKE=
X-Gm-Gg: AZFdTZf76KBQ4fe5PDTzIiWTwi2D/zkldXxIVvOaWgyohHdl/4CH8zbDvMy6CH8gjH6
	772uWjZOt1sS+0E3HxTIcJ2T8KtrHm2KlQ5cBPGoyfBt8GJVkW95vHwAVZDwer/XOoDrY547fRy
	DODFze4HRyo0wgCFcG9RVSUjJqU1BzDGATrZKTyvc6fIXTdTer7WfBCQpuw+16qMVtvgw6AkHds
	kja6hzEXJ1WzHSuR2n/R4Id8VvngN9Xh1wMRJFfRIXyF9sKoqCWqIGUTUyvdJJ3IQQTSWXf09GN
	WkhWU7y0SRKej1mbkPNVwhHhOGnnStAOzTdFjcFU2g8a/KcPc4LKESIYTLX8HHF1LegsvEDwr8j
	G/ukw4rdkV/OoVMqZ+UsihOb8mp1tYR7KIO3GAIvIU5bXox19fjL05O0VFkOOn1Vpcf8PGg==
X-Received: by 2002:a05:6402:5d96:b0:6b7:8ace:4be0 with SMTP id
 4fb4d7f45d1cf-6ba37d1839emr16781739a12.15.1796054031740; Mon, 30 Nov 2026
 07:53:51 -0800 (PST)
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
In-Reply-To: <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:53:39 +0100
X-Gm-Features: Aa3M54rS4dwQyuMK2_zGmINahDrH_9YdmbACJxlFshig9z_SRPMuOSXLI6jz84I
Message-ID: <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 12:28=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
> On Mon Nov 30, 2026 at 12:23 PM CET, koraynilay wrote:
> > On Mon Nov 30, 2026 at 1:00 AM CET, Amir Goldstein wrote:
> >> On Sun, Nov 29, 2026 at 10:44=E2=80=AFPM koraynilay <koray.fra@gmail.c=
om> wrote:
> >>>
> >>> On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
> >>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail=
.com> wrote:
> >>> >>
> >>> >> Add read-write and read-only masks to the fileattr API to let
> >>> >> filesystems advertise their support for specific xflags, like
> >>> >> statx.stx_attributes_mask, and to let userspace specify only which
> >>> >> xflags it wants to change without needing a RMW cycle.
> >>> >>
> >>> >> The masks have the following semantics:
> >>> >> - read-write mask:
> >>> >>   * for filesystems: advertise which xflags they support changing
> >>> >>   * for userspace:   specify which xflags it wants to modify
> >>> >> - read-only mask:
> >>> >>   * for filesystems: advertise which xflags they support only read=
ing
> >>> >>   * for userspace:   ignored
> >>> >>
> >>> >> And they should be filled according to the following:
> >>> >> - GET:
> >>> >>   each filesystem that wants to implement this new API fills the m=
asks
> >>> >>   according to its supported read-write and read-only xflags,
> >>> >>   then:
> >>> >>   * for boolean xflags: it fills fsx_xflags with the current on-di=
sk value;
> >>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and=
 the
> >>> >>     xflag value in the struct field;
> >>> >> - SET:
> >>> >>   userspace fills the rw_mask with the bits of the xflags it wants=
 to
> >>> >>   change, then:
> >>> >>   * for boolean xflags: it provides the xflag value as a bit in fa=
_xflags;
> >>> >>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and =
then
> >>> >>     provides the value in the struct field; if the xflag bit is se=
t to 0
> >>> >>     instead, this informs the kernel to unset/clear that value.
> >>> >>
> >>> >> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to st=
ruct
> >>> >> file_attr, both __u64 to match fa_xflags' size, and bump
> >>> >> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
> >>> >>
> >>> >> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
> >>> >> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use m=
asks,
> >>> >> otherwise normal RMW semantics are used.
> >>> >>
> >>> >> Add equivalent masks and a has_masks selector to struct file_kattr=
, set
> >>> >> according to AT_FILEATTR_MASKS, so we can know when a user of this=
 API
> >>> >> (userspace or filesystem) supports them.
> >>> >>
> >>> >> If AT_FILEATTR_MASKS is not specified:
> >>> >> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and str=
ip new
> >>> >>   xflags added in or after VER1, so older programs doing RMW don't=
 pass
> >>> >>   them back on SET;
> >>> >> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask o=
r
> >>> >>   fa_xflags_ro_mask is non-zero; if they're zero, convert the inpu=
t as
> >>> >>   necessary for masks filesystem or do normal RMW for non-masks
> >>> >>   filesystems.
> >>> >>
> >>> >> If AT_FILEATTR_MASKS is specified:
> >>> >> - on GET: if the filesystem supports masks, they will be filled,
> >>> >>   otherwise they will be zero, either way return the full struct;
> >>> >> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op af=
ter
> >>> >>   permission and support checks; if it's non-zero, convert the inp=
ut as
> >>> >>   necessary for non-masks filesystems or pass the input directly t=
o the
> >>> >>   filesystem if it supports masks.
> >>> >>
> >>> >> To make both non-masks and masks programs interact correctly with =
both
> >>> >> non-masks and masks filesystems, add:
> >>> >> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
> >>> >>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
> >>> >>   vice-versa, returning only the converted bitmask;
> >>> >> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
> >>> >>   between non-masks read-modify-write API and masks API.
> >>> >>
> >>> >> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow users=
pace
> >>> >> to set the Project ID using file_[gs]etattr() by leveraging the ne=
w
> >>> >> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
> >>> >> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
> >>> >> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp=
 both
> >>> >> the {fa,fsx}_xflags fields and the masks.
> >>> >>
> >>> >> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
> >>> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>> >>
> >>> >> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.=
5
> >>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >>> >> ---
> >> ...
> >>> >> +/*
> >>> >> + * Convert RMW input format without masks, coming from userspace,=
 to input
> >>> >> + * format with masks, for filesystems that already support masks.
> >>> >> + */
> >>> >
> >>> > Sorry I am not fond of this terminology as well
> >>> > It's not like the new API cannot be used RMW style.
> >>> > I suggest to stick with plain boring converter names like
> >>> > fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
> >>> > comment below.
> >>>
> >>> I really don't like v0_to_v1 or similar, because it's not informative=
 on
> >>> what it's doing IMO.
> >>>
> >>
> >> Fair enough.
> >>
> >>> > It's not like the new API cannot be used RMW style.
> >>>
> >>> If the new API is used RMW style, it will still have masks tho, so if
> >>> userspace does a read-modify-write cycle using masks, the semantics o=
f
> >>> the action would change from "I read the old file, I'll change only w=
hat
> >>> I want, then I'll persist the changes" to "I read the old file; now I
> >>> want to write all the flags and each needs to have this value".
> >>>
> >>> In my mind at least.
> >>>
> >>
> >> I could not understand why _set_rmw_to_mask() is a good
> >> representation of what it is doing.
> >>
> >> Please see this code for example and say if it reads better:
> >>
> >>         if (fa->use_masks && !old_ma->accepts_masks)
> >>                 return fileattr_set_apply_masks(fa, old_ma);
> >>
> >>         if (!fa->use_masks && old_ma->accepts_masks)
> >>                 return fileattr_set_derive_masks(fa, old_ma);
> >>
> >
> > You mean mask_to_rmw =3D apply_masks and rmw_to_mask =3D derive_masks r=
ight?

Right. you can only apply masks if you have them
but you can derive the masks from other bits if you don't.

> >
> > Considering it wasn't as immediate to me which corresponded to which,
> > I'm not sure ahah.
> > Once I understood which is which though (since the ifs are also inverte=
d
> > I think) I can see why you thought of apply (derive is more explicit).
>
> And I forgot to give another possible example:
>
> fileattr_set_to_masks();
> fileattr_set_from_masks();
>
> which is not the best but it's clear enough I think.

Fine by me. _masks was always the clear part.
It's the _rmw part that I had a problem with.
Let's see:

     if (!fs_has_masks)
                return fileattr_set_from_masks(fa, old_ma);

     if (fs_has_masks)
               return fileattr_set_to_masks(fa, old_ma);

Right? not the best, but fine by me.

>
> > btw my current code uses get_only_mask, so it's more explicit that
> > filesystem that fully switch to masks keep that as false:
> >
> > @@ -389,15 +391,17 @@ static int fileattr_set_mask_to_rmw(struct file_k=
attr *fa,
> >  static int fileattr_set_convert(struct file_kattr *fa,
> >                               const struct file_kattr *old_ma)
> >  {
> > +     bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_mask=
s;
> > +
> >       if (fa->has_masks) {
> > -             if (!old_ma->has_masks)
> > +             if (!fs_has_masks)
> >                       return fileattr_set_mask_to_rmw(fa, old_ma);
> >
> >               /* Both have masks, pass the request through. */
> >               return 0;
> >       }
> >
> > -     if (old_ma->has_masks)
> > +     if (fs_has_masks)
> >               return fileattr_set_rmw_to_mask(fa, old_ma);
> >
> >       fa->fsx_xflags_rw_mask =3D 0;
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 9a8de4190133..1c24de0ded1c 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -64,7 +64,13 @@ struct file_kattr {
> >       /* selectors: */
> >       bool    flags_valid:1;
> >       bool    fsx_valid:1;
> > -     bool    has_masks:1;
> > +     bool    has_masks:1;    /* struct has valid masks */
> > +     bool    use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but fo=
r
> > +                                in-kernel calls (set, only in) */
> > +     bool    get_only_masks:1;/* Temporary. Filesystem doesn't actuall=
y

If we want to be more honest I would say Transitional: ...

> > +                                 support masks yet, but wants to suppo=
rt
> > +                                 read-only / get-only xflags like
> > +                                 MAYSHAREEXTENT or BTIME */

First of all, documenting future flags here is a bit questionable
but I think you can skip the example.

Also, it is not really about read-only xflags, those exist already
it's about the xflags_ro_mask, so maybe
"Transitional: filesystem doesn't support xflags_rw_mask for set
but does support xflags_ro_mask for get"?


> >>> >> +/* Flags only for fa_ fields */
> >>> >> +#define FS_FILE_ATTR_XFLAGS_MASK \
> >>> >> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
> >>> >
> >>> > I think these two similarly named constants will be confusing
> >>> > for coders and reviewers and the special-casing of PROJID is
> >>> > a pain for documentation.
> >>> >
> >>> > How about FS_XFLAGS_VER[01]_MASK?
> >>> > Do not define FS_XFLAGS_MASK so each macro
> >>> > user will need to be converted to use the correct macro.
> >>> >
> >>> > Using alias FS_XFLAGS_LATEST_MASK could read nicely
> >>> > in some common helpers, e.g.:
> >>> >
> >>> >         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
> >>> >         return 0;
> >>> >
> >>> > explicit VER1 could read nicer in other helpers, e.g.
> >>> >
> >>> >         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAG=
S_VER0_MASK;
> >>>
> >>> Hmm, I don't think I like this approach too much, since right now my
> >>> thinking for FS_XFLAGS_MASK is
> >>>
> >>> "mask of only the already existing xflags + any xflag being added fro=
m
> >>> the FS_*_FL counterpart"
> >>>
> >>> while FS_FILE_ATTR_XFLAGS_MASK is
> >>>
> >>> "FS_XFLAGS_MASK + all the future xflags that will be added (like
> >>> MAYSHARE and BTIME)"
> >>
> >> Ok, but "only the already existing xflags" is a cyclic definition
> >> or it depends on a specific point in time or uapi version/flavor.
> >> How can this documentation avoid from going stale?
> >> I am open to seeing what you come up with.
> >
> > Oh that is just my interpretation, with "currently" I meant right now,
> > november 2026, not also in the future.
> >
> >>
> >> I suggest FS_XFLAGS_FSXATTR_MASK for the flags supported via the
> >> old ioctl api and v0 and FS_XFLAGS_FILE_ATTR_MASK for the flags suppor=
ted
> >> (now and future) via the latest syscall api.
> >
> > Oh yes that's a good idea, tho it would also need to be documented that
> > it can be expanded with FS_*_FL counterparts.
> >

Sure. If we manage to document the macros in a clear manner
then all is good.

> >>>
> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK, m=
y
> >>> concern is that it may break programs, even tho fsx_xflags is already
> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for extendin=
g
> >>> file_get/setattr()")).
> >>>
> >>
> >> I am too concerned that this would break programs.
> >
> > Hmm, I'll ask the robot a bit about solutions to this, but...
> > what about adding an exception for PROJID that it must never be set in
> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >

I don't think this is the answer. Let's see what the bot has to offer.

Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
FS_XFLAGS_FSXATTR_MASK?
Is there more to it than that?

Thanks,
Amir.
