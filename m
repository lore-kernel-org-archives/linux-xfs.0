Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481360;
	b=YQWyD0NYuNKRKMu2/2q6jShrvLbzchM70okFGkUiUOKHEbqoA+vR6aoJxYn3T/PN8ifi
	 r/3Bbay817FyDB42MrbUUZR1jzgRJ22jKSMLZYdarje+kyMneYpXTOQ2aIfrfzp1Ofbcu
	 sjdqWD5bnWEFtrdqhRYeM+FFl0bVAizU3hxkp3k0N+zBjapOllKaToxch8U7xPL9QaXt6
	 YMmrfpNe/sN/oFb+BK1IelYQx/g0QKObp/kWYeTEr7Vpves9USN56j0DvLYEuc7rxgA2l
	 g2edMiF6HngKC0GIgm3/oj771fHWEMLM6P4wtVWE8dkTyw3c9QZYK+AfDY2fgcaCFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481360;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=gtfdEvOy1rdDEVaTmVkeYTucR/QtViudNOdu1i3iwko=;
	b=kVUMkxWEI3GphTsw7rVu0W4gFe4MEwuQkLKNVV5/s3SDbpoWNfnngF28ycPBfe5DO3TE
	 4bTp4n0uFAe40PtMzLKK3BKAps4qUP0egTO0P4vUKJWBXdBiKHHpyILB/Y7NEiPyreNLz
	 Q7shyvs0YuXjor2UbCBtGxln3aHUB0Mtcbzh1jPr34IXrAISSjR/aixWW3Z3VVgprBTem
	 oSMslej8SItk7bEl4mpqdZd8nmCh0d5WkLtujQxeGa5tD0By0bA74qh+QiQOmnE6mKfND
	 zGheaNGfYdZyqq2uxtn7142FFRF5B1nj1LRj8bxza4LRtaTYWYMrDMNaSTOX4spheLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CUo28sBD;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA411606A321
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 04:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA411606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CUo28sBD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gt
	fdEvOy1rdDEVaTmVkeYTucR/QtViudNOdu1i3iwko=; b=CUo28sBDyJE5XNHcBw
	pcaegHutOeBidP7GiX7SDss4CbH8l3C02pvaZDGWBYtPFU62KGMwljCgHbp7ZV4+
	pdULaYZ12vcO6yf/zfS/10NL7/DQGO1O/HqvVIVu32Vl3UZMlU7bj7SKJU3XClo0
	tasSa5trnH0DBfpPQGfaibQIk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nyJeYyNryxcsPQ--.25966S2;
	Thu, 17 Dec 2026 12:21:51 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Eric Sandeen <sandeen@redhat.com>
Cc: Shida Zhang <zhangshida@kylinos.cn>,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	zhangshida2026@163.com
Subject: Re: [PATCH v3 1/2] xfs: reuse the refcount cursor in getbmap
Date: Thu, 17 Dec 2026 12:21:49 +0800
Message-Id: <20261217042150.2327083-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <e423d2c4-b1d1-434a-bdf9-10b308f5f43f@redhat.com>
References: <20261216141454.1903868-2-zhangshida@kylinos.cn> <e423d2c4-b1d1-434a-bdf9-10b308f5f43f@redhat.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3nyJeYyNryxcsPQ--.25966S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFW5Cry8AF17Xr1UJF13Jwb_yoWxArg_CF
	9Ykaykuw10k34jy3W3Jr4xJrZxWa4Y9343Awnaq3WIga4kJFn5AFZ5ur9ay3s3tayFyFs7
	WF15Xa98ury0gjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjD5r3UUUUU==
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5x+Tn2sjY1+DswAA3w

On Wed, Dec 17, 2026 at 01:24:46AM +0000, Eric Sandeen wrote:
> Weird. Why would 128 be worse than both 16 and 1024? Is this just noise?
> That 2nd patch may or may not survive review so probably best to justify
> this batch size without referencing other work to follow.

Yeah, it's noise - the control runs show the same multi-ms tail at p99.9,
so the batch-128 spread is just the churn workload being itself; the
writer p99 with the hold sits inside the original's run-to-run noise.
Fair point on the dependency too - I'll justify 128 in patch 1 on its own
(it bounds the AGF hold) and leave the %-of-peak sweep to patch 2.

The rest I'll fold into the next version.

