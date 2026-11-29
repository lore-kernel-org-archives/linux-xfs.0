Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=XAFzubSoLC572mq/JGr3MExSXUDwD1+fobC9ZS2HATEPgioGUO0uiGVfZSjCErPuvqoV
	 vbHKhXOVqL1HUsB+yq6zonbsSJxdEg+ZWy9nLP+hS2PLAyzdUJzhiUWo5+W2T1ThsZv8G
	 QH4WNjIUog1QtuijLphf1kln+/6ryTUSlb4dSxG94GXOQcXDEM8ugDeZNXiHdfbkbXPKx
	 ubYNWSFEJlydLp1lnWEybbtdgMotZhOFK0Y2PYbjkciqaHsF+YCr8m2DsqHrAm5P7KfCe
	 hwwYk8p9YiPPko+fhBx/51TiBXJwkX4KaQBqBoj9ZGKBL2hTuVVWjIkwIVyk1Bq4KkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=bcHyXILacpLXqZWioHESDDNhRm//PUiE0zACoyF0SeZFgKP/p/JufbI2/8+J3M1Llui3
	 IJmLajtoiU/QmIkK386WI2qaSUcmXTU5tgdEUUFJOq5cEU8MQL1wogiV3X6s4ctScL26K
	 Jpmb+N6l6SLKpKWFWC8XMozka7SekfmW66kSv9OJl43pYvAF5SDUTNWJPISxB1qIvEL2g
	 Im7pRXO4ZtjtkAEYNuvTtbc5i6KcJ/sqyOqBXuW4xIXZnbkPc0lXdgeA8uVouicczIT53
	 PqD+dlze1xlqs3kNgnIpb6V4AD9JP621jKU+ZEhBJ4Y6OM0ELjlz7QNUjm73ENYHjWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CACA606A325
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CACA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so8445234f8f.1
        for <linux-xfs@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=pJWIfEDvZBWCcpe0pfQZGed8/zJlHRpppm71tgA+1BYbEDh+GpttP7cGzfUwOicfDK
         ByLU6Ub831uRe0yTndkC82C8UOFHdc9IH5t/t1Z6GQeoYCSPZXSf+AKBoo7wYh13/uOP
         p2MSJr64SHyuu/YUnkSRbDVTePTPt+ZA0k9xoddY4LnXjrDuqYJU81DJhfAlUsi8XT7Y
         s5gP33Je6oh6g7L9tVeP+jbA6mDx1lY1liqpo/JVCx/NFATS6zq1G3pozDGg9k1oWBP4
         2Jvq/64pIbA7UBCIH4iF9fCyQ4T5cVvQvWsWak2kMPyLYpwVhK22pI1QIjUzt/uTsklP
         Mkeg==
X-Forwarded-Encrypted: i=1; AL+hErFKzt05VIWEktMHnoBZgX8sT4XynT9bvlm5605XwxH8/v8kQN87fjeDcK8iZ9O5s3TQkVyXbKFPzt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NOiIRLpLwXHRzpOcZOKB1s/ff0QVJhISThY9AGXyid/R5Dl57
	pqlrEzPZpLzuHKai9B4HE639Fphy04uH2Da4S3DW3ePxcE+jFGhQTDee
X-Gm-Gg: AZFdTZdplrDZOMDjCjyFFM7/pOtAjJD1ILxolwA8WqgIK0TGuErL+02MquzXmKivETq
	bv5762IvoFGvoSbGlDMovCCJzJNDME+1aUVsRU1HABfRvcEikvI+qjk//e0mlPAKlbZBzNZOvir
	MVdBBvIjJ2hvsxEQG7QJPl9IYRIZySaqMC0C7Qy4KmeP8/BuEOWmfZguTrXeIyRnfx8UcSLpiiJ
	OEWWAeonLBUV5PcauIPzm8LAkmdlsmb9k5cD0tujjl9x4TpZGUY/yVQggmCkxvLvBtalL+kc8gv
	7xLdRuwUYhErQefKyHYOhrboBnbv9ur2eCTBpP3PBMTWj3hxjbsnKRBW3MUTppdReiS1ZP8GKUp
	Ekvs81tNZ8h6SRBIidjbvboKLkLdQUF4IJldS5okONim5sSASGe8n4596LLs3JTtECJWPM4vV+n
	mXr0nDkqJ1Itv5S0Rn+A66SYUuC9WdZE/CpQ/XrhIuTIF30YgC5hZeQNQ2Fe2MzXsNXWgya8/Xe
	wZ7/StftFab7ezqFcII3a2FH084OE7gzyYwXs2Ju7mQgRLOI1gbuYla+anKArhAMzlYgYnSWY+E
	EBtcCyvh3NBqJPnQSm8hTmoW0wbg/bwPFvjo0r5yHO7um31wd3Lfukb8evlpEErR0mqIJzjbj81
	Vaxs=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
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
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
