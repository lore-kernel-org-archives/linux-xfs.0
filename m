Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772198;
	b=np2rGA5pkOhJqHAyNWKD+B547o7ilYeUeA89oPjrT0Zs3GGWSRIJC2btIG3+F2sC3KaJ
	 8C+q3FKnX/3Q8ipwIXlW/wKJpDYUP0qji8/eEDvtE+9Zxg695dAJspBCPkDKBlOtLsS86
	 5Wjmjctm+tqyenCgELAnenYWTmdYPvpc8DAAV+NM/plVSgZA9Z2YkgE3EFBa3MfH8Y9++
	 RwxbFDLl9TfJHZwz1AR87jz5r3JVniiIMR55GfA5rhOVedCLZ+6isF6tD1lYlvVIull9/
	 CJIBhqAzcUwMrFqxgVb65a159+gkSLJWunpEKxOhjI78DxbK+wzSlQzANCs/Cqs/8jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
	b=tnK+5yzTxKsbjPlLWKIJRArAtXAcdiZfCRiKNbq0BZHVQsEDR0siQBhru574s1NNksp0
	 WnzD2DxD+N26UhDCDvwEEI7R8vB3Kcf0peyrc3X/H9KGWquAcSZkw4RA1zAppp8csUGrB
	 cG7+p34sMCygqtuHA4zFQ5YkSYOZDJP2Yb+sbacTR4de2ow2IUpfXhZbLOamV7oPzW51k
	 GoC/CTdNcoQT5UsXqtna0NSg5GdA6cvPTtALzXicWFrjAkfu+opswaRPzMBwV2N1Y8+wD
	 U85sdY7hoZnwCjg92P8QG4O83LrhJpP4FAwXTkzU5rvW0kXiefqqWR04B9Q8RACvonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OdGp3prA;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA55A606A68B
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 23:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA55A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OdGp3prA
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so2423626a12.1
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 15:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796772196; x=1797376996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
        b=OdGp3prAFuWsGFBa8puRjtGN2JqJ/80EQ3CVlUUFYuahS+7/CNjld5nCDruny0eQwV
         /Sv9pJKYk04Bcz9VAgUElhrtOe28GsSnA6PVJSpW2RziPwxFxbBTsK68x6NsH+4fQQ8q
         urh1HoOhH3J3KPQc2HD4bneKv21iFWclsbeINzLQSuQRgRNu3xK5E+HUvNd/zxQhOVMK
         ZjJEz2QeiVsmG8UKNgEDHgEJRqwoXebb2q9x46T1bQ0D/l5z4tFTHE8TiTqUQHXzYR3u
         DiF2egj9hQDDCZFoKtbKtYTsMpi0bFhUc0PKXviqj/Az6lj7XCiiLBPqRjX2IqBjPGmQ
         MsyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772196; x=1797376996;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:to:from:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJmhDwRmNWOvQKLzLsFQBl0dsvPdSbAozJuySWtYvqA=;
        b=ByDolnip5OEUQznk8n7rvXp+PZamCDHRYoGx/5ndG1wHg2pujMtiskxFXjs1c66z0k
         fkAYU0toh8czEG756+k3eTwC/PVdKNpybrjwblZHV3UVvHqdRSVXUpwaREniUSKDx0VV
         H0yTzePU6zUOkV/Zebq8K24BaNHEqlhYKQ4uwk95xNphczyGFcuS4NbKcp56tGQ7YfKg
         HijISeOJiXXzcUgkAiE4U5NvZDUb842iJlZghyMpRUp2K1Zc6cwgTeDQwIzVE+uuXdqC
         mN4lFiwZQrFcrqmRN9mKf1IjhrdZk0JWjvSKwAy9NK62y38AZFTLDFeEYRWMIoOmJP1Y
         +Dhg==
X-Forwarded-Encrypted: i=1; AL+hErHjJA2xXH3SBUacR6jHzIbn+92ztw1kG3z4GLF8UwCmvTE2k5VPkWSbn0V3sI0+QZPh3SMNl45teQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Xr5EydYC9FvBnTlfKHQBJmZIC/7Ftu0jWjV5kGiNiM4rhQxrc
	EBJgdPEmFmsVqkbn7kgqqJRsGHw6s7GhHpeT2DSErs6MfFKYiFsQ42xWaxHaxBokv6I=
X-Gm-Gg: AZFdTZcJbUYB7ClMJgm/9IyUgWLkSbPLHfIMcj47WSB4HXsAbT4qKLT7q+bQzfknITA
	g7Q+nFiysd42yV+PxnY3wt4SUTzq9YpyKtnMdaa4DhFahYislBp+Xgzyn1K3TEKlhiZk+Hj4PW4
	Rj3pTjNxs1+dSsrNEs4yDO+B+GpwIuJWwnNjZyDLuxwEdAiMAP1ErGi42k+zTtDSOqFUJwnpz6Z
	Q0P1TRTVVhPvqcNZxc0wf5fVcvBdX6ZNoELxyNQQqDVLilPQ+NsYRZss/Ua1A4ckG2bOZV+IOgX
	9/V67qsTa8ltXK1fy2OfvPJ4r5snkBmyaIObrf0IJ0aeawNL60NFP1fpDhs/LMzuvRealRZmH/g
	xzZCfeytorwTfiCL1GDLZAkORaCvHpRsLQ7AI+zbYY189On9PJnxIzWH/jZk1E6x0eGgIyy532U
	BaLFg5f8riEF4pAytK3FnMbEs73yLMmQVenreol3992ID3WXMi9geKVSfJ0EVHdGtv1sCH2/e07
	WUibyWUca+o0X6V2a/t35IAcJLsvPxeL83kJJAURUEDfdlVwNpNQOWQnGx+4PcZYr1DXGHiz7qN
	KSNfOMhBewPAfui6pFrI
X-Received: by 2002:a17:906:d54a:b0:c25:5159:6a25 with SMTP id a640c23a62f3a-c5576f7b4acmr320085066b.6.1796772196001;
        Tue, 08 Dec 2026 15:23:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm258254a91.3.2026.12.08.15.23.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:23:15 -0800 (PST)
Message-ID: <1a79d045-41e1-4e52-9151-f5e793d39d20@suse.com>
Date: Wed, 9 Dec 2026 09:53:10 +1030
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
Subject: Re: [PATCH v2 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796766946.git.wqu@suse.com>
 <f6ee4c839b499a55b74425ab554b775b3386e4fc.1796766946.git.wqu@suse.com>
Content-Language: en-US
Autocrypt: addr=wqu@suse.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNGFF1IFdlbnJ1byA8d3F1QHN1c2UuY29tPsLAlAQTAQgAPgIbAwULCQgHAgYVCAkKCwIE
 FgIDAQIeAQIXgBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ujyBQkUpLw5AAoJEMI9kfOh
 Jf6o8OIH/0mqW+TQM4m2x3hCsnK+oB4yJH1qnGvIhFF/Lhs48wI02sGh6/4aA0hkCDfd9LHQ
 +ci4FUepZ9y4VS01+oIExbg/8ytzGYTzLtb44jK2GBOBVSJkMiha6jp22XFt7WUkT/tvbreu
 WWdGsaJIRQaZChy7xsMI8lqQ2WdmluZJ4LT0wD3l/l6QU1ZseMGySebdY9sVOQEOJNV7Qj92
 /KOAFNmeZshV/qDI8Iw1RTs6TvLqCcqmlZLCmJkYSVhT1RonWRren8xIRcFEgMe004IDnt7V
 qdQhk/nhTS9x9MBAhMRl0TTE1VKDLvVALsud3iZLrmmtYvwPApzGJk052f0m28vOwE0EWdWB
 rwEIAKpT62HgSzL9zwGe+WIUCMB+nOEjXAfvoUPUwk+YCEDcOdfkkM5FyBoJs8TCEuPXGXBO
 Cl5P5B8OYYnkHkGWutAVlUTV8KESOIm/KJIA7jJA+Ss9VhMjtePfgWexw+P8itFRSRrrwyUf
 E+0WcAevblUi45LjWWZgpg3A80tHP0iToOZ5MbdYk7YFBE29cDSleskfV80ZKxFv6koQocq0
 vXzTfHvXNDELAuH7Ms/WJcdUzmPyBf3Oq6mKBBH8J6XZc9LjjNZwNbyvsHSrV5bgmu/THX2n
 g/3be+iqf6OggCiy3I1NSMJ5KtR0q2H2Nx2Vqb1fYPOID8McMV9Ll6rh8S8AEQEAAcLAfAQY
 AQgAJgIbDBYhBC3fcuWlpVuonapC4cI9kfOhJf6oBQJq3ukKBQkUzDspAAoJEMI9kfOhJf6o
 SNsH/1ysUWOKmzY0rGS3ZdS61QgqMGhSWD/EJ4UiPw+xO4l4+GtX0fOAqxqsmBKqje3vyhBa
 Z5o/1Y+gNiN+E6RBcSz4b1TAd78sQ2bvT5DWOvBjeeVxHdiuQMIn4S8xk5ZpySBw5ifjoiuL
 0M33UVtJOzM8yfAeL+d/Rp4leJw72SutjkLyZTG/gJIp4pJGD/kFHn24OLL0IxEcO0gOekNZ
 os5e1R6jAJ2ILk7+MDnvU8wXHcCiVzuDhJLI1tih1uUIE50muHQJWbYuVBbdJeu8WlIDDssx
 UOCxLylNG3gDXV5MhLubPTOpp9OiFc/XC37nvkgEcrlmlOFBv4/NJCbECpo=
In-Reply-To: <f6ee4c839b499a55b74425ab554b775b3386e4fc.1796766946.git.wqu@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/9 08:49, Qu Wenruo 写道:
[...]
> @@ -541,6 +547,14 @@ static int btrfs_dio_iomap_begin(struct inode *inode, loff_t start,
>   		goto unlock_err;
>   	}
>   
> +	/* Bounce buffer allocation can block, only needed if we really read from disk. */
> +	if (!write && (flags & IOMAP_NOWAIT) && need_read_bounce(BTRFS_I(inode)) &&
> +	    em->disk_bytenr != EXTENT_MAP_HOLE && !(em->flags & EXTENT_FLAG_PREALLOC)) {
> +		btrfs_free_extent_map(em);
> +		ret = -EAGAIN;
> +		goto unlock_err;
> +	}

Sashiko is being unreasonable recently. It previously rejects the early 
check, mentioning hole/preallocate reads should not be rejected.

Now with the new check it complains about this check is too costly.

What the heck is going on?

For now I'm ignoring this review comment, and I still believe this is 
slightly better than even rejecting hole/prealloc reads.
