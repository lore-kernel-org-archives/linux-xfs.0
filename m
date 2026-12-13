Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175530;
	b=ErA1/J8tWfnPnvepbnLzeBshguWYTh7sA2HgrpbLzYT+NHw26VH8kFX6i5Of1aJmYetf
	 KzmxeqlwREQDecbY+Uh41G3enmXzGPHPJnj9eD+AUzCizQm8705gUSjwEuBJvIpKxWyS2
	 9oRLqV8a11AlenREH0Ak6noc3YiLGeDsFh6JsQH9IQ5XJoFMhHpRvOyiNGigPiyfahDeX
	 IcPInPRJb5YRnWTQP6L3rJtkvst1OBJXIxPVdlBWAS61el+YgvycK1v+IfwHATAJxw/1z
	 2zcR1PNRSNGSofBFDkCrfg22S55wj0won1Hwpg6fRsrOTegQWpn6NvArzbnCwHramBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=BV9JDBG2db1w8h8DYT+pecOOr4F4DlBXrNl/oKCyNFJnTVLpb/M7zPEuYh3voLYPM7Zt
	 UmSHb5lPg4AQf84xa1qWfXYOQVjSvQplc+Ki8jxMtUu2jldN8m+rjwZgAjnEuA4f1+fiR
	 25buFS+x3ASWCBz/WMQFE/0Qv8sI3QOaRHc+dM7Aw8Wh5Bs6GYuBLiC9hFUFYPPxHGGdY
	 Ae5Nz3KmSEt0OPrX0pkp2IMz2X+xZbxMHnZmisD/AycSqO2ySgiox9wvCBahxC6aTFdQc
	 GYWnPaibDrTpJOI6iCpOHmu1jeQwbRS+2fpPW5pldo8/8/fNAxC16sx3LBcfaVmb85g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXiJybqn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A639A606A329
	for <linux-xfs@vger.kernel.org>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A639A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=oXiJybqn
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-53b7a2ec68bso180946b6e.3
        for <linux-xfs@vger.kernel.org>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=gf/Wf6V1Bh8dVGyxW5fL7cV/mj4UxljD60+fg9DV55wFicwnk1Zjv74fRFcFjauNka
         FKKeK/FEJSwLY0yzPTkd79bbzr2U4pGwtAD+3n3Dr3Sce1Ic8wfAuZ8ARJ+3tNZjB8VB
         FZ+ESva377j6D9UfphSpc4Z5xC3UuJ7TiDF2XNvrQuKVEV7GwAqt3IyIwj9ADatt4Gjq
         HIfmuUJJXUrAwTRO0bKPzOYsc237/bZKhN5zuAv0wD8HxD/4AMCeT8SaDYctcjN+tyid
         ucpVOQ9uDLnMAoYWXTAHI9erjDcmP1K0xDjvD+50K04NodaPOu1oIS54xPbav+olllwF
         VRwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=KCD6pxtdBNWeg8M3c6IsbmFJRd1VpMbwd+Ed8eCjYf8=;
        b=ILR7HQJy6fSvjSVqRo9gSXYZJK0edls6JTAeYChciNWVmRnJa+76PulhqqMM0dY3AR
         5ZCiajKbWziE83PcP9nwGV31m0/k4IFlOpue6SBpRehq+CuU38IXiHasluXyVHDvfDcn
         niyAZiww71BlaiChfGN7ErJUY8qsQJq6bmGnqTRVbwSFb4mgnVZtDmRTtUFqvHjxh/AC
         OTAJWRCOzbsp+1r7d4gNLJC/F6YSIrOPyPIMhvONNjvMChs/YEZeuhbScMBuziFRYmDT
         IKz9990JKRn8WhUZTjGwehN6loPQdt1mGaNETjCQivJkNaAUAhwMsWq/TsR7uKq7EHOw
         NUAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=oXiJybqn/eZ7DynEzuUDVobdQpXEI5/RjxyRdvw5VnBStOIpmBFs24kYF2mwUXKf52
         o8b/g0nZs9Ls9fDby8dtjfVJ0i9JtKjxFZxB+ie/U1OJ/1wlPSbh8GsowF7kcMi73Cfo
         uqzEj0JXc1xTynor9M5E/JdH0VcHCoLau8vTsWJembHM+28W+oE5gNQa34VCFn0Zkua1
         e7CLWvYDbO5t+TvPtr+VlURdMRlqp5PNhDgaf6fYMIM0IVzS3o9LeXE7xqmJzE1W97vR
         BQcqxRs2US90PnChVB9RCQk6fStQDqo4HzD/e+/7Ze0T/ESBtOxzQiXL5RWapHrv9Nd2
         8l0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=ughPHoJEiHO+EJJnd8qF06PUgFMJMRb/mf1IwrhUD+hw6aqqUJA3zScpdy+CrVbs+u
         Vag+fN6BAZDLRyIZepiuYe6j+Gisj4908FSjw0FWVXrQyAE4PJ04Fdw+a1Nk2qyVFEeZ
         TPqr+WFAF8+7NIhpE3T2XOF8k3vl0DnfW/dGX8Zztz8XpIYwt1loxzTOhhbiKItJjVGk
         xxhQbWZnPVm+nEZ7FsS0ViO0/H27N1WLZG4wI6IRz2q+cKVOnr3eINzZBppJ/Ft+g+9E
         wtCzT8k5N6ssQMkMh8Jj60hfKWlUeAFmDwZIWMpebXhG+w3DCRdn8Pm/nLqFc49VN1IV
         J3LA==
X-Forwarded-Encrypted: i=1; AL+hErGTrOw5WHET6i5mN8Td+ffB1mNRN3yUBYdA1f+oJ3w9EXw8ReXJ2oqm03AaEf1ocTpf+j5au8dhrWY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LY+sSrQ1Ei7kYoHr+qjbyp/jeyfuZbJ5d9tNUifdCBiRwoErI
	Y7MeMMYuzxNA10tBG0Ikyf4x5fxvVjC/K5UCbzsHAHdU+EDZ7XqlgYViKbs+hBrO78olQyeD1Xq
	5b1GfoT8BcxXJEKEt83ne4Bkzx9db1nfUgkRDxYiaFqE=
X-Gm-Gg: AZFdTZcIsu8jxEpWpSMkHSZVGNtBltVpVp0UCnFUJm5SBH0MzdwxoKMAh++8AtAMAAl
	3Xq9xYBoFTMEbku/xMFO0rTW6wcm55wlqNHcp4Lg12zri56NRdcqpOSS8S+OUXsDVq4A6iwRosa
	1jmWfzmSIGNeUH9hTg/gBVlX6k1RlmLpcTLClwziAmV2nnWK8gxJ+HsKWmySjRxJg9a5rIMr+v0
	tfrOxtCzMlIAKpVghZDQvdr3HqeQOdhk677Gf1gwE9NLM9q1ac6FMKC65YAPn3ncVUQJkRgmdvo
	+bERPC9KQskvVGB6FKsvxc7f1mmVQWCr6Vq8L5qsN+hNxe4h87702MtSVtNTk0t06cY6EEaANwF
	CH1RG7/RI7t9iftoRs0e/DJk3Un4VRFIIz7neUP2LalCwFukQjxk1prhH
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
