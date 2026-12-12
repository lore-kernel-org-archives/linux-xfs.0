Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089982;
	b=wruVTc52VIEGPryjHe9PGc0eTq/RcSPymGE+8NRDF/X4Z9QdHgG0AGXHm/aZ+TNiiLpz
	 LN2epmwcQKc6X38fGlLuY9zBwNpvefXHFcBDAYeOwrlT38iVaPF63VRoY0d/R6en+gzTo
	 lyI54JpIvnIhNPYHrDUmbjpQjyktVszITn4gJqCnQRKnT3aQFh9PE+aGrAh511AQCYN8Q
	 6a6LZ6aLPLsIy+GDJkvZk6s99IxUBmJMrMosuJnQ/gUnYzQiRC6IBLiRiwf6XwEE6F1Qk
	 D4mBb+5eoFAVrmRTDp89UTIgyi7ryEbk1jXtU+jj5QRNwtJa4GouT4llph+HIZ8uvRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
	b=mm97sMTmocTHwkUb3n5XjK6gvtrrEdYu86WRnf7ThzjN47NFQ9AojgExoH0NzqSDNel9
	 bBVGzW9O4SDeyCdXpf/gNRSKm9TXdZaRY6AkzlDCK2iQn3h2WoZ50xOgQuXq8oWbeU3gD
	 Ev8S4Afl+H/eQlKVUm98+uCPFAj+I9IRnBitOjVeCkQxBKJDVUsZ6RcJbTnvult6kXwkv
	 ibkBGPq3Qe+rT8Ud1cWKe/xEbXHZI19d+gYh0QjT+3v/w78xFJjI7/Qctdzi7VyQls6iG
	 RUYBvtW2JbMghn3kJ+FRfCqXNChHsbzTFI96G68L2uJIZwduRdb2MXMCi60lxLEt4Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B40606A331
	for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B40606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2130227a12.3
        for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089980; cv=none;
        d=google.com; s=arc-20260327;
        b=ViMfYi1PvQ/tbBOzIrlyBGFW+YSi0Syn02WEWoI9HPBU34qMoeE9KR4ZP6Pft+ZKfv
         QcprEauAUQMwN6zQpSocA79zrFyLkjwCqbRzwMoeBjUAjcgpwj2rsuYzwWx+liQDYYBj
         2W7hkrkmdOAA2eu/a6wIAhQ7J3My7oAvN3vBNVPaLraLsOU9xlRxbJsgOQjsUOOd7HQN
         j2/LQ0Je8NeWmDw+6YVXSRKSRLTnxEiVrmga2iaCSyS/MDnno3oroyMoifmYgmEihBtt
         +G9ly816DfDjcoQ1w+pZM7aD+TPJV/rodhqIjzK4+cycZz6M+zZsvtFcdwtPOPO+ZQxX
         WHpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        fh=3L3qP4wJgBN1TYBQSLl/CZ2PRkdC8ur1ZMrCXuYm7WI=;
        b=EZM4xEbawyTaRY/YNDJFkpLL2qyNCkXQiki/HV5BtI1PmSGWIxgBVzmF6tNMCD0f4H
         ct0DFBYaPf2JEBEck/EHYauUVyKzJiN3aQUfEzFgHJPhk2KR4dVqNHSOq4672wZHLHeG
         HDfZZaSv48nH7STK0+YnfNUyRDE0BYYHGwumaq/jXv0R1FMQlUKunWIzLqP8VWiGoSQK
         /LEeMaJbQl6c28kRzSv1GYwfy52L8aM0ihgo02PA0B6oGAUMJ02vxhiAPJm8T/ZCxCRR
         GJW1WAHPbC9lG3YA3DriyMoHwMPja4QRk3dyL7+nelrcM00Y9RIOVSMNV3q4ncVHo9My
         rARw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089980; x=1797694780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=osxtUmCacBF7j5C1iX395DDrsb1tAMDlfBf1o6Q9AYTzTURfVo34j7CJHtvReAZvTI
         jDuTAEqbMt7cvD00R/Jx2gewGrHi6ZRJj2aU/wkuZApjasfBJWzLR4mC5kXfeNYNCX9P
         4pxkduzOqn4vIeV4UaRuxti3pXibp0c6serTaxGtrRc4hdOszaPgXYgxLLCQIKRclAiW
         aJvrByI/y3sX8LPhje4/mikOM1cl5DNmq7IxI+RCOfEDs96VApSjrs9a+IAbaAMU0QGU
         g9Nh7w/fPrxZsXOC0p/+R+nULYq2yhgmWvqRZCG6T6zL4fB+MgxGUG4MZrFCBH5rSv2u
         4fFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089980; x=1797694780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=og9D4jxNBumY8hOFGoSWzKzFENKf98bRN6oS9KkfjjEU5LhorFzSBjKK9YAiMazRIC
         hLTXa+7qaGJ4Q1kgV2cEZ0aITQJGVWlzmzMaZvHOZ3zJGc1usITyCImyvcJkCs8VfDbe
         EXQGHKC4NpvpNna3fWzQLZdsttDK1KCPA4Xcf0bewFPVAmF9XXelFpBcEmTGijy46OFg
         RcM1LLCRaHTuh/G6nCSn9TjCoV8sr4mQBXHNv3b1TqTbM0CMlgWka+jm864rDNrJP36/
         KSrkZE7sf6tFqs4dwP1J2Ju7UnESoa43lBVSfJLM8tOyhwFD8KpPrH/loesdylBR1Oo6
         49AQ==
X-Forwarded-Encrypted: i=1; AL+hErHmKD9stPSD3bD9MwTHt5214ktoImVk8dCd/FgZy4wpTdlPGiMmtT1rS99Vrr/2t974vAn7/A78rj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG66CsW+IpDeS3SsaCRsq9XF8hU6N+8OSjRVxlLtrnMZtfENKMh
	hSlb2HgaoxQImIycjuiQ3Kr/BPmSmGcDRwuRFEbFVVyoV2aoNUw5zzHyVuHe0uOJFjkrSPzowX6
	X65K794yQy1WPaYWp6kY3WxxynbBJfG4/kZaUqun2kA==
X-Gm-Gg: AZFdTZfkIhtpF//Is8ZLY6a2ZihnJcKt3U74Wm8e8kq5pqp7jFu55T1m3KId79btc12
	xs9fvuE1OtfIQQRzkhtPHrehtS20xfwPEjpNgWBSrX+oaIuvpps7jse4nfX9DScCk3LFZ4MqKHH
	3mSd7uuEoh3//WL2zzlXsvoayA5dqXRuWGGvIbcbqgPRTRbrPlxTYlk3a6Pp0ENCHDvuZpOKUDu
	GWTsCw7GUGj3nDSaAafIiUFrMSOi06V2rLSSwVwIKC67tuUAwu9iEWrjOvIn9jkEdyCSMuNgluY
	mSjeIUznmDynldZCd2iFcG0M/sL5ybCgnC0cvoc+plyp2aF66JXiFN1cthpQXbtHFPW+4WBc5Hy
	RxAfD1pjKQ0NG15DWq27WmH26UTmfFfNVLFVGzu+BAXeqLfBgf2MDVaCYS6/n9HsYSGYcNA==
X-Received: by 2002:a05:6402:2403:b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c36c194ffcmr868248a12.17.1797089979914; Sat, 12 Dec 2026
 07:39:39 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-10-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qjrbY4kMtXsgksW5Ri0swhuUFuHNuO9fE_0_OODls1EsENC--EpKCVesM
Message-ID: <CAOQ4uxg6H4b9AHLbQ9vRGOxS=E5hR9ciFrp1f7KJRYP4dQ82Ag@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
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
> Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
> the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
> FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
> encrypted files and rejects the operation. Fix this by checking for
> fa->flags_valid. (This doesn't happen with COMPR because it's preserved
> by not being in COMMON).
>
> Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - (drop RVB because of these changes)
>
> v6 changes:
> - remove ",ntfs" from title.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  fs/smb/client/cifsfs.c   | 4 +++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  5 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index a56363299b57..42abed47e1ec 100644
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
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>

I included this patch in my prep series [1].
After some simplifications of the api, it becomes very simple and boring
as it should be, without any of these hacks.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
