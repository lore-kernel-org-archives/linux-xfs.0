Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203236;
	b=ExeqKQJcJJlpKhZ/XFDCnlVfi006cepufa4K+Zd0xq3krbiC9usJvKPyt4Ke2F5YdxpR
	 sROdGlVqICmDR/aSoqesqYnGp6ZN8k+niTK6coLhdWJPyY6KOTheHR2D6FGF9XtKY2EK8
	 wjOCh9h7FyWCcWDPj/+KvAdo7rhAKaMbWkzBSHE0og3WmSXQh2FEkTMpQUVDv7z6NpkBy
	 la5nhzr9iWr38fYKOfUbS1NDwKRBI73V9Nvdr4C8wVbcx2lbmq7VhTLb2MQZrAgKmLcAe
	 hSQtbdNZmDKQMZ9Q+JXXFpwxtDKev2HrKh5/LHp05RgoSCg/w5eS/M2i0LPvQVfEoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203236;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=GpBa6qz/Q4KwydSVgLsArbR3s6xQogldhweZQMoJ/y4=;
	b=Aq3f/r2zl0LILHVQSFO91yBF2UyNBkEOtnkkNSDhkGJ2YGhMuzJSsBK1OoKzm6F6jei2
	 8V1mg2cfs7aeO4lGCnA5AwT9qD8UeX0Y971pY/OT3zCjrkj5dQbqPq6UEswBDmLNavt72
	 5OdY39+hct9+UArin8nFs1BzkKq3m7CFDIr2P9qcuPCCXUTw0wD78JEAGeEO9vl4FBXwu
	 Zo2rxyWgIGQaS0zeqIeDbrJBRfvGyxDa8HVheC0XU9xg8BOOQGqKded2yRY+zRr/aGbsh
	 8CMMHoksA62kpGp4gpSxbm9jO0kSzKAO33sIfT26aKrkLCv8YjohCzoNi5+h+ZHb3lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=URzoA+85;
	arc=none smtp.remote-ip=95.215.58.140
Received: from mta1.migadu.com (out-140.mta1.migadu.com [95.215.58.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02D9606A33D
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 09:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02D9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=URzoA+85
X-Envelope-To: linux-xfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=hDJEFcI0u0IQOsfJ/cCAnAc7tVaES5EXB/lXQfGKTBI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796203234; v=1; x=1796808034;
 b=URzoA+85YOlYd14PKVAqSZQLkl3lyD1bDsuHdkmWpYIfWY/DEfoADGBn/AoT+de7tNFEv2I+
 lDOe8In6ejrYCwfl72JkdS4/pXWZZUY+6oM2qq21DxZ3dBkcdMATFZ1HmYasi9vhq93uTHR1nnI
 DggsjFWwhIyxlsVF7um6dI5E=
X-Envelope-To: linux-xfs@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 264c7c6c2b7dd311;
	Wed, 02 Dec 2026 09:20:30 +0000
X-Mizu-Trace-ID: 264c7c6c2b7dd311
X-Migadu-Flow: FLOW_OUT
Message-ID: <903f1523-bfa3-4cbd-9b46-9e4f7cd153e4@linux.dev>
Date: Wed, 2 Dec 2026 09:20:26 +0000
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
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
To: Christoph Hellwig <hch@lst.de>, Fengnan <changfengnan@bytedance.com>
Cc: Christian Brauner <brauner@kernel.org>,
 "Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
 tom.leiming@gmail.com
References: <20261201034922.203226-1-changfengnan@bytedance.com>
 <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
 <0afaa2fd-95d8-4b83-b863-bce2cc267ac4@bytedance.com>
 <84dd8106-5b90-4245-a44c-59375382e54f@bytedance.com>
 <20261202082008.GA5166@lst.de>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261202082008.GA5166@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 08:20, Christoph Hellwig wrote:
>   	bio->bi_end_io = iomap_dio_bio_end_io;
>   
> @@ -368,15 +361,26 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
>   				bdev_dma_alignment(bio->bi_bdev), alignment - 1);
>   	if (unlikely(ret))
>   		goto out_put_bio;
> -	ret = bio->bi_iter.bi_size;
>   
> -	/*
> -	 * An atomic write bio must cover the complete length.  If it doesn't,
> -	 * error out.
> -	 */
> -	if ((op & REQ_ATOMIC) && WARN_ON_ONCE(ret != iomap_length(iter))) {
> -		ret = -EINVAL;
> -		goto out_bio_release_pages;
> +	if (pos == iocb->ki_pos && bio->bi_iter.bi_size == iomap_length(iter)) {
> +		/*
> +		 * Only async bios can be polled, and polling is only supported
> +		 * for single bio per kiocb.
> +		 */
> +		if ((iocb->ki_flags & IOCB_HIPRI) &&
> +		    !dio->wait_for_completion) {
> +			bio->bi_opf |= REQ_POLLED;
> +			WRITE_ONCE(iocb->private, bio);
> +		}
> +	} else {
> +		/*
> +		 * An atomic write bio must cover the complete length.  If it
> +		 * doesn't, error out.
> +		 */
> +		if (WARN_ON_ONCE(op & REQ_ATOMIC)) {
> +			ret = -EINVAL;
> +			goto out_bio_release_pages;
> +		}

Note that we are still hoping to remove this now-duplicated check:

https://lore.kernel.org/linux-fsdevel/20261107-blkdev-atomic-bounce-v1-2-f66344262096@columbia.edu/

Thanks,
John

>   	}

