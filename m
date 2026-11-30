Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045756;
	b=lovTvO4zfq1vKmKZWmHbQx0yudPKdu1GB356pfCwHuSinnAxgPc+TPdWFRgi/0piDKad
	 BoaP+wEV/YGeANeFf+9huWVY9uzgx5NjImuF54B6hKGnGCXe2kmRYuGpIZU9LlfdJ+T8t
	 znqQEq3Q66Jl/v1Q2/4xRrefqLE7F84ozWKFtLBCx77nT56o8S1l2zMksJUTUBO4KOH5i
	 ELsE4nh5s3tC6bLe0S6eq+72F1/xR2NZ8xA/pFmQLua8rDW6F3XgWdmCtNXx5HBqj/m/6
	 Eibs/BJuBHIGZuzcLz7ndsLCWGgLY5Z2eIJFYPhnoZmEgE+2YNwPqYsAhUCiBGx6TOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045756;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xwgfaYpWo/hCOoP3+T9dn4SyKZBGHfp8SFCG/w/vsd8=;
	b=VYAXqauPHHmYwZdvMTisN40//VW9rDACuOOOjmk45pz3jT2Cv6cY4qctSNjKDEPiPFJE
	 3rEGc0zWJxAa5Ai6UGv89VL8FR3KMcOFNAHdIYSDWigYOEQWlnoborvKNIddWr9Pqe89L
	 iGKjAAySOxAeqV2iM3havUUy74gKAblVCkVwz7H6ol/CzEzBQL9FjjuA8VRQb20aq7UOc
	 +1E6NqI+uWky3K8oRqU/1QwSGupcs+EoGcsftQ9qPoPFlFJxPwPbg+lFqOsbaQ3dTzfir
	 m0BS6a3EKhzqv8lcuBGmyB7e0HgrbCJUnCkGhYXd4wui54NZLWuIyFKC4IzFYApkNVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189E7606A325;
	Mon, 30 Nov 2026 13:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jdQ4x2lFRz1c1WT;
	Mon, 30 Nov 2026 21:35:29 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 8BBB540719;
	Mon, 30 Nov 2026 21:35:43 +0800 (CST)
Received: from [10.174.178.164] (unknown [10.174.178.164])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAXTu2tew1r7xCiGQ--.49893S3;
	Mon, 30 Nov 2026 21:35:43 +0800 (CST)
Message-ID: <a4f57c6a-8e98-4127-aac9-d1a2e4240594@huaweicloud.com>
Date: Mon, 30 Nov 2026 21:35:40 +0800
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
To: Christoph Hellwig <hch@lst.de>, Zizhi Wo <wozizhi@huaweicloud.com>,
 Carlos Maiolino <cem@kernel.org>
Cc: dgc@kernel.org, djwong@kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, yangerkun@huawei.com, chengzhihao1@huawei.com
References: <20261126135947.2820748-1-wozizhi@huaweicloud.com>
 <20261130125256.GA27971@lst.de>
 <86f04f98-36b4-48d3-9ee9-f4545c53bfd1@huaweicloud.com>
 <20261130132233.GA29956@lst.de>
From: Zizhi Wo <wozizhi@huaweicloud.com>
In-Reply-To: <20261130132233.GA29956@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:gCh0CgAXTu2tew1r7xCiGQ--.49893S3
X-Coremail-Antispam: 1UD129KBjvdXoWrKF1kKF15uF4kKw4fXr18Krg_yoWxtrbEgr
	15ArykAF4UAFyvvayayFyxZrWrKryUKws8Wr95Gw4kJ345Xan7CF4ktF1SvF1FqayxJr4Y
	yr98A348Cr12gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbc8FF20E14v26r4j6ryUM7CY07I20VC2zVCF04k26cxKx2IYs7xG
	6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8w
	A2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_
	Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s
	1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0
	cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8Jw
	ACjcxG0xvEwIxGrwACjI8F5VA0II8E6IAqYI8I648v4I1lc7CjxVAaw2AFwI0_Jw0_GFyl
	42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjfUonmRUUUUU
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/



在 2026/11/30 21:22, Christoph Hellwig 写道:
> On Mon, Nov 30, 2026 at 09:19:34PM +0800, Zizhi Wo wrote:
>> I squashed them together because when I sent a similar dead-code cleanup
>> series earlier this year [1], Carlos suggested that trivial removals
>> like these don't really need to be split per-file and could live in one
>> patch. I took that as the preferred style for this kind of change.
> 
> Splitting up per file is obviously always a bad idea.  Splits should
> be per logical change, and removing two totally unrelated duplicate
> prototypes / forward declarations is not really only logical change
> by any definition.
> 

Understood. I'll send v3 as two separate patches.

Thanks,
Zizhi Wo

