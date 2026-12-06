Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559570;
	b=sM4uf0s3nY5fapHseN4HQcNk39DQ+61ITKiylXtqMx13rGaoIQ5AyElo3/O6bQzo76O3
	 Rmw7ZxSeeNfQjES80YmATz4N8tqzSLVpHmlowa0Avh3z4ztAI4jnPXe11ZvoaLSn6Yib2
	 GdFksDglQojP6ehPSKx2EATrA8TaWmEl97eCgZ+2piC0k9f0Q3KnsJTQ0liVhoXsSO4AO
	 KFcHujjw053BdUB8Up6wb+OaBMk9/MS+1KXE+MemdZ4SEEyeJJuJ2j+OqT6kzNbvNcqAO
	 KrfOEAFx1ZqDoS+Rha9opCqSed6JSBIP73POjjeA6n7rg9a29KqxBBXREoAFizW/Baw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=oeTZB5myrlmQ0bAvucBNUJpI1eAX1nlVOUbIEQecndyMtRzQbx91FSuIsdAs0ukeAT+q
	 jcCfkzDVU5isuQXXfZCiIa3mMr2BPpjKEeK1JCD5wVuLfagBxxj+rl9U5wXgJYpV/kBnN
	 ufWvXiyVLb302bi/0UKty6MPReTDdCaH5INo+55cx7LNa7sya8/NoeGArezOgSGrS4+39
	 Ikc8oBMaHzM0ejK8LJu71jWRoQvrflGrOS6EU1JdQYqLc0865a/fr/u6/0ZxT3S0FB9wC
	 J6EnNHxVNC+G0yTJFDPYJbJqdRrmHWStJ52CQlLsRHBZcbX8m598DyIFArmNgw7AbIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7B5606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2990761a12.3
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:19:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=jjfeXBSvSO55N/1CT4+VRMCNwEGj9/Ax3YAPBs9Aw1q+VnShlj4Mu7u5Tr+f7yN8mM
         Mb+rZzn/VstHilBmUsGZxS2Fxp3G2aJ5dwtzLBHQZr8iJcvllGebzPUM3w08dYS1TSRb
         zgLZhugRn+8qUU3tVwYWhE3qE2H9fsEKC0f3rNJ7TXSlXf4gF9d4l2TgIeAqbNwaIGrg
         9efe6kY1PceVJxfr9o9WAjSyp6+t9ToBvAR4kZhbMro9Gq1ZPpKTzwYesCbTKekc4nu3
         bk8fgc6C9sVYO2xQIE7dNE2F/nnkTWwG36Ly24QF6th1yyJdL693DO/X5YMXGhcwiNiJ
         nImQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=QzSny5/redZNl9UusfThOiNY/WQaX/D2pxBfe83YzMM=;
        b=AxoioQH0H43jHUm3ffDnHpJsnsKOTrZ6lM8p0/RAlaEXKaUrXfitMmDpkbZP9FhavV
         JoFOxEhxCkoKe9MII44Ht6U/x35TRwjKu+BfTsX0PJ+xPgRdPSjzYwlUT+s2P92JNIIg
         N4bI106WwmXb6Vedgmqf50OFeI/G6JDRccEySBAvOEAqTNyzzS7I2a4jfqzpvAb6rq/K
         mQiTqe3m+4rzYmm4q2fVKiPlrofhq/vPi320oS+KOczzV5QrqQ7X8x3ClbI2Y3kdRcT2
         XlIquoprWe0Fs8WnkuGbTyRkvL5rBbSGdK1cRWKOQJabvIK1oi9Np3A5TqUIt2rffw/x
         jV/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=QYH/e9Yt6/VKoUWl10UBfPj6pMh3txwzz5TXMjcUgbgawRLoUsXhFPjgg/30DNnfJ6
         /ezW4w72YJxew7zeRYk3f6U7HtuoyiBv5UtPhZDmwwqo2gsIhUXewcPql48uOelfKSxg
         rQd/NVAakC+T99J70jYjIqQuVLqFiSchmkFUT9HJNzepDKavZUkHsHZRUZxB6kLy0uAB
         92DJ084gvIxUDg0/v9/zt7XGQE8jpIFbzjqsdOQShO/hFUsfgfYvSDATeBnQyhbqJVyf
         6y8Fr090eGF2MlqGyFYm61rZ4v+qqgW6icPzIveUMc/5/JdIdmYAr3iYnyP1F3cpuNYe
         1bbg==
X-Forwarded-Encrypted: i=1; AL+hErH16IBIzTscghLWkHI3IXRWwhbLCLbauXqJkNOaDBjEDvZIbZPymMVQzlYImDqMppQh5hK1EY+AhMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQqgFhuvNR3C3IxBkoGoqGrt0nElsa7AE6HLUw7DLJlFb1lLdF
	I80XqK8GARq6UEy16e21fV50MnmoGBcRv/F/RrRN+C+pRzDpLoDkxoAU37OCodeMqP+dmfjzD3N
	qWDMwRZrSFy3dfTQ2kZLaJ/q6oZQj/3E=
X-Gm-Gg: AZFdTZdoFWt1icMYxV27yfdSet/2gTQAZ1RcKh5icoEnX8Xy1oo/MK6+35s27lR6dPX
	A7PsAKo5bb7dIsq0WmJQld65CXY2uypJNBQ8rqxzRLHU2EwLPxWFiLr1TkI8lnOy+wimWJj28Ky
	ECcqB1FWAlWLNrsSRgnktwhJhnBViOFM/WQ3h6+KjPvXalKZ7zmQhejmzy2lZTFdt/CfSNDdJto
	LEkOTjtMv0LuOnyxLNhuKQhiB3CO255Lm7iu84TP3v9Moka2Sy+ff2YUfJlv7cPt4TcLul1q6Lm
	dg8fWIikMB5ofDcilAv0JIR01EIvocYvnm15wYCRzg1bhAt7VaRtfkuwnzvw+vmXVuCwLNJqznB
	UaWeTjVimRCqYz19MsCXbDS80yb8OeWfaJsCCaE4EZX7A6rasp/HD5w8t3Q5nfS3tmg5yqg4=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
