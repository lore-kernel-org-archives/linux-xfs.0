Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=DBfFvRvjhP3D/laUAyvZp9WU11PUWBPkNMr9uQxNZAaIvEVU/4roqBpQMlp7Ea4GlaGh
	 yUNM1QJ04n66qoM1HdFh3b5mxLT2tzVdP93t9ldMtWzuSD9CAmaPwAG4YNL2X9L/3sZyx
	 dkfb9LpYgDuaVADD/qep0YtDlId38MiRIuSCk083HHZaqHn7akZ/TZZ69FLnN06dgO3Ne
	 dhcbaDiMpFSal5mJbThXAmx5ovnZJPWk8iKv4kVLtn1R7Fvy7PHxT/bkA7lVMcd8UkuGN
	 1r25fH4bOCBEs0BRusFLLJzceevTtbgvuedJcgF8ap+AACVxxTvHfUK9duWD9Nub9hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=VXPWrksA4iH9xw5H/HcbLjwUvZb/Uw6H4AEa9MelJaYgkmRqePUqoGHzLf3E9iNv44z8
	 Rt7L9KXhYXpw7gcdPTP6+sPFp2KpU6/orIboa4AiP7FCiKCcmGl50Uc9H23U5xBpeiPUI
	 wec1GMTsoBws0krePiyXkpHHa3ZCurObjUEvpYpczRJKXuKpRjcw9kgdMtJT2UmLeMQ8H
	 J7XUr4/Xd8yVEQ0EzTR/OLU2fZH+GkbFY+iL4tS/BRprJxp4sI6hblYnFqSFhS04RDmoG
	 v1yQZdANDOOE2VipgV21zh2vOi6s0MYTG3G2IRXiHp6ma/fdySrmcUoPAyHZLf76GVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14460606A320
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14460606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5198302d38so1263609866b.0
        for <linux-xfs@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=cWzNZ2tPQVt2wV9c2bmY3ZzpYSzrRz1jcqTqX62sVC5ZNgWofxaOBFp2Sv+x3hfa21
         SJ+SN7ywdnTyJ7Gt1wkhFRKdXQPfdAwoEVXqbyLl1TE7CCSKMdZrgpnexnitoigbYjko
         /EZdxHk3YZgDFPxqMACKOvH0XiGCwK40GnMw3b51wThIUplDnwbV6RyU7KbGmk7znN7a
         4KjbyQZIlgldCAL/SNAi4UjkFuj67TznOe6Oj/zstnoX7WKT6s9nUgjkpkNY/9LKEYRy
         QtJrohhpn97Aj5kVbeZd6sgECfYQNdId6aenr5d1OJEGOP1FCxONiURr/sYMLHLgbcqA
         3FLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=bTTQuaO68FVAA1WcmOnjsHm1/72oAIyRT3Hfy/6/0FI=;
        b=HYVfGvQGq5M95qit1Oh63/aoUYzW3qXFYU/NkcdOU6FakwcVenarCpCwCij8ub7o3E
         lWzLzZireyFugisHAiExnbz6sRczpBqLpWePJJ/QNejS9L41Y6mqRPpehIEuOpBS0ggB
         uR8wkBRkOfi/lKl4CgQhnW7hTvDK2ur1kMDG7ZdYc7+4CsNKZEujfhhaR6K1rmPsE0f2
         +96qPex+jyPJiyhWK/hXqRHsBLyg1MuU7Dx8VzD/udWW5HxmY2dbHKYE9i4SmSRqX2Cw
         jH7LAAN1lgpCz+H93IpthRSpoe0VmY4H11fKYyN9dwp4oBwQ2KYf2/XFw04qDQfMOx17
         AT3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=QUkcsGXkuWo5rdjsuOfzEC1xDblofTQiJm5mToh9QK3pKpwvOND+zKtNOanIeSUAue
         60ZZMFvpIhTidI2zx6ptrnMOCtDwwBcxulCuTA5O2RzJuzPBOUY10Yf7+8mH+NKHwp29
         LLV1xhQld/YVx5opx4mjAUhQPzfKNLa/Ufia0tMjAfI1PSecf8EXy04AeKQlMXDEr5DL
         BgQ5HrEiqj0GFerceAKNJOzGZ5ZosDtRJJHFda2nT+Nlz8VM8bTTiPmIgR7mOOaeFXtf
         riq6CyOcJSpMVGx/jrL/BdmnHXStXWtfzk+DDaUUCrq3GQxJJJEiSuHMFQVzFO5j51vo
         6Z5Q==
X-Forwarded-Encrypted: i=1; AL+hErH6IdtCfMp3sgxKTzUpxf9zZfst5Xahrw79BbPnWE9wacYJYeoNVkJkTHr/yJaIznyTUGflMWg+sMY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nNssTr4TlBzLPLBpvdFmsUNmcQ4la5DibCYaJPTrnHLZ7gG6S
	9oiUcNv3M6bTgOaDr0Xmj2gfmADTVF3mhDq0YpJrJtF1MNWJow7V1QCg1UiR85WvxhcnlHyoLsR
	GCQvMuzUR48oWq801aqtXk+Hsoh7JmuA=
X-Gm-Gg: AZFdTZeXd63AnTFCeYCfo/Gm/3AUXPcwMW345Wzo/s+e6gacmPQIpzg2DUycrIUUAyr
	gAqIUDsrz1XK3o6LHhxHjC8HP1sq5XM77oiBFoRVhWUpGejNx7GTT8xC/x4OlkeHn7lpY8Ziisq
	0Z7aj96i/uujpI9pd0HRQ/MdpcOm7ulns7PP7UcwLZi9uvjVWyXp0pu+9Bro48x5XL/olB3Dmvv
	o4yMpiuAjmy/bu87gFaiDkgYqNklp6PkiE2tBGQv2QA2CHKpYPQKW5Tkq9pGpD9aMg3WtqMtTlT
	k7Aq8jY2q/WCY2kzAGLdZa2aSMWZdQnNw9ZmxPzaut3+iYP+1pwge9S+0aWTlILpWpVsihkdwG3
	L0uabvs1tFSqGwjYUAa8DRZGHbVbeuATguu5kv75omnp77jROtW+8i1iJLkpPcYD0JqukL9CFdK
	k5WnJ8HB1xK+LlhR0=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
