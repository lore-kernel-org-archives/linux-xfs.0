Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037131;
	b=oaqKhCTyt8/L36GM0KS1fQBUkWHZzH1cYgiZwD1HyI6IKHfafzKjnbCfyyTmmPxlKBIY
	 GI98A6i9SCQ4lZkVK/mxhXSLO06W4FKN0Ldt6gm9D8yUxIQVHH2ZwROqrTDLKKAoVQ8fv
	 muXOB6OjBCOvT8ayqOhh7dBbtyl/6SsJNOwf2LRa3Ousv/8JPQ2cfB4rLKUiwYy1ofCvw
	 rflAM7jshbAtYEH9pJCVVQ4fLXjB3e1mKIZC9L9QcwDwjGOdiHLPApxO1jna0RquJ/SWO
	 ijrqDtP42OI8xkfme1azMF/44I81U/850UU4CLtBsd0HEDC48nYcm+Ic34gD74Qmstw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037131;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=x9x/dDJkE6QhYpP1IebZio8VLLNiZaSw8tWUCbgtVS4=;
	b=zAdLmZR0jL0yk99yHDOsf3PPSuQK4OuMxHdImT1u0XHVWfY7Yj1I9nAqruFO5I3hm9nY
	 IQDmEW1nRQwqzRTwN2pIw7s9vvnTFISWzeEFcD/EiwaQVH6O3Wsu8/39iVk/OigcFQwl7
	 YG/Aeqb8cRUUInxcE42eWPUMZsLRpD5J2VTQM4TTryJuzBRGcup9rXf0Ca05l+nbaG0FQ
	 wMfG7OuBXa9qdxKmtx0pvudpi99RK02Y27Q8dU5ZvB2zRTAzhO1AUkKMgnTm2ExVOLaIh
	 yvJ6GR3Ekd3vx3Mfk1hXlKNDp44dk58E0tyGw/Bs4/U9Cq2roECZEFise9qA0kMquDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25886606A325;
	Sat, 12 Dec 2026 00:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25886606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jmSjT2t2Hz1c0Qx;
	Sat, 12 Dec 2026 08:58:05 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 4EC0940881;
	Sat, 12 Dec 2026 08:58:40 +0800 (CST)
Received: from [10.174.178.164] (unknown [10.174.178.164])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgC3npU+nBxrvujrAg--.50160S3;
	Sat, 12 Dec 2026 08:58:40 +0800 (CST)
Message-ID: <9fa8d60d-8138-4add-ae4d-c4267f50a23b@huaweicloud.com>
Date: Sat, 12 Dec 2026 08:58:37 +0800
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
To: Yun Wang <arsenova@a7snv.com>, Zizhi Wo <wozizhi@huaweicloud.com>
Cc: Carlos Maiolino <cem@kernel.org>, brauner@kernel.org, dgc@kernel.org,
 jack@suse.com, djwong@kernel.org, hch@lst.de, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 yangerkun@huawei.com, chengzhihao1@huawei.com, houtao1@huawei.com,
 yi.zhang@huawei.com, Mengmeng Zhao <mengmeng.zhao@linux.dev>,
 Anuj Gupta <anuj20.g@samsung.com>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
 <axpeL7ftRbqG0GzY@cronus.toxiclabs.cc>
 <cda28297-1e40-4c25-b41b-acbda5562058@huaweicloud.com>
 <kYFLZfyVQ-aqQLrD-jr9-7funsfj-XrzWjXIxP--wEa5YQsMaRUTRvLahvBxrGDI412Wsvh22cMyjj15S4vWhEm2gyO9U1enaKCaHoBnjUE=@a7snv.com>
From: Zizhi Wo <wozizhi@huaweicloud.com>
In-Reply-To: <kYFLZfyVQ-aqQLrD-jr9-7funsfj-XrzWjXIxP--wEa5YQsMaRUTRvLahvBxrGDI412Wsvh22cMyjj15S4vWhEm2gyO9U1enaKCaHoBnjUE=@a7snv.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:cCh0CgC3npU+nBxrvujrAg--.50160S3
X-Coremail-Antispam: 1UD129KBjvJXoW7ZFW3Jr15Xr15Jr4ftFy8Grg_yoW5JryUpr
	93Kws8Cr4DKwnIyr4xAr18GayF9w1fGry5Wr1Sqry3Aws8Wr1SyFWkKF4DZF1UWws5C3y2
	yan0qay3Zr4jk37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvE14x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26F4UJVW0owA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gc
	CE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E
	2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJV
	W8JwACjcxG0xvEwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lFIxGxcIEc7CjxVA2Y2ka
	0xkIwI1lc7CjxVAaw2AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7
	v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF
	1VAY17CE14v26r4a6rW5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIx
	AIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI
	42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWI
	evJa73UjIFyTuYvjTRNJ5oDUUUU
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/



在 2026/12/11 21:03, Yun Wang 写道:
> 
> On Thursday, December 10th, 2026 at 5:24 PM, Zizhi Wo <wozizhi@huaweicloud.com> wrote:
>> Interestingly, the dma-buf DIO series ran into essentially the same EOF
>> edge case and dealt with it in iomap_dio_hole_iter() as well — Yun Wang
>> reported that reads straddling EOF into a registered dma-buf failed as a
>> whole, and fixed it by detecting iter->pos >= dio->i_size in
>> iomap_dio_hole_iter() and stepping over the tail hole instead of calling
>> iov_iter_zero():
>>
>> https://lore.kernel.org/all/20261125171600.4053585-1-arsenova@a7snv.com/
>>
>> That said, I think the real root cause is that iomap is doing
>> unnecessary hole processing past EOF in the first place, which is what
>> this patch addresses.
> 
> Agreed, capping the length is the better fix, and it covers the dma-buf
> case as well.  I tested it against that case.
> 
> Setup: v7.4-rc2 with the ext4 dma-buf RFC (2/8 from v3, the rest from
> v2), ext4 with 4 KiB and 1 KiB blocks on an emulated NVMe namespace in
> QEMU, reading with IORING_OP_READ_FIXED into a udmabuf registered
> against the file, and comparing with an O_DIRECT pread() of the same
> range.  I applied your patch with the EOF step-over from v3 2/8
> reverted, so that only your patch handles the tail:
> 
>                                              without     with your patch
>    5000-byte file, [4096, 12288)             -EOPNOTSUPP 904
>      (first read, inline, and IOSQE_ASYNC)
>    same file, 1 KiB blocks, [4096, 8192)     -EOPNOTSUPP 904
>    8192-byte file, [4096, 12288)             -EOPNOTSUPP 4096
> 
> With your patch every read returns what pread() returns, and the data
> matches.  A hole that starts before EOF still fails with -EOPNOTSUPP,
> as it should, since its zeroes would be returned to the caller.
> 
> I also left the step-over from v3 2/8 in place and added a printk to
> it.  With your patch applied it was never taken, neither in the cases
> above nor in our dma-buf test suite (without your patch it is taken on
> every read that crosses the last block), because the length is already
> capped before the loop: for the 5000-byte file, 8192 becomes 4096 with
> 4 KiB blocks and 1024 with 1 KiB blocks.  So once this lands, that
> branch can be dropped from the dma-buf series; adding Mengmeng and Anuj
> for that.
> 
> Tested-by: Yun Wang <arsenova@a7snv.com>
> 
> Thanks,
> Yun
> 
> 

Thanks a lot for the testing, and especially for instrumenting the step-
over branch to confirm it never fires with this patch. :)

Thanks,
Zizhi Wo


