Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=od5iMrxP+BJmGndyfW3XkWj4njfe/tl4vcaxmb9EkPxw+mmqMi01R8QNlFq6Juve+qwD
	 yrC0dY1J8W07I4QSu4CM+eIChN5ixcZznitha9/UwHRZa2sw8BxtMjdwR1tGEsDBzjCUO
	 QGV6bBpb8nPVowV4OGjGeyfU11dPlAyBxLbvOJP0+9VVaMkMQL2Q+ZBo7o8OPVmQaDrVS
	 x9c9H8cSDve3z3pOOS6QiTkPokvEizNKlUSiMnBtcXGvzTLBt8MmDymesPL7IuDww0pIV
	 bS21zjX/b9+wWGz85kRIvzUENu9SWLSiO348hRuK9V3/xXPBuopBJofrTUCJd5qBl9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=P8nhpORFlV+7jdHT4rBUgH0uIYrCDkz1HJ36fkFQX9rxne6Hq7/qiFELrh83EtoZ3M5Y
	 7Fl2viUDmWPdfrXjm/4egDqGS7sX4YmcZjPy2LcBKh/ZQGo/uLk4V3ZGyTMfDOU5catVq
	 ZqmEPLDk/WPw77drPi0wijwXfzcdbWjNINhd5ldT+2/fUCaYpPf1xeeqUaUCG6TaAygrw
	 2z2CsOemNNDu95FWlRtYuqOnK4evcrg4ucBWWr+yDR4z0y07cOqdLATccoUcGOZSKtHL9
	 yg9Uc4i4OKBd+cB/r0JjiL3tFGdLngAfQc9GIk+f13ghMPNMHpaylZGfJhIMv4AJzMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFBF606A689
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFBF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so17044421a12.0
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=LxyHuW8a8SXBM4lF+JF/w0JbPO0Si36C9lf0tdv6RtinAHXJU36ZrNSLS+10A5N273
         LfDrV4noACFAkvRhHmZiLdmlIz+TSYf1SbO5MpknJv5AW5sGyqIQz2jF+Wph3ywPXwu2
         rWao5zRSogGrlFx62Br0bCwfWnqYJNJnXrRwEEO7onGaP/AAcLP+Juqjbjod1F6madHs
         699RLEbokIrjaVZPz1ACJIgJCykFF8TjcuT7f1VpDn517vZ6NL3niaWF48sznVlJZVni
         kJhlvQZ7+ABE2xxBsYVwOFOTqVWPT5oKFI/vDWcVDsipMz+RxgFJdLO/BXFO3/2c9Phr
         xOaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=jutPR8Zms0gQ9hL8fewPqXb6gosRDa2RHjhtFAfTtjY=;
        b=n87Xxebt9Tw1qu8hnJEbST8Go+w4zkntJHcfm+rDv2MEnmh+Km/qBpCPCzuCcZARx/
         /kxFuniLIptSJ+nnhZMT52LmZ3SwsMXRaJ++Yfq05i56ZCfuzBaESXm7ftSLJ9TkEn1U
         cDOqzp/hrb2Xg2bmpNabQLaLv+qTqYZDWq0WYFQaZHCf56V/eKmk85Ki4PNdNXe81G6Z
         sun5GPcixAnFsyzYPjWzR3qgo/IjxRmXJTe0BRsflGqBXD87rJYOlDb+q11Qrt6jhhjO
         gFIhbR3J93R53FBeyNzoYyvHwmls7lUr5Q2CWwE0OUgibTa5bUNFPJkH8IRhLQcgs56n
         oR5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=M+Nfe4pEQ7Xb51XPsjCUcMZnmQLHwr1FrAopl7VlLr8035K3ISf18f1t2RdylVIb6Y
         JaFGMXEkz58LfiFjkXqA3Lb0t/wfj0IhHEFx7xfi2cvyOnwBdOmDQUsdpaMHEx2lu06m
         uHaR3OIvYo5Wdqb3K1FVUi4vGINuXHZGx63Z5ZSxhFpe7tvxPdE4whSXovUBrNyQ4IzA
         9c48DiQ1ltc6WicLiR1MdzUk5o1yzHshvqdyezDNWnrmZ/yQWhnHVx/vmenu86+9ntPN
         i4OLjIDtjm/tMPnYugyIYPRwSBGncJsk12DTr6DTN2A/BYFgYOCG//WNgbLWI9U2Bhz6
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=dA8pniu1/VFtytv4rl4yTi3IQIptWqjddq2G7VV5khSeTJJoK08CC0jLxKhME6x8dk
         igPNLhDwmCCcqazo0KlyPe6Wlf/V8pXMYa8ESdqBXEjgc3VCYdfIltUSbFzWfuhzl2tS
         Hfhua7jvYSfOVsDRiyL5uJ7yWnF19s7veZPGFDE6gqWV+bGywdeaMjnN0NwmNFtQI3YY
         Fclak0WoID3EJzf4w/ODbqVNxFdAj82JVKN4SComuynWnXtffabO6gk8u6r9zKUpCXn7
         0B5L5UQzMS6jEQSE5yzl+n9cbb+LPC99JFfpvkPAZGnlZfHpWGTlzGkQ+b2k90Ac1qOF
         XfYg==
X-Forwarded-Encrypted: i=1; AL+hErGms93dGAhIesedXgEQJu6kDMI3S1xS1A5xhyPlvXK4gMd+hkC+f6+0gLlWBWz/Ksw1UAA+/x7ZD9A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gHRnCssx6UefDphMpJEtm+3lBwNuWKGPFKtqjNALLV3Ln2b2Z
	pYRBm5EhFj9YLg6iTgc6HhxW+YFHlxSr3JAt9C7gNovWLkyMrxgAKNHDIYcErdDis4568qYXx/m
	Z89PUQbW4XOQpoCkQxT3zkYa3HzWBEDMNEW19xhw=
X-Gm-Gg: AZFdTZcnB8/+KIL9F3qBTQt+/HjF9TSb1XCMivPAjoMe6YWD5KOf6Wlv50ZoRctZTER
	YkgFo6FG959sgMPzWk/5odJZy+UsHuiV4BIpfd3aEJP18E1GfinfPB9hxEfGdeyMwbZtjC5P45H
	d/eRzZSBp+HWLgjsVkdINozoC3j2PK+UQW/naEpNo3AEB7mLzfsIgG/7Dxv7v2dhQwH6bmuTUys
	qKvxrX1bzXgFUZmya5vsu8pQUyEQzJoUNfhMcL4sL0QHLWb0Icz7wYd0SyBbRgKx210bye7iArr
	4wXurR7f667D8rxKHqluNiQ5HTDkNowuOC+fXmeMDErhzHF5wDDCal+hHQcbkjXALFIrGGHsmyn
	H6mTJIZSh8aCzWwEu811gK5UB+mGXYR4JCJq7saoA6VSZTW6PPnLRWUX78P4Ko6UjDS5FEQ==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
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
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
