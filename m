Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602060;
	b=QJaUu11xca90RCxWEG84hviInX5w1t6U+tM9Opr4iK51BRlPksocedSolLkwX6gD7grz
	 59Rpe7leXXCLaVObMAoCHZ+mn4aLfitFTrAUWZVIWqM/C7O3FMHnWTfQWHsGRVFP1rjr3
	 FKrqEZjVezVoxGFPv3VqD7WfeWWYLL5jKf1nvBjFoAeG5FgtGvKNJkEm5Tlrn/498Ldzw
	 EXf0EWxY3vgFiEo98aalabG1RJ7Ld+zmFondc6sbzm3sXv+TABufr9qvFYc3xarZF8uFs
	 9RZWdJ8/ktNplVTpL7SR7VrCW8qsMFW9mD3ZakSUvMWqM5rwI3kOaNjuUqzJdWqfXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
	b=R8L9fm48i1qP1xqpn7SWBglMpafKKLeMVR85ndP8cHKoM7hfzGjCmCkVhHduohoz7a37
	 yxXPxw/aBvEhTUJWLY7KgFtlSXn15ObAj3T5fLHue7tEB6jHTquPUWv/vYr1Q+UBcnC5E
	 bQDYYGvGdF7NANdesa5mDC4FjMOQ3JUvSU47pROmo7wOVOEnjhBXu9AHTCVPKut4XR2ML
	 Duk3AbiQEn2OTfkSYtIzxU19xj+IHcOwsd+RN9QOKH20mb+tSe8rtWsf5G/4B1MW4CRBh
	 EBCtcjsx+/ARbM7KuuzqPHHZ+HSxxvQaqHFnaNH+5ntkJSSbFdGydVzjaTVQmNElk4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz+sa8SH;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D352606A32E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 13:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D352606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qz+sa8SH
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f01f296937so17094785ad.3
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 05:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602059; x=1798206859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
        b=qz+sa8SHSl8Ygtb4hBJCUSl6bHHXFMuQpKkRzCC6ef0jlNMmE2mXzX7vRuC81ag6HK
         NPvhYH2fksZ2WyK7mwWBwaHUa0Y3BwAkzvjZRkH13Xu98eVzVSQ3D+OfVVBAsnwmaSz9
         ZZV24uwIzq2vIBb0AFpfMHYWLp550wPdRVTs6dbh+eEQXKVICbB/cga49bIpau4EZens
         Cv6k+yQFDrkvD/Rw8XITFy2Zxm8sCmBCED8/8Ulg+lpN+kMNEFx87MQ3ngNNyXq1JlvD
         oLnjSjyI4qAH559Zg6p6pEjhFa33Mokbe+eLyWMb7RtZPP+6EGstl3H1z9QzU7Vfkg9J
         YHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602059; x=1798206859;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nk99h0uy9GXhN4JnwuDEtaNaagR5HcSfRTV8wUOG8bg=;
        b=qXhJw5dIAjQuor5Sf+x8VY43YdthRm/UPpw+fQceQc8lkwIUpbYUwP6ODIStAMPEhm
         Y7paDC9CgxI+foo7NMtVS1Lmr3Y5hqSoKGLRf/ciZXdZ7Sy61Pjj/r2Lo3A6dKH0dwbk
         dG+0Jqg4Wa4/mWqu+BfiGjWvx422x/CTT8a/EmAUtGN95ElFeU6k7BVXvvGQmGEYZ+3C
         1Tf3N2uBZbPRENaur+wxP6qTw9320EsgCw3nquaJP55UHXvKlsI9E/9a+67ypH/GDd97
         7MK5VJgTEG0tVQhDKvhFppQp9ucJn8ERRBWgDZhFItjycdh8CyJ5OdCyZR8hBC8C3n5H
         2rlQ==
X-Forwarded-Encrypted: i=1; AL+hErHAhAbSEoE4Yd9r0n151UdAhqpT7snR3IdSiUPcmJ2LaSl/+Cnif0Ujops1GIBJFzobvwbB3C1uEdE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMPmFabKe6y3k+70QgIagEZsS8n1PoiR+5SrOjPo3i855jfaKA
	yaVi70ldcfPPYRcEgz0BxGDYxQrdbpHcI2G5jfFYmNcR3UPqjhws1w7S
X-Gm-Gg: AZFdTZes4FUR52AK/RLcisPCrWc6R4DMTaNiYN3IrcmxPu6LMu27kNLrkMGgDkUWkcR
	RB1UhIVY/ep/IeuVuXWG2vbfpH2o7M08eEwv7uH/+7pmJOXn/4OV2ciUnNzbvJRekEhuqdfPb5F
	opyS/38JdFppg8PSWMD+/cma9eD5SC8ulDCKVchR7x3ZX9kIrUDQp7xC4ocxb07qvg1K26P9++D
	MZCvsHtCcYQiBktfcBXCgoNKzqkuQF1wYYQLYw/CIAX3Exldgw8Nd/j009bOoPaFzTg0m+3Z8dx
	5AzqnMQ3354dMKyGTU71lv5p5IzszONJMqtcjFkzQMND7RuJ7BniV4b08pKhxww02f3vA/4fy8g
	rvByJpIHIygtV2scumJOB8+stJyIHh8687/b1S8bgTTHAL12HojitUR+U7RS7mjQhdXp6L6wJ3D
	dqK9iro+21owMVv9Ym8d8+KRTRH1a3AAA6pkayupEdugRdOLPOhjubKjP+9aYFWDXEStmS7pWjb
	5vlJItyNAg4q/TKzDja0JrsjqgsQQOV2W0Z/BhLEYEpHu77OYjejhKnl+OCvyMb1CJJpEnK1U1C
	XPFfDtWaEwxP1eQ9BQQSFs4vdZpxU6jv95F8OvtGKAy1iQmJpdI8lh1QcrIyWkoy0/zlHw==
X-Received: by 2002:a17:902:e5cf:b0:2f0:dbe8:bb7d with SMTP id d9443c01a7336-2f56b692d15mr26187035ad.53.1797602059267;
        Fri, 18 Dec 2026 05:54:19 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm97525705ad.49.2026.12.18.05.54.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:54:18 -0800 (PST)
Message-ID: <8487dd75-d1d4-493d-9a75-8b5ab3c1bc99@gmail.com>
Date: Fri, 18 Dec 2026 21:54:06 +0800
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
Subject: Re: [PATCH 3/3] ext4: drop the punch hole writeback drain on the
 iomap path
To: sashiko-reviews@lists.linux.dev
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, tytso@mit.edu
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
 <sashiko-outbox-272893@kernel.org>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <sashiko-outbox-272893@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/2026 7:28 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Critical] ext4: dropping punch-hole drain in ext4_punch_hole()
>    corrupts freed blocks
> --
> 
> commit b961dc46e1ed725d2e5140aca2eff14586a97ddf
> Author: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4: drop the punch hole writeback drain on the iomap path
> 
> This commit removes the unconditional filemap_write_and_wait_range() call in
> ext4_punch_hole() on the buffered iomap path, relying on AS_RELEASE_ALWAYS
> and iomap_invalidate_folio() to clear the dirty bits of punched blocks.
> 
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index 0a4793c7f71b9..24bffa6534995 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -5397,14 +5397,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
>>   	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
>>   	if (ret)
>>   		return ret;
>> -	/*
>> -	 * On the iomap path, partial invalidate of a folio without an ifs
>> -	 * leaves sub-block dirty bits uncleared.  Drain writeback before
>> -	 * removing extents so that any bio in flight on a partial folio
>> -	 * completes against blocks still owned by this inode.
>> -	 */
>> -	if (ext4_inode_buffered_iomap(inode) ||
>> -	    (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed)) {
>> +	if (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed) {
>>   		ret = filemap_write_and_wait_range(inode->i_mapping, offset,
>>   						   end - 1);
>>   		if (ret)
> 
> [Severity: Critical]
> Can dropping this writeback drain allow writeback to corrupt freed blocks
> when a partially punched large folio is writably mapped?
> 
> When a dirty large folio has a dirty PTE on an unpunched subpage and a
> page-aligned subpage is punched, truncate_pagecache_range() leaves that PTE
> mapped.  truncate_inode_partial_folio() clears the punched block's dirty bit
> in iomap_invalidate_folio(), then immediately calls folio_split_or_unmap().
> 
> Because iomap_release_folio() returns false for dirty folios, folio_split()
> fails with -EBUSY and falls back to try_to_unmap().  try_to_unmap_one() sees
> the dirty PTE and calls folio_mark_dirty() -> iomap_dirty_folio(), which
> sets dirty bits across the entire folio and re-dirties the punched block:

This does look like a valid issue. It can be triggered when punching out
part of a dirty large folio for pages that contain full blocks and then
failing to split the folio, though the conditions are fairly strict.

However, this should be a pre-existing issue, as the traditional ext4
buffer_head path can also trigger it. I believe it should be a problem
in truncate_inode_partial_folio() in mm/truncate that needs to be fixed
separately.

Thanks,
Yi.

> 
> CPU0                                CPU1
> ext4_punch_hole()
>    truncate_inode_partial_folio()
>      iomap_invalidate_folio()
>        clear punched block dirty
>      folio_split_or_unmap()
>        folio_split() -> -EBUSY
>        try_to_unmap()
>          iomap_dirty_folio()
>            re-dirties entire folio
>    folio_unlock()
>                                      ext4_iomap_writepages()
>                                        ext4_map_blocks() -> extent valid
>                                        submit bio for punched block
>    down_write(&i_data_sem)
>    ext4_ext_remove_space()
>      frees physical block
>    [block reallocated]
>                                      [bio writes to reallocated block]
>                                        <-- silent data corruption
> 
> Because ext4_iomap_writepages() takes neither i_rwsem nor invalidate_lock,
> it can submit a bio for the re-dirtied block before ext4_punch_hole() takes
> i_data_sem and removes the extent.  If the freed block is reallocated before
> the bio completes, writeback silently overwrites another file or metadata.
> 

