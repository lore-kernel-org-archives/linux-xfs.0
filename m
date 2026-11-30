Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037820;
	b=3OPATnlEtrkU87TDvaN7cAAAVqU1f5kOgryHb9eHyd/uXa1xCkdD0CphYrBQQhmG4OfG
	 pu6RlNow2h+QZui+VvzsTUx72NVdIuuQDFerSnJyOjME5T/lrERuR6PNIj2hE6pp1VjuQ
	 3STrjUdgBZs2yeJI9SfmqElAi/ia5iWf59ni8gCDFFsL4WTQNbvnxuvXD+Ib1vD4Fynu5
	 eIBQDw6tlDPdTGbrEaKjOkAfYj7JPEfHIKcOHKSFypQEGgvO2xQlquLOG+Rz85hAAAhl5
	 aRkmPl6LryJiRZs/5jpQeYLFmfJPnmYQGSAoNq8RTpQQUVswREpcRueTrt/tXoT9zvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=DzJ8aMrSZrn3PlqkcFFJvU/4qyRfWvfATJTFLUrsZ18=;
	b=4OAIBImcIS+ixxHii/NUq0r8H9jZIjSxRwIGYje+ltogTwA3S2rKrjmOqRhNy6J/484W
	 cCfFIRH0JTFr9czc/TK85cEc8Z/1Ad7tnRSnPj44nZK2Lg34q91ehTDWVAZn6PSu3dGbU
	 qbveDWg4XHCyiXciAT2gI0YqEDQkZUMjQCJ8u/hqRtiu7wELcJgsZrMgjljPWDo37NscC
	 8f1hSQEMk6E6ks+ZKPEJPZgcV3QRh+Cs5lnUHqJjaaZL7ToAYg4GAgef+teWlnbBXbTU2
	 snCMa5JiAfyIRrB1s5BiaIMrjWlM43CptrIEx8+jmaVlyntv/Jy91mpwK5NcwG/8I0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyWvFtcq;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2968D606A32D
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 11:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2968D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyWvFtcq
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so100349525e9.3
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 03:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037817; x=1796642617; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DzJ8aMrSZrn3PlqkcFFJvU/4qyRfWvfATJTFLUrsZ18=;
        b=XyWvFtcq8AnD5qIELM18VLahDOhU30pOMVRUghkMqiD1djvCIm1mlk4u5Sn35XEJl5
         JnuaCo7AKWeL13KIgriSaeAGNKJ9LhAs1x4CvEZRO7YZbkWpyFJ8dhuuG438sDdjMzfm
         nW0sSYK/PZK2Ae2IwWbBqGqZ9jTzIJRwHFn5xNo9+TiCvBrsbrRSo1aCnoFoV+9Xt/gC
         VVQzPUHrP/Nzt4lwkUbw78a6mHIsR7MEl1hm+gk+RDHZKoWgZ26dXf3jw1vhN0Xl7gMe
         zfI7foVz4xmUCCkBlwxdwalnDok5FJvDG8wSsAwLvNSy037YE+mxGeXUz0/bamnjE7mf
         VpIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037817; x=1796642617;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DzJ8aMrSZrn3PlqkcFFJvU/4qyRfWvfATJTFLUrsZ18=;
        b=olop1s9+sbPrpH41FtvxW5eZYg8RBvcFUa3c7FAsrLySlFFWyTse4q+55oVtwaVpmW
         Y6bL7rPz3ud5T+iqPdk+jQo1MID1ojUHvUg+0bO1zd9cdMrSs/5UWbTYRsKkU389WeKA
         ERvPp+YYTaCKsNUolKRN0dIVqnGoU6KzNxENDylGXO0f4IBQpagaT73yfhT+AtWl4PGM
         5xWEb2kR+7DKamlWYepxpU3SgUNyxwZbzQEgmJMq6Dyw88o+RHqCXytDT+p6z7BTFQTc
         EuIcP0eBPaUiuxSY8Zb3E/wionHeMj/VhhwOuIa3OEInHz52aryQpHECLElF65kKceeQ
         oReA==
X-Forwarded-Encrypted: i=1; AL+hErGClQjxSxAMXdXjXDMY3xwSpLyqU9rHQmDXiSiv5RcNEGUoDpAeD17AbI+MxKtHTrv2IOBiajQ9pN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9f1yBTJTSpslQ4boCDtL0nINZw3Nj/Vxh2omN0nl3O4YlxBggG
	f4DlKaUMmeXeH3IgtS0ho0F9oOWrQC00ob7g9GE+cLktkHTvQZMjMX3q
X-Gm-Gg: AZFdTZe/sllG7TQSapUXoHrjl+Bz/16UeC1CadB2uJVjnjtGz/DNcp0tniYbIeoYQNh
	bpHzv2l+dPUZX3kWxLC0qK50SCcNqStUfh6qKOmIp0ui3r7bnpo1tUKmDJef24Q3RX94gw2MMnK
	kdhdaYnX4LSF5gQ7Kk4HzvEDN9VHabvjbpWU9nkojXCfqC2p/5mwKpX6rula3eev7Cdrs3cjaEY
	Fg1lyCGnApi8InP9VDz5kKmT4r/K+sX8qVYqWs4A7dEk85WmGnxQjPWt96ej2Gt8gRaPEQIHXCr
	0dc3/GVclC9cm6qtMj37lzgO0ujj9gWP9mTnpr+RKvy/XjdRKvoAxuzPgfnay6ttLS0AsmYLtfW
	CuXKhNAQsEa/5tsbOgcwkFLIYUK0LifpBKpE2a+Jnm1bCnsbIwwYB8cnNgs4ydVQyldPcpOXNah
	WYreuGOFooQYH7JfX0pmMEHzMRkr0iWPVBJih/z8hcDBhfZhhxAwMPizQxC71+4VP/ECDQ+fOfG
	x1BgzLHECUkOkp+0JFWDnxyaKQYdyqqj3F9o9IBxx0MLFx8cWAmfJ47UIRn7Za1yrEFsDXKyB66
	V03hXOYO0ql8kVOjSwcYu01HuZf+pwGRewow2VFmBO2HagnDySO/2m8isgdz
X-Received: by 2002:a05:600c:4e4c:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bb88938d2dmr617157455e9.32.1796037817046;
        Mon, 30 Nov 2026 03:23:37 -0800 (PST)
Received: from localhost (mob-176-246-23-99.net.vodafone.it. [176.246.23.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm847437485e9.1.2026.11.30.03.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:23:36 -0800 (PST)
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
 boundary=a1234ab3488b5c72e915d1ee56f829eb5e3a422b5f58457d2e35336d23b2;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 12:23:30 +0100
Message-Id: <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
In-Reply-To: <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>

--a1234ab3488b5c72e915d1ee56f829eb5e3a422b5f58457d2e35336d23b2
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 1:00 AM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 10:44=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
>>
>> On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >> Add read-write and read-only masks to the fileattr API to let
>> >> filesystems advertise their support for specific xflags, like
>> >> statx.stx_attributes_mask, and to let userspace specify only which
>> >> xflags it wants to change without needing a RMW cycle.
>> >>
>> >> The masks have the following semantics:
>> >> - read-write mask:
>> >>   * for filesystems: advertise which xflags they support changing
>> >>   * for userspace:   specify which xflags it wants to modify
>> >> - read-only mask:
>> >>   * for filesystems: advertise which xflags they support only reading
>> >>   * for userspace:   ignored
>> >>
>> >> And they should be filled according to the following:
>> >> - GET:
>> >>   each filesystem that wants to implement this new API fills the mask=
s
>> >>   according to its supported read-write and read-only xflags,
>> >>   then:
>> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk =
value;
>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and th=
e
>> >>     xflag value in the struct field;
>> >> - SET:
>> >>   userspace fills the rw_mask with the bits of the xflags it wants to
>> >>   change, then:
>> >>   * for boolean xflags: it provides the xflag value as a bit in fa_xf=
lags;
>> >>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and the=
n
>> >>     provides the value in the struct field; if the xflag bit is set t=
o 0
>> >>     instead, this informs the kernel to unset/clear that value.
>> >>
>> >> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to struc=
t
>> >> file_attr, both __u64 to match fa_xflags' size, and bump
>> >> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>> >>
>> >> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
>> >> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use mask=
s,
>> >> otherwise normal RMW semantics are used.
>> >>
>> >> Add equivalent masks and a has_masks selector to struct file_kattr, s=
et
>> >> according to AT_FILEATTR_MASKS, so we can know when a user of this AP=
I
>> >> (userspace or filesystem) supports them.
>> >>
>> >> If AT_FILEATTR_MASKS is not specified:
>> >> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip =
new
>> >>   xflags added in or after VER1, so older programs doing RMW don't pa=
ss
>> >>   them back on SET;
>> >> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>> >>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input a=
s
>> >>   necessary for masks filesystem or do normal RMW for non-masks
>> >>   filesystems.
>> >>
>> >> If AT_FILEATTR_MASKS is specified:
>> >> - on GET: if the filesystem supports masks, they will be filled,
>> >>   otherwise they will be zero, either way return the full struct;
>> >> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op after
>> >>   permission and support checks; if it's non-zero, convert the input =
as
>> >>   necessary for non-masks filesystems or pass the input directly to t=
he
>> >>   filesystem if it supports masks.
>> >>
>> >> To make both non-masks and masks programs interact correctly with bot=
h
>> >> non-masks and masks filesystems, add:
>> >> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>> >>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>> >>   vice-versa, returning only the converted bitmask;
>> >> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
>> >>   between non-masks read-modify-write API and masks API.
>> >>
>> >> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspac=
e
>> >> to set the Project ID using file_[gs]etattr() by leveraging the new
>> >> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
>> >> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
>> >> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp bo=
th
>> >> the {fa,fsx}_xflags fields and the masks.
>> >>
>> >> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
>> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>> >>
>> >> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.5
>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> >> ---
> ...
>> >> +/*
>> >> + * Convert RMW input format without masks, coming from userspace, to=
 input
>> >> + * format with masks, for filesystems that already support masks.
>> >> + */
>> >
>> > Sorry I am not fond of this terminology as well
>> > It's not like the new API cannot be used RMW style.
>> > I suggest to stick with plain boring converter names like
>> > fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
>> > comment below.
>>
>> I really don't like v0_to_v1 or similar, because it's not informative on
>> what it's doing IMO.
>>
>
> Fair enough.
>
>> > It's not like the new API cannot be used RMW style.
>>
>> If the new API is used RMW style, it will still have masks tho, so if
>> userspace does a read-modify-write cycle using masks, the semantics of
>> the action would change from "I read the old file, I'll change only what
>> I want, then I'll persist the changes" to "I read the old file; now I
>> want to write all the flags and each needs to have this value".
>>
>> In my mind at least.
>>
>
> I could not understand why _set_rmw_to_mask() is a good
> representation of what it is doing.
>
> Please see this code for example and say if it reads better:
>
>         if (fa->use_masks && !old_ma->accepts_masks)
>                 return fileattr_set_apply_masks(fa, old_ma);
>
>         if (!fa->use_masks && old_ma->accepts_masks)
>                 return fileattr_set_derive_masks(fa, old_ma);
>

You mean mask_to_rmw =3D apply_masks and rmw_to_mask =3D derive_masks right=
?

Considering it wasn't as immediate to me which corresponded to which,
I'm not sure ahah.
Once I understood which is which though (since the ifs are also inverted
I think) I can see why you thought of apply (derive is more explicit).

btw my current code uses get_only_mask, so it's more explicit that
filesystem that fully switch to masks keep that as false:

@@ -389,15 +391,17 @@ static int fileattr_set_mask_to_rmw(struct file_kattr=
 *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
+	bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_masks;
+
 	if (fa->has_masks) {
-		if (!old_ma->has_masks)
+		if (!fs_has_masks)
 			return fileattr_set_mask_to_rmw(fa, old_ma);
=20
 		/* Both have masks, pass the request through. */
 		return 0;
 	}
=20
-	if (old_ma->has_masks)
+	if (fs_has_masks)
 		return fileattr_set_rmw_to_mask(fa, old_ma);
=20
 	fa->fsx_xflags_rw_mask =3D 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 9a8de4190133..1c24de0ded1c 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -64,7 +64,13 @@ struct file_kattr {
 	/* selectors: */
 	bool	flags_valid:1;
 	bool	fsx_valid:1;
-	bool	has_masks:1;
+	bool	has_masks:1;	/* struct has valid masks */
+	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for
+				   in-kernel calls (set, only in) */
+	bool	get_only_masks:1;/* Temporary. Filesystem doesn't actually
+				    support masks yet, but wants to support
+				    read-only / get-only xflags like
+				    MAYSHAREEXTENT or BTIME */
 };


> ...
>
>> >> + * Handle converting between RMW and masks formats based on userspac=
e and
>> >> + * filesystem support.
>> >> + * Preserve unchanged bits from old_ma.
>> >> + */
>> >> +static int fileattr_set_convert(struct file_kattr *fa,
>> >> +                               const struct file_kattr *old_ma)
>> >> +{
>> >> +       if (fa->has_masks) {
>> >> +               if (!old_ma->has_masks)
>> >> +                       return fileattr_set_mask_to_rmw(fa, old_ma);
>> >> +
>> >> +               /* Both have masks, pass the request through. */
>> >> +               return 0;
>> >
>> > This is where the single has_masks bites twice.
>> >
>> > fa->has_masks is supposed to mean "caller specified AT_FILEATTR_MASKS"=
,
>> > but for in-kernel get+modify+set callers (ovl_copy_fileattr(),
>> > ksmbd_vfs_set_compression()) it was set by vfs_fileattr_get() of a fs
>> > that reports masks, so their legacy requests are passed through as
>> > masked requests instead of going through rmw_to_mask().
>> >
>> > For ksmbd over ntfs, FS_COMPR_FL is not in the rw mask, so it is
>> > silently ignored instead of failing with -EOPNOTSUPP as ksmbd expects.
>> >
>> > old_ma->has_masks is used as "fs accepts masks in set", but it really
>> > means "fs reports masks in get", which is the problem Lauri reported
>> > for ocfs2.
>> >
>> > As I wrote in reply to Lauri, these should be three different
>> > properties:
>> > - caller has specified masks (AT_FILEATTR_MASKS =3D> has_masks)
>> > - fs reported masks in get (masks_valid?)
>> > - fs can accept masks in set (accepts_masks?)
>> >
>> > That last hint is the one that would help Lauri's case and read-only
>> > btime and it remains vfs internal, not exposed to userspace for now.
>> >
>> > Note that, as you have seen for yourself in the FUSE bug that you
>> > fixed, overloading the _valid hints for both directions was a source
>> > of bugs. If the _valid hints were split into hints from the caller and
>> > hints from the filesystem, things might have been less confusing
>> > (but you don't need to change that now).
>>
>> I thought about this for the past few hours.
>>
>> For the 2nd field, I chose use_masks:
>>
>>   bool  has_masks:1;    /* struct has valid masks (get, only out) */
>>   bool  use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but for
>>                            in-kernel calls (set, only in) */
>
> ok.
>
>>
>> (current WIP diff [1])
>>
>> While I don't like much having a 3rd flag for SETFLAGS (hence my comment
>> above the EOPNOTSUPP return), I gave a quick look at ocfs2's code, and I
>> can see how it could be not so trivial to switch to xflags (especially
>> the testing), so I can convince myself it's fine if it's a temporary
>> field before this is finished:
>> > The long term goal is for all fs methods to be converted to deal only
>> > with the canonical masked format, so they don't need to carry legacy
>> > code and all conversions will be done in the vfs.  A fs should accept
>> > masks in set only when all its writable flags can be expressed with xf=
lags,
>> > which may require adding new xflags first (e.g. DIRSYNC).
>> (Which means it will become a permanent field, but anyway)
>>
>>
>
> Converting all fs is going to be a long mission.
> There is no guarantee if and when this will happen.
> I think that Lauri's request for ocfs2 is very reasonable
> and we need to find an acceptable way to address it.

Yeah, I can see that now.

>
>> >> +       }
>> >> +
>> >> +       if (old_ma->has_masks)
>> >> +               return fileattr_set_rmw_to_mask(fa, old_ma);
>> >> +
>> >> +       fa->fsx_xflags_rw_mask =3D 0;
>> >> +
>> >> +       /* Initialize missing bits from old_ma. */
>> >> +       if (fa->flags_valid) {
>> >> +               /* FS_IOC_SETFLAGS */
>> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FS_XFLAG_CO=
MMON;
>> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> >> +       } else {
>> >> +               /* FS_IOC_FSSETXATTR or file_setattr without AT_FILEA=
TTR_MASKS */
>> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> >> +       }
>> >> +
>> >> +       return 0;
>> >> +}
>> >> +
>> >>  /*
>> >>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS value=
s and reject
>> >>   * any invalid configurations.
>> >> @@ -185,17 +420,27 @@ static int fileattr_set_prepare(struct inode *i=
node,
>> >>                               const struct file_kattr *old_ma,
>> >>                               struct file_kattr *fa)
>> >>  {
>> >> +       u32 rw_user_mask =3D fa->has_masks ?
>> >> +                          fa->fsx_xflags_rw_mask : FS_FILE_ATTR_XFLA=
GS_MASK;
>> >> +       u32 changed =3D 0;
>> >>         int err;
>> >>
>> >> +       if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_m=
ask))
>> >> +               return -EOPNOTSUPP;
>> >> +
>> >> +       changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_m=
ask;
>> >> +
>> >>         /*
>> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>> >>          * the relevant capability.
>> >>          */
>> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABL=
E_FL) &&
>> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>> >>             !capable(CAP_LINUX_IMMUTABLE))
>> >>                 return -EPERM;
>> >>
>> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fl=
ags);
>> >> +       err =3D fscrypt_prepare_setflags(inode,
>> >> +                                      xflags_to_flags(old_ma->fsx_xf=
lags),
>> >> +                                      xflags_to_flags(fa->fsx_xflags=
));
>> >>         if (err)
>> >>                 return err;
>> >>
>> >> @@ -204,21 +449,21 @@ static int fileattr_set_prepare(struct inode *i=
node,
>> >>          * namespace. Enforce that restriction only if we are trying =
to change
>> >>          * the quota ID state. Everything else is allowed in user nam=
espaces.
>> >>          */
>> >> -       if (current_user_ns() !=3D &init_user_ns) {
>> >> -               if (old_ma->fsx_projid !=3D fa->fsx_projid)
>> >> -                       return -EINVAL;
>> >> -               if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
>> >> -                               FS_XFLAG_PROJINHERIT)
>> >> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
>> >> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>> >> +               /* Caller is not allowed to change the project ID. */
>> >> +               if (current_user_ns() !=3D &init_user_ns)
>> >>                         return -EINVAL;
>> >> -       } else {
>> >>                 /*
>> >>                  * Caller is allowed to change the project ID. If it =
is being
>> >>                  * changed, make sure that the new value is valid.
>> >>                  */
>> >> -               if (old_ma->fsx_projid !=3D fa->fsx_projid &&
>> >> -                   !projid_valid(make_kprojid(&init_user_ns, fa->fsx=
_projid)))
>> >> +               if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx=
_projid)))
>> >>                         return -EINVAL;
>> >>         }
>> >> +       if ((changed & FS_XFLAG_PROJINHERIT) &&
>> >> +           current_user_ns() !=3D &init_user_ns)
>> >> +               return -EINVAL;
>> >>
>> >>         /* Check extent size hints. */
>> >>         if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_=
mode))
>> >> @@ -250,6 +495,13 @@ static int fileattr_set_prepare(struct inode *in=
ode,
>> >>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXT=
SZINHERIT);
>> >>         if (fa->fsx_cowextsize =3D=3D 0)
>> >>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>> >> +       /*
>> >> +        * No need for projid here, because
>> >> +        *  (xflags & PROJID) && (rw_user_mask & PROJID) && fsx_proji=
d =3D=3D 0
>> >> +        * should give the same result as
>> >> +        * !(xflags & PROJID) && (rw_user_mask & PROJID) && fsx_proji=
d >=3D 0.
>> >> +        * but it depends on how each filesystem wants to implement i=
t.
>> >> +        */
>> >>
>> >>         return 0;
>> >>  }
>> >> @@ -283,21 +535,17 @@ int vfs_fileattr_set(const struct mnt_idmap *id=
map, struct dentry *dentry,
>> >>         if (!inode_owner_or_capable(idmap, inode))
>> >>                 return -EPERM;
>> >>
>> >> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
>> >> +               return 0;
>> >> +
>> >
>> > I understand the logic behind zero rw_mask means do nothing,
>> > but it looks to me like setting a trap for programs that read from
>> > old fs (zero rw_mask) and set the same fa blob to new fs.
>> >
>> > It is a variant of the caution clause in your patch 5 doc.
>> >
>> > IMO, AT_FILEATTR_MASKS should treat zero rw_masks as EINVAL.
>>
>> Yeah, that is probably better in the end.
>>
>> > Alternatively, I hate to change everything again, but maybe we made
>> > a bad choice with AT_FILEATTR_MASKS, because using
>> > FS_XFLAG_HASMASKS may have been better for all the
>> > backup/sync cases?
>> > I leave it up to you if you want to explore this alley.
>>
>> Eh, unless I missed something, when I was thinking about using
>> FS_XFLAG_HASMASKS, either we use it like AT_FILEATTR_MASKS rn and strip
>> it before calling vfs_fileattr_g/set, so it wouldn't make sense even
>> adding it vs keeping AT_FILEATTR_MASKS, or we use it instead of
>> has_masks, but since it would be in fa/fsx_xflags, it would then be a
>> nightmare to do operations/checks on the actual flags, since the
>> FS_XFLAG_HASMASKS bit would alway be one (when using masks).
>>
>> So I think it's fine to just return -EINVAL on 0 rw_mask, the only use
>> case I can think of where using 0 as rw_mask would make sense is probing
>> the fs for support/permissions.
>>
>
> good.
>
>> >
>> >>         inode_lock(inode);
>> >>         err =3D vfs_fileattr_get(dentry, &old_ma);
>> >>         if (err)
>> >>                 goto out;
>> >>
>> >> -       /* initialize missing bits from old_ma */
>> >
>> > Is this comment not still relevant in this context after get of old_ma=
?
>>
>> Yes, but I think it's better to keep it on above the same if (which is
>> why I copied it to set_convert along with the if).
>>
>
> ok.
>
> ...
>> >> +/* Flags only for fa_ fields */
>> >> +#define FS_FILE_ATTR_XFLAGS_MASK \
>> >> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
>> >
>> > I think these two similarly named constants will be confusing
>> > for coders and reviewers and the special-casing of PROJID is
>> > a pain for documentation.
>> >
>> > How about FS_XFLAGS_VER[01]_MASK?
>> > Do not define FS_XFLAGS_MASK so each macro
>> > user will need to be converted to use the correct macro.
>> >
>> > Using alias FS_XFLAGS_LATEST_MASK could read nicely
>> > in some common helpers, e.g.:
>> >
>> >         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
>> >         return 0;
>> >
>> > explicit VER1 could read nicer in other helpers, e.g.
>> >
>> >         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAGS_V=
ER0_MASK;
>>
>> Hmm, I don't think I like this approach too much, since right now my
>> thinking for FS_XFLAGS_MASK is
>>
>> "mask of only the already existing xflags + any xflag being added from
>> the FS_*_FL counterpart"
>>
>> while FS_FILE_ATTR_XFLAGS_MASK is
>>
>> "FS_XFLAGS_MASK + all the future xflags that will be added (like
>> MAYSHARE and BTIME)"
>
> Ok, but "only the already existing xflags" is a cyclic definition
> or it depends on a specific point in time or uapi version/flavor.
> How can this documentation avoid from going stale?
> I am open to seeing what you come up with.

Oh that is just my interpretation, with "currently" I meant right now,
november 2026, not also in the future.

>
> I suggest FS_XFLAGS_FSXATTR_MASK for the flags supported via the
> old ioctl api and v0 and FS_XFLAGS_FILE_ATTR_MASK for the flags supported
> (now and future) via the latest syscall api.

Oh yes that's a good idea, tho it would also need to be documented that
it can be expanded with FS_*_FL counterparts.

>>
>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK, my
>> concern is that it may break programs, even tho fsx_xflags is already
>> expected to grow (as per your 276e136bff7e ("fs: prepare for extending
>> file_get/setattr()")).
>>
>
> I am too concerned that this would break programs.

Hmm, I'll ask the robot a bit about solutions to this, but...
what about adding an exception for PROJID that it must never be set in
fsx_xflags and only used in rw_mask (so for chattr -p)?

Thanks,
koraynilay

> Thanks,
> Amir.



--a1234ab3488b5c72e915d1ee56f829eb5e3a422b5f58457d2e35336d23b2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaw1csgAKCRA0bnTtJTDo
OAR1AQC6X2Dbyq3oql0Ruw8vVEGXU2ajvqN8Tnb3x13XzreLVAD+Pgv4CwzjEHgq
kNTm1R6Yl2KSYChiylEGdcMez9tpdgY=
=CRZr
-----END PGP SIGNATURE-----

--a1234ab3488b5c72e915d1ee56f829eb5e3a422b5f58457d2e35336d23b2--
