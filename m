Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453293;
	b=1/yiV2f0wpEgr9T0Apf/VCd4fRbeCvD72HUsCO+N+P3ceeQBCYXt9bkUhlCIduQblvPI
	 GZ/BizF7XceFTfUdeavGwpcuEDqxKSx3iFC5yIUIBX4am9P/QhbPDg2iuSBaPthEBL+KE
	 f5HCLvjsKhSsWwaXNjmo+Kj1roL/OUhDviRg966YNAXAnOaToKxo+d8CdFBNXNiwYnOrN
	 M9FZvKG7dPvluLLUwDCx/M1F9+9z2fEDwyMyk1rFaHy7CTKumHY9wAF7p6dz878oHHwxS
	 Q0zHLZSkirxK5+hExCEOefLG988RIYF0TkBtlTJBYnLGScvFizjjBMPFbqUAa/cPq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453293;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=SZE2QQh9DPd044epMhWcp5GK09jH/WTZ/FglmMEQ5s8=;
	b=kEEFZMcl9v8pH/yv5VEHMJaiqaZKrMRwqOnzf89WEHlctGyik31O5CabGKJe0idXfudF
	 V48PANwjCryjftkG5SCdsMCOsQwDw+Nb12PzeJrnCNsPA1aMZH+K7inGdY3t7VFTPui5p
	 ZfDWRYSrusoffjTplWWxJ28HDcb9crIxSrPJu6+USzCzfusK+XVlzfVl7L2zsjNJa7PgC
	 DT8jyCn/knLcjK88e2L56QX3siRRPZcHFGnA75wPqurql0h8xMjrjzo7xGMaqJ7dLI103
	 kJKz/sm8oPa/s6kARYilimG4v4WW9YSpXMWgrgeN2LN3YUPSPYw+oW9V+uqbBB3c1jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaXweGmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D009606A32D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XaXweGmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8741F01562;
	Wed, 16 Dec 2026 20:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453292;
	bh=SZE2QQh9DPd044epMhWcp5GK09jH/WTZ/FglmMEQ5s8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=XaXweGmtRNAARTWS5fY3RS1yN3AflUM7bzBAd89nwi0IWoMCyrK1jSZKNZwbCjBGO
	 DXGqWDwje5BSeUxDlgc+Y8HP9O9Hd0orkVU4NxPqh3N1rOvY/Ehtq5IBNpgnjgUOAy
	 IJeIXJ7eUNgzctZXhZB1KMrceGrJM9jTgq4Bjvfcc4oRwGcQjxKM9UUh0lGYra14Nh
	 6HljhF21Wv46ucOMmMrqEiL9BwXJcRxgQ7AH/mzYl/tSq3LfL8WbAqAMXe9Sj9aoYz
	 NEO6gdZ2nlv1Zy8ph5xyqUQHQaIkcC4n/sz1IJLqR2ke6TbRP4e7uhlDqrj11qBXGK
	 mKzy6vWL9bZLA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 02DC0780043;
	Wed, 16 Dec 2026 15:34:51 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:34:52 -0500
X-ME-Sender: <xms:6_Uia18h4y-idJfejdKXfYmzub_o2V9Vh0Y96Hp7NGQSy8MtlacjMw>
    <xme:6_Uia0hj03T044mKVRtcU88t5v2FY7-a_455Jo6aqVRCab1vhyabFpPqBsbpvIyIv
    69QjzZyub1yvxfAchX7nZwAQ_hz1vZxFAD4NHpakIGXKehDayu7D0k>
X-ME-Proxy-Cause: dmFkZTFI5pqv/jNsdD0dQc57M8xCM4ILEq/kacy1DFG4zbWWqkqWQtnKdPF7fd0QUqr7w9
    6qSoXR5nteu2qN1E5auTyzpA2T7ATGah7G7TniYj5EdqixMwoLf41dLsjnu+9/coASoxay
    lrh51yLR9YYV3qtvlyHE2hFZxhUPDVO/VpaHCVXU7PzTmnaN+NKv66jmSp1koBmA56Ve1r
    Jo8mqB9xZBZXW42NzieZZaJKmSDQMVRcvlSPq97oCGBozLtU5PZu7LytAhkBkGyb17Jjl+
    HohBREs9rCS0I4H1cQY4GatTod8VYLz4rTRyD35BrwKW1DtaP3CjGblUaWL0fknC2NcFOj
    +URwVJvkhuz34L5OaHbrxVtq36QyR0jmdrV/TY7oJcUjAzzkQRmW7TlN01IDPjGtRBLL79
    ykrmL4yTNlHsRz2m2roon7Eov1MyeSeAQseH6sNgdpZPr5x9H7xZb7LytVPx1NkTasJ2m2
    nnXBQsw4trdVpvOW+ZsmTHsf+e1TE93hYhwU8/kSgjGE1AOoqHNKNx4387btzOU9rmxCV/
    p5zFvi0RlPt47UZaLzkhnmCNnXBDhixFe5rvniJoXUleGszTmzMwcHGWTzF5afRTHcQGpt
    Vp/k7d95+Kw8P7y5pz6X0j5mqSQpQhTTQ3a6bGwPXDQ8cmvFc+bYzWmf7qoA
X-ME-Proxy: <xmx:6_UiayX3lIfpjVXyg0oucSQMHMsx4MZ-5VAT4IpAMPEwoSxf2zyqPQ>
    <xmx:6_Uia2tKk6eAdO08Nc45zKyEC2uNWcgtePPq_xpanPYMd5kNJKdt0Q>
    <xmx:6_Uia17fz9yGx1znLqf6yx9WSIWVJdde-nc2dByRubzTLcG54835xw>
    <xmx:6_Uia5QNQ4h_3vABEEQQfN-rERy4CcW817_UMqnczLZKpidFIA5fNw>
    <xmx:6_Uia4vhH5whH_NIWN1OdymlB0dcgPqr5yCbT51dDsKY7cb2Hrr5fpWV>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B8D17F6008E; Wed, 16 Dec 2026 15:34:51 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ASwDAVbeNHj7
Date: Wed, 16 Dec 2026 15:34:31 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <1797453046.1.2.0@kernel.org>
In-Reply-To: <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 3:02 PM, David Hildenbrand (Arm) wrote:
> On 12/16/26 20:13, Chris Mason wrote:
>> XFS writes data to the wrong offset or spins a CPU if a task is killed
>> while its direct write waits for the mmap_lock.
>> 
>> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
>> its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
>> if part of the buffer was already written, the retry may land the rest in the
>> wrong place (the original file offset).
>> 
>> The fix used here is to pass on the lock's own error. Today that's
>> always -EINTR, which GUP already returns elsewhere for a fatal signal.
>> 
>> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
>> reports this -EINTR to fanotify, as it already does with GUP's others.
>> 
>> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
>> Suggested-by: John Hubbard <jhubbard@nvidia.com>
>> Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
>> Signed-off-by: Chris Mason <mason@kernel.org>
>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>
> I'm trying to figure out how urgent that is for 7.4, as the interaction with the
> other commits below confuse me.
>
> The commit it fixes is 3 years old and you didn't cc stable. That's the
> confusing bit if this actually belongs with another fix.
>
> So how urgent is this?

Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
the more common aligned case, and that's a 7.4-rc regression I added.

I really don't like slipping in changes late, so I personally would wait
for 7.5. I'll defer to the xfs crew on cc:stable vs trying to put this
in now.

-chris
