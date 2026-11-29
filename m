Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947133;
	b=fGTZ4wWU8kezWNoKOMLx+WgXMrJy1kFc1FiDf2RbBgONkpWatekJ9/4U1VpwFZvvhlip
	 OKvUrzfybNBL2jkPv2BlG2KEYWnfYol34Lgt8VhTKgkOzQ6pWgQwMcLS3Lt7CkJ01gomz
	 gTs9CK9tp4Vx3QA3JKk3tYRx3EXL5bMsbV01LWOYTIX9HtAiK2Q+VwqlPgibTfDbIZOA+
	 M1L8f5BwIvOhp6ikmEUw8SYcwRfXbU2KlHZ1lo/pbKr+Xncztl50ML/WZ66EcFEWTRMki
	 n8TqoI8nxL6NjFZkBvCipD+yFRf3sZOHdID71nzUh94pnXYsXcdiUKjsM+1zfJdSPoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
	b=emIJ7OPG1G1nWPWu5Q7POEkmTVVLcK4lCokl6FDf2pdJZzYntzhg9eu8eDXSNL+RRLEj
	 Ay3WkU0hPdbpRG+sBAaqYXRT2Qwhb2miKoXNWPP2cO85ed2AU9pwTZaHFPzA/Bs8O8tlp
	 PYZVNgb1XvFkOIi0sN/P22G0EBiPp0/5FRqnCuGZGxgJA2cY/wTCdvlsk8lRBFnRVWTCv
	 E/a5/BzbrP1w4dGxPxeevtoYXVpcGDm1S1NeOs5RtXr8EwupzNlY3LL+VbvVGf8GgAk6u
	 WGo5kOUTm/zo4nI5hYh8Y8lviaVtv+EpHy3fsfWa/5DDLXnlh+JVm7vEShWKJtFLDWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BD5606A329
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BD5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so11250701a12.0
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 02:12:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947130; cv=none;
        d=google.com; s=arc-20260327;
        b=ZBbmA442EQjSvmL3aqGUoSYvDv2vIY1gtI3fbisyNNGBT3dZIFhP81Nat8u3wqTTKz
         sPTj8vzEqZCA+3Njf90xzfzL+gGFBvAKzTamJjNDTrfgtVlMslc2iSUuzdBluNbmwjCF
         3Sqt0XNvrbYQSEpkE+RJVC6BvzKNDaRXZwMGaBwE3xCM9RVBUhhF0iFkLLpuKDbPADkt
         gF6uyEVRdZ8WZ38q1a1aBovJdCw1Qj62TqBeGUm78Un5wu8Ot4cw7slY/r7vy/Bnm31G
         yQU3swOtvSPNZFVb9bvJe3efziDsgszb+y68QgvP2EiLZC/MW6zLIxq8iKObDHXzWhia
         a64A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        fh=rx/cPkRlmfH3PXDQfW5ioghAnAWuy9n5IEeuhSRUjoM=;
        b=Jp1Oxt55vqRI/k6LVxm5h3HnjEiUdzVAVNFinDmJ6+dpJ0wlKjRuinZ8h8cJ5DMqcJ
         0FwUoGFWTrNa3qXx+5xfhfvRIwNoQctE0b9NGlGBMwOm3cC47loh2s/bL2dywBqYRp0M
         Ow2R0YB9aB9QTGFT6yi94+IokhWL+tlx5ltAi6bfzcz2z0UMjqe5WQXUgipiW1baZM5t
         jg4+g4EkI7oEFm1nRU/mA5vGOMIfnmT8JOYK/Vqsi1NkwxqZRShyCGqrgebZEsSKAk61
         SHsWWuSDR1uuUyeSpNYtSVPG1x9xUlynExNkBH9A5qQKXfJgChC9G5KfVoNTvWmpi+Zj
         Qgsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947130; x=1796551930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=Ost049hh13Y7XUgV0vy3aUjTIBqEWCQNgQ2Dl0Kj5KPCjPMb/KJGSxERdTG05lYb16
         PUCVV6TSnH1kskNR8faj/V2QqZ3dFTsMmyOxqI5gg5AcAwskWWfmDhufqbILI9xhEjf1
         LnSgy24vjUiOto6iNxIui6MTSMtLoJfNwVrrMt1+5s9NvFTSoeC72NVPptYIA9UdmJD2
         7XBQF2HdF3Op8ZpgTKR3hvhniBVMOQmHH4Ees+qLHx4gRVRVR23PWOEOILa5oLfH4Nv7
         ibwMvX+wd+9E4gyRa1dY9ITQppOPxb9b4htFNSvOLxvqpkW/1t1jyeJhDwBQYnUK/Z1t
         4xcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947130; x=1796551930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=xRw+PMAozOnJGqTwnexfnm88qCmkRb5nRv7u0dCdTppm9HwYd0xRsiePoUTWF1TD1f
         aWpGCoX+eGIC17aJD0vb2FT04gibgBVYsmlZzVCb5nRtdNobHsEuyH1G42e/Sa83GN0j
         qZLVqxWyztSag793i2SZMAG93rbhar8NK792xJ0B4CNNleWlA8FyD4LltQ8TulnVulid
         BPYjh6K3XHjGeL0ilJ+ONTpe2ws55qoefFYAkks0nGDnziB34Hid2Qod1R8erL4ybfH9
         VZhTnpKZQccl9r7C8nipHLx6QLgf+wwBY3xTEF5MTZ8PUptF/HXe4wrXBtXTSSJBd4yD
         0XWQ==
X-Forwarded-Encrypted: i=1; AL+hErEXzkxE01VhCD6iCHJvMeFrVZ5yb1Tj+BaiFLkbtaP9WvHYwlUHJPlpu18EK8FRPFI89Vs20Ya5ghs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CrTSMYGVQtLC4qUbMzdLML49HipASNKxvkR3F0o54tUvkmMHS
	l4Z0lb5och/IFtkZkkUDfMVdp2WtcvoCiwl0vcW7FGTwNYD18tiAwwebI4h771LBSgRqg7K9uMa
	eGEevNAzUXJEBmKg21aSA5Bjv2luxC8M=
X-Gm-Gg: AZFdTZelJN6EWslN2jhULbYO42kHtUK3pDG5vmZ9pnf9dFP2n1E1Jw7Vp2wgI0BNWFE
	F4AB2ZaL8q5bI+CLnjKQwNm45/BXrd9U3i1/DEdO5ZduK/LB4Ki9aZioLk7s3vB0BqgP/dXEgCj
	1WhegpM1iDRLvYC9uXuRJoHuROglW0kasZn5NtWDsNForMVCVA4+CnWMuxP8F8YMoGhB6I3Vj+w
	IgQavby3ADX18JPWSRvA9o87GIK7IFHU647wy8GzdA455H8azziaB8vwa8oLZpWkLeO9RxGTiq0
	DeULE9Q8V/30iT7nebBCtN8xIjEw1AHCqpjQ+RCgLWQhl+HGOdrdLtboog2H93fr4KX51GUnPmC
	Art4ZyfT1dYis6Z4sCVobiapgH8gVyHivdUmOy/48TLxwyLgrC13hCYRSJUdjfW79TCYR82aimb
	It8xnTG81cLnwkf9ER
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr20726566a12.39.1795947130192; Sun, 29 Nov 2026
 02:12:10 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 11:11:58 +0100
X-Gm-Features: Aa3M54pBYVC0O8SwhUgrGPIzNG-WkF9MnzZAINXdFdqCd93ragdZFmkN5O2wwNI
Message-ID: <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>

"vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"

This is not the best description of this change.

A better description would be

"vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"

Which is exactly the behavior change that I asked you to spell out.
You spelled it out in the cover letter, but not here.

The commit message should also mention FS_IOC_FSGETXATTR
but for brevity the subject above is enough.

> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> for some filesystems and read-only for others, to avoid breaking
> existing filesystems.

This sentence is very hard to understand, because it is missing some
important information.
The CASEFOLD flag (and now COMPR) is only read-write via the legacy
SETFLAGS ioctl and read-only via the xflag apis.
Also in your documentation patch, you list them as RO/RW which does not
fully convey this meaning.
Don't forget why you started this patch set - BTIME is also going to be RO
on some fs and RW on others, but in a very different category than those tw=
o.

>
> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> all filesystems.

... in all the uapi flavors.

>
> Also update vfs fileattr_fill_* helpers to convert these two flags as
> well.

That's backwards. It's not the "Also" it's the main dish, as my comment
about the patch subject implies.
There is no "Also" in this patch - it does one thing.

Thanks,
Amir.

>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 8 ++++++++
>  include/linux/fileattr.h | 7 ++++---
>  include/uapi/linux/fs.h  | 2 ++
>  3 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 5d3834f4405b..314d779e41d6 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index fb158269b4ea..9a8de4190133 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -12,17 +12,18 @@
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FS_XFLAG_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /* Read-only inode flags */
>  #define FS_XFLAG_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>

The addition of FS_XFLAG_CASEFOLD in FS_XFLAG_RDONLY_MASK and not
in FS_XFLAG_COMMON left the code in a very fragile undocumented state which
took me personally a lot of time to figure out.

Let's please document the meaning of these macros better.
I propose something like:

/*
 * FS_COMMON_FL/FS_XFLAG_COMMON are preserved through RMW
 * cycle via either uapi flavor.
 * They may NOT include flags which are read-write via one api flavor and
 * read-only in another (e.g. CASEFOLD, COMPR).
 */
#define FS_XFLAG_COMMON \
...

/*
 * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
 * The respective flags may be read-write via the FS_IOC_SETFLAGS ioctl.
*/
#define FS_XFLAG_RDONLY_MASK \

Thanks,
Amir.
