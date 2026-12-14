Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239838;
	b=5XvnKEuJ/iNkrhxNaKYcLg/xunBx9pRTtoJzujWqcoyQa9Ba6jbGB72VBvsoSSi0nFze
	 rrRFrys23B/Arqs8LZDxyoT0n7khjPR/dlhfqQVwA4M1WlPoiey25uFt3J+jylGDvUWDI
	 ElE+SywKC+La/CtbsbB1CWRdOHWLtSZquK8ML3ZNbOnqywRHmZV80gEaB53T9+sCufdfd
	 hxFNA6uxHZA3tGccsCGxixgXzAaFnj2m+x4LIdZgcATVasrqoDSeLjSPH1Bov5rlkBl/h
	 wU2eV7+MmiffDvAJY5nrIjHbjPmaRAfEfa3AX7PUy/noBCUIGgjJ4Qs/zc2zEeoaSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
	b=muBxwIPkd0CeIeZrKRlYi4SW+LuF3AkXvU5wsHUTQd0KBVhf/ojGi3GheZ/mS6EehkAO
	 whF77hhE1wFunjbHvRuaLKh57t3dGegbJyf6a0ytc+EGDUE6+dGqqfDsABIYN24RIvAp2
	 KiQjRdfHoVNp5J8g7EyCq0ZPIDRWSrRRWnXA89G/Gr9sWjIQ5hzp0gTF0P0VEvGZkDmqw
	 ZBV2dW8YmLgrklPZ6/uuaLMgIAhGwYxReVnEgvWkboj8xx4DxPbG1Po+0eeIXHPk+CsVS
	 ACJQjV459QBc3ntSw+hB2f9rFALTAqc9sCrfiwekIL6MI4YAAwM0zWNEqp/reb93p1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gbLaoDuR;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D0B5606BF54
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 09:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D0B5606BF54
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gbLaoDuR
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so4807342a12.0
        for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 01:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239836; x=1797844636; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
        b=gbLaoDuRkl1C6owJ1CpKkQXHS98Ncl/HNO/pHeZ7GHK6ft5dALxfj2L50RxkO510ED
         Bs438dUTiaXhCYNlAS0C8y/a5bPq/RC5LoM2PC+Vw0uQhcrY2l+qLzgeOHO+ebS916Mn
         v4Rk51smp4hMhdWKgpe+IlJT03qvUJ3XcSmhVH6Ku8LRUun6q03HVNawbNP/cPiKNDUb
         xsHuIw1TaB4GqRZo4DIddV/JkHh4T/Q9NQt12HU2X83TpuiWrLQv5nHI/yPUFmYzT8Di
         qqvgOfFQ3mZ9EcCCTsq1RnQrQS4zvPdExcT3JYxVILnUDfBkzmNXjmt3kqHr2r5kvkWS
         voCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239836; x=1797844636;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8tWSGrA266pncu+835ERi48mMRMw78lcj0ojrcaop8=;
        b=EcKNxBm1J/OPDQBcLoO9ZAyOKgJXIc0l/Q2qSLeYuyIYL3QH1rr1b/ZTNzgTCwvKoa
         V3l+VCpsU2zscV+i9HJT3gnr26tEelf2lz6EF6VavW2JfcFskuougWxmCEa04pVRBMp3
         EicR+4uX8u97HcilAJKA2wJ4HpqOh7/T5DH4wN05lz96UzjeeaqQ+ujN33zDn6nfXI6h
         OsSPaFPwpjlBXo7h/vxxhFWrM0dKXr0y+x0tZQZInbGUpqo2zthcxVbqahWDaHMhDDsD
         OiTMQ6Rtjy/3bCSg+5UMx4GQbAaJUY7sVsYdl9ghhgYeoa2VPxa+mOyhIVo3GSG802mK
         ixzQ==
X-Forwarded-Encrypted: i=1; AL+hErE8plCAQJAgO3jTv3kKwNl+viy0+Xo6G+HqAumgw6AZxoo5VH+vA9UR6oecdTXnZr571qtugCzqkL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjWzy1UuPIAJiSnm9DoWwnAw08NhTWvM4xbMZC4v1eL9kfQ7vr
	h9g36VTrz58kAQ/eIPCXbKejh6hx1+CUPtx1khz34IaGJWJxAOrJygjuc5ZN3bzS/g4=
X-Gm-Gg: AZFdTZeBEMQCWDIENTKNCu/E/jLwc6OP1ck8PKSs3Ur/rLYlQ8asULUXCr5AH17Hxfu
	5LTIDTy+EpslmcEAvGkxUYIx8flxaqrUtBcPN96+Wiwc8tmFiJ6c8jtA4YwkIiz2xfT2mnPZU04
	p948zAS9LtRZ9KJbrtr8LwqrbX9JeDIiFan0cUEGYksJd3XzmUMsNvgiERkjXemrKqo8DRn8t/Y
	iyWs9YDSu6KjDTcnNA6CuCefc2VJoLnTS6giEfMvZD1tmmgPZLdGfjnhR5gBt8pv9d3IyHwAp7p
	cq7d8dFAB4E4+EtH9MWb6ZquENR5n6LCL9kj0pOJMPEjhNuR83GfG/0lk1WRU1XoxZOAXDfkS7u
	IZYJGPi9u/WN6IBqkh2pdtbTW6ZHd+QhyEncOhVderwe8EIjqYHHF3tmzI1qIxe1LF/Lk/MukiW
	57oVf+i9ub6hc2Uh3/TlUmfK0ECG45MvggCOo4hWakazVu64IA0JYI8wgbZ0MQQUXOczgrtR83g
	ChZYqEDTPb9G4/01PnGnOlcqzZ7nTpT6MFIrYcz/feVIbR0vch0XUGu3CTV9tZHilMjB1J5oEoy
	gP+Od3+hJsexvLKOIlkKHkAB5ycbnGvFfztR3oG6r/g=
X-Received: by 2002:a05:6402:2355:b0:6ac:73f8:2e4f with SMTP id 4fb4d7f45d1cf-6c6fa6d0217mr207636a12.29.1797239836453;
        Mon, 14 Dec 2026 01:17:16 -0800 (PST)
Received: from [172.16.0.229] ([159.196.52.54])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm3078964b3a.4.2026.12.14.01.17.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:17:15 -0800 (PST)
Message-ID: <282670c6-5dff-4766-b8bf-fca3b064f0b2@suse.com>
Date: Mon, 14 Dec 2026 19:47:10 +1030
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
Subject: Re: [PATCH v4 1/2] iomap: don't rely on bi_vcnt when copying back
 bounced reads
To: Christoph Hellwig <hch@infradead.org>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <9eb539b16166a7d18f4cf1e4bc282a7fa3deb564.1796980162.git.wqu@suse.com>
 <ax-u1Jj5uPnElfiU@infradead.org>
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
In-Reply-To: <ax-u1Jj5uPnElfiU@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/14 19:24, Christoph Hellwig 写道:
> Looks good:
> 
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> But you forgot to include the iomap maintainer,

Not sure if nowadays maintainers are still happy seeing patches CCed to 
them, especially considering how many LLM generated ones are already 
CCing maintainers.

> and this probably should
> be a separate series / individual patch given that noting in your patch
> 2 relies on it.

Right, the two patches can be merged separately. The btrfs one doesn't 
really rely on it. It's just exposed during development.

Thanks,
Qu
