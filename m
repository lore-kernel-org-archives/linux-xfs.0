Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582030;
	b=nXjrcWlATfo4yE2iAk18wgVX924PlFwwg3J1aUsFFZY0Dw3WOvmTfn7OP6jFe1bMlYcK
	 xCPQSu5qMgT1Qsz6pBbRkZkjQfk5ZsZr+5dMIe7rDGg9bA7wohppSeV0SArnaC4MUcEIA
	 iqy/m7kK7pV2+tpp3HoB3k214Qn2QrLAREbtZBeyP+oEpzYnHudYezmTsZ0ErN9wSHmrt
	 RyDKiL8WqU3EgEhhZMSSDfeXhmxFQBk751jYh5MJiVv2xv78X5I7LDPsx2LiIx1wLrVpO
	 NBxMXM6qZUWBN2Hal6wFhkSjCBLU70vD09UxRFG+b2Dl/4F/cTAI+QDY0YJU0ejuINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582030;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rWvwE3kioIiNUdMBx1J7FI6A2elHdjvaTVd/NF6A0t0=;
	b=kzI7EQRqHitgPknvD7o3m43aUih24PmN5eBY3pNAJHG0dNfWMUZJMtM/4YNqkyAw6E5h
	 RrtDPqtTUMVKFbVtbT6KeU0/OHdIOTu8nqYcZouGLYyZSwBcXMlxcxzJUi6B4n8usTeBS
	 wDLFNXaD7mqZw2/DR4DEMjB5gkJGHcYf4KbHaWKrXNAIV/4YNe2IwQmnsk9ed0pTVGP6R
	 ArDAQxz7SQEnuMexI3EFJi2dh6+VB680L36MyFlYdT8PHugjFlCRrtDxITq2H/EmjLjZu
	 cQbk1BCvCgJgHVPS4KUEWZDidBMPOyR+A1MgUeyKTueimDoDOur6I0w1L/sVcr4HKQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC84A606A683;
	Fri, 18 Dec 2026 08:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC84A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jrLD40TBTz1c0lJ;
	Fri, 18 Dec 2026 16:19:32 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 58F76405C4;
	Fri, 18 Dec 2026 16:20:18 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgCXgZjA7CRrweonBg--.44174S3;
	Fri, 18 Dec 2026 16:20:18 +0800 (CST)
Message-ID: <d05d60be-81a2-4a0b-8597-59ed04ef12bf@huaweicloud.com>
Date: Fri, 18 Dec 2026 16:20:15 +0800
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
Subject: Re: [PATCH 1/3] iomap: materialize ifs when partially invalidating a
 dirty folio
To: Brian Foster <bfoster@redhat.com>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 agruenba@redhat.com, tytso@mit.edu, adilger.kernel@dilger.ca,
 libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com,
 ritesh.list@gmail.com, hch@infradead.org, brauner@kernel.org,
 yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com,
 yangerkun@huawei.com, yukuai@fnnas.com
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-2-yi.zhang@huaweicloud.com>
 <ayKwfpyMcsDNTVHx@bfoster>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <ayKwfpyMcsDNTVHx@bfoster>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgCXgZjA7CRrweonBg--.44174S3
X-Coremail-Antispam: 1UD129KBjvJXoWxArW5Xw1ruF4xCw1xXFWfAFb_yoW5WrWxpF
	WDKr4DCF4DXrnrur12qFy8XF10g3y3XFWUWFW3G3W3XFs0yrn2gF1DKa1j9FW7Awn5Cr1I
	vF4YvaySgFyYyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVW8ZVWr
	XwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0
	s2-5UUUUU==
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/16/2026 11:38 PM, Brian Foster wrote:
> On Wed, Dec 16, 2026 at 06:39:09PM +0800, Zhang Yi wrote:
>> From: Zhang Yi <yi.zhang@huawei.com>
>>
>> A folio dirtied by a buffered write that covered the whole folio may
>> have no iomap_folio_state (ifs) attached. Partially invalidating such a
>> folio, for example when punching a hole, cannot clear the dirty bits of
>> the invalidated blocks because iomap_clear_range_dirty() has no
>> per-block state to update.
>>
>> When the folio is written back afterwards, iomap_writeback_folio()
>> allocates an ifs and marks the whole folio dirty, so it submits
>> writeback for the blocks that the punch hole is about to free. If the
>> I/O completes after those blocks have been freed and reallocated, it
>> silently corrupts the data of another file. Most filesystems drain
>> writeback before punching a hole to avoid this race. ext4 originally
>> did not do so, but adopted the same approach as a temporary measure in
>> commit 3c612a5720942 ("ext4: drain writeback before removing extents on
>> the iomap path") when converting its I/O path to iomap.
>>
>> Materialize the ifs in iomap_invalidate_folio() before clearing the
>> range, preparing for ext4 to drop the writeback drain in
>> ext4_punch_hole().
>>
>> Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
>> Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
>> Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
>> ---
> 
> Personally I'm not sure we should try as hard as Sashiko suggests to
> avoid the ifs alloc, so FWIW:
> 
> Reviewed-by: Brian Foster <bfoster@redhat.com>

Hi Brian,

Thanks for the review. My personal understanding is that we probably
don't need to be this precise.

Thanks,
Yi.

> 
>>  fs/iomap/buffered-io.c | 7 +++++--
>>  1 file changed, 5 insertions(+), 2 deletions(-)
>>
>> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
>> index 5d789655b8600..883b2afda1247 100644
>> --- a/fs/iomap/buffered-io.c
>> +++ b/fs/iomap/buffered-io.c
>> @@ -830,8 +830,9 @@ EXPORT_SYMBOL_GPL(iomap_release_folio);
>>  
>>  void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
>>  {
>> -	trace_iomap_invalidate_folio(folio->mapping->host,
>> -					folio_pos(folio) + offset, len);
>> +	struct inode *inode = folio->mapping->host;
>> +
>> +	trace_iomap_invalidate_folio(inode, folio_pos(folio) + offset, len);
>>  
>>  	/*
>>  	 * If we're invalidating the entire folio, clear the dirty state
>> @@ -842,6 +843,8 @@ void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
>>  		folio_cancel_dirty(folio);
>>  		ifs_free(folio);
>>  	} else {
>> +		if (folio_test_dirty(folio))
>> +			ifs_alloc(inode, folio, 0);
>>  		iomap_clear_range_dirty(folio, offset, len);
>>  	}
>>  }
>> -- 
>> 2.52.0
>>
>>
> 
> 
> 

