Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453734;
	b=QSU9piDzm8g078CXnnBqSWYDmqFNgl0EUI1DQb9JXnaFMcWs/piW/Yo5bHnQzyWOzZeT
	 11cGjNLuCXwKhg9J9zCWuc715MiD3w19JQwS0HG4xGAjH6wcxSuDGzkBnXxfuYZLg3Yon
	 CCh75CeGwLEqHUtU49ipzzLnPL8/f3yjPotblR3lrETWJwKSspMmdnh45V6+Wy0ebtEki
	 Si3EWB9M1CuWf/AMFfu7061/eYOE3C0VK5aw8j3dnZqq4L8wyYNpjMLlQvVG2MpfigQ0S
	 wID/8WfLkJJzUWhmfnwwmLHwy3O8mKpW+1VEx4LuSPOlR7SBDLDFecWOfYVPHeGP9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453734;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cLCyGU1k7w7Cmopnb03YRlzvwnnBo1qgTc9oe7tn0wo=;
	b=bFkMO1UiXBU4G9UxCPuNi/Ttt1Y8VhSZJ7d2UaVPnRxp6MEBYluWf3hmVxIyCNupTFMX
	 SVqSaHUdI4CAsokzMZed0OW+/MP4wG/2IGHsr7l5iekBj4+5yiSgW/jhOUIvdIJhmEQRx
	 8hBt6t4HbBGCQFpkHCEkqyNvUS3+mhqi91fmDJk9jBrdJF7Y1Me+atqBp+eM+UkLuq+3s
	 cPb8pE3KaX+YXUH5Vfs4UsPG9g+8j40PnR3dS0eC2U5/F37S6BoQezs60JTsEi0zkeR9a
	 6a7PsdK+lS+xhQyHgYaJdFZl6xmI70RzABzQbu3bmHLm2A3k30smGbKwQsIwn4Y3/bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJKCSbYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C016C606A6A1;
	Wed, 16 Dec 2026 20:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJKCSbYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54A41F00936;
	Wed, 16 Dec 2026 20:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453734;
	bh=cLCyGU1k7w7Cmopnb03YRlzvwnnBo1qgTc9oe7tn0wo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AJKCSbYi0IlmUbENA9ygaKqh70lQqqZ0i8GcjJ+JwK49ZjERnqtaJDP2coHiwUUY4
	 d2NwwInYxyHRU6nKsDSHXNqwjkRouYA9WOTnjqHg9BjfXGgSzJUdkE2bgllGpdxVIg
	 CSX92Gpl/stCYaClSFC+pQXH+WoDEld7+xzfIjCsvwvP7yk4ULNAtw4CTultXluKzR
	 UEoaDLjIsDqjVWPFN44h8IZJ5hO25egy0qVLnkPBXzAUPKzWjbVelt9dJZugA8/5c3
	 gIEICQkdWGilgjjk9bECQEBL1JLip66ewU4Jc526q2tuzotVTSMsHFfl6as1jiNJdB
	 7FXib3wd/Bsvg==
Message-ID: <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
Date: Wed, 16 Dec 2026 21:42:07 +0100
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
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
To: Chris Mason <mason@kernel.org>, John Hubbard <jhubbard@nvidia.com>,
 linux-mm@kvack.org
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Matthew Wilcox <willy@infradead.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
 <1797453046.1.2.0@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1797453046.1.2.0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 21:34, Chris Mason wrote:
> On Wed, Dec 16, 2026, at 3:02 PM, David Hildenbrand (Arm) wrote:
>> On 12/16/26 20:13, Chris Mason wrote:
>>> XFS writes data to the wrong offset or spins a CPU if a task is killed
>>> while its direct write waits for the mmap_lock.
>>>
>>> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
>>> its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
>>> if part of the buffer was already written, the retry may land the rest in the
>>> wrong place (the original file offset).
>>>
>>> The fix used here is to pass on the lock's own error. Today that's
>>> always -EINTR, which GUP already returns elsewhere for a fatal signal.
>>>
>>> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
>>> reports this -EINTR to fanotify, as it already does with GUP's others.
>>>
>>> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
>>> Suggested-by: John Hubbard <jhubbard@nvidia.com>
>>> Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
>>> Signed-off-by: Chris Mason <mason@kernel.org>
>>
>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>
>> I'm trying to figure out how urgent that is for 7.4, as the interaction with the
>> other commits below confuse me.
>>
>> The commit it fixes is 3 years old and you didn't cc stable. That's the
>> confusing bit if this actually belongs with another fix.
>>
>> So how urgent is this?
> 
> Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
> the more common aligned case, and that's a 7.4-rc regression I added.

If it fixes a 7.4 regression, then the fixes tag is incomplete I am afraid.

> 
> I really don't like slipping in changes late, so I personally would wait
> for 7.5. I'll defer to the xfs crew on cc:stable vs trying to put this
> in now.

I can ask Linus to pick this directly, but then the Fixes tag and the commit
message really must describe why this needs to be in 7.4.

The fix itself is trivial. But fixing something 3 year old that nobody cared
about so far is misleading.

-- 
Cheers,

David
