Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=ER6/NoUjfNR3qoLQkDSiGmPsqqwFsrI4+yx2CzXpBg90u3aw8SX/9Y37R2jUgqQtlTrD
	 w5cf6cOVzBEioW6xTuPk3hzjSp4lJJWeR3JtgKKm26407zefujyWppKNUEXokAu/QutbJ
	 OALcduZ7FKjoTQ7JLU1EeDq0S8ifKdZK2sizcVjkW4K5NEX1J8c559Eg0aJTZ+Ru3LqBI
	 jBcwhzLXVZe4sBSfXwUZ1f4itYPqC2cXaUFC11UteutkkxZpDfZkHdIJxEl9ZR/2wAqsz
	 4Hj730nOYZnHhjUVUMphy2NTmt0XnkXtf23fcldO1jHTsTp7MCrfhtIhDcr13LFL5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=ohjk0BbnPkNMonqUwe9cBdB7uh7Hlz7IrhnCVCIEyKc6uuu+rhUxe38vEiQCvMz3eMGP
	 SBgkYsLk9/EjQRv7rfM4knPhsekFxrmh1ZnMjDID+gHBPEWNQB3HGHSqaW7RaiNuJVpch
	 M6rV/2VAOoshWfuHlhwxWSNQugkDJ6vv4606ekeE0l6vHIWqMnwzG7hI5moXlFGtBLs5g
	 BDWk4XU67p23fEqOMU2aPTUQgo/QYR/mLBqvjDPiKfaV0KXVTND0hnbVP/zGacwfNRy0R
	 mNhVo2lcYpMshwYQ/vIOxEoD+rqThu/VSe3hkx/WgeJawhT6pd/CUFWeBNlbXUsgNJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77735606A335
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77735606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1299685e9.0
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=HvF4J+RfxgvkZUlEbWf1hCiXnOKRwS6fiK5OTrblJ7rDC0w/0Jw/0G1KZ5uF1wE7l9
         6EXmPC60jMg3NiYLIScXe1/97ScqEZlDEuaTVRPRPFZnVF3suTCTWoEZ1Gou5e6fp+YH
         sZyVKoBVHbQxeDmDhm7gZ5y4YxdFh28ON93LArzC+Xvjx7CrVy57a+N1bZW5KolatUpO
         3P7l2eURjsA1Qo+h+jvUONSbGpmUJY1AHNiZtXfEdzZRcosIe8u5MnD7l9w6oTy55I0G
         h+bTvjx/Om4Jrmt44I1q7j3xhPeFfeEd1Mx4M2I4rKq8EioKtIz8RgSk5+u7oDCyGEnt
         R7Gw==
X-Forwarded-Encrypted: i=1; AL+hErF0QZynZ9P9uoWvj5TqRak707bWOL1mtCg8efIAUTMwzUOEN/6I3C9o+tgy9LkyFmwkG4xUvdjxKas=@vger.kernel.org
X-Gm-Message-State: APuU4Z9D2F94In7tQishMyYDF9N81WoncmtTcRRune1QH68tv5IclxTG
	0TjoNV3NcualNYvdXTuZ2+iHLvRcWPGVHjp/KA5zM27axCURN8Q0BPxZ
X-Gm-Gg: AZFdTZe003Iaw3mXZ7l64zfKIMLW5ywr5yKsp0AI+34cJCFCkLVSGWPVmjAWHt6/OSX
	GhFPDlFEG234IEfs0m0l1s+qtLLFSrfNY0Kt5wPP+zL0y0Um+yFcj/d45qu3L3FYinUi3y+QsO9
	rcgS/sT1QuoXn9TVwvlxTw8jGWDuJUQkVWWXfYTJaXif1BZ/JKLJQ+lqgCLX7iiGCMp1jOuNwR7
	fLTXiN21LHtgWq4sD1M73Z4ncaEh3kG3c8gWdiGyXDChYeUm1yGgnmVa3rBSLbWsaaPQa0lD1uY
	PZ7GacpL8Y/AJJsOXY5688FlJourd5XQAdlLH4Nalm3AyDH3pamj+Mn3PHjPlJDrGpnDODxGpcS
	joUxFdu2c/oKIZoCyADV5jqu+MSRDpUqC7QkhWFz/Uai9zbAdQ1uoPNaIEfCJgxVc8Guwk24gkO
	fwf3cH4gXkdzhKoWEUvMq4Vu2OFZTCR/id8Y0ltzATd8Kt5s0JqhD5H2G9iwGwipFkXJzJ3KfBf
	mA3XGkM8gKalUL4IqoBBLYLyISVv16pAnNAHKmoDBbu126Uvqz1Mfjp73x5MXV9X08hCtewcpCQ
	WrHF2YxvfgNwuybePAyJt3d7QQ==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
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
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
