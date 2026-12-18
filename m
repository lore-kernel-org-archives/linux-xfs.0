Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601259;
	b=5IIkijVodeuiDWXIaNUBNwNMnac8/1wHRioFUqsBimXLwgniValfvZlbyti964LTn/Sy
	 iL6TqgWlfl8Wh1HBxr6o42biaSXj5JInZS0P2EMyVWJhfWmMpRtOsLoAEWH7cFUdqw2C3
	 ZifApjb/Ofoi/5DbcvoZRHNVeunVf169pzTNRupaN8YR0nlZ0WP3gmfIQQZHtCt+iAXQT
	 2I8lW8lZpKwGpGgHWM6NzT673kJhf/0Hqfa1qpVN3sBzXGG8t1TQ8qZZkPjbA8RBfQR5M
	 zP/UoxY/fFzH4thL6nKEUyYHYQDlH9FPXOUa1Q2R09zqHEc3ouuE5br2IjykkO9yo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=P6ghrvP1Qm+O6zAkdVVCMLDp6R/EhIhYiqNRc7DhElM=;
	b=VloRghRRTFgqjO03udjrqEbVDwurRynVx1811piPm1ksuEjTG/t54AC7i5PuAEN9Ks3I
	 DqLau8JHqF17ZhwMFC0/wodk0ssoQhM9OWngXsTrmx9evPMtlD9FH6OyMC2VolaAIC02J
	 3HbKLytzne8NnVtS576aHJxyHd6e7PCcmJ8+U2FL5qVSW7QnCoQLlAFxK60Y3v7oXclxd
	 y97YxmpeJRGDVSertHZSuSDv8csVJLnd3+7akLrDEZ9J3UwWc+FgDhvAbX37lNnZXsu7m
	 qgiNnIYpXrTa4j5Xg5/NCorv16VwsdiiCYPwhKsziuIKtFotlnZuL9MVxFzePH/3iEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHMS+OYU;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676B4606A33E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 13:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676B4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHMS+OYU
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso395469b3a.1
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 05:40:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601258; x=1798206058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P6ghrvP1Qm+O6zAkdVVCMLDp6R/EhIhYiqNRc7DhElM=;
        b=YHMS+OYUiDlwzh2Kpa1dB4J5s/jHVrYVfW5lj5iMakd9lZw4faBtq+gv/Fx4ojYIDi
         lSKoiyoC7kIMGhTIf0/cWvkY6GHdvtUHIwViuAaR9oAVIiyQcH492zaksVBxVha72Rms
         3kLFY1uSi+UITZK9G8qa5zt/8Dirhosq4AO+ZEFcGTIXpw+wT7JQdNv57mKUyJHV5hmr
         76vIqZsBfq7qD/Kw0crpRhVaRopJwBouhaXN7pCZyINPtYLfMJyrkz2HrOLJ08Fs9Zxe
         EKv3gUtb/kOBrYOexnisKNRjKJfHRIP6tOf3TIkDfh3kmcMRQCHwFCc3T7g4QWfa9zZn
         kTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601258; x=1798206058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P6ghrvP1Qm+O6zAkdVVCMLDp6R/EhIhYiqNRc7DhElM=;
        b=YVeKcX1cZWLaPgHNWYu3KRFgcMdBNiVEGsyL8tZBDxgYKkm7zTM9K43enHpC96GXVE
         f0lyMXquC/iKa6sLmOS6cerkgAb6N9iiEtVIV1zcOH6X11ps0N1ScvZcjOV6bj2l5MK6
         LWY9Z9cYNaKuGmZNLhO2rrCl04PRyffDfxiY/OubcZdU9WEAJ1yF7DARFfLXdJUIsZuQ
         jOdxMvMd5xWYBcYdxeUqQX5/mSI3ha3Wu4nEcA3qnKvyK/RP+H+SPe+YG4IVG9XIZo8i
         0SkZWdWfJOqxdfmjTXqNNnrwkTNaoItMVO6JXHM/Vw+QmJHM0UHnnsvGQLjww1mlEQQB
         YNNw==
X-Forwarded-Encrypted: i=1; AL+hErGJ+hAGahYAX68FDROef80L/htfqRyynLgEp9DISeYQlK4I1NLX+1znPfrot7n+MQB0IyPxZjZYn6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn25v3LJush6XFukx7DD33seXKHLskJLUrTpEro1sMYPuqxERS
	j4GsycucW7J/2+BGT99JmHfECMnfKL/QYRdCWsjvWlVSv/Wc+IHP9KJj6jT2RK1UmoQ=
X-Gm-Gg: AZFdTZcGpeGV1PUsT1iVNMEjNBiwlWLxANIt1tfEvrM5r6Uihc4Ema3Rj5rhIRlk5DR
	fED2D5WdNI41jxW1ztrYakLH8LOOJztcTaBxLuFadA7b0LXjMo8xnAturzxic21Cy8X7qB9V19e
	bleOMBDzIOpDPQGdadGl90mxk9oyrVozRQUdMJF9Ze6eMK45YYkUEWRLls0AMuvYpTiHegQbOnO
	0KRpl7rT8GQUEyp2SrsgZvbAQFkz57ufnbxqkIHfhdWo5oefIq0+Rt27Nn5mblxaIHXvKjgxMoO
	FyYy+aSQJ09GS6DNTA861Rj0Oo3YPt3xCFCRbr10reNhHvH5M16l5jA1xqhtabKxZ1tKP2d72Hz
	+BOhp96Wze3e/SYTmjHupBib7iY45UMf8Yqb/ZGfdDxyMCovGRdi/vPE7Ni1L4LRcv0jd8+sEkf
	nrttF3VUesMxGHbuKCpLcbPwasFNI90M99EYNrus9Tgw4fvbzKuoJo+3i8vdOa4CjK0PQzSJX6U
	tI5xVhhXU9D9CGpGGyqe95ZZm/rPY4KmBOw7GDs1dxaZY3xmfUDReVLkeFL9LwKFUNMTB2Wz4Xn
	ymmY40gJwMvoL0oZ/Wm4wr+bIvRochCfEV0K+wxvvgbTWOOycoyZ9GZqNXmFby8Jfb1+t5icR5m
	T3edKfOStiMjm0jM=
X-Received: by 2002:a05:6a00:a90d:b0:8f2:2d23:345e with SMTP id d2e1a72fcca58-8f22d23369emr1542565b3a.44.1797601257615;
        Fri, 18 Dec 2026 05:40:57 -0800 (PST)
Received: from [192.168.50.131] ([101.71.39.239])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm10973976b3a.0.2026.12.18.05.40.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:40:57 -0800 (PST)
Message-ID: <808e9568-6326-4c5b-b313-3a16803272b0@gmail.com>
Date: Fri, 18 Dec 2026 21:40:45 +0800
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
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered
 path
To: sashiko-reviews@lists.linux.dev
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, tytso@mit.edu
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
 <sashiko-outbox-272871@kernel.org>
Content-Language: en-US
From: Zhang Yi <yizhang089@gmail.com>
In-Reply-To: <sashiko-outbox-272871@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/2026 7:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] ext4: mapping-wide AS_RELEASE_ALWAYS adds hot-path
>    reclaim/truncate cost
> --
> 
> commit 70e7f311bfbc62548eb00cdb1bebdde73f6df489
> Author: Zhang Yi <yi.zhang@huawei.com>
> 
> ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
> 
> This patch sets AS_RELEASE_ALWAYS on non-DAX ext4 mappings when enabling
> the iomap buffered I/O path so partial folio invalidation reaches
> iomap_invalidate_folio(), and clears it when disabling the path.
> 
>> diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
>> index 07a62d8569d31..0a4793c7f71b9 100644
>> --- a/fs/ext4/inode.c
>> +++ b/fs/ext4/inode.c
>> @@ -6260,6 +6260,16 @@ void ext4_enable_buffered_iomap(struct inode *inode)
>>   
>>   	ext4_set_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
>>   
>> +	/*
>> +	 * Let partial invalidation of a dirty folio without an ifs reach
>> +	 * iomap_invalidate_folio(), which can create the ifs and clear the
>> +	 * dirty bits of the invalidated range, and avoid the race between
>> +	 * partial punch and writeback, which could otherwise write to freed
>> +	 * and reused blocks and corrupt data.  DAX doesn't use that path.
>> +	 */
>> +	if (!IS_DAX(inode))
>> +		mapping_set_release_always(inode->i_mapping);
> 
> [Severity: Medium]
> Does setting AS_RELEASE_ALWAYS unconditionally on every non-DAX
> buffered-iomap mapping add avoidable reclaim and truncation overhead on
> clean and single-block folios?
> 
> With AS_RELEASE_ALWAYS set, folio_needs_release() returns true for every
> folio in the mapping, bypassing the inline fast path for clean folios and
> single-block folios where ifs_alloc() never allocates an ifs (e.g. without
> CONFIG_TRANSPARENT_HUGEPAGE when s_blocksize >= PAGE_SIZE).
> 
> In shrink_folio_list() and truncate_cleanup_folio(), every reclaimed or
> truncated clean folio now takes an out-of-line indirect call into
> iomap_release_folio() or iomap_invalidate_folio() (with
> truncate_cleanup_folio() also calling folio_cancel_dirty() twice).
> 
> When buffer_heads_over_limit is set, shrink_active_list() additionally
> performs an atomic folio_trylock()/folio_unlock() and an indirect call to
> iomap_release_folio() on every active folio even though iomap folios hold
> no buffer_heads.
> 

The extra overhead listed here does exist, but I do not think it will
lead to a significant performance regression.

First, ext4 currently enables large folios by default, so a folio
containing multiple blocks is fairly common, and when the block size is
smaller than PAGE_SIZE, even an order-0 folio is already multi-block.

Second, only in the relatively rare single-block folio case do we take
one extra pass through iomap_release_folio() or
iomap_invalidate_folio(). For a clean folio without an ifs, these two
functions only do some folio state checks, and an empty private check in
ifs_free(). There is no locking, memory allocation, or I/O involved, so
this should not become a critical overhead on the truncate/reclaim path.

I also check this with order-0 single-block folios on my machine. In a
pure page cache release/truncate scenario, the extra overhead is about
2%, and less than 1% on the reclaim path. In end-to-end scenarios that
include other normal overhead, the impact should be even smaller.

Therefore, I think a mapping-wide AS_RELEASE_ALWAYS is acceptable.

Thanks,
Yi.


