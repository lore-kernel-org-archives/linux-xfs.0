Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919340;
	b=huaH6SKfMHkMzwJsrs5ncl5Jylo6+tgGt0/wXPnvzWa1B+xGeo88MPKEXx8EN1EyO0iN
	 AwUt8tWruFK4pw+4IKYxI0nw2iB0YezNmR17Tmetpo1HdqAulPn0beRl1Mhl+LlaVGJLG
	 N37TipfAXTq5GXh0an2fh4USRfvuCg5HG9BzrbJEQ0LHtuzidzPXjEd5S0q5f/tQhTIqq
	 +mxciDkWxRn2bLJj83F0p8DjMR9K6Xn7S6HQsK7Iy98DLEVKvA0AXJ3V7GgyN/gbWiVQ8
	 bUxwyzogqf4ZZCCFqDNnv50y2toWtUOecMJu+OKRy3EXxcZrGMgh76XrTM/+YuF0pjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919340;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=R0VqddX36tW3Z38NayVTQJVm1bAkNUvPQ+ghCqtDPBI=;
	b=bBmxfihwbqAsp0C4A+fxmYcC7tM++xzAMKIZtkvvwNGq7x6yM4m4U+vDPwPE+ckWPA7u
	 Q8q+tRrp538koKw01kV7AChkm43IuDwtggdgUKCfaBgWUAbleI8SY8bbr3ybKy1LU3c/0
	 ciy9Bk2zsEzVD4zu8WD0tOhZIiwY2zHQ95NzSfeGVDs3vempaTf4Unr38g6jzyYJsGdFl
	 sVoXBj4nWsfWpmEAph7VSP7F2KBXdlxpI8WZtWtoAExSydb1h7Ajq21I/fSGkmxPXFSuK
	 S/4V83TXk5dY3m74xTv0jPq/Rq0Snhf4dHP/usH6Ht03GB+XGEPmci/5xVr9fXhTFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcwfBPZ4;
	arc=none smtp.remote-ip=95.215.58.185
Received: from mta1.migadu.com (out-185.mta1.migadu.com [95.215.58.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82078606A325
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82078606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcwfBPZ4
X-Envelope-To: linux-xfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rPZJMcvGK/depT4V+hxZNmPSugb/pcLQAzwza/3xh24=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796919337; v=1; x=1797524137;
 b=rcwfBPZ4WyT1S0VtTVj8LnHEOEeWlNm3uocG/VBys7H1w5QFMKGujP44h8sgJFGB/4Pvy1wU
 OurReztvBGaNOfk904WaQ12Pd39gSVaoFo5msjAfeNUOalXTD8mA7DPU63HWz5SCC1reZs1Ri6G
 5oPTfWUw6CNFFQ7bj+A8uvPU=
X-Envelope-To: linux-xfs@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 13a50f52a9c08ec4;
	Thu, 10 Dec 2026 16:15:36 +0000
X-Mizu-Trace-ID: 13a50f52a9c08ec4
X-Migadu-Flow: FLOW_OUT
Message-ID: <9d9cb421-68b0-4e8d-b438-39c504533b27@linux.dev>
Date: Thu, 10 Dec 2026 16:15:35 +0000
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
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
To: Daejun Park <pdaejun@gmail.com>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org,
 Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
 Pankaj Raghav <pankaj.raghav@linux.dev>, "Darrick J. Wong"
 <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
References: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com>
 <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
 <20261209020250.7-1-pdaejun@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261209020250.7-1-pdaejun@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 02:02, Daejun Park wrote:
> On Tue, Dec 08, 2026 at 02:08:46PM +0000, John Garry wrote:
>> I think so, as if the write is aligned wrt the fdisk block and we only
>> support boundaries which are a power-of-2, then we should never issue a
>> HW atomic write which straddles an atomic HW boundary.
> Yes, that matches my understanding too. As far as I can see,
> blk_validate_atomic_write_limits() also requires the boundary to be at
> least the HW atomic write max,

Yes, it would never make sense to have a boundary smaller than awu max.

> so an aligned write should not cross it.


I am still not terribly excited about this change, as my idea was always 
that we would align the max HW atomic to the AG size.

Anyway, FWIW:

Reviewed-by: John Garry <john.garry@linux.dev>

