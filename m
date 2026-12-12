Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=poWpzJLJgTPB63+umAxfF/miXolr20yhsyFyq2imN2n2/XrbUCfBVpqdzSUUpYW+eGJw
	 3p3kiTLzZwVFO/OBjv57vkFNzrxKDwXHblFuVAWuqtEu2zkCwqMfAaeTs9siQShncNDXj
	 LPJZz/EkvECgmofETfBcNu+nhaoBKCXprv0BxMkjjsM/GgpLcSbrD23Mx9M2h3DO6VuuM
	 kPxJy5rjPGnN2CcXGEjv1qPY/JHfzAh/CsxwibYsq64Ufas/WSwqAK+Zn70ntYdho78mj
	 SF45a82+e29bsOZSbovp20PgJf0jZwqkI0P8Q5leYtxkvAFSDO5zxT8LSqkgriiq+XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=jEAi+psvjQJaqRSAEcYGQ37vpGV4V0gQ5CX4CWlINTL2XEvYtym+9zHWcbuqwtPKAFTD
	 QOgFeJbmmu8XDOr7+6YFTPy/cmesIXI0CHbZEeLemf5oY+4gIdUgDEy0G6hQb28oTMvSt
	 lL41u9OvhPmx3u15r8mO/jfzWWud7waMoX+YS+3rc3aE2QXe19SnTg6oUnqHl/q8mponx
	 QVe8FsRBmfjKSjxIU55D02vfEhC9O5/Q3sDW0M2AWgfvEXNG9Nlhm8NrWDWycPnoTPhLP
	 tDX9PrsS9w8buZjN/+AGmvW8TGa3Fuw0P1B4as4TmyjauBjm17ZJ5v7rUj1GNjwFmQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DCA606A32C
	for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99DCA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2079830a12.3
        for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=KnjFP+/HXn0eo55VASxDpQprMOK8+xWiX1A63AgiTIj83Z+jWCsGLvaA3RQA88xb2B
         e06F1xltAUqnQj83ykDtxkX+XadG+K0udGugZzVq3WA2hysI7bNL34Zr5awCJbSFmNK8
         dTv59bFXY6Bz+oHqDhOk3aU1pGp0zyAX5ULjAjk8bNdx5D6qkI9E/MraKbFz9zrdGKmn
         SlAoYSenyqzHBItqomp/0EfYvv7wNpRO6Wpy8rHQGNF36+Ug3LFUa+sUCVH1r5x/jlgf
         RooMoVXgxXNJuLxB3KKU1cXwNUJfINdO41LNVCIKKtwiDlOXGLJPEegnscpVyHqS4EXz
         z5Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=AyYFCd+Ktw55kJTAt2xRSG1Dp75V3zFoNUGjCLhbP3M=;
        b=sFjE/Iz8Zf+H4Q8xjZt/fmt3jCwg8Fr9zmiWoitiRS+HASc7lJHoJWFHMNZIYUN32s
         F1NYUujzG5cHqXWtI2oyGbF110Jumf3NOsEuj0AIXPUc8iolNnhicNi7xCTQLXOReWbl
         6Itb4bK5TkjI2hoViyj1P1QeoiB56MPA861I+NsIQ4a7J6nB5/OYKMgbFPkqDPCvaUIq
         60Ix33Xfktsgu1jguy65dfFn04agvLl+nqKDWGn3zfJmxnhuevu5GxluhnyD5mPK6dVg
         T8d7nU/TS1rUEP+WRMRIqxD0cs6cUZsvuuG+c9hyC5rnr6IOTDUXXgjiEhI8Hz4IsaSk
         KpWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=jCGGhEjlWrNk3Lfb448EUE3CGEGZJgW8I0KUJkakGvUkUmvGgMmvjkbxgaeoH44HMZ
         JvtFCc5NiObaVxzmfWsq5lAEWmHukITV16+eu5J9ZLSx0C98mVsMnhblEW63Z5qE0jNS
         7Hma2P5k6fCJ4DQAF/aBdGU65z/itJWESiPtc7LqoAzfWFJxwsbFFTHdVZJIhV0pqiSo
         sH+JWX2VFE611hbDQifDNRItSfishrCD/ddb158e7RlYAu2U+pj4IDHhWvLZclp0nRnT
         l2ANfTnIHgio1W+NOlbs/Awkiy1aX1IRwp4LIBCQWoWVwfTKLr9AtuZJnrQRr60JiQdE
         QAEA==
X-Forwarded-Encrypted: i=1; AL+hErFYRG+6xXi1o7CwWyY1vTQOhuSb6nztiGGawdaP4DODoNatsZ8V6Ok8MrFnH+CrpwcKLzIi/Nta2hE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ6E7eYksPSrI/2Oqc4lIGLgGeG1bF2rRFZCR6dNxIEbecgNdB
	oTFdgLrV1PZSrLf9MVwsE5YqeTxTuhVEtHPJa5XUOPYamHyXY0yCmxgvhJKJUy9doVgyb2ysxgl
	r5Go8/zfEWBwAAFKyUw/vwZS1FknEjoU=
X-Gm-Gg: AZFdTZfbYM8f5WmzUQ+bRryrhrO/AEdX+2ChNUye7mt2AP92pS4fLoHIsUi32sARhWy
	u6yTdQWQd0nCWD9VvxqY8t2GvbQRK1InVhxrOyTeW7cCcD+lxMHisMf/4dE0dhkitsb06/vhWGn
	a3H45HkKit/nGQb52dVU4Kzt/euBVWz+a+BC5lyRvccB5FU2nH7NovW1AVVPrNaOr7C8LvV448K
	+T9rbHcm3Oyv5QfY0IA0u8lJOeUJiyfNYPir14oOGwxigujaD3ZVOW/PAtGPYFTXmkQ/bX4qrz+
	EPPHIoyqHVbIgX7KIrLTBh/+1WXefHnSfx9cPbqBwCcLF0iQuPJbt+DJQZ4+Xn/YSXbj9pvHWki
	M+w9e5YtenWXq65wgZP/A6mDyErCgEbzSS2bbrCYdabT/50wF+46o6GubUl1COkIKv6Z3qg==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
