Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894687;
	b=R2QkiFTB9KLRg/78cschRa9MTSVA8FqeZPgCQM8ELlbTWCAb9r7BbdVE14m/YtnEwuFZ
	 hwnh5vWryf9ieR+LvOY6ZsxXyqkm7fx6kfELiTu30eb3vkPZy+mZetuqbEejRnPC/Tno+
	 NoN/MWSVyQc0nqx8ZoGvErBmqO+PTF3FwS/g2ltkswY0eviYFd1EspWddss1S3BPr8QLI
	 thTorttpsN2pMZiWw2+ooqYfnAT6swd81AZA6ztAPJ3FvdMvzu0mTnGuc4xLDPj0VzjrG
	 JO0tBva0VG8LJuEJULdsGylcKIfCAs/sU1gGmcPEFQQwWylp5Quu5ASDOddwSRdCYZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894687;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EDTdTjEURx1g5UPGN85pRTqhs8afC4/YXIVkWncFJOQ=;
	b=ldtt7Eufp6ALOoehMgv7Nkwuq3ih9248R6TCHHIfwvNnVqvhe3EFGS8GHFH9pchWyh2X
	 ZSh1zWDsgYOd+whXPL3zSbQzwmvcli6ry0kP35tqHTEEmhumpuVL4+TGgypBvNdBl3618
	 xj21EvAb0aRYjV6nvQlFssTkTIMRujgsgmfV2w0dnNLMym1hx2xY9MYWjl8PvaQiKqhz9
	 cA2nlsaN++z9rkMy6wJ0aMrAw+xGRZNEaivQPP6jkXEA8DqC2Uo1W1Bw3FL7nXVuMeDWO
	 Y8Dgt8nuznC/m9wWIBV6oi7ZUMz7TqbW5yEt01rwhzBw7DhYSoZMw1cgi2+0MpOpYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB868606A31D;
	Thu, 10 Dec 2026 09:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB868606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jlS2H4YqYz1rqYp;
	Thu, 10 Dec 2026 17:24:07 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id BE1044056F;
	Thu, 10 Dec 2026 17:24:37 +0800 (CST)
Received: from [10.174.178.164] (unknown [10.174.178.164])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpXTbxproJITAg--.22339S3;
	Thu, 10 Dec 2026 17:24:37 +0800 (CST)
Message-ID: <cda28297-1e40-4c25-b41b-acbda5562058@huaweicloud.com>
Date: Thu, 10 Dec 2026 17:24:34 +0800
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
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
To: Carlos Maiolino <cem@kernel.org>, Zizhi Wo <wozizhi@huaweicloud.com>
Cc: brauner@kernel.org, dgc@kernel.org, jack@suse.com, djwong@kernel.org,
 hch@lst.de, linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org, yangerkun@huawei.com, chengzhihao1@huawei.com,
 houtao1@huawei.com, yi.zhang@huawei.com, arsenova@a7snv.com
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
 <axpeL7ftRbqG0GzY@cronus.toxiclabs.cc>
From: Zizhi Wo <wozizhi@huaweicloud.com>
In-Reply-To: <axpeL7ftRbqG0GzY@cronus.toxiclabs.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgDnzpXTbxproJITAg--.22339S3
X-Coremail-Antispam: 1UD129KBjvJXoW3XrWxXw4kCFykWr4UCr4fuFg_yoW7Cw43pF
	Z8Ka4SkrnYgry7Gr1xZF48Aa4S9w4rJF1UXryrWry5uws8JF1SgFy8KF90vay8Gr1kCa1Y
	qFsYga4xGr1UA3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvC14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s
	0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xII
	jxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr
	1lF7xvr2IY64vIr41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxan2IY
	04v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r
	1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CE
	b7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0x
	vE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAI
	cVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2Kf
	nxnUUI43ZEXa7VUbGQ6JUUUUU==
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/



在 2026/12/10 16:09, Carlos Maiolino 写道:
> On Sat, Dec 05, 2026 at 09:11:50AM +0800, Zizhi Wo wrote:
>> From: Zizhi Wo <wozizhi@huawei.com>
>>
>> __iomap_dio_rw() only rejects reads that start at or past EOF. A read
>> that crosses EOF keeps its full length, so the bytes past i_size are
>> still processed, and a hole among them is zero-filled into the caller's
>> buffer with iov_iter_zero(). Those bytes are reverted after the loop and
>> never returned.
>>
>> The extra work also costs performance for every iterator. For a
>> user-backed iterator it can also fail: if the pages past i_size are not
>> writable, the read returns -EFAULT instead of the bytes it did read.
>>
>> Cap iomi.len at round_up(dio->i_size, i_blocksize(inode)) - iomi.pos.
>> iomap_length() bounds every extent operation by iomi.len, so nothing
>> past the last block is read or zero-filled.
>>
>> i_size = 8K, block size = 4K, read at offset 4K with length 8K:
>>
>>               0           4K           8K          12K
>>               |            |            |            |
>>    file:      [============|============]
>>    request:                [============|============]
>>    returned:               [============]
>>    old:                    [= 4K data ==|= 4K zero ==]   <- extra zero-fill
>>    new:                    [= 4K data ==]
>>
>> Use i_blocksize() and not the device logical block size. With
>> IOMAP_DIO_FSBLOCK_ALIGNED, i_blocksize() is the unit iomap checks.
>> Without it the unit is the bdev logical block size, which is only
>> known inside iomap_begin and can differ between mappings (xfs rtdev,
>> btrfs multi-device). Rounding up to i_blocksize() is still correct:
>> those filesystems reject a block size smaller than the device logical
>> block size, and both are powers of two, so the rounded length is a
>> multiple of it.
>>
>> Truncating the caller's iterator would give the same bound but is not
>> safe: btrfs and gfs2 reuse it after a partial read and i_size may grow
>> between attempts, so the part beyond i_size must stay in it. Capping
>> iomi.len leaves the iterator untouched.
>>
>> Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
> 
> This looks good, but I'm really interested on how this has been
> identified?!
> 
> For the patch:
> Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>

Thanks for the review!

We found this while working on P2PDMA support for AI workloads on our
platform — similar in spirit to NVIDIA's GDS: letting NVMe DMA directly
to/from GPU HBM and bypassing DRAM. HBM pages are exposed as PCI P2PDMA
memory and plumbed through as bvecs, and nvme_queue_rq() does the bus-
address translation to issue the peer-to-peer transfer.

The key constraint is that *P2PDMA pages are device memory and must not
be touched by the CPU*. So we have a patch that makes the generic
iterator helpers refuse to copy/zero into such pages: iterate_bvec()
breaks out and returns a short count the moment it sees a P2PDMA page.
The check applies to every P2PDMA provider unconditionally.

Normal DIO never exercises this, since userspace doesn't hand the kernel
a P2PDMA-backed iter directly. To cover the in-kernel submission path we
wrote a small .ko that builds a bio with a P2PDMA bvec and submits it
through DIO. Most cases worked, but one didn't: a read whose length
extended past i_size returned -EFAULT instead of a short read of the
valid bytes. Tracing it, iomap was zero-filling the tail past EOF via
iov_iter_zero() (bytes it then discards after the loop anyway), our
P2PDMA break fired on the first byte of that tail, and the whole DIO
read came back as -EFAULT.

Interestingly, the dma-buf DIO series ran into essentially the same EOF
edge case and dealt with it in iomap_dio_hole_iter() as well — Yun Wang
reported that reads straddling EOF into a registered dma-buf failed as a
whole, and fixed it by detecting iter->pos >= dio->i_size in
iomap_dio_hole_iter() and stepping over the tail hole instead of calling
iov_iter_zero():

https://lore.kernel.org/all/20261125171600.4053585-1-arsenova@a7snv.com/

That said, I think the real root cause is that iomap is doing
unnecessary hole processing past EOF in the first place, which is what
this patch addresses.

For a normal userspace read this never shows up: the buffer is almost
always a plain writable mapping (malloc'd memory, a regular writable
mmap, etc.), so the "wasted" zero-fill past EOF just silently succeeds
and the extra bytes get discarded afterwards. You'd only see it on
exotic buffers — a read-only mmap, an unmapped tail page, etc. — which
is why the extra work has gone unnoticed. P2PDMA made it visible because
for us that step is required to fail.

Finding it was honestly accidental, but the fix is correct independent
of P2PDMA :)

Thanks,
Zizhi Wo

> 
>> ---
>>   fs/iomap/direct-io.c | 10 ++++++++++
>>   1 file changed, 10 insertions(+)
>>
>> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
>> index f00b0841fdd0..b1a6583b57fb 100644
>> --- a/fs/iomap/direct-io.c
>> +++ b/fs/iomap/direct-io.c
>> @@ -738,10 +738,20 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
>>   
>>   	if (iov_iter_rw(iter) == READ) {
>>   		if (iomi.pos >= dio->i_size)
>>   			goto out_free_dio;
>>   
>> +		/*
>> +		 * Reading or zero-filling past the last block of the file is
>> +		 * pointless, and the zero-fill can fail with -EFAULT on an
>> +		 * otherwise valid short read. Cap this call at the end of
>> +		 * that block.
>> +		 */
>> +		iomi.len = min_t(u64, iomi.len,
>> +				 round_up(dio->i_size, i_blocksize(inode)) -
>> +				 iomi.pos);
>> +
>>   		if (user_backed_iter(iter))
>>   			dio->flags |= IOMAP_DIO_USER_BACKED;
>>   
>>   		ret = kiocb_write_and_wait(iocb, iomi.len);
>>   		if (ret)
>> -- 
>> 2.52.0
>>
> 

