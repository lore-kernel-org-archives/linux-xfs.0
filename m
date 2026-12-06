Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577088;
	b=l6a5JQtS8lA7o5nN2+nNwin9D9mDHM1tVoMlUns8xUlSPRry66SvCMSndvBJr23YGc7q
	 Fdy30xeWLqUE2CxkcM8OxI4DUb7K1iASYESe04RF8auySrrOEAflEnP89tt7iYMyqdTfC
	 i/y2nk5oD/GI+1fDN7u445lew/Qqv7mUE9WgtJ9f2hcv8hFRQ/7l2L6COAoJyIlp3zkQA
	 RD+7CLzQ+tT4kwCUL2QFKLCskuq8p7UFK8bpsbWPUMe/8c27ZI+xMD5ae4p5RBXiBgmmV
	 fVtJfoonellRBPcc+HtZA4jUA03HRtf31zpqEdV+LclBuqY8OxEdqNOTMD2CxlSl9Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
	b=IW/FcXPAxnp6hI6woWs50ndoCoZh9HbKMKDXq9mF+Z5lPl2JM87OomUbV8jbifKnQyYh
	 uaaCsxJkKu3ODJvGtgxgOuVqwtvK+c7O7QqcSjsakTyIKoOWSwVzyyRaCG6z/proiW6PP
	 vWfM6eIYAlu62wMUxuuitFIikO3fIzgqiq38VIib09FicwCo8erAx0oPVfC57m07KjZj1
	 lqRKD0aIv2A6Ruk73V9oTuXiANHH+lhdEyG4KLvxzGb9em++FCgRxsDie8xLzHaTYrnYf
	 giDUkyxOiXCdUJNGb2XLj0y5UNmxcWA1FgHj4H3pYeyHoaOCIQi/rBNkpzJRpiTlbrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C0F606A322
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 17:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dd0jjCwJ
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so3849108a12.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 09:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577086; cv=none;
        d=google.com; s=arc-20260327;
        b=Fjmtb9VCMFXrPdlsg7P2wg6itVvf7JQyD+p4QD5fGDx1v6kS3AsQMLR7DaBz+/SXHK
         IL2RdR8N326wloARUVK3+fo1rR6AVJuRYGCZcLUrZDQmzaviGRmId1kjiiPE5tbbh6H9
         Zw+XvHvxVN/dcufzwpwwcv/A5HkHmxcP8jLzwryzBd407QrK3Aek1J6i6Nok21Ecgp3g
         dRC/+oKBOxbI4PLPzEaqGvKPHbhnWiRKcslEjqaLlz/W0ngveMldeOQzsPcOXdXyg8TH
         oMYnH/4L9Q8uuwXWojQ3oxBXBm9gPv1nA2W2tfTi8+O0sCIZiir4j2SvqVacIs4nLKF8
         YG0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        fh=Vfhk3X8dozPc0xdb93fO8WsGny+d0RlNU7BoMH5xHrg=;
        b=ikJXXFLYQ9dENncRuOlBwjpZG1GsBuh6m7czouutjn/qWEgglH5dMrdSnwH1up35Et
         t5rrni0xEB64prov98ac/wjEug7ErRhijoBMrU4YBVzMner3ogetYH4siqq8P/Na5YnS
         qQOU7vzMJ20UyCzQi+KdkIa4aHRciPIFwm2VZRHIIuHUCsSyJ+SEmHd1BHAxNmp3xZCP
         ndLUHVTN5BOqbkhXnA2Ye490kAo4YlIvo8sPD6zJvP5JKT8XgvARWoSqWnRRUTt1i2A8
         xuXLAJsBxJq1381eSk5LU3djj52Xsd1gP2u4o0yuPq3ZtZ4AV3GWaR1skY9y3eYiKrmz
         Dyng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577086; x=1797181886; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=dd0jjCwJc0dBSr5O9/RqadGfN4qmOf9ImCnV9DMSbjGek6SiuSIMF3xGF4a2XqPRfa
         l1wWQCig5lPD+pMQqOmvDm68huzIhsBzPezlhvRpSLyW/eQFxt4ObtoPkDEYq0ny1NVE
         Dc7Dw+pbeiQiCM8V3wGLnUvc9KF99k4k9QfG7W2xSjUkUar9+4VeJvfIaV9UvOeL9FLP
         gqpGrq5AtMe+uHNIX3yhcw1wVq49EjDiSh+1HHgqI9m3pToXZQhHMZMNuszbCIIqtxTz
         J9E9wu8ZELNLWIkTFyJ2XwTYFc2vH9s21mvPE2O/1zBWXs/WbnBAMg/tph0RqHRB1YhC
         W6Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577086; x=1797181886;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYtQjCSqezQSwg414FhsT72m350msXZSFyeSGn5NxF0=;
        b=emP2gVej8JKUt8lAkh/+g/GXeYZlf4bi/GpjFFt4hJ8KNLkj5gSLXADSeHg1RbOHOw
         bKMMAW52SufRK8cBEZ4JIQrQPIzz+S8BQwHK9sYuVYuXxVkwfGATLatmccj3KJmJ/hoI
         POexZgr9CIPVg4rRtBc9sVROo71DbK08PRmUKhrbpNYp/lL5enEI9OCvPqdGx584deY1
         JNvrezoXn6NekZkNKk3kj/gUmpoCN9fW7U06hW2doJ5NDsTMfDAEBgbQG1iwWJhltBKn
         3o1+ilJyxExuRnXUs5YH8a7CiCw5b79Mpcwhz3y4Ek8YmK/5JCoZCRFRt58OD+Ki2jNa
         TLXw==
X-Forwarded-Encrypted: i=1; AL+hErE/WBus6FU5lRoWn0ZCLBP/nxOOfLnRdjsHmtO8O8pjc9qSBJuOoFCM6C2/fZRiUehxeRz/rA1AjUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnH7QAEFLS9dsj+Tvnb+yt7eExBQGk8vc65qwWMM/CilRudmbD
	LMQcbFwFevWegYcDVWUY0Fi2MLuqF39sj0EVmW7Xh7wj5kBJTItoQiIxPhI99nhKIIuc7IcY80X
	mg9PS8KNZCYXFAFV50f/Ucf/xGHVfnfU=
X-Gm-Gg: AZFdTZe3dIjaig2qLFeJ7XNXIJCxP83UQsiBksF0YrsIdSWGP0hKn5jVpDCRkG+ZnwP
	dUi319tjaCslQaraux9ws8GBu9rEKp/yg6xIPV8WlWx/rivdOTHpXhX8AC8E1l0pDz92jI4/hfW
	zgEk46Q+SRByNk9ECRjV4HI3EhXDgfLrOOgQV9gIDZ9TA+mfvySwuHZWlNbid2xIJdSYMYOoZ26
	0yi4lQYohzpGyxEwOcNOBAh7CuSkqL5Do37VPQk4pvMtFpspdsERej6b0Nb1dLMmyUB2IA7+v9P
	ATMoyPhqSeYa0nsalzjYXGX4ZgFMBgqwbbBPY1hAM43FnDUXd66DkijfOPPsOMCFgyHhPvsvGrK
	wj516gIvPWcdupk76QgYKtfGwESsUWqxDRsBC7sV15ukbMtUci0yHG73+C2S18HsaMRyYNGw=
X-Received: by 2002:a05:6402:c706:10b0:6b4:8b1e:2866 with SMTP id
 4fb4d7f45d1cf-6bc9c6bc994mr4237274a12.16.1796577086006; Sun, 06 Dec 2026
 09:11:26 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
 <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:11:14 +0100
X-Gm-Features: Aa3M54pltGY74ln3v9ltAyP7zN7kvqiFKu_b6MVcyL4Qkfz5NLe0dDuJclxmzzI
Message-ID: <CAOQ4uxhyGgr_vwT=QaZ7-1r_PLuCQm9538dzO1yHpEoEkz9W_A@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 10:42=E2=80=AFPM Amir Goldstein <amir73il@gmail.com>=
 wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Add transitional get_only_masks selector in file_kattr for filesystems
> > that want to advertise their read-only mask on GET but don't want to
> > receive masked requests on SET.
> >
> > Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> > underlying filesystem returns masks on GET, otherwise ovl_set_protattr(=
)
> > treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, is this commit message correct?
> > This is what I understood, but I'm not 100% sure.
> >
> > I wanted to mention the actual bugs fixed, but since I haven't
> > understood them that much I didn't want to just leave the robot's
> > explanation in the commit message :D
> >
>
> It's ok that you framed it as an API patch which ovl uses, but in fact
> there are no other users in-tree at the moment, only a future one,
> so we can frame this the other way around, as a property added to
> solve an ovl problem:
>
> ovl: do not accept masked fileattr set requests
>
> ovl_fileattr_get() reports the real inode's masks as its own.
> When the upper filesystem supports masks, the VFS would send
> overlayfs masked set requests, where fa->flags only contains the
> flags selected by fsx_xflags_rw_mask.
>
> ovl_set_protattr() treats fa->flags as the full set of flags,
> so for example chattr +d on an append-only file would clear the
> append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
> not catch this because the request does not select APPEND.
>
> Add a transitional get_only_masks selector, and set it in
> ovl_fileattr_get(), so the VFS converts masked set requests to
> unmasked set requests before calling ovl_fileattr_set().
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>

On second thought, after seeing your answers about failing overlayfs
tests, I think that overlayfs should not report masks at all, instead of
reporting the masks of the real inode with get_only_masks.

The masks of the real inode do not describe what overlayfs can do:
overlayfs implements IMMUTABLE/APPEND itself in overlay.protattr,
does not allow changing CASEFOLD, and before copy up the masks are those
of the lower inode. This would also take care of "bug 3".

So in ovl_fileattr_get() something like:

/* overlayfs does not support fileattr masks */
fa->has_masks =3D false;
fa->fsx_xflags_rw_mask =3D 0;
fa->fsx_xflags_ro_mask =3D 0;

This should be done in the patch that introduces the vfs interface.

Then, this get_only_masks patch keeps your original v5 commit message,
without the overlayfs part. It should document the future user f2fs with a
link to explain why it was added without an existing user.

Thanks,
Amir.
