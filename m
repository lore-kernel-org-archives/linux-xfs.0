Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738933;
	b=Yt68qzKuEP4QszisCfTF27T6BjHVIGsFNrfKNoTh3nsh8eyUeynusdxc4LsFhes6S3eH
	 d+xdOowFxfTr06883bvl3Ih0PR6UTvg5wQ8TzpcLXI557y1VEV8VahGVdUnLljCsJaUgn
	 GUEzRKC/krpHEBoBQkX3yjeiFF+nfF+R8IQVki7DDDzlpy8HuKtARCwww9BLD7U4RRQM+
	 wsJmhALZRGln3Sv7LFgtDdMS/n7upZyb/3HHRWUjplBJYWbeN5LZ0QbpzCr3+yp6wV8Ro
	 ANh+XAVerN4RvfD0fcnZMu2Oc88YZVzpRMfK905S3zq2tAux6SiBUMNHavTAzewx53A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738933;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=32eZ7cPI4xM7sPGiuPVtIcOrT5QVfUY2fECfDCEo1SE=;
	b=QJNrVj/J3vjWOVfjGxiwt0MZjZjc/xTiw/c8fhYx9it4+rvEiL9RheegTiyEiGzwoNxi
	 bH9v37kiFDPl3BX3w0WvpNYIHYUM6ozIciuk/ukJFxUK+ls6DxP6MmTb2rlrpM/l71cQi
	 bmfn491x2LqdjIfvLTdi2TlUdNR/fS9iT+ory93b6CaZUzthZIOYGdRlqzT1PU0E0JcrT
	 fUAXqmpaqG89cwqOQrFcv0RLBnfD9UhOM7y005XzdtaUaeoQ5VvNTtozpoQcxu9EAokLB
	 3AW+JMxBwuRf8ao5pcQF/ypJ7ez0XPrfJ3oKAzd5j0aCNLjJL0Oy2apHUs/SebjIV4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="UTx/rovI";
	arc=none smtp.remote-ip=95.215.58.50
Received: from mta1.migadu.com (out-50.mta1.migadu.com [95.215.58.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4D6606A695
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 14:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4D6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UTx/rovI
X-Envelope-To: linux-xfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lbPugNAYCJeg79e3SgZuEBgIQTJUK1Q8uxIvHg5j8rg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738931; v=1; x=1797343731;
 b=UTx/rovIjLlxsXiJQqBFKEM5kaEC6O74ilDIH+mDO9WJuxiY+He4P3MbxRag3T6RZaCwYjF0
 DWHu/hSV/ZiEQIU2IaZ1zP8I+LysyRF17WMaka5N4EM9TReAdYpOfqc6p4SGa2bvwZauLD7EFls
 qOdr3fT2u2QwHTSxsf+04xdM=
X-Envelope-To: linux-xfs@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id d3e63616636e8e1e;
	Tue, 08 Dec 2026 14:08:51 +0000
X-Mizu-Trace-ID: d3e63616636e8e1e
X-Migadu-Flow: FLOW_OUT
Message-ID: <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
Date: Tue, 8 Dec 2026 14:08:46 +0000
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
To: pdaejun@gmail.com
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org,
 Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
 Pankaj Raghav <pankaj.raghav@linux.dev>, "Darrick J. Wong"
 <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
 <b1fba95d-97c8-44ae-a5be-6d2fba7e7e78@linux.dev>
 <b34aac03-0d43-4ed1-9561-cb6e0e9c582f@linux.dev>
 <20261113025544epcms2p575490538b97c26387515f8b5fc90c321@epcms2p5>
 <20261116073903epcms2p13ca5bac24c591ae487f0b30dc45b87f8@epcms2p1>
 <96330e94-d3c0-447c-aef0-7c56b24e122b@linux.dev>
 <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
 <179660664425.4484.6406670266454183624@gmail.com>
 <cdc337c8-c9d2-4a58-a8bd-641d3ba3c4a9@linux.dev>
 <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 09:19, pdaejun@gmail.com wrote:
> On Mon, Dec 07, 2026 at 07:54:49AM +0000, John Garry wrote:
>> So would that be for atomic writes whose length exceed the max
>> power-of-2 of the the AG size and also less or equal to HW atomic write
>> unit max?
> Yes, only those. In my test that factor was 8 KiB (262142-block AGs)
> and the HW max was 64 KiB. A 64 KiB write in AG 0 went to HW with v2
> and would go to COW with the limit.
> 
> mkfs.xfs 6.16 and later align the AG size to the atomic write max, so
> these writes don't exist there.

ok, I see.

With the check in this patch, we ensure that the write is aligned to the 
disk block to use HW atomics. That deals with atomic write boundaries, right

I think so, as if the write is aligned wrt the fdisk block and we only 
support boundaries which are a power-of-2, then we should never issue a 
HW atomic write which straddles an atomic HW boundary.

Thanks,
John
