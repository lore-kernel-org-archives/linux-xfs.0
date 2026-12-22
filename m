Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907915;
	b=a8SaYxRhsyYMlhCtM+SJ9KX2iVXhzmH/qq6ayBYJdQsprtlRh5RcFnGEv8YQ1pivEGNQ
	 HcPn3IGSdWo48ZxLg5MDdNWJjL9DaJlQPf42+4/yu3DBi/lEslONGtNVEExGvFnxpQ0/m
	 zFCYr9jB2i8DdicCXVDnGHjzqEbCph1Jl7piAgRxGPS6oK7yXtEvlrjbNEtvuBbZMea89
	 Z2kuqfWRq6qRE50NrV2DZVB6rmdTm+NeVBweE5GMzBClelaN32L2Ye/XgScQ3m3L5j4gA
	 wdxaYYWbwfQiHRZyMEGERAii1kQVUso4o77YSGyiLNqHA4Cwzs6A8uKApUANN7w6+vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
	b=X8IF5WggOiKxovaJ2w1cTDAdIV0ZDUm+RsYkhfQ0wKKoJ0hp5IQ8dDOnu0QskhcHq5Vr
	 Kp+oLvSzwvUQs8wQMPqMqg9b1cLYq6BlSnNEzyH6s9JMMahWWUfk6ELdVlMzh0nF5TG1X
	 BJpNhBRL97ka0c7MyMewwLlUbZHFmFiWuczX1VMtKVCZE4hkE9zM4S6V9yc8IS8HbUu3Z
	 hqhXYI3na50gf2bxE2Hjt5e/uRs8+HPDFEtRgh3iCdEgCpO461Xb8nsS0T2SEoVitmpxs
	 UiXWPMPXbxu0FO8vyqng+maSFbB/z/eJ24Or5kgkHmbmuzZdWdJMcxeSS9atWQ16wZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tMUD2MTW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBB3606A681
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 02:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBB3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tMUD2MTW
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4e5c8b3facaso4867b6e.1
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 18:51:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797907914; cv=none;
        d=google.com; s=arc-20260327;
        b=ioL7/JbS/PtJC97RZTBKQAKko/5oeX4iJZi36tj13JNxij2qiNSDl6DR0hgOsnHUrU
         WuYDC/HamwboZSvl4QuV6XoFbPDs1oVXgxSZmwkMJDYfNInmZKbH6MDLEOPPUc9sdboR
         VQITUmNm0n8wxerRc2aiVQMfbCWckjEbojhqrPmxlINFtsLzp+LAd9ArjJTuO9uLI3l1
         5fKtMzw4GPe2nUOFtfPCdOCOSPC1DCgxNFoge8d60jjDmh5ZYAfvCsxhISu71k+LhoHV
         p/0lYJmEy6YG3gNJkpMmGxdL4HZonxyS2IXXE06tTTaDaNlaOxFcOyhN6qnZRWJbUHxq
         OJcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        fh=UjJbwdknJm35rhA/yNScTWYxI1Ml7Y3jCMcu6lZ89AY=;
        b=L93wQUpq73L991j895/esVLuONZHsV+hxvEB4BpBk2xFHKUl/hyDd3ZvlfNTXp6aF0
         XQG0QccVAcrTkw2zhS/JTpdivRIpxhbP1+O4NzDI4lxx5pdU35r/HPgRD5Mgp4yA61pC
         eepasmvqm4usO/HEWsNRJyWQavqB+RDQgFWaRG8Nw1UeCG/xABmfhlzjmRYVGjtPymB9
         kMj4v+97nBYeESluFpUkuzOflpIRjYuFiGyTvUu6/Lg4GhP+Ovvco6Rk4wCTKrYK1eyX
         RBl7SN3tia/vj8vZg3L3G2yimzRZiNwyINvldtN0J5r2oZrxa4hskcOfkDUgP5Q1LvH5
         5zRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797907914; x=1798512714; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=tMUD2MTW7TlvA0dOEckgTA16MfB5jyeCrkdSLUFrwbMt0SDR5EZnkSOYetJnQZaAJ6
         fla6YuhA8bxCbJuMphyWVo+DRoU+G3u1KV6qGxzOSBDlOLLjdjodmQQhNhjz3vnCZZC/
         /bJPPlBl0z6R3U5kqAAPqelIR1kklJzPAQYu9kI0koPjMQQ4Rz31LTbIbiezIn3HeNtq
         5mXS1OgajJP8AA91dl8NJQgikADcy/VSDHK6Hlx0sN1QMSB7KzTu48oyGaGspNkJlFmF
         kQkwx4nkQwW08FrxZmBeoLe8CN4dQ0ERl8JsGOfluaOiJKBduASpaG9YfMHLrknhUS2Z
         bTyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907914; x=1798512714;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Turr9eiPC41Kxrr+3Ea7KDonwWsDs9DnBPdg7vvE9DY=;
        b=uauzAL6ghdDJ8Nu6nqdzHhtOmzqEY6gFubJ9m0iqG983FrOQQ248lnuGrUYP2Xki8w
         uM7iVLnET6H8VI4X6H70RVHKsjM08GBeE4KvH+ChIoRFy/4TU4Gy8OKUW20MMtuRfwLL
         P4h/QV56tu6g3rvPdrfW2QzaJR5zYf01nxyOZ+Y0nMtdOArLac/Zrmtk3wPgGMh9zKas
         c+wyZmaDHPDOVpfV2x7L68iGUxtb5/Em90J2aOfK06CyjiyInWwe3vlas3Sd9OdYsQZ2
         1IQZIe2cuAWNo0ianl43w1MlBh4zXUd4f/3o4ZFsEPW2e4eta1aklvy2odaOjlULnjko
         jUBQ==
X-Forwarded-Encrypted: i=1; AL+hErFcjQyKWySB89KZrtMvriOaCHrCMWpxTh4N7JgUnhAs7l4n7W9wJ0mniS+327CvUpi1u7DeJmdFTvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq27qiwHSC3Ax9bi18B+acniv+NdiqpW/xt0YVFLF43Y6XaWRm
	7/R33J2tfE08q7/kB6L8KmYxEAGZ7WK15rZ94mQpG80pbkwwtSdrmqN/GBgizbBkwZgz3FoxMdj
	uqgkAqhUj0AopoL5zOtcFS65PuW0wjZbQuljiM9OI3zA=
X-Gm-Gg: AZFdTZd/tluMZYBWGtQT2XMbFX/PTYNz9QbHRX2/XISQYSKiHuL4xLkItvZJxmCvo0h
	E8oQ6SasPAea+9rUL3t3yFnd28xd3+o+o060YwmgCjP7afBnygOfVs3I15olG7AbOyAN93I7KhC
	0tv+1thOp68XkX/mxXnJNiZNeL0eGCTZ6j2WpLvZRJeojeEmtzieEwBCrQ+dCkfjg5Fbgcvens/
	rjnV0gGsGXqjzn5uRuVrKCaI2hTHYLHffbcnkKh3C9NUdtxKodUQAtX3CcqtXRl05oEeLqsTT4B
	xJpmDiyiOZ3JJd9mBvMJ3asTvSagaYLqZe9Y6t0IO2fgk0/0al3us431LO2hyjSyhAvbtGqepON
	bSSlnXsPPaM4nAQJqBzV1+YKCmn+O2azCB/FQhZ4kaAtb04G60Awxcc7f
X-Received: by 2002:a05:6808:1a02:b0:587:6567:e7 with SMTP id
 5614622812f47-5899cdb87f7mr1153985b6e.4.1797907913811; Mon, 21 Dec 2026
 18:51:53 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev> <sashiko-outbox-283617@kernel.org>
In-Reply-To: <sashiko-outbox-283617@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Mon, 21 Dec 2026 21:51:42 -0500
X-Gm-Features: Aa3M54oPxYFfKcBKkSjXfnNmQrS5qsIOCf-QLiwLRkf4KuHd6ANFJEOnu7iYMWE
Message-ID: <CALgo1C-ggJJhpbSVo1xA41oN97fDfy2Qq+10oT5SeW4pF=+6=w@mail.gmail.com>
Subject: Re: [PATCH v3] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 02:14:18AM +0000, sashiko-bot@kernel.org wrote:
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816

Right, this is the one from v2 that I left. The window is the time
between the pwrite and the suspend, and the test fails rather than
passes if it's hit. I can retry that step when the truncate doesn't
block; I'll do that in the next version if there is one.

Thanks,
Christopher
