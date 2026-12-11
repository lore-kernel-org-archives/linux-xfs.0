Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977274;
	b=QwYrQcW+Ppqzry4xBgZ4us3AykrxFYcN+Q7zpCTrV4Tk/Us4UD2G4IrYeomy/1o3z+c7
	 /nVDa9HixHreM7IkAgN4tooRkwdQ6QytnpUQWW1w5a4Au5RNETOZ7pCJ6P81I2lL0IW96
	 Ra8cCsgejQ1egShyti/XTtQy0pSRNsWN8DW5xAH5KK5uONMcMBZ3m5l3TKb86bNAfIXR9
	 CsOzHI8tgAHt2k6EwRV9TKhveFChTWKSziWvu3iUqBhTa00fUf68apicpza2wtJIA/A9A
	 EKhegBnd140ctecbvs1BM7E3j6lVre91ljmZqD0Z95lcu/Idd6lQJyRKPJLrSaAr9Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
	b=0pMac4Ev+/QO63WgPRY1kkHlJqRtP+I1CN+qANk72cBt6oJpfvZiXzxWGXUfrJ4r2uV3
	 rnMwpehaWtfl5p47+pLEzV4606mkt0wC9AkJRzkdvhwGEV6D8Frla5jFcLKB9BQElIOj2
	 rJG4q5HXDFvKhYKaSoehcjVVoetbuDvitRXPbcu5LYWH6+HZD9OZgoWY9cKI8oYgCgPpw
	 E83nHvtRfGO5gyK37RrNQf5aB833LeGaROydDy59bUR704yABv52h80NGR5hbSJsmbV5h
	 Az4hFi08MXw3Osb/LSqkmhLvIq8l1X0UCRaY09uLIeq21eqYjwY5buHGI+IGc6j/2AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B85NdbS1;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8412B606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 08:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8412B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=B85NdbS1
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso757703a12.2
        for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 00:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796977273; x=1797582073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
        b=B85NdbS13c/91f+1ZiS6C9pgQkFD0cWQ1iHJ2IDOUj5iXKNZZThoRQOnK19c8hjIPd
         y4M92zWFT4BwRvqVBkGJotxXoea5exKVsGQ2GerbKR6PcZOdo6PNVJsyK1rRY3Qhhd4X
         iZ2EZz8GZ5PAszWbVISNlRDupqcZJCCZQfNFlJJYqUgGNaBcUi/R7y52KomoKC2au2qW
         YeWPRlicph30IQMNibnEzxAhqHGU0kumku0/D+DR6sczMakbXNbKgREofHY6jD0Or5sE
         bq0lKAOZBgm1GL9RfGYoNuxzSP5uNFxmSLVOhNsm58IKqJQGjh8yr0OqmDU7Ny0GoV8Z
         i7eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977273; x=1797582073;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=giskj8uhnzb3mmuxLkXmud/hzdqhZbs1EPW9ZpXLjQ4=;
        b=aKgbEx4szyGE26/AcrDZ0EPLfR4lpK3LmZffZz4scorzFy52Bzc3J1V6KtyBhCdult
         +8qrVVUFBHloJ2qpZlv2AR/tPwnF0ceVLrnvDrUPlYKZE3Gxc8FRiOK2YuSRHFmRVwR7
         LthR+DtvwW3CPrYXGRI3O6NuWJeH1nL/z9LS2JyZfHgRXRx2rWSVvTfAQfJJyPL+nNPg
         yIUqOdlPDhzJgvFNZs/UMDMw7m0U0wC7Z4RSnnp4Bg0hnsoIp2UZGs111bCG46rqrUv5
         trgGvwP+XiAnQgYpNxBmTfaaIN9zW16Gc3dxM4aKbzifl2uF+N+RbujhWqKjqte6znGN
         bmPw==
X-Forwarded-Encrypted: i=1; AL+hErEYO3wyhlSBFCmiT+rVL+SsmIt22cqcPGagkt+i5iBZqBurfVA6l3TnX+HSRHGys3FXK0nAVxOpIkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZS0Yb0wBclljIK3oHLmvxUzsGCRAGWPXQotjaDW8RnT1n2o98
	IRGfcjz71dxlNNeH8N8c2eP8mH3ZwfMaqW9SHJmeVVbeX38dRE0qNgpqlKyXK6yCnO4=
X-Gm-Gg: AZFdTZcjFkzz6ukWHyOB4CzNZkPHVFAyfpRUQY8IxHfTPU8x1l3FjHFa3pUR0CTtnUX
	MiI4hmPBlhgcH7nR8vk8MEGF9m50UEFFT0hI6bpqKlT95MUb1oUrCPSPJYthrfQA6pgBe5KICcd
	jzbLo+WyMrW3Yh6jcohFx/eeA4zxfv5V1sISwovsye8j15krJ/56atJ3KtBLnh/rYl14wAsXzfq
	vAHHt6MoSMdAU7KFeiJOzj9yD76BKBfgIBfkBSWfaxwP2RTkVKZPBd1MaYdj0R7nWn/1T8DHpqf
	peR0tUw4jZgd6LIFk4u550uKGLyrfmbc2dWuh00r18uLpUUnx6LzFIRMmBvykJ0y6vHf83Fcd4M
	ldFmRhs2CcFCI0bdoYoBeGrF+23Pdbia6SBqoidhG69dQnB9xO/6Ugv43QqIvbsAkpQgOm2IoKK
	CVvewxedXDvKlMAyhN+Q5FwkkWArX8F16tp2B6fztz34ZGXDb9uBwWHSLgsxQIb663nSR1AlJ+J
	08mUDWAr5RyYsxzt5+TjQ8hC8I2hKCnuTeIKuSvr/T/lv3HQ33c2whBCJeKE+o7SPwTA1mkq5Vt
	Bq69cDXhfcChhSNclz7IMi3nLR7VVYFj4BWKd8Q/sI4=
X-Received: by 2002:a17:907:7917:b0:c52:4ce6:5e58 with SMTP id a640c23a62f3a-c55d120a3f6mr113830966b.38.1796977272655;
        Fri, 11 Dec 2026 00:21:12 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f781d5sm1167198b3a.28.2026.12.11.00.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:11 -0800 (PST)
Message-ID: <01b06e75-6091-49bb-8033-ce5193b4336d@suse.com>
Date: Fri, 11 Dec 2026 18:51:04 +1030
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
Subject: Re: [PATCH v3 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796772463.git.wqu@suse.com>
 <ac77b66a63b26aa60f72ae19f6be463bc5a8c7fb.1796772463.git.wqu@suse.com>
 <axuvXblif-Fyx5-p@infradead.org>
 <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
 <axuxDX4gIIGV7qpI@infradead.org>
Content-Language: en-US
From: Qu Wenruo <wqu@suse.com>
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
In-Reply-To: <axuxDX4gIIGV7qpI@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 18:45, Christoph Hellwig 写道:
> On Fri, Dec 11, 2026 at 06:41:42PM +1030, Qu Wenruo wrote:
>>
>>
>> 在 2026/12/11 18:37, Christoph Hellwig 写道:
>>> On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
>>>> - Always bounce direct reads for inodes with data csum
>>>>     Unlike the XFS lazy bounce, we can not afford a false alert to
>>>>     persistently increase the error counter.
>>>
>>> So don't increment those counters or print the messages if you know
>>> this is an unbounce read?
>>
>> That includes the buffered read.
> 
> I mean a speculatively unbounce read.  Easy enough to flag.

That can also make the performance unexpected. E.g. the extra retry will 
definitely half the performance randomly.
And this is not that uncommon for running Windows VMs.

We're already paying the tax at write time, I see no strong reason not 
to pay the same tax at read.

Yeah, try to unbounce the read first is not a bad idea, but only less 
than 10% perf drop, I'd call it acceptable.


And this is all done inside btrfs this time. Unless there are some 
planned changes to iomap's read bounce part, I think both iomap and 
btrfs sides can be happy.

Thanks,
Qu
