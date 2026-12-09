Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783756;
	b=bRNLPK16ppoPRykOaN0ddSitg1lmkvJka7PvKqtch3wNjn7cP4uFayv36M66tB8yDvuH
	 24CS9Mw27bfefEMqPTbRhrigoj1wurIi4ujuErAXfLfBw/5ykLE/9YcrxPq2HxeMmqwB7
	 8KZyqsEfTMwYsLucHoRHZK5bzWIrSnZ1rShiIOnuDcCKPujQni1SiO9TGPNvkSf9tOxic
	 XP5kTmujyop+urYfLq10EtcsMm8yGsdNasFe7ZU7n/SZSja4AQxVWymsLdOxPOxv244sl
	 LCg1v4OH5+WcFJDfeMU8qH+8+M/UjubTe6/5DJxpNA2Kwag64NSGmQG/K6C6LsBSLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783756;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zUA1tLDxNILPD48a9Bk+fIJ6tpJVLKEz7Od4MdQKFns=;
	b=DyAfnERUfeItdRs5iD6T96HROXEPGZmZfX3hs6G3hnKKJqjXrhmNC+T5ANuToZuXtKGh
	 ltNJvB3+JeWrYNtgQYshO4g005zehMsZyN4ixpNQ9sECTQGZ2ld+RSc0xBqhF1WTu4jrt
	 AHxhe/g0L5pT1JeKNMYH5CRbyj/2x1xTq9BovNl/qQ3J2BIk+8DwJg8/ufCa5HvW5l1c4
	 UAwt5WY0b2SUxKhAIQcLv/4lNJjKisxHkHb1EY89TR1i/ol0xX7oLbzgZC2JZvKE5U+qc
	 U1dWgceXDOf3h0vCVquFJ0CP7rLaeRUcqO0WuukmAiiYmyVQfgz2ltJSOH4te3OkPIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3236B606A31D;
	Wed,  9 Dec 2026 02:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3236B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jkg106zJTz1rrbf;
	Wed,  9 Dec 2026 10:35:16 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id C22B94056D;
	Wed,  9 Dec 2026 10:35:44 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZh_vhhrqFVrAQ--.64940S3;
	Wed, 09 Dec 2026 10:35:44 +0800 (CST)
Message-ID: <3d8c380d-20a7-402d-91f2-2becdcadf375@huaweicloud.com>
Date: Wed, 9 Dec 2026 10:35:43 +0800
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
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: brauner@kernel.org, cem@kernel.org, dgc@kernel.org, jack@suse.com,
 djwong@kernel.org, hch@lst.de, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 yangerkun@huawei.com, chengzhihao1@huawei.com, houtao1@huawei.com,
 wozizhi@huawei.com
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgBnUZh_vhhrqFVrAQ--.64940S3
X-Coremail-Antispam: 1UD129KBjvJXoWxWw47Wr4rJFWUJrWUZr15XFb_yoW5Wryfpr
	n8ta4fKrnYgry7Wr1xZF4rAa4S9w48ZF17XryrWry5uFn8Ar17KryFkF9093yrKrs7CF4Y
	qFsYg34xGw1UX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUrs
	qXDUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/5/2026 9:11 AM, Zizhi Wo wrote:
> From: Zizhi Wo <wozizhi@huawei.com>
> 
> __iomap_dio_rw() only rejects reads that start at or past EOF. A read
> that crosses EOF keeps its full length, so the bytes past i_size are
> still processed, and a hole among them is zero-filled into the caller's
> buffer with iov_iter_zero(). Those bytes are reverted after the loop and
> never returned.
> 
> The extra work also costs performance for every iterator. For a
> user-backed iterator it can also fail: if the pages past i_size are not
> writable, the read returns -EFAULT instead of the bytes it did read.
> 
> Cap iomi.len at round_up(dio->i_size, i_blocksize(inode)) - iomi.pos.
> iomap_length() bounds every extent operation by iomi.len, so nothing
> past the last block is read or zero-filled.
> 
> i_size = 8K, block size = 4K, read at offset 4K with length 8K:
> 
>              0           4K           8K          12K
>              |            |            |            |
>   file:      [============|============]
>   request:                [============|============]
>   returned:               [============]
>   old:                    [= 4K data ==|= 4K zero ==]   <- extra zero-fill
>   new:                    [= 4K data ==]
> 
> Use i_blocksize() and not the device logical block size. With
> IOMAP_DIO_FSBLOCK_ALIGNED, i_blocksize() is the unit iomap checks.
> Without it the unit is the bdev logical block size, which is only
> known inside iomap_begin and can differ between mappings (xfs rtdev,
> btrfs multi-device). Rounding up to i_blocksize() is still correct:
> those filesystems reject a block size smaller than the device logical
> block size, and both are powers of two, so the rounded length is a
> multiple of it.
> 
> Truncating the caller's iterator would give the same bound but is not
> safe: btrfs and gfs2 reuse it after a partial read and i_size may grow
> between attempts, so the part beyond i_size must stay in it. Capping
> iomi.len leaves the iterator untouched.
> 
> Signed-off-by: Zizhi Wo <wozizhi@huawei.com>

Looks good to me.

Reviewed-by: Zhang Yi <yi.zhang@huawei.com>

> ---
>  fs/iomap/direct-io.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index f00b0841fdd0..b1a6583b57fb 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -738,10 +738,20 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
>  
>  	if (iov_iter_rw(iter) == READ) {
>  		if (iomi.pos >= dio->i_size)
>  			goto out_free_dio;
>  
> +		/*
> +		 * Reading or zero-filling past the last block of the file is
> +		 * pointless, and the zero-fill can fail with -EFAULT on an
> +		 * otherwise valid short read. Cap this call at the end of
> +		 * that block.
> +		 */
> +		iomi.len = min_t(u64, iomi.len,
> +				 round_up(dio->i_size, i_blocksize(inode)) -
> +				 iomi.pos);
> +
>  		if (user_backed_iter(iter))
>  			dio->flags |= IOMAP_DIO_USER_BACKED;
>  
>  		ret = kiocb_write_and_wait(iocb, iomi.len);
>  		if (ret)

