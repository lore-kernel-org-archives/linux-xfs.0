Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960642;
	b=Iv+xX9xlsb2tDPjlWK2htrsWELCB2kp8zEWvVzlX4JdqSdCQa1fE/eXWO01TkkNkl3EP
	 reGA8maQ+ZwMdJkp7jM63k8GiyQAQBiDbtL3ixU47j0yAu4w8ac6z8F+I9DutnmEyJIB5
	 mGgj/u6CP4Drxer1ydjWYPhOpT92j0auIghFyd+5fvYhxaX5hz/QUBilqCklcbT/P2/Mw
	 vN/sx8nnvf+PsnsL/Rvkc5niBhaDqy1soF2ERESAV6YZuoe7OFhHsNliWsYR7MUA9sOEE
	 NHTkfyFhBA5wLFmt++Lc7OlpKlJ/NGGm3CNEad0sx+UuJB8vs5tAR+ztQQ4ClLlUfGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=ZhRlg6xR4HiAH24MQziJrTsO0XXw36AsDalGaWb92T9L73ThbzVn1CY5CDFbkwPwAezp
	 RouSCAVmN3RxuFkliqf9ypR3bpPUaMdQTosV7N6efSO9GMql21NS0jiFdoplVSfT4jt5f
	 aQINcawv7XeKRbpM96t+YXoJW3uDBK03Iq3UXAF4nRU0I1lpxaKrcSJqpuLRTcj7LDAFu
	 mwYCoSchq5vEQU7qucFJh3MHBhGskiTt0c5vcv+S0JF2Le0tq7TwdJwIQenowarYk6ZNi
	 Zot3fWnwCiqPkG+D4iJulKjiZ9/Uz/qO1DEg2+WjD0895ZLHxXyUdUzCM2setRT5lHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ULRfkc/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9135F606A327
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9135F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULRfkc/y
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7890397a12.1
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=ovtnCbJxsp/AOYlhcsu/FKeHc8s2zJtJbQA7TCy+dSMMEcxHsqzaaYuALCnddPmwyA
         Oyjk8RTzJ0nb5+cB119fycttIqP8FRs7pWQoibTPiqJql1Zuc1TKKw3PiEijbIgtYPY1
         JLRS8N6UIc8rxK2Wb40km04k2bXI7JmH6VBWjJj895s6deo7ZaQBrNmaVVjpU9hmM7xR
         e5IqFYY2tqQW+J1rFVJHK40Cs/BN1mzJABrIdBYg9v2vl0dWwoK8FF3PKAENEDc12dcX
         M0d2Qnn55g+VERnPicahXVb5BlCRHwlCBxN5HzrSAK+Ri9TTPYVhX2s6/8ht7jJ1kUco
         Fv3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=TfhckWmqASR3CcAMD4HTHM7K4sXYYPWAsyEDCczUPFw=;
        b=a+ZZEndehFIMZWGTQDKEaHaCBJTXtB0CCrhDZHrvWwtwzO2s4HO6MquiryRlZxl99N
         8rl9pbjQDc5Hjrk5vP3Ul/sl+W7NYisCIj6h+ot/ztAwbyBbmZCi6kVPZ1TPW5pUJj0e
         E+gKLBhZel4JadfWKMaOXi0CII9WcPu8WFm41EAQEdKZQTt8vFX3Lj5YmydlNgCfN3iR
         ZTOolzWumzuSH/zW6Of+gz1HQCsClgGxphuEzL45GyjO6/wwOKHzU0DdybI7QqqY4ezo
         6XYdkPjXpT6YmkA71rGL9yjA5nkKVqik+VQb2uKU9su0ty6Ulb5Q8ybeRTv9Nwmh4XNV
         W7ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=ULRfkc/yprt4cPizXPbn1+ZF5m7dAmXQunO1IIdgDwsPt/S1SYTjKCiD9OMAmWs/6A
         nUNtRA9hOikNr+LIzTjxV+pJ+xaV0ys4pUQ0etPaB6lSW97JOdgDedaH/qRhi5Qg+Ps8
         KLLEpaJlCZukRUdLq9jjYLwHAxt7xIpnGD+2SCi8HDQZadOGBf8mQFkz0pdOtT+i1nR3
         j0P0RPcDcxjPrKhbvxjj0QnzvfGHnSYNjkydWiwyysdkNhAe12qj+nGo+qrQLO2XGCae
         +sHM+q/ORGibk8SoVX8YNtiBMyKRr3JfQ+i6nIfatF9JKQnI3lnQMDS7oQNmnsZfHQ2j
         2dtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=gAoHvB79DcYsdDVFWzRgquHv0LT82kcr+A18JsMIt3Z/G/18L/cBqKAGFoy8tQ3YAs
         +TqTu1hy/3yQ65f+YcW0s6dTZGYxxjQI7N+TUi/f5CHWqM4c7mCs3IaexffIIz7F9L2M
         YT4jrCK99/lw9sTlR3rx7xHtHPFWXaWZGVgaVU5ZK5Zp4MNWvX4F0CsOWnqxhmgMlBMV
         hYWzipm7ekhBWFjN5vNsl1XN0HdtJ9KYZ3JgQcBz1H1Zd4pUSVIjwuF6+M7Mtl8eJFbt
         exCXogWuRBY1tbvsE1c4ICDZh8qwLKaxuMy1VU3bs/SGnphdTRXf5PANifsXS4oY80T5
         wCGQ==
X-Forwarded-Encrypted: i=1; AL+hErGMqE3mMvkBbAeaa6icUDNRKCKWHZPPep+0H2/k/oGhnHx1qkycT2SKUh9w1k2Jd48rCAf1LdHQ/Hk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PmRoQqAdlYziWimNOx4amMUxeF6L3c0ckz5ddr4XFx2wtFIkm
	l+KLJ+GtHW+NOV6WxPSvS62WfWxeb2VvLkCWzPfXmLYy8xhqJpo1p+MM6KkuR63UzPrgRyn810o
	4mj/ogO7bp83nRpxuSLxxf0VdX7Kv+Gs=
X-Gm-Gg: AZFdTZcdOiSxtfIgmHH8KUD2XK84JepzGTflcC6vOGBec+lgoy1THUUe9V2LbJu//bd
	kBOmEua5S5J2247Q/ioWQJiw59IEatAl6gwftmx3Vozz6Cvm9hzWLNtrmaJIz11JLIrWxRMX3iD
	yvYJqHhW9Y8bTv1MjaGFsSFNV3tuEbSrPMMoN39EaVrDg0PvdSKvFY7ot/fdE2Xu7LmgTh/+jtT
	MCOY66/aWLdc+OP99XMcXjPP70XD8W6v1NL7gVDf/0crIYbOUWOp7giEb9eq+ho6tSbIbDd2XhV
	1fK3z5uyQMRMS/rzU66pqF9qb/8p39IKresn7qhK1sep8bK2K07mz/R9Tle5kdQBVN1V+CXSZ30
	TTLXNxeIes2Lt1bCMCFfTqHighvPQQlg9hCBKhtfDZ04g4bU9Y/FTYjvieoERFgfACcXllg==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
