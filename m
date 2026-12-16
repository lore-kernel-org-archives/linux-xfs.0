Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447030;
	b=1UCqDSrfY9CTiBPayB/oq5uZJnFOleXkmqL3HnqaBgxYzDVOUf1cXqETMg/gsysT3yH7
	 ANJILnYPqhf/UGIR3zmLW8cqdwe60EJv20z+JJqBjvhcwwWh4E/nWp+99Ha9UHUJdUFkt
	 YzJRa5RUxg/QvFFwR7tJ5UO7YXWCxIKtNcNgE8ZXdFZK0vkomI/T2qjZGSxJps31286oa
	 xIRKW+bWDvmoAopmblsj7ZaNVMVe4M4jIpxX8sAEQ83CFd6WWM9A1b7KYKutUFMj6BpJx
	 wb0ZLq70EQ/JDzasTQP4JHEkXmZU+uOJFWhaD5Fpe1fw5/YbHm84/6Tt8/5VabxwROg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
	b=L/f6uvsbUddy4oCRIkl4zo2FIAWv0WQTTd0ZjBdwo8EmXa5IKdgdd/iZE/uYbuZclUNT
	 Mik+wKCitdxK4X2hUmCOZxT1syeSxiHdALNaoEfNTLnxBDXyqtqukWPPLDNnbA7oHbO7t
	 QaZmpsI9hGcfLT5Dg2zVkDYaeKFql8+uU/BtP6hpGZpdNoQKJCAuFI/mfTdQGrKFNxPE4
	 4b5AK7+s9LNeS3wTd7sBrh3dt4pxPZwrSpaoh9CmDmPFYNvw8y+tJkqU7zEr2UPZ0InQi
	 pJu3vPaR6MfhVHjFM9Adqokpbba/B8emwlUYytYgfr/CLparVntG4fxKyCZjord9yMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D144606A322
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 18:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D144606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so3299962a12.3
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447028; cv=none;
        d=google.com; s=arc-20260327;
        b=A28jRKHjIeRJg8K1JFi7OvSuhYs2n0lRQZh1hil2KIE7rSeffIpDqIR7+4L2N7I0lj
         MV5QI/Bmn/i49br/HRxMSeXlnY0rnYBfVP9AHAjbcR0d1pDH6TvC5zMi7GD9ZYGfYTCu
         UOMgXEcBPd20Nop0FpGUl9537iux5lvIZBS5ULBbdPS3Ne5zRM+5LrZg3l5KQ9X1/eHK
         KA4ompL5IHoFnjRt9mYtTYOsf1APFZr0ZhgKpxh9EBAfoK5u4gKaNdYOoCvCefWVo3cc
         ObeADMFLDsx17NcR3zbHEkmmPZkBdK30TvHtP07fBPB96KHkaM6Dr+S5tTKQFPDBbltq
         ZxRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        fh=XwLU9fUDjdOz27x748kpI0dNQfZvQ1jJ+HiEZ48wb00=;
        b=YeNaSpll/73idbPEVZNsMTZP2K44AN/z1dzn0YORKJ1NZjhRoM/yReZd9ICVEYFKcK
         /5e8RFnTnWUmtq8ZXCGihMxNOxJFKLV78tmlnuqBdY3xX4tyzQcXg+wSfJJ5HlXqh6fJ
         60ZdfP96ZHTNkCvVh3w7ATSrHixt7iar9A+4oxggRC+bzWXyzucxaB6iOd8bvvDoo8WX
         eT2AK6FYb+lNlMmqhT0vJSgRICOT+6wfjgwr2QpaiHgM+WhPCHwaFksydGCcBKujk0sY
         jsxDx6DTvAYSkaurQHinLsruf4byDJPzE2RMxXcS3HREEkmxwe8btJ6SzPK8Cx/iUddV
         CoyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447028; x=1798051828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=kv2FvVwlfSsilcN89X1YCdEqEPwp4zNMHqkW308o4PDmdT9Qukwzde7wC/OjcP4HQA
         MXDRgQI1UH/AC8kLGRIiK6WOXiLRCmHESo8e4qXE1DTs0+k9Bi3JH7p75OMnnOO+/R1d
         UQoQpaWtV7oW8jrePBr6n5uUTr9kvWLMPPyrGBfpy9UjUO/jH2tYhOmoRT40wQRx4yn6
         rkZXK27XWfbArco/O4wZXnGz60h76J6PoYHZyxKS33we//bh0VJGOSbngJuEv52WBf4a
         QsSdRYXsVfBzNYAnPmkQdTEzBsce4amxbDeHVr29p6DU1V0A59PNJQHmGUlu3rhyRYpv
         4cvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447028; x=1798051828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=VDeFPgMx4bn2X+08ZUmdyLn0GMJ4Tcw3dkQGxXCY/tx0dfrrNpmQuXpQRh5LZUVGqz
         QtqvmJahNoepRnOYvLGZckKAipKMGx3J2dcnxaMYi79Osvn5BQSoHUftbupqgaYMcN2Y
         o89oWwtXrkgb2akof4Zf3S77YxKeR5tZbGZCnX+38tjN06JbTAjBClUJ2arh0+svbi2S
         wJD/ww7i76bAY+7NKKGGc8w2giX9tbiMg0nI8BHwIuiZhsmp04XzaU8HKJ8D45uEdBx1
         7F7OdPgKi2dSbnPoLGcBOMB1dcuNOI8kBZeEDWJQUji6wQkIRqBGjS0sOO8kc+H8qGVs
         NRfA==
X-Forwarded-Encrypted: i=1; AL+hErG/NaaAQwrGL2YA6QtF4PbNXo4IMNzNhq00Wrq12JPliPj4FSbOrv40tXzlDCaTD1/zgfDhzkBnZ1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM7na/+6Xglojmdh2DnowC7c8ZXLl3PHNQStBrnk+r2/bSUNph
	FvatUwEMYA8+1n9MxWsrB/bStGwqKNwvBvEsC12G4lL/LP06ZVfyJ/4rF6AWJd5C+C+uR7+XwL6
	HdEinPFlqrBAv+YRcBUPUMiV0fRDba3s=
X-Gm-Gg: AZFdTZcWLUfxarURMLuF9iW4tDeHPfCqSj+CLd+oVE2ZBpyfy99BPzhHSsYuXZHdXRu
	wNwwk5SblIk9f8GvBd6GoRAA+A33uhsiIIN1EBR9kI+itEwu8KADo8fAfZwZgwlRmiLjKhGg/dE
	wEAqi8N2iwr+TVV4Jygo04JtfEOD8sYn8B2UI7ZQ71VGTRjtiJ0SWYayZEgHnpm7bzEmlhOeCda
	RNZtQORA8G+Cg+74FLzdDPoyKJjLcZ+gjQ1K4ku5hf12aLys4yIZOgINfLZnP+DniL5M/yZwVaH
	6atwj4mc4NWmmc7HRIpZ3P4uXM9YUki0cAKRvi2QCEWOevbqwLPhDbyfUN6jIkYgkfylDD98c+/
	kEAdJGeKzMsmoOXdZwymrmp9YZDWMMkHtxY3Cyivpj6FvY0GMqXWaAvB7reQ+rZd6X/NGZ7jASK
	GSrLla/joIkbn42Po=
X-Received: by 2002:a05:6402:e96:b0:6bb:20c0:48f1 with SMTP id
 4fb4d7f45d1cf-6c96256028bmr2253835a12.31.1797447028095; Wed, 16 Dec 2026
 10:50:28 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org>
In-Reply-To: <20261214052929.3854084-0-zlang@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 16 Dec 2026 19:50:17 +0100
X-Gm-Features: Aa3M54qV3hicwXsrvsJu7lj6c49x5bDQn8AhZZM9cqf0ZG6xJQIVRLx5y4A63j4
Message-ID: <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrot=
e:
>
> fstests currently supports managing an underlying base fs only for
> overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> mechanism into a generic upper/base fs architecture and uses it to
> add managed nfs support ('check --fs nfs').

Zorro,

I like this very much.
The generalization is so much nicer than all the scattered if overlay
conditions.

I won't really be able to review the patches one by one, but I skimmed
over the diffs of each patch set and they look very nice.

I also ran a quick overlay run and found no regressions compared
to the baseline, so feel free to add Test-by and/or Acked-by for the
overlayfs parts.


>
> The work is split into three series:
>
> - Part 1 (patches 1-8): Generalize the base fs config model.
>   Rename OVL_BASE_* to BASE_*, introduce a (FSTYP, BASE_FSTYP)
>   state machine (none/legacy/modern), and replace overlayfs-specific

nit:

#   upper fs     local fs       modern    fstests manages the base fs,

_is_base_fs_managed()
{
       [ "$(_base_fs_mode)" =3D=3D "modern" ]
}

Why not call it "managed" mode?

Up to you.

Thanks,
Amir.
