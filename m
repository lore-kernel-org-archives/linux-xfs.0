Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506986;
	b=v6yb1zTxfqk0YaQua3l+Nz8cnmEcSySM/+BG5tkZeok5oGfwtmUhmG3mAKhYTkk1uey2
	 XFQ+rxWd+g+S/3114L+0v4k4xiBMENoVKhyb7pfo8orvHuVndtzweBp+mqnNGtZkuBV5Z
	 IJ847eJgm26+/aOnrqb0yds5JfubZkbkygXfc04ZGvhyGg3u4T9PmgFtk4d2puEHq80r0
	 xkNksNjxEu0wbLLaF2U5rabFo+77ADrXceecGceQpjf2ajMn4hbOammIGW+jH3VtEhKDn
	 7J7MTNRxKhTECDnwhT20LOKDn6tnBsbPJqj3woTKy7Lw5wMzzuM2Ct722Jl9rToJghg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=j2zP++1THY8kIjkLD6wD5APbREOEgLM/iVXkr+uAUX3z205atyKCPXk1naQCYIkksAgg
	 5UzF8lFmRIYoOQ3s4M5uGSUhHM2r+EOL9uddWVUZ1tisT3SB2dqIdrkJJkdkkDuOU73cs
	 xHwVE/Ind4jvHFwJJFmejR+yphhUmOI1od2fVWSalC8mcMC0tjiCm52IWSDK8o73QSrG/
	 JmMtvtBUkN9SI/1Fl892G+6BjGFCEkoqVdwzaTugTcJHBXLGca0XSZ7O+32N4Ljatwoc3
	 SdCmp5DefwobDA85T9DkX7XMtoGnfbXDnqWFPBCZTgtSqf+iJ7YT3DiTuvh8SDkV5yA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83025606A32F
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83025606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2568221a12.2
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=T99jbcioVsMGOfJDsdReuDjGzQeLKnoxSE8s1r8ixLhNwgepuB6BHEjFGYuAZXsU+b
         smivVqTvmT9aoM/xpXWwaE0AV0CbC6GVS6WPuMOwg2WVp6vNdDUy0SleJXwfgGXxQkQU
         Qp8Gbwbll1PI/PrzYzfEg/MRpXJoAGHlYxmbaxWSwrGWpAokYgwX/y6wxrUQyKIb40oD
         W0ZkrWmx7B6+KdjnWa9peKC7wLL8tsYMPfgks72xeOJl5o1VyDmiza4Sgv6EX+akPGC9
         HmvRjQldjzdlm7OMYInlKG70RZNRHi1wQhQmRLGKenPFOErDJMNUJsqPT1jW1Q6d8E5y
         AJXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=x4+HIAh6uOOYjL9oX0wWXTjKssaJmPcZkPHJZ+eoYAk=;
        b=flR4MsIT179BqxMJAnn7BMDAcs/MZcBclzU4IefUebyaTR2NY0pcjUsn/kHVhiQQqe
         v//ioTGWg9NrI8xwj+gE6eZhgr1GkMQLk40OvbfGNdD/lvK8aYMs5R8ACHSRcUjrQHRr
         t8D5CatQA/oubsedEBwAnY8Y5jAYD+11QJSeEMXDbh7KXhXNRlnY6hbGLp0J9g0yAq+a
         8fvqsQdzWRe1tNk8OB4or6xie4xxtUu++bxc5tYTzWzLLiM6XyWuKwya1g1kteX9Ih5X
         HvhiK8Ont7jVNy2UL79vzez6zHRrlEJqO/sEmgsnkSbtVw2g7iA2RnJn1Ic0RC+2FmJT
         BNAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=ucLjnRAgwvJBWARENjxot96GVWflBnWEo/Q8cM4Z/xeek2MLIPbnsfP/7liI9kvKAF
         q6QGYJI0V3faMk/rI6+b3nglUcimqXyZDhO0/ph7tV8kqEJ1Y0GCw58l+8P+1286EDGc
         LSxbkcVAXk72JD2H7XeCqRf6TiwCq/JfUBslIeUMix55MBjwc1XXO7K5lo3VoxJYhELL
         gPsUwubZgR7mQnlwYkuvNQg6KSM83XE4OfeVV2mhDUSaPjBypwPE/pZ3feBVT2EdEhFW
         ZMLt/44CGJVJ5A2odvdX660LFz6yIZ7KOyd+a76xN0+OmAwO2MpT7CpQBeRlEVOwk8gW
         +4WQ==
X-Forwarded-Encrypted: i=1; AL+hErH5ziIlnVQRDupsnjxe1yza/xlUHQ1mOn6UuKO3NEm5k8FOxFQ6ru4jLnGhbYUD8s9iB6dH50nh2/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgyx4CyAmMwjw97GwhOAeB63zkGhoAC/udoOUNpVKfAO2Ef/qP
	M0DPo2eipZyyUAP30YOwDrEln7Tpn2RX3vrH22CsfpnO75eUt22Kt/1eK2dcv4QfkK3UTNSqhES
	73LKrz5IyeuNb28VD/NtUCiHf3AMBSJk=
X-Gm-Gg: AZFdTZeUdevKsIf96L3GToYktz4mD2oRVjifHKhc4IFxpTVwqaMjSBajpq76NlQmYhy
	FtfHc3qFIEJyAtIo4m6slzNBL1C4iQU4bRGv6vqexWw7098dlenHHW/LYGN6GJmvFfIkmShNWdH
	CDO0mkdzfyqiUKREp0tMm6c2v4PRpfO2W10Y6nWoH2MohCXS30aVA4jIlQtojoumRvSu+G8O2wl
	92+XzcH7o6ukcFd41Y9W3+1TWMyxO7hKhhFg2QpQXauxyX2ubkn19xvvfZBis0c2UBzwI3WaqTi
	kSCCfZriFM/kZuBus36iNjNr7rHGOOfPukja1Ui9G3SUGTBMU3SfJMAwCXHubZvcuQNq87lc8Gf
	PLisewN6HlaEq2320dI9pYZ8w4OiVELJUe6HyfKyl/Nrzay/DXVPbuiOzTTspHpxg2hwjdw==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
