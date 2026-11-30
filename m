Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044781;
	b=zZSx5WwOfER/AodCEAT/BB/hpjfqfkxvwfSFebdHJgTUJ/aLMy5I1ZCLzkNjC4XECHt2
	 qcv/RVttdgHfNk3JuwwNAGdtsD9qPsXDhQdDQUhcBCIP3yIgl7MPsg2x5nX0MfpgGq3bS
	 pDnq6MOh71NXpU8l0VlzHewIyhZPhyzvFtPzZBz/FWQqEsRB9CxV9DI+OlBY5KeK7le8K
	 Ge7PA1APE7WdBEuzt3FMTTDVp9/SjfjGTGmmj0nFaHERz8KD9Xfc37ItBp5P4iOjSRFOl
	 hkoO0PyVGisJ2HvWzPyIIHkQQIQewQGXaaO51SBP7jPkDiriHQeXBKXMzUA5GvqAHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044781;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QwdYAz6JkQZ6dIA16feKMkZDbNWg9wo02Rmv5zpYUnE=;
	b=MRBEFcvLvdtBnAxaXjV1JxFvDCUZBwEScOqUxamn57ox8jeV2r67REDxiQbeCWammUcH
	 yTa8Md7BNBTxKIyy//L9OXsncu0i4T7IFOiiECwGII6TI6EgMw7gPqrHSU1QE+9yusqvu
	 jcy/pUzpRorBGzHCinJW1GbeZp890ec6BffoU0ETq0WswtE++bWj5awRvS2byXnsTWTgH
	 F33nPA/PcNJPul7OAQOOMZmt1g6PcpoutEM8SS2FHQdu5PQDjr4zY1r2HaBO7eEZ3A6HL
	 QI/gk0k/qxhuOWrieRaogpTaL1adfT4rceICmNTV4qPthkk6nNiTqFNJAFFjsIpHchA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=none smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6194E606A336;
	Mon, 30 Nov 2026 13:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6194E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jdPkN3Nrwz1yTY;
	Mon, 30 Nov 2026 21:19:24 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 1FBD340561;
	Mon, 30 Nov 2026 21:19:37 +0800 (CST)
Received: from [10.174.178.164] (unknown [10.174.178.164])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAnZPPndw1rbJCgGQ--.57122S3;
	Mon, 30 Nov 2026 21:19:36 +0800 (CST)
Message-ID: <86f04f98-36b4-48d3-9ee9-f4545c53bfd1@huaweicloud.com>
Date: Mon, 30 Nov 2026 21:19:34 +0800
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
Subject: Re: [PATCH V2] xfs: remove duplicated lines
To: Christoph Hellwig <hch@lst.de>, Carlos Maiolino <cem@kernel.org>
Cc: dgc@kernel.org, djwong@kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, yangerkun@huawei.com, chengzhihao1@huawei.com,
 wozizhi@huawei.com
References: <20261126135947.2820748-1-wozizhi@huaweicloud.com>
 <20261130125256.GA27971@lst.de>
From: Zizhi Wo <wozizhi@huaweicloud.com>
In-Reply-To: <20261130125256.GA27971@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:gCh0CgAnZPPndw1rbJCgGQ--.57122S3
X-Coremail-Antispam: 1UD129KBjvJXoW7Aw4xXrWUWryUCr45JryrJFb_yoW8Xr15pr
	4DWwn0kFsxKF1xGrZ7Zw4UuFy0yws5Xa97tFW5Wry8AFW3AryxCF48Gr17XFy7XrWkCr4f
	XF1FvwnYy3yDAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUyvb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxG
	rwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4
	vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IY
	x2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26c
	xKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAF
	wI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU17KsUUUUUU==
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/

Hi,

在 2026/11/30 20:52, Christoph Hellwig 写道:
> On Thu, Nov 26, 2026 at 09:59:47PM +0800, Zizhi Wo wrote:
>> From: Zizhi Wo <wozizhi@huawei.com>
>>
>> Remove duplicated lines:
>> - xfs_ondisk.h checks the size of struct xfs_attrlist twice.
>> - xfs_rtgroup.h declares xfs_rtginode_irele() twice.
> 
> These look entirely unrelated, why combine them into a patch?

I squashed them together because when I sent a similar dead-code cleanup
series earlier this year [1], Carlos suggested that trivial removals
like these don't really need to be split per-file and could live in one
patch. I took that as the preferred style for this kind of change.

Carlos, do you still feel the same way here, or would you rather I split
this into two patches in v3? I'm fine either way.

[1] https://lore.kernel.org/all/aprh7OnJPCL-iIIK@andromeda.toxiclabs.cc/

> 
>> Fixes: 650b774cf944 ("xfs: add static size checks for ioctl UABI")
>> Fixes: 6b08901a6e8f ("xfs: add realtime reverse map inode to metadata directory")
> 
> and no, removing dead lines is not a fix in the Fixes: tag sense.

Understood. I didn't add any fixtags in v1 since I considered this a
pure cleanup, but Carlos asked me to add them during the v1 review [2],
which is why they showed up in v2.

Carlos, could you clarify how you'd like this handled going forward? I'm
fine either way too...

[2] https://lore.kernel.org/all/awgy2d_SbrvHtvkI@cronus.toxiclabs.cc/


Thanks,
Zizhi Wo


