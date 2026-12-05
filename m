Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=IUY04fS3KAFC+GSrrP5aaR+f5C5TWloFJPulgnZE1+leZfpA56GDUNTIi0Uvp2TmzT/T
	 qeTX0kiFpMA1xa9f9p1FB+2g7BwxUBKsR3IySjGa1/yRyKXXvZh1Yy/1KTAl7HmELgnN0
	 QllUzgqGHnCnCNBnx4lEZhpeCZg0uLLPLvvmxgYS6jeUlDk0kOfsALXctRJp5aCzjAQLK
	 sY0PSI4ui82Jvbh5WoqcMPp/wuz9miCnn4CYIkpMu2qv1FcmEqh0ZxqHx9ea9THaWXGav
	 ndvCmSp/hwifQRQUgmfEc9pc+WjBKJGgdWrVl+gMO2wapFxMqn0P8HOBN4yp4PoDVMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=Qlfq4iUZjA2zMRZrzX8eU9Pb1SMv2/q98sLfYpDIQzjlQvtLuHmF+ahseOs9nN1NXP0a
	 dVAGvYHA88weQYf+71sbtVeaQuZ4xKPzafvQSK0fqrA759pUeeA7GUw1BNA4OnaE5Zl88
	 RH7hwWprLMnTG1PnRK7+Ud52yFmflj0oA6ywtv0N8tLi1GxNY5lYMkH9qhCMAeI4Ji+1y
	 KOLms6p4UZ4OsQOmbQvLzSElRXjHundt+Pcg7pTOFKPi17vwio5xpXtUL0k0Rj10Y/g/g
	 H3JrpAp+DR70fO325toO9YBOLNplbX62Okf7LPbfzO4ZoiGobuXxJwew27zNR2VUXmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3DA5606A333
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3DA5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2491362a12.3
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=dla4ufIg29GVjYq02bTUziMbxrI6kfz4ttYUSGD6g7fN/UFK8opmYAmaHFGTZjRrhH
         xcUd8WKBhoXfaPebnn7pq8eUk10VNYAKno5AB/Jtc633jFUtcFZNO2LpEmK7OkQJu1iK
         aaFjvHDa+WTeS7kOgmh0A7O0+3tih6VZG0hUJyC6xogSqTOol2WvsGDLNkZ6cZW/509o
         hKE/IZasI/jft5jNcNPKX35qSj+Mb5BwD92Xc9vSpZnAEsPesg9jJz0y7/+IPxJFn/EI
         0YIhxJ4fR/56bV4rcXHZ3Kr+fOjPcBB+ZifvJDgucj71+fgy/4B5/pPRtfOqJlvi3OYK
         hu7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=gTS01juyv9RevgiZbhZ+rjTVJ2DAtzHeCsqcN4osqe0=;
        b=lFmI2hBfH6k3x42Vd9h9Prl3KJfLIsJ7NZCLK/+cuUXwu2KhzjOfj4/1zEHeTQvoqV
         +0y9h+7ID8/Hz9WViPaguIRbIVrEpmDrztcv9FXLruwdwxa876rpDwaqwnorLP+B+KUt
         eqPHS3wqJxa+JBIsDE4r5Hb94FTCTeduo16KbwYqzFohIfJC+sA+owH2WHptKirP9Tdj
         fchcoeHgSCJQRQESmSDpUJCpZvsN7ATL08ShsHs5jZchAxCT/NdB36XIaKJtpnrFaETU
         JfvIimVdhN1rFWXxfLrFABes04XivEckZLQ+ckZYPDhWmCJydo0pWZdKcERYok9kblRE
         rNLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=AUnvQT1Rmi1eDwE+OmZfMS41RKaHQjqFMs1jpHhIz6ZGBmKIJrEe03MyG80cSOU+sL
         mG/tCXqQIZFslXeq6Eoq/b2n+rbuNhxxM7ERFLXVSVQUHnaMTbbmgBL9GIxEv0dnwy+6
         DHcKHZ/5MUQ0kB0Dppqu9n8vdXL2YD0ocqN/OcNWV4qGEoI1l6J+Ud3NQhLelj/JNr/Q
         qN0KIcmMLMvj24to7ueiTfRDEtWCKSnZDImJfLwXzOTx//XdGYVuVt+e58tiInhFIDs5
         amCfnZIQTOIDcfmPkdwlDrtaFwhAgmZgcuzqhCo15JhDJH1uECh8QL3xkw0JL/ztpFr0
         4wEA==
X-Forwarded-Encrypted: i=1; AL+hErFW8UYOiDw5dFJetFz0KjBDpXQLCCw1dDjFz+9XheeFhaGuo3nUq+DsHhMPOK+KsX4MeNpwFJijCPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsf5jOaqDifvQiN+obKhGzclLS0U7s5qulzPh1D+e2LFGUUGJS
	HCuHdRHgKxSqB3OZrpwJs7BM11Kk0a44+9aFbP9SBDKCvJmTc1kWrAAL+IKeeltQ5fEibvkxxHB
	xyjHktnrZa7BJGLjNu4a51YC2UZAkEEs=
X-Gm-Gg: AZFdTZcN0ClYyO5vnLPcpvIlx6e1rm9e1FrD3KgPYGPm0JOTsgOVROPhBSO1xHGkBRk
	mf0szjpjWWY/2AYsYVL8AwZsAj+FeQzZZ6Z0rzte59mJmH1KCGGvUSqJhNEuVnP4BUSBTAfng5g
	/M6q6UHSZIzBxSQSpQtWiR8LwzRG4AS70nrlefuHko3SobSYURrqUyZEzVOkKU1ZwtwxRoJPlCZ
	57GHw/wOAA1TMeHYgIAB+hyefgaxx6h3ro5AddELqH7XJloUZZYtbr0IY1JUpfvPG6KDpFQGW4d
	pewBJJHA02f3uZXMbKULfzSpFSDRdkiFjYEavggu9mRUp57Ps7N72aNgDijIhrd+CiOmqO1AyMl
	pXkU7aT7aXupMpcpbM313nUrJzBxWxbh1kBy3Kmbh4znSNaU7iUChqzyZcWpFskEQ6LJ2ZA==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
