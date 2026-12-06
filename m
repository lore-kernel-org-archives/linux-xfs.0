Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565708;
	b=xyyzgcKB2CXObzfV8QX6dVWNfOQBOTmonO7MZoSd+CmTw7n7gypYPPKXCkEkNfpdY+FU
	 DGwfA2xa1fgNOIxkF6BuQ3G8R7WiZ8Va/wTS7r7g7Un6mpJLrMNmH7Q1xeUuB5HuKGZLI
	 lTUaNaEnBzeT8oFgfbwcW6+vUAwjNVwE4lwJ5bRHcDJCP1f6Uuux3h1FQI4oGEiyAohCg
	 bMQwU+vWg77VvnESeUlx8/pZ/RO0qKksv+W62Dpn9RQ4/cICgjp8kdw87Wbl5uzlzcw9B
	 rMdfK+l+QlaUNZbzxhSCTAHsu1fcsicc2q9djgCZrGQFbb1hGbZEIFMWJ5iFgoEkTmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=bjHLVISnaN4nzVJHLxI+yqZlGYa9b0daf++AsdahDPi8J+4dwuvvbGt/ExgWvbu0raSa
	 k7k5XJeHa2jSnZeYWlwUCq2G5+HMcD4jp6IbFA3A6wFCzyGMlXUKRL1zJfKgotA+9icNp
	 TbtJAlayDcA0yTB52wzL06T7WzAR8xIokN4fGZj7wCVZNkX/6W6ibWv00a179VhNwJg6J
	 N62hJNBt8vkbFG4ig97xV8wXUmt98HxyZZ9/kLh16gux0oP50Nf0SV+5APDjdlaKzAhXz
	 BFG4MGbyEL5hEt5XoGID6hu1HIch+GHg5p5ZopOPBU9RFQ/71c+Yp4qumLcqhiGRppQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869BF606A326
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 869BF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2863239a12.2
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=RESsM1fItyuCzi0uB2uYmq5SnaI1/dLce4Tm5VrHNmiWBLkW96DaO8AY8ECWRCG5rx
         nYfmZHIH7v6TqIKrIyQXs5MS9SoV0War+fxYT0+j1F/PowUFQ0eCYnG2VEOWGsEGFrnQ
         yy2z80Tvs+HdXQPkj7Z8uh38WbmJJ3oaFsFUzi/Fs06FLJeO0F2wZRJ+DLeRCSsY+3om
         JGGVUzuiKHqnGJDWHBze7qRDvdCesIcDNPe0UeUNK5LT1p+fcj2wlu6jVFQb4HxDL+L9
         BqwgQNijiRwGii/FYDX42E0eb+CE5DWkrwsRQuqiURNWEv575oiLer96Y3pxg6bcHYyA
         7WeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=9gU/1mRwwDYpHOvNpfKOTa3qq2oQvBLGVZIxxOs1Yck=;
        b=m/bsUcW15s9mZnA64uMh1XrOJJLEJDh9pDRQnvxkHFSW+CY2/0f0E/7ZilY1SRdCUs
         nx54azzLFoTkFtlp8BW4UX+HHBub8VzCirfze6Gn/fqiSTSi1JGH+1Rl6aMsW6MQPwAh
         ErSrUH5EyYCVIjyGSeXQXwYbeaWTKsDsRyqwTISg49TfrHyv43CAknRVf3N4OOqrerH5
         XXAMM0V5WhJF7J4nOH3gp5equ7uEYrRngC0eGasV9pPNA63oorA/JWIRD0iX7KjTodlK
         6sAW0dNZaWClUurYEBqv0XipO+1OmT3Zws/OsVybF6rnnmyVIYzyUozl+W7mOShJ+Klt
         qlmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=YrhTPc5Dr+jkthJrsBRQBOZ2Vk1ePsfWqSy+9L9IP+ieSGtXHIja4pw3Gn1kHy97mU
         YpZx3DnStgqCh4Ccid6b1D7TsP0TPCtxMtngxZVCxoV8fsQxtDXp0UxbdSZZg91uAezw
         KnHlSy8O8JyN5ZwvitfHyiEUEa098AEoHBNNEn0A6zlnotOYSaBxl4+Db53LjoKL2t7+
         0XQfRUTINhJ6mBcBLEHG2aAzu7ebhm2h1Q8LGJMVDPXsVTqRPxsa9+CmdPf21yKRi8r1
         k8UW2ATvOkU20ItB4R+ecbBrcW56r9wcz0BnYClh18UhEPGYpw+6jEiTX5UeGCXSiusO
         u2zg==
X-Forwarded-Encrypted: i=1; AL+hErGyTkmrMg1hkYL3mQ8spX/DP1O+KgFMZKW+peuqOphJ4zkY+WP2NHWqYY/cCL7+gPMJGjpSqDSva4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJwH9LonH1c0ZwHJ2A7Dhl2YouoMMZqnVcggzAYNSBnPuj/ZUx
	ozVIB9gjaOtxX7AC4AvK+z9lEYp1nk+8Hfp9d2Uiry/+idE4AnLmmcM6eUSU25hzMZLdc4cm0qM
	nnrVbSBG5L5YFwJNTNsxEeNSvn4UjAPc=
X-Gm-Gg: AZFdTZdRC6RmIDMvvR4tOCIok3FGHvCakFQKWadjCAucFZkk6r4Y3xrgtiLzAOXlcN7
	g5Y9M45957xG5YIdfNkCfP6kKAXdN/ya5xbO+DHrdLVfovjKr2zc+7+4o8bPzzEBcfZ3w2qPcSr
	XWMYM5XqknOgYKlptQEFtta3PkpKYbMUr7+ScGjxktDodB9VGhf45I2t/rtwKA2hNx62EFcceQa
	2q49XeZJy6/MYsBLoQ5/Idg3C+DK5F6/Nx3BpbAwaTXb0ILUxYhNDhjBlPCBMjzjf1rXsYPC9Sy
	RFebTWUPrvL7rkN2RA/Brh9l5CPvDkEqEHgWDM/z8035ukw00AIKsPAC3dujIss9h7RxTzjN0F7
	VsYP/Si3WK5AGxONiBhWZa+moM5DICOH5rp1QEhbcFsU+pJ8oIhsXIVJ0lW6LxoCucoMKcg==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
