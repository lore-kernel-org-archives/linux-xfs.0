Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424778;
	b=nIwMLpf+rKSuQISAeaNOfCUKJDYWukH9Xmjw46VVeRkRALUHopjBJcIBrpGiCNifkbvS
	 aBunLCNtpWwOFB1MHHKfbq/dnCzl4lYI0x8EOFs37IAny+A2agyKKZ6cnHXePPYPxn/sr
	 78KdWkg1w4hUPpMelrQSxshqX8LDwRbh9zQYjnbXsiODQV+BimoujfbeNojCI63tGBAA7
	 9dDRPTta8+oR8eMWBV9193+2I4ViZyrl3Re/Igqxo4e+K9O1bj5CDqolnMPSgn5t/ttzP
	 E6yOJBmMnQBb/BzszB2SXW6p8JtCceBu7O/TOUz6CLkMTJfdtdvXl64jX/1u+PdJNdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:From:
	 Content-Language:Disposition-Notification-To:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
	b=RPRV+AkD2cCyZ+WoUJxLD96ZeUVkaa0yvD6u+IoPVPaJt+s5pBSo5GEuYAtKn1f/AwHZ
	 CzJe9KjXEEkmYdpvYFL3qLwV/GIbDx0658zVMVBhAEczO/nX/i3rD0gwGirk3VvogCzvy
	 QhsuhcC+L5GTt4MZmoJl9DtQXiZi6SdfUvL2cO/gl1OHtledi4zrH0a4QqX8ptR4iL1jT
	 b0dkZuXGOpcpOiY7yR6V9FvWyVkvnZeL5pm6DYfLOfI20n0/hI18MlDNQiMBqCqJcEqoG
	 6oZL3jE3uTu4AndQ4rpgFJf0dPr6JyiRk10kDYrlY1VWcBHMb5bwWVOceszDxHTlV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we5cppnV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EEDE606A320
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 12:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EEDE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=we5cppnV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so16062955e9.3
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 04:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424776; x=1798029576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to
         :disposition-notification-to:content-language:from:subject
         :references:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
        b=we5cppnVGZn/tVBsgP/KDJdfg90lcS9RoLYb+1vUn5skZCjDm44BCmVcxV4rAEjNkc
         StKZkUUWraZEyhKKtTnXHTlfv84/y4kua+OhALNS3/mXKE4SwWWXPJhd5KegjRRfZyM6
         ZVQSDn0K/cK1EbdPAGos16E+pn+8nYqXrAbWSR3imRSicLxzwZV32KA29cfUP4qxNa3M
         xm8mTQ4hEp2F+gU1wld0n7IkTlk2VFsWS5dQLCEBElIPnLeeoGHQLxao+Frhy3aYIAH6
         WA4OltIxoW1RPgXWLtH9AckBgxk7fZPUKcRcwcbtZuw+RT/ZCXuxzW1M+MApXTFYDWEi
         2enA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424776; x=1798029576;
        h=content-transfer-encoding:content-type:in-reply-to
         :disposition-notification-to:content-language:from:subject
         :references:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zmGtxa6M0P3H5O3FcPdAIec+Cqg35mz6lEF1ECYeNzM=;
        b=0j97vlZbBMxw5kwDmaKtyjXM3I7yklMKcyw7iOG0pzYWdA18dI63e2b720/Ijxhjhp
         9Xorn1lp5LU62hv8VT274PnonzNrS/zgmpLSuLQfc9QBX49GOSOW2AbXh4TejyYK5sle
         X3bZDq8IVcpE23/NjVva7gbt0pg9RDV2dpjLIQWd60k0Gp5Fp5WhQkcL00uKrCC5aka7
         WwxE8t/1BJWA5/vU9OHDcNHqMPUwytxgftxdEBbVuSt78tQmLEAk03Y/LA+7oPSlwrgg
         zUaLDsRs/gXYRBaZr3zaHdgTgroaXkIz1YHol7nGKrKPwAYors5SfG6+ZDCPqXJaRWcQ
         YKiQ==
X-Forwarded-Encrypted: i=1; AL+hErG+TrmeLkG8it1mbsaAn7flm28xS7eDyD6b3AxA0lYF7uIp+VAvFFA6kaNffj2AxByYBhV/cblkUAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFK9GIaWVfqpiD4jJHex/qDNM66YYlOZS8FscrZlqqNrYSdRa0O
	s51RQ5PfqO573TvAv0JiFRu/F6DuhwC8LVk5SnYvU1ZX6XyRi1piZAT2
X-Gm-Gg: AZFdTZdqqY4nq6dNbiDU4NAN3Rlt7tIBhnzE9qTicA2lIYfEIgVp+6a/VF5YBsLWzxh
	Ile0U7NaEX86ZKvLoTEe31HTuoGr3jTbDuoqj0F/naiLYio2IvU//Y5opxnvrMiLpPrB88QaTqU
	chhGSAbMZoPGYfw1ULgf+fO4i7uk91Gr6QMURz2EaREamKsIcnCY5YhuUnicfStIuhzdi2OXLl3
	6iwJADzD7RO+B+A64qhMQt+UsJ4gJbDLpQZOhyewD9wEMT7hZxNpSkxsKqjqA4CJ5Eu4tNouTuK
	DU9mXhd66Jmd2FKtkZEbgHMO/CWSlNMlptoRfpCbEZjQ3exsfGMbIZCnxJlwz5GPRi12pxLwzIq
	EAbeAz+jOhSAc3QMz6biehJuKXeaSOnGlRVqH1dBzjH/ESnfqYNqDO7PYZ+kZ7dFS+Cz2BR8Q47
	3TdAQnuAIOQ4odh2d64LTvWvKFjcCVanvrDAc5ie8gRXqpZ1ZGx13vlRyWCdaLce1lYBA2puY1i
	Ibx7+38rBpqnvgNKJmr2fHIFdELWtWR0PQYfFVF5fhlWPXSjivsVXxc3d1DL7Ophg1gZJ3DxZhT
	SHuWPa70OdBYOAPOl5HBHeVQIXmC++vL05dpJkrVPIIy9EOHIITkqWQ/MxIBvIyTXRQcPuUCrYr
	+ZoHn/xQqWCuWI0k9rVcU8n9TDmjTy4XdGeCDYClc9qdDmFA0rxFAtO8msfdvwQP0QCYjYq3IQE
	RKU18ZgAb+wSQ=
X-Received: by 2002:a05:600c:3acf:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bd97590e96mr15625635e9.4.1797424775619;
        Wed, 16 Dec 2026 04:39:35 -0800 (PST)
Received: from ?IPV6:2003:104:8f02:f300:cbce:f0eb:131a:feb0? (p200301048f02f300cbcef0eb131afeb0.dip0.t-ipconnect.de. [2003:104:8f02:f300:cbce:f0eb:131a:feb0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm5614172f8f.40.2026.12.16.04.39.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:39:35 -0800 (PST)
Message-ID: <27491206-55b1-4181-a5fe-cd52e12e081f@gmail.com>
Date: Wed, 16 Dec 2026 13:39:34 +0100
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
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: wqu@suse.com, linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org
References: <cover.1796980162.git.wqu@suse.com>
 <44f8a0e51ade16834e057e2a2bda78873f023177.1796980162.git.wqu@suse.com>
 <30e14803-02d1-4426-b620-6ecf3451387d@gmail.com>
 <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
 <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Subject: Re: [PATCH v4 2/2] btrfs: always bounce direct reads for inodes with
 data checksum
From: "Saverio M." <saverio.pub2@gmail.com>
Content-Language: en-US
In-Reply-To: <ac2ca687-55d6-4066-bb41-46be0a3d3be8@gmx.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Qu,

I tested both v4 patches on top of btrfs-devel 6fdc6382d96f in a QEMU
guest, using the reproducer from my original report (RAID1 on plain
loop devices and on dm-crypt, with and without workqueues).

Without the series, every shared-buffer mode returned EIO, and
follow-up direct reads found bad copies that Btrfs then repaired.
With the series applied, all modes completed with no EIO, no checksum
failures, no repairs and zero corruption counters, and both scrub and
a full-file verify were clean.

Tested-by: Saverio Miroddi <saverio.pub2@gmail.com>

Thanks,
Saverio
