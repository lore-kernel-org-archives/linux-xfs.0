Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=xz9igG6VdIUyjdx1ZNcQ3VhMzZ/B66F5YhhqFva1sfRIRyJPvqa4wlZP6Yy6TqUuccXp
	 54v9uW/EXaVIxLbCO0Bj+3cZoXXEPJufwE9aXWPrr90gyVwY2j8BQbyKHPvNemTcFwMr5
	 LuD4dSA/4/djlfjQ7tsZqXcLTxsvcn+m8TzHQSJcBluHb1kGr4n+hlLNKnys5UmURXYRx
	 NjwDnKalm9byfGZDz4hcPSndm/yyw7q1XmV0YXqcrO9KhMnlCSvR9nekzkboqKFOadSHC
	 msEjnqwsVN00rkNakpwer+3IZ/JD1vXpTtcxNTujZTVz6eMbEw1cjPut1o1+qasQYTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=gN9tBNETSi6e2gxIvGUy7OEmkBCrVcS0U3aGjnlMH20qnxHHFfidTGHM7GudGNaKhaK4
	 B4yNqZBEEak5j5oXbqiDR2s/dk/4XIYFMoNge7qeV2iJBREeDfsGlDswC8XiNUUzBDsqB
	 QjYUFNaDcs4fr1lDxNtWs47eOqd6rcG5ix91Xn/rcAiIzXj16TOy4No/E9bAL1tv83ECq
	 sKoz5WQZj7eNSbGIorEy/aFujK2WmscAGPVYTiM2a1ljjRYJ5ooaTKtJ3W2/ibL3rv+3r
	 1SoVoFt9tw4gnstt3jhK8fuTnApvqISo2HnZwKxwogPfn2uKjhuAp1B3+wc3gCnJmuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B20606A330
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58B20606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4371364a12.0
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=Y1b3qCXjuZNQpMghLP5j5Nvs/ElqF7b35zq8q3aLZ8CZv8iiZ1gz364aurGyvOI4e1
         pD6KY4B7d9yuyPyBZeiGEVMnteuqQtImH4IlaLXCELl7Kb4NUi4e0tdDQy/anHxtrE2c
         6jj6bEWRttpbH6+EEK2UE5+uALpeFWlrL7cVxrlconS0bJQgfjRAh36V/5dxru6k1hcB
         6bAxpnMoz02XCVlJFCxu2jnk1qAPEfC9xB9yHy8hzPJc1w2zUD4i0D8KBQFdJAoWJ9F4
         TYAHeYX2O4EpqsvdXMgxG+WxJRIwAEcMfRHoOQ+hyP4k2TrYDdzOxdYU/1aYsQlBIebD
         OvdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=FoA4rtbChczjHt13b2X5ixy68OnmvudIsnMDWqza6mM=;
        b=bEOhQ5a4F7kY+33KoqoxSA0Nk3yArKcNyH5C3RMx2q/0/WUI8/Ge0K4wbnWiqoCd9d
         qfKXvWY5zD/8jiYwzZCF1glo9D2hJsiqGWZd64bzeE8ZpRaEBQK0Hduofm55XDOqT5Sc
         ll4R+N5hoLtP9S4DYqxSIPPcG+xWvx6uhu8/ZpNAaOtOoxV3++N1+Xp6q1XA0xgQGX/4
         v+rAQo0VHEy23mLgtknxloUS7IeBmVhq1kEx/UF/rUMe+e0xBOFo5HI1xSjrWqHRZkvQ
         SuONB6I9y2gFypOO615W97d375buVGnDdnC2CwHOuwsdyinotN/IkY8WEt2gky81zNa/
         pSHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=n5gHwmYYGbmWlnbpi5mb/Wcz06dSd1XDpAy9tCI81/Bc2fee+t/Fmz4KvnH9Emfwxl
         B4cDr74qq6FV85FG6fcTjxniEHYWTPl9qlhurkN7WEW2hhmwaOwCywebjEtRLXLMwbTm
         95maWMNGqvnsPIDmN3HYKtLwIaMg20kxlxjJ9YTw3kS5bFq6+NjHRvGDSEcQLk1ZC8Od
         HaIf5WaTzeaxgz/LzVLpq/jR9zNXFT1ct3IzsZY+pbYjcuT8kTplIqUIcpOUJYwz5UEt
         byyqRgwvzA0YiyuMgWY29V9ivrhhs+Ww7oys2EEcAl02ENkMnKTfuWPPQ8QCbV6SbLwU
         BLzg==
X-Forwarded-Encrypted: i=1; AL+hErEIOsDgGXCRXtgbQpeE9oOb3KEwUuJIdxCg04Ev6ZN4mLSN3jcWRy8T8MoA7EgDMfSPXoBSdq1D4Io=@vger.kernel.org
X-Gm-Message-State: AB4q+uEL/RxMvoZnF8MzRcgAn8lb5CM3P0D5iurmbwPospzSDGnx/QPl
	85kpHRoIsZz245IOg7fnRdOW/pcflMGg8X+oFS9z6+Y5R+RHBmCRVaKKWNqokMLrUdiZ9ib2CpI
	Ak323corPLSQHBG/3ik4VzInHHJXiXvc=
X-Gm-Gg: AZFdTZehjujr/oSm9xyTlimYuKjjiTdJPiN+uITdtzuVYYbNbTWs9yCVf11TR/A3bNz
	/yA78VBip4GFvttVKK7Ua7iFl74HHmCLEy6MaV7F47wSFOOqH8ta3I5h9OvjqnvT3YCC35mxk4e
	poNLqhjluCFXEIADhuRhLzt98mncNFFb52L0o2wKUwH94nQN5PnALsaQOepdL7iS1zLWUrTuk9G
	OgHOI1PSSvmKLhj2qWxNtI8/JraraVMGvz/lP33/99fjvKk05xDFe7vZ99WkkUufvxwlZUthdLM
	VqBebBoDERYLOwsU6ofqNIqTgs+qbf3CCe2yQ65crBJYy/1Ut/umc+pjuuICrCYn6BW8lkckpqp
	hWYUXDmLKD91sHsZO9njEnVmeAPTJC1pBeav3Api/SBENvZhR2Cv+7eU5fjirOfV6309YSg==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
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
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
