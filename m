Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976710;
	b=EkbgbcNDp4XNWK4jJGaddpcNkVoCRH//oMeIJcc7WN88PWDRTQ4QlIOBJqNRHRA0Bu+y
	 3jeNXCLwGZFhCe2FA6+hQKw0bOIR9qSzKkEPaUML0z+i8+Z5PY73QC0+u1ZYi/tvDtvA0
	 pgUt+C42V3ZAw/Tl4RTLJC+S4/2Hy13wqVRqdtJwRDATsGogyU6iwSnLPorO/QI/k5e56
	 +tFHobyADv1HASeRSUfQE6eudEyAUUuMsdjeOuRJgq4HbUF5CUYq3SUHA/yh2IXVfZY5G
	 98UhGV/+d5SMUHUUAYXzwNYJLhQW7godlwgOHKDSqf3tJ8neY/RJNdO20vnW9tY7uwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
	b=HNfjU8bixaj0r+CHF06lfSpVIl/WWytrbXIL7kriKVWW46XgjXPVnd0DSHYUqAVtozna
	 QytKVPoEO9xKPlSgoRCneOIjs0UMhrpIOxmNbKjlOVBXmRw75Fwhwv3XD6iyUu9RLbn6e
	 MNyqgKKmcjf3ccS7LRO/bj+uRREVfca8qXrG7ksH8bVc3lQ8rRmwDguNvbey4QJNoDEZr
	 8bBK5kqBZcFUn8XaACJCjJfgZN6q10ANds/nKlbJHUCd8g1ZuXTAOxG1DqVBgF5PKtZ1V
	 OhCzAsAbRVA4pA7VqKo4eHi20YZUMVTmjjC2vHmjXeslgnMLYJ737Fo8gr9rdXUJhgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NjEBTsq0;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AB4606A31D
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 08:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NjEBTsq0
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5587af3de8so67847466b.2
        for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 00:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796976708; x=1797581508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
        b=NjEBTsq0hYoVU6z6pxIYbymBZreZM6BQoqszb0fqSsHzpuNDt8GS7YAmYTEo2m7OeC
         0Agitbq9PfchjoCPOv5LBleqC2Fq7JuxpPK4sfQJDZYwwpovJNnrfEFZpG/JLTTtNomn
         LmkrPpha4u1A4sAaZlXD+7aYRnYpDV6X4VgVPwF52kE4v0gOKpWHv7VIOvSVaLUmOpwA
         Vr/EoxD9W9izV2kiZwpsMrFJaj9Apb67Krg0/7DpWGsrBcFo/yvCSc66rJ3aRK6K+YdR
         ZmMekxaZQBPxnDCIXwZQlMHg/48Hm2YdeeaJElBEa7UnTj0JPyof0ethI1m+en00yPzF
         +cDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976708; x=1797581508;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ct6ajNJ3CkYmxaiSHv9DqgEfV5a+bayAYDiqNcfjWQE=;
        b=ixITVr7NbxinuVXxWKUcdKDogZ0Os8aBTLL59D5HkTBnU7h6TPm+wwujWsbBs54szC
         YtUNaZl4kAtHJuMA8c9lFLtXgxj/YdcbSt1HPCG2qgRnrQbK4hno/PYL1ztl7pNUz21R
         zaSYvQghMnkkFZPZ34ta607VUxYAgE9tuyd/9eSQrTIdcgnh3cRIi+aF7aTGRSRz7+z3
         0P8GVQ9Gm18MizgehE7LWXcazXkELWWZ5Qdso+0p0pLeB7G4n6UmKqetRDUkGklm4oGJ
         3l4gCNRQkFWWGJbo+7lmD6yb9JNbjXsX/bgGNPMpHtl7fmpBCebiaEHYSR3JcNP8l0oY
         9jZw==
X-Forwarded-Encrypted: i=1; AL+hErFQUjQK8kAgVemJ++lzNtVQxNAAkenM9y8bUyxLM7ABfkiBByZeSPDl8/hterWVDeSbEpY/4hmVedU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZSoj4XGCLersGCzVFoz5NuLgE3uuiTIUEFqp+9nJi0XOXft3O
	U7cmeoeMACdF8rstrNf9DQaplR1S1Oq+KLsG5x3alYL32OmfDiJGV/KLFjc3HHCHvFo=
X-Gm-Gg: AZFdTZd8XcbYH1vuXzHLA+uKkmxDtsnJ0vkGp2t3bfb7ORcMPwrQyPgLzi1fPbQ51q9
	eRvfLl0ROccQBWKmcqXYojk9JcqtepjXpPoGZ7NviQbYByM/DXgbnGv05rcvYshE4+Sp9ouKgb1
	96QsSU2WljctYCvE2+YTB3s7OYUf1e9CcjAkDYwmXEp4IafRtVAWKaHhLy4eQSLI8twcCWHwGDk
	PY0XrR3I1+NJ7vU4i0/zoMFE+33nzEtkRi+Bm48xbWhH2TUCvCxJfyFbgAA/17dsKATHHaSe9lp
	bJ/9o2JqYX2LToQSGwiLcwqIlZNU2Dot92MtlgWgOzX4mtu8iBcWqsuamdhiRCtmohd802fwipv
	cfZvOBVM4u+EzAeOXl4tNPKxl/BAn6/G9ocw/GB3tImDjeqY80Q3Y5MQqn1AHKr4zgQSeBO0o1S
	Jdq9Ul2z5UpYz+u4PvUZOluXxxYN/kCTzYxRsod2HrXjh65Q++Pw91gPfK9gW/ol+6Fa05nJcYd
	oUyO5SVgPM5/cTRB23VpY9ynBu3NBXrgR8hSsGV52AgpwvG+AUzUF/MlrdRdhibSTEi+/thqaRC
	03cmppy+SWrfsQvS5ccD3A==
X-Received: by 2002:a17:907:844:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c55d119f60cmr105457366b.36.1796976708467;
        Fri, 11 Dec 2026 00:11:48 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25501d9sm1153191b3a.40.2026.12.11.00.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:11:47 -0800 (PST)
Message-ID: <a7acf7e3-88c0-4a22-88c0-408b7e7ff877@suse.com>
Date: Fri, 11 Dec 2026 18:41:42 +1030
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
In-Reply-To: <axuvXblif-Fyx5-p@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/11 18:37, Christoph Hellwig 写道:
> On Wed, Dec 09, 2026 at 10:01:53AM +1030, Qu Wenruo wrote:
>> - Always bounce direct reads for inodes with data csum
>>    Unlike the XFS lazy bounce, we can not afford a false alert to
>>    persistently increase the error counter.
> 
> So don't increment those counters or print the messages if you know
> this is an unbounce read?

That includes the buffered read.

I don't want to make the simple data checksum to be unnecessarily 
complex, especially the performance penalty is acceptable to me.

Thanks,
Qu
