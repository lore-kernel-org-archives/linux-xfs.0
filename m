Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796946721;
	b=r2ZnREyz80eFD2kRDJnRSVhMg0xgNitUtJ9CuNRWBpNFNRebiT7+GW4kfKFakqtLZhyg
	 9AHyZnS8fUWsA8u+gCBerevlx10TT6scEOnxHJk1jr4BKX2jKCVTr+sKeVi/+WCIslojF
	 x/g7ys8Af34i8EkGQKPPurUATRxS3Fg3lIrP77k3rqPl+NPJ608rEV5aMXQtOqC1HsiFo
	 GHC0ToF+rI2bmKxLAm8WSx4WXfCPCtrQwmQ2eYasITmzeebUSpvqyxwAcxsX4jQIwvl5p
	 Y2zDiJVaZiu1nNJ4QJHkVPu4voARncX1g0jgv442XSdBuU8A+5LsAyue5KNeHw6b+NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
	b=5B+tKmBG6HWvU3WAA9dAE2PAaeBV/rGB580jH1LzVc+ZVy5Owjk8fs2gkOeAhYtpUIwc
	 nRAJY8deHQQ1EBV9KfXETptNO0kjovR0ec502Uplji336tG7PuSruDnalc/TkYwRI/Mn7
	 wUd6zReeRCvYlfbraq9g4Wbk9jgBvzFGa+vrwrzc2j7f9U87xobArgrS794GWzMBo9lpa
	 +fIbny4BJx0YKdq06jjTeYAq+OoIuDCSFeqMQZD26ssn/mp/df2j32IkVPODtx7URHNur
	 vx3NaAHOfVxlxPWK1j2tbo0Gv8fvhsjGyLRTodYbvwni4iLAt48T3d5LWGrz94S7UzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9iD3wIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B278606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 23:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B278606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K9iD3wIQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo27506f8f.0
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 15:51:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796946718; cv=none;
        d=google.com; s=arc-20260327;
        b=fm1N05Q/a1RwhXXljl80tqLY73Jbu0OXGX4Pv076MlWcGfyiwiAd1Tfum9+/VRqsLs
         2u+ITyUAv2POIamatSfOAAncoOtMDuGn7FEqsyRiPAXwgeVbfD5ex+2S9UHHG05zozpy
         4c10uNkOvN2F0fqT4rwMzwfkVyIJrzJk74rWVEFYZ8Kz14tBmjQl299Lsol/pZ7lBA0d
         g1AYh3WL6LDa9pM7lnvlxBzzB+tDAz7MxntobhIVwP1xWUuk6hCo9+IjWhfpJ5v5oQ3w
         eCIPEvikliKhtVWj//SlJ2An9qH8QVOl8wQ9XzAs556ChZfKSsRK43I2N5NpyGr3wviT
         r3Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
        fh=uWRo5wiubNKObrf2Ly7y3eCbue+ICd2+J8FKcjENrYQ=;
        b=ak9quFkWT7BUaEUunUgi7ALVyleZ2GrClP+iBFl/CRdZzS1NlO17NLR7SNOlfWYxxT
         ot8br1mWTfuC8ZILsfe7S5itaCavXo+wqRUNQkI9I+ipvYgv0rx24jVflshlpffHBLNw
         VdE9Xx5iD+RUa8iihZiedClpVKOojOioPQLQQuLPYNR+C5uDHIubTklE9aYupbn0ROfA
         AvDzaF7UBFGZ2u42/nSw3AafOR8DwjezO1v+P9Y5wgbWRBmRH9z64w5dyWCK8u8Mc6WF
         lkYP/+qtu/GEx3oyYg/JVEXVyAzIraScKghQgsi2zBP4Rz2LZH0u8vUsh5FL+bjSHVaA
         14jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946718; x=1797551518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
        b=K9iD3wIQBBqZ2oljjwOW2q0fh0IOShW1CxoR/tH4tMSd2XXnSBMxcQF+yP4IxmWXGO
         iQl/YHt9jEICau19aMWTM7fk/K/IpVzCJVW3fpeDt6fMZs1tHluA+J5csrJh43yVRszi
         Uj74TGUtjdtwxR2TE4iL0w5nFJCl1WnMYIY5t6iDJkwNTD6vvrb6d1HC3DXM3sgLlaIW
         wcoig9TYESSQb99015virpd75h+xC5kUftMuI10ofshXYnlh7a8tPSp4fZqImWQWbdYs
         XDzoc3hp6gzTBSO+alk44eHRDRUw0j0b/VV7yZS8ZJKmyU5TnJL9PgIBiCRgMWLF3sZq
         I9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946718; x=1797551518;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t3adtMz8IM9lzCLxHVWHxM0qF800v9DEacFLF/xdkgM=;
        b=AMzi3TiG/es2tb63gAvcdGhUpGfP8L5y75ZO3CdCDQ8mMMxDH0YEFKlidw9wc1CJUF
         wHaNPNZKN4mjBkpq4zVuVhneXO3qLLCVbiPvNtFw3IxvGV3YU3T5nQfsedQU54+zf/5d
         N0ov5r3QlcjhXldfuKV4t6G0L5HxBrs/wWUsFXtOzELyYw6wB6qo2e1V/RMuQH7kUd8p
         i2NoTAcReEA8pn2Zg9mUhQs9hMHXZyp9nYeodIIh9qw52STZYij9/KkWKd12anC9DXjO
         OFyns8uoLrvLjsRbsC6OHP4CLqY/p7qIYSO7BOK70GpB0NQa4tRv58FGKdwlvFzmixGD
         thew==
X-Forwarded-Encrypted: i=1; AL+hErG9Go/c7mAKwN8KzPOImzdRe9Fo8zDg9AeRtNKHoG1UMgRA5TfaKK484OQ1NeglZgF0v4hFPFaUdZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/k2tVJ+sTUWbn7lL1dHDkMrx6ZVSUD6ojwWqL16A2o/4AkgIk
	8LoSc53XvlAb61C8rtk5pbRzoSGHW7IdmobDdfIV3icAinhKOhju9t7wDxHyvpvxYwUKaRVE4JR
	tbHfJCFMXopPyIt6Wohd63Cb8FzrcqTI=
X-Gm-Gg: AZFdTZeTvwgPgQq+juqnz70xGmSkTMN7lIsU3ryqy7vG/tfQFs0Y3Ru9UPMVZ6dB845
	fYsx+blgpZJ7Mmdrtbaxc9HI0l0sMyclak8NTbJdPGzuLtX/pREV2DiNBIBwg/DaEQ1SvxFmkMg
	qbg/lKSX7uCbWAD2+badUYXO35lGtoU8mLuT+pnWirTR2/mR32Eh/7t+qKbdH74qf79w2jS+pSC
	efJALzuKnfnedJfUfE/4caoTcZVSGsUSs4l0QIzPflnKy+3O79qndmz15uHzlEvHVrF29nA2ndW
	BprdPLYnWFKnWyD4k8xtfBmv/zG10eZySvroDBv7Ixa8vOYroVJvQPtXZ48tQokXaMDJJZr0veT
	U0YDX1VezZUMcHKgjIV1Lw2St9fdw7msX9nCyrf6B43hbZS0DvH2byC/oHUClS1SRZJOChKtT88
	R2ds+1qeC6Ayoc40qZGf8=
X-Received: by 2002:a05:6000:186f:b0:492:b1c5:6db6 with SMTP id
 ffacd0b85a97d-4e3907f0352mr67811f8f.6.1796946718379; Thu, 10 Dec 2026
 15:51:58 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163016.3875630-1-hch@lst.de> <20261210163016.3875630-3-hch@lst.de>
In-Reply-To: <20261210163016.3875630-3-hch@lst.de>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Thu, 10 Dec 2026 15:51:46 -0800
X-Gm-Features: Aa3M54oPzaD9oFd8etrA5ztycGw-HQYBKvrfp6TErUVAkt7C78KHFBs884gjjVc
Message-ID: <CAJnrk1aOFDM8svcNwDroxfyf+kN2oQQ2n91FCzMXBTKcDA8Tiw@mail.gmail.com>
Subject: Re: [PATCH 2/2] iomap: move optional ioend initialization to the core
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:30=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> For various features that require the file system to hook into the
> bio submission and completion, and ioend can be overlayed on the
> bio for direct I/O and buffered reads (buffered writes use the ioend
> unconditionally).
>
> Move the code to do this from the file system to the core iomap code
> by adding a set of flags to the direct I/O / read ops to prepare for
> passing checksums from the core to the file system in the ioend.
>
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>
