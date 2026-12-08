Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733172;
	b=U0/a+ZLyFQPW9FoakoJN9JSdXVe8QwlraYtzNqy/5wX8z+IJz7AIwVCA57saZgE78pNE
	 4BOuSd1nRqJV3LHXiM9qYNmz2YPJ4PSzkjvMjxZaxlrPo+6oR81usRyYerWqj8CSiJcsA
	 d+DxRWfx9GBjDrLCLfBi2Nq37Q88ITz1FeVKM/WenEmFV46WkTNde+y2/tcePk+EJrRWR
	 O/3BpVcJ1DIGsYKLUdJSIenN9017O82fn/P6iEPRXAL4WdPmBvWqN7BxP8PUfLnZobFn+
	 ET/f2HnrIh6MJy47bSziPNk1VoQ6S9ezo8mXwMfztK0j4y/iHmIITsOjLKEJwUyBe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733172;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=IchK4G6xqyBJjac+Sjp+susK43uQRB0EyHTm62ISZS0=;
	b=jvRHFhiggenu28XwNDOvnsJW2tPOpYvbJ73uqp3TfgQ+v//qtfNP56kk3GXxCSWcb1a7
	 Zu0un51qMedYTdyFo95vJxk+X3/z4Wg4v82GXBNxgVtBsi2zS/1YaSAjZ0CpKdD71+VCY
	 evvAvO1bSin85bGpVSm2LyLV3iTmmpOZ75mKplP/O2RgHM8ojLTozCL+FL1krhYDqIItB
	 89Lfv6u3GeVCHZVVttwPlNqJgAVco0s1jOzd86QSotJwlX8ZuBftLajIMRvtwfz5rvnBw
	 Q3a0FUSEtPkqUbmzOB8wU1ulUpwX7UkYmKK4XpeR8INnLcjxhVNTctfDe9oLOI0YuQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E257606A338;
	Tue,  8 Dec 2026 12:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E257606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jkJJN6Yrbz1rqYH;
	Tue,  8 Dec 2026 20:32:20 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id A24D040574;
	Tue,  8 Dec 2026 20:32:47 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjm+BdrV24eAQ--.51777S3;
	Tue, 08 Dec 2026 20:32:47 +0800 (CST)
Message-ID: <71b40cbf-4e7a-4c3c-86d4-bd3d26525c46@huaweicloud.com>
Date: Tue, 8 Dec 2026 20:32:38 +0800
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
Subject: Re: [PATCH RFC v2 2/2] ext4: don't report a truncate's -EINTR as a
 filesystem error
To: clusk@northecho.dev
Cc: Christoph Hellwig <hch@infradead.org>,
 Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Andreas Dilger <adilger.kernel@dilger.ca>,
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
 Ojaswin Mujoo <ojaswin@linux.ibm.com>,
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-doc@vger.kernel.org, Michal Hocko <mhocko@suse.com>
References: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
 <20261207-b4-ext4-eintr-v2-2-5131ab55a302@northecho.dev>
 <axfGB6nWH1EniIA9@infradead.org>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <axfGB6nWH1EniIA9@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgBnUZjm+BdrV24eAQ--.51777S3
X-Coremail-Antispam: 1UD129KBjvJXoW7ur13Ww4kJry7Cw18ZrWkZwb_yoW8trykpF
	Z0g34xKF4kGr97uws7W397JFyFvw1Syw45CrWqgrn7K345XFnxXFy7KFW29FWagrn3Xw1j
	qFW0va47Aa4kAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUIa
	0PDUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

Hi Christopher,

Thank you for this fix.

On 12/8/2026 4:55 PM, Christoph Hellwig wrote:
> On Mon, Dec 07, 2026 at 10:12:30PM -0500, Christopher Lusk via B4 Relay wrote:
>> From: Christopher Lusk <clusk@northecho.dev>
>>
>> With buffered_iomap, ext4 zeroes the tail of the EOF block through
>> iomap_zero_range(), which fails with -EINTR when a fatal signal is
>> pending. A truncate whose zeroing finds a fatal signal pending gets that
>> -EINTR, and ext4_setattr() reports it through ext4_std_error(), which
>> marks the filesystem in error and, with errors=remount-ro, remounts it
>> read-only.
> 
> Can you create an xfstests reproducer for this?  At least XFS would
> probably show the same issues, maybe also some of the newer iomap
> conversions.
> 
> The fatal signal exit was added by commit d1908f52557b ("fs: break out
> of iomap_file_buffered_write on fatal signals") which really was
> primarily about actual write operations, but it also ends up affecting
> zeroing und unshare.  I think for unshare it generally is fine, unshare
> very much is perfectly interruptable operation.
> 
>> A truncate-down zeroes after it has recorded the new size (and, with a
>> journal, added the inode to the orphan list), so it can't back out
>> there: have ext4_truncate() zero with iomap_zero_range_nosigcheck().
>> Its other callers get the same: cleanup after a failed extending write,
>> orphan cleanup, eviction (which sets the size to 0 first, so it has
>> nothing to zero) and fs-verity setup and cleanup (a filesystem with the
>> verity feature doesn't enable buffered_iomap, so nothing changes for
>> them).
> 
> In general I think a lot of the zeroing operations are once where we
> don't want to randomly back out.  So I suspect the better fix is to
> opt into returning early on fatal signals.  Write and unshare would
> always do that, but for iomap_zero_range I can't see a single caller
> where allowing the fatal signal to exit would be a good idea.
> 

Yes, I agree with Christoph's suggestion as well. For ext4, both zeroing
paths are confined to within a single block, which is partial block
zeroing. This is inherently a short operation, so it probably doesn't
need to be signal-aware.

Thanks,
Yi.

