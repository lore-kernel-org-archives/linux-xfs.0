Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=fTjHgXeU4Aaw1LNDjro4R9H4TpWypcuEJa7rxYSrhve7TBZT/1I92hfGAJpFiQu6fkK4
	 XMiqgDVfj4L5p9acdrb3AKl+WmgCXzGdrYadk3mXi7CVyQLxgeD4fd+l436j73gEbJqGd
	 1fcvI2yqB34bmq3ArDK0CsIQBW0awUsbQfjUPPtMWyQJZIvA2lNbSqgsb+wJeNIiwaShG
	 vnEsDa721ITBPhWu6vaOuwXHvZqB6zgQoQIV5GSh5zM0GkBaFYVArZdT/I4VYh24UjEss
	 HvcSHr8DfFBnISghGppfBi6EpJn6z/PZrTUF7oEZlM6Phe6MYL8pj6xDlW/7ZmFmIRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=c7jx6i6hvqU8ViipvTFV/TzTggk29AzE0iG8XhSyGIjdizNeznkKvcAC6zzcH1fkEbwz
	 cILLvFuk1MvkiQiZs4Z1XYP1qGocCggab+wx6obZTv57pMNs2dcu4FuagiPNhPbu8BhIt
	 Q8oyFyKEb/jCK6+eka7SOJtL9+p62u9st+OXDtsQizXTooTqfAUe7dgFxloS9LqVTx7Z3
	 XmCqlz89sYIR3i5qK4X1zsbU9EUFejQ8T0VCk8qGg3yANc8i+vg4/aqS4sIbIttK/U9Gr
	 TpQDbkqMI3fapaM1B6ohAAvITNUBSTJjvgvwmOc8MFfj/o7QX+/TIMXfvH3VFymJQZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76087606A325
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76087606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so15245486a12.2
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=hyK3RTpGpkzouynq5PcdvJndwsJSDx/Nqs/Xe19qGMpH/VRj5+MvwoY3BlTtN+JztV
         garttUSt1f+JMJlEkcMeTvFYTospwkcEr0MBkeEkydVcwT3VSEdjC5YJzA7GvLdRpamc
         aQEziKBNWnqlwJKZKFvtcRgy4bq0jbd9fBX0P4/jFfRb//LbvA1DiBEI6YzSDWsUY9Nq
         75NiIY5l0/23QvZx63OqbnQag8esH2xVdO6WfJ5oQuuQl501GVir4+FICGuVpiUvJNw4
         DpsrAsbMzbFeOz+/VXlK3uUJPGXT3ZfyqxNqeJM46HEd75SPMlVzjEDKLU1LYccDKFww
         H4CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=ndqexUs/oTzg96ct7BnqQY/6ALuy0c+SrLAciNFOceE=;
        b=h94ZXOJVsWiovT35WDkva67aBn0/eBCR9xy6BPJAS3DSdJ8HdLBgTP9IWqNKQ4EEXE
         yCw5fYC7DkwWNkZZud53+pgUaswITjysSrU3Zk+Va1IUH+q7JaswZttiuSFg5lgqeAqU
         WGjft18ZWjPVkRvf6AXI2pN8aEYBu1xBSwY2MpYF/IhBwSEuQvbZ/ccfx+/xFnQ7raFi
         sLrg8SE6LnAVUCLSwsJWhcgmE1YElXTznN+DkMc9BziyCFtxN2l0vNBsEVM5RUDUBYs+
         agSVODJTQy+sAjJrC9fG0tWAk7b4dS1UF5CX7Gc3eREewRtk3MKPaR0ZOjbq9iCADEnb
         tWyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=Ez9HgeibFRpJnTzCx92yHMCFqCZ9rmWfJVQgXfEadQSWh9DN1hu67offoNaAhr6ZuW
         MDH42BJw8k/ZVUTJCpF2TVgaMmH8MD41ZbndyeKfxC15yIuBVMxoL935IySpvtST7SzR
         1ai8t/uSIB3Hwi435l4OeLeegNk3Vz8v5Q23tNEIF55OKbarsjwSNRVN3WX/f4h9TjKD
         nDyUjQfH9qYSgfjrC6JeSiPboPkXzVJ3Qds+nVNIcPtG8cQxBHj84SQPpbvWnyodN4Wq
         eG6NzfhCU/qWwG7IJlmDlqJq1TiygMpnWJfFMY0GTOjGtj24chvx5wEmfFty9dzINrYm
         sI+g==
X-Forwarded-Encrypted: i=1; AL+hErHr0ej/l0aFeMWBwZuM7Se7i6LLlxixUah232nOKOx8FommPDLzIUEk9e5QrMBkCqdhEZhLkG1m1tI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z9PUM1xH2VkgiWnvJrttK6VpVjTz2DGWusGPlNZkym5n5EEXR
	NVEE9ggjGIjC5kRTRbELl1Mf2PsJc/A4Ma+0wzzpzen5xy5rEIv9E6HFvI3UWJZz7QpqNOK8o+A
	yHWoTYev7gdtTZQjrVNULkh5683NlE+I=
X-Gm-Gg: AZFdTZeRZrlu4ePHBXIfltzAIuWc1n350s+L5B3zSpa1MZT8BFWMA8mYgj5ZYxGAjAK
	jwUu32bSiUR8F0Wwtd+kyPRSyWLwiGhL7MHbyZ40HTSiELG5G0mNDkjgVuSHrpUk6qT0R71XG64
	8NNuCi5YnJR76c/75I+1kQHKJ2V7tkG0ramI1aNV7tE3ihATgrJVMWnKrbL9IP0IuLM++wiZ3Tw
	SPVcfb/vlfRngTtDeEOXo0EAlBp/Yzfeaq7bTrmz8li2AkA4nMyT2Jkc0y9906F59KwRK/ERbIl
	6lOd2QrdSz4AjvNNg7Vc3s4xxWU4lMljls4YlGaCME/oYQW/ZscwdwNjE2UvUqT72QCzO9Z21nA
	LcfwFiqYOOo6g5sPcm5NR6BZLW28x5ex7eOlm/4c/dL1vxEMoU785O1KiC84hp6bzYlU+dg==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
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
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
