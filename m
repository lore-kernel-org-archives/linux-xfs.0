Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387674;
	b=bXhHfGHzxbaNbxP4DGFWR/IhZcip298rIWDlZRodFyZTvf6i4etA52kUEFy7fGMBtBRD
	 L830Axsuv6pFuDJqrShVyCgiMlOEGL4BqaO4/iCzMwVgA7/eVwKVFh9d1+98ym67Zp+Vy
	 rY9zyn9jmcDEoSJAgHtaqqJUhD3YWMgMoXcN4FVFMsYuvdtWGXMlkE/R7u7CLpJgxXgmZ
	 CdRW93KSdGLXdcXfVLqEseRjIxhz5NEDzvAnsEcvtsWN5WkbVJ1UuctZdaUZ9BevGB3yI
	 5ub0lu/7zCPA+wuPzxZPSnv/WSlfiX0rRUB7VEjijSt+xISLi1quGj0mQxCgFHMbaCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
	b=aG4pJ4PR1xUqC0cqmwnhAKxVtoRbHlKdwrASnaqrzuJJF5spuSxMBlw0UE5SCI6C3lKT
	 M3NhPTqkrLXWuQQBtP/UGckZK+0I1RgJumYF8lZOoUiruKkhL6SQ/gv2/vzaLBV1u2D1+
	 T3uvj/UgX64Y59Hya227E6OALwsFBLdFOmjzY0yl34EVNImQHXw2Iwdq/NUhCe9yfwdl3
	 w/xotZ5DKXWwAwJ64Op1wAwDB09LiGAAAFmsgdFIVHc5wyUHIU2sSnjrNf82hc+Up7cBg
	 W+o9USgEhF17qITjd6D8gba72hImqNe3S8o/zuu0nT1GH0kdNp6A/7YxWJdcy2eaMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4hJGdXJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FFF606A31F
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4hJGdXJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so1091673f8f.3
        for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 18:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387672; x=1797992472; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
        b=b4hJGdXJ5F5IaGMkmU4H9jtDAPNCrinWtNeFpUYj94D2vkSxjguDKRLFubZZdj36rs
         6IoRf8YEVgnSPzzGwGVwU+0mP4teeOtzRE6Gssf86poqYSlaJS5Keq7EdIHow3GbPpcl
         HM8IUgPJF7w7viCt0hrZFH3/i0dU+lAzArqZcyZHciu6pwyaa6gt6CfBZlke8f40p4Ri
         FU2yNoT/cV6k5CMUgtpH9cayL9i7Mt80WviHHkj2WKuogpBi7LT97xJVpnaK/c0HGZs4
         JvXpRNo4Z4vE68pWT7sR+iBGBKx4cM7IWLaKgDxk5YS2vnH/QmGq3EfpJCS3EKJ/hCXZ
         Wdnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387672; x=1797992472;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro/iBizD97k/6BibfDcYEvgVJJGwMk0cG9foYnuh52M=;
        b=1mPnFyXbe3WmDruoH6lQyiMbvkJD8eN1vKeTLQGg0n860IrP6EYuvA8ydgzoDELJI/
         NeaUbC/CMC8w+TAPVspkcsv22mRqq01etVepXd8k1m+vcQo2XGCnISG+nKCDPOQlsxNI
         xpi9gFO/Pj6Sy0W5sPki+Tj7mDk/RnJp6sKOSv6ghsbn6YNrJ/KdOAR3IvCMKqDrdGDl
         iNkBDgGPYNZwP4Uu+5OXX5dzNxqa5sldsTeNiGTJMiXb1TbPL7eSFqNN3GBB6AMZ96+k
         yt+yQym3P5RPgKkTmrG08hqDnYv+Vnp60t+EPBBp4odBb9LY/U+wqCuo09eozsId4jFQ
         m7nQ==
X-Forwarded-Encrypted: i=1; AL+hErF64keU/fNncJ68N/Majbln2RnFU1AcOnkQgXRTuYleZG50h2TZLwBR1g0RrCdRbyjJqzu4Bkm4v5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO5rGq452vtUGtwasLVK+bVwivzHSeGrF32+lN4Picm5gdzK2c
	evqTOnP3/YZuqQIZcLaBUW1YqGkKOm3Vuit/3LWN4qxP2LHXNL6Vqkdo
X-Gm-Gg: AZFdTZcTlN9KWmV9LktradMLCOM9guOHWZKnPL0jEYu16b/7Xet0Ryy8JiyyLw7/ss4
	deLpeH00AuQrrYg6bbD97myWrNzeCiTR61H1aSKMyzCfRFvlGP3gbxs3eoMQMbzUNyf1T6j2H/t
	2nj5EDT3RISO62rMFknYt6Q4EEsnrrRiUls/7+VyjQfYfg8LHMEq6uXSOhXwDHSc0qqgKv26cD+
	IQSTBPDn0D1rxCVu47XPveybJ/S9rxUx6T1lRfoORO43TF4J7eytQc06NfVxsnTCpLtv9P33ekj
	V3xPE6XcsjZj7ljuYuBJf6bS0IB3z5v7jdyNO9HGZNCPvQ7xLPeC66jC2bJjSO4ySWaqAl0vakz
	qtQ7lXL1iXEUbSXz08K+rdH4BOCIBjLGSrRycLPWnY6EJ2DzwQjrCwZW63daxibw2a3hCXIO0Gn
	cyf0fjfjkrEc6aKxNoDZIGobSY5kSO/6d1o7NNXE8yQtsGRWD/lNwOUi5YJadu5j3id8npsOwX+
	N80qmAuteD7J8xGPa5Z5efF4MJQqzxXXb+tSp2QwcGgd3F43rNH/Jkr3Sd8SeXyJ0apu1wBUZYV
	kU3rz/X4zuv/6vTjN/HXA8tg4/OWibZRm9M6NRJKwU9UzqsXX7uNhGkc1L89Uk3w6zyde09ToOm
	8ckUMHsgDyb4KD3siDMFchvQvr/dp4bYHYu00bVPGrCt56/SIaoFTGBFeb/F9WrCI/afv+I5y2b
	7jC5mXu3e+Y20=
X-Received: by 2002:a05:6000:26c9:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4ea7f856b96mr1092150f8f.55.1797387672294;
        Tue, 15 Dec 2026 18:21:12 -0800 (PST)
Received: from ?IPV6:2003:104:8f02:9100:90c7:d3cd:99f0:854f? (p200301048f02910090c7d3cd99f0854f.dip0.t-ipconnect.de. [2003:104:8f02:9100:90c7:d3cd:99f0:854f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea554761dbsm2267474f8f.0.2026.12.15.18.21.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 18:21:11 -0800 (PST)
Message-ID: <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
Date: Wed, 16 Dec 2026 03:21:11 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: "Saverio M." <saverio.pub2@gmail.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
Content-Language: en-US
In-Reply-To: <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 19:45:08 +1030, Qu Wenruo wrote:
> A false csum mismatch does not only output warnings, but also increases
> the device read error counter, which is persistent thus should be avoided.

Hi, thanks for pointing me to this patch :)

On Btrfs RAID1, I found that the same race can cause read repair to
write bad data back to a previously good mirror.

On a 7.3.9 build, I ran 20,000 pairs of O_DIRECT reads into separate
buffers without a single checksum failure. I then ran concurrent reads
that shared a destination page. When I repeated the original test with
separate buffers, Btrfs detected and repaired bad copies. Every block
still had at least one good copy.

I included the reproducer and console log in my report [1].

Regards,
Saverio M.

[1] 
https://lore.kernel.org/linux-btrfs/e8c6bb47-b218-4f8e-a7c3-ab0df4df5e99@gmail.com/
