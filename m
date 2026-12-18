Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559069;
	b=yzBvh52aE5FMy4usX5a/qXJj9H4AfqLV/UtgeqS06F+RxqOvltPrJinD47WhPRHdvyVG
	 VFVaUsk/LvNG2DIvhi9FuUZanG1cJ0dkbJua9qDGWvccgdt57UiFIsjt0v5wGCgTAhd0f
	 pTu8DUxcqb5FVjCwnbVVmKBMfB/pzn+u8mz3IegPkoYs2ItPJnf96TyqEuhJ/tb4lETdL
	 gE6ZucY6mBAhFqbhcx+LbfjBYdc7oTXyNZUS61fFdXR8Jo9BBL7MLlDvmQgWMEG7W1JMg
	 zjSPw4wflWt7WLvCYDbNPbG5vAU9ZSQF7nw9XbM1MjC7AeTKJ7FDhl8BAWFoWi6kX/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559069;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=weDcYoP/oTddRfPk1HwtL0+q2gXsyvObj6kPykkHCCU=;
	b=TbvIzCNSumpiTLqW5vXoplfm2j8vtjmoe7E1GASIWt4vcKwlle1joz+4pAUpFVvSaKe4
	 kMQMLnt4EFt/0e6wlqFbWLyz1/BHlP6bdfUHmE6AubHBSDG4OJx4NYCEEkS5PBTQJLBzf
	 jNL0o1hbkjTy2Cg2QY0ulgV1DmL2Tx7SIVGEJnWBg+e8CBAXfRXfZkdVQgpy9l+umXhHZ
	 tcCCNJS7oEdwFLSPoRoBDV0YSM+4UfaLSxS/R1XXUroK8cp7H339f4uiY5uy9Z5B16mRz
	 GlEPXUIx2Seue9ykqaSZkieN9cZecXCxYjS1FZC/CDUnc5N6fMihihv4OXEMT4DQoKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T/b0tUXN";
	arc=none smtp.remote-ip=95.215.58.23
Received: from mta1.migadu.com (out-23.mta1.migadu.com [95.215.58.23])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEE3606A337
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 01:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FEE3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T/b0tUXN
X-Envelope-To: linux-xfs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6rr68DXb3zcD/aizu/9/3aYZcQA87ARELudrJuVRidg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797559062; v=1; x=1798163862;
 b=T/b0tUXNdpJxnNPOqFQXumYLK27+IX4OpKH5ij387J2Yd/xKcBHGnh0P3FFRzDQVqQnkk6dG
 01MxDVes1ZaTE+jvs+SFcZG8h7Yn2UH/B2xYjLf32ut3LeW9Sl1pPTAYYy3MNHOk+9lRzb0GocS
 r05T6kmeisRhq96D3NB2UE2o=
X-Envelope-To: linux-xfs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d7771d2d61ad781b;
	Fri, 18 Dec 2026 01:57:42 +0000
X-Mizu-Trace-ID: d7771d2d61ad781b
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 09:57:22 +0800
From: Mengmeng Zhao <mengmeng.zhao@linux.dev>
To: Yun Wang <arsenova@a7snv.com>, Zizhi Wo <wozizhi@huaweicloud.com>,
	Nitesh Shetty <nj.shetty@samsung.com>
Cc: Carlos Maiolino <cem@kernel.org>, brauner@kernel.org, dgc@kernel.org,
	jack@suse.com, djwong@kernel.org, hch@lst.de,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, yangerkun@huawei.com,
	chengzhihao1@huawei.com, houtao1@huawei.com, yi.zhang@huawei.com,
	Anuj Gupta <anuj20.g@samsung.com>
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
Message-ID: <20261218015722.sgc7rlxl4albqhab@zmm>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
 <axpeL7ftRbqG0GzY@cronus.toxiclabs.cc>
 <cda28297-1e40-4c25-b41b-acbda5562058@huaweicloud.com>
 <kYFLZfyVQ-aqQLrD-jr9-7funsfj-XrzWjXIxP--wEa5YQsMaRUTRvLahvBxrGDI412Wsvh22cMyjj15S4vWhEm2gyO9U1enaKCaHoBnjUE=@a7snv.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <kYFLZfyVQ-aqQLrD-jr9-7funsfj-XrzWjXIxP--wEa5YQsMaRUTRvLahvBxrGDI412Wsvh22cMyjj15S4vWhEm2gyO9U1enaKCaHoBnjUE=@a7snv.com>

On Fri, Dec 11, 2026 at 01:03:51PM +0000, Yun Wang wrote:
> 
> On Thursday, December 10th, 2026 at 5:24 PM, Zizhi Wo <wozizhi@huaweicloud.com> wrote:
> > Interestingly, the dma-buf DIO series ran into essentially the same EOF
> > edge case and dealt with it in iomap_dio_hole_iter() as well — Yun Wang
> > reported that reads straddling EOF into a registered dma-buf failed as a
> > whole, and fixed it by detecting iter->pos >= dio->i_size in
> > iomap_dio_hole_iter() and stepping over the tail hole instead of calling
> > iov_iter_zero():
> >
> > https://lore.kernel.org/all/20261125171600.4053585-1-arsenova@a7snv.com/
> >
> > That said, I think the real root cause is that iomap is doing
> > unnecessary hole processing past EOF in the first place, which is what
> > this patch addresses.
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
>                                             without     with your patch
>   5000-byte file, [4096, 12288)             -EOPNOTSUPP 904
>     (first read, inline, and IOSQE_ASYNC)
>   same file, 1 KiB blocks, [4096, 8192)     -EOPNOTSUPP 904
>   8192-byte file, [4096, 12288)             -EOPNOTSUPP 4096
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

Thanks Yun, it's exactly the issue we faced on ext4 dma-buf serires. 
Thanks Zizhi, your fix is much better.
Hi Nitesh, we should drop the EOF past check in iomap_dio_hole_iter()
in "iomap: add dma-buf direct I/O guards".

Best regards,
Mengmeng
