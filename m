Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016336;
	b=GFe04zeq1uM/gQg3NBhwKhBY6M7HN99b8HCd45ac9bK3ohHhmYWPjtvIw7vKWLimruFr
	 yqX9TW1Ua1U49a398rW2WWyblZ+m6kXvemUpRswH1ljDkXC0mp3samWnTxarWOSiyBLxb
	 H7uHynWCC0VlQD1hyLjIp9jgSqKlCvefqsEZcagifZK1XxkFsma+j2+Y5ggsf7ih+qUL+
	 LWkN5ZnnZLjOtO0yUiHWnzp7ZNZuPqxyNYzpSQtoi96SmaAt9eiMkmvN0CdAaZSP2Fpdz
	 5q7bGeK/6ApOIFGw6PlGIADTPqxz4nkSSi0tgCXu6aYKnOBoVcIvEOl7aT2w16gf+9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=3L5pwfx3pgtYH8ebIqWitg1zZciMgpDog9Rq5Kf1ZwY=;
	b=GKDvSWpiSj2IoBcaJvR+iusi4b3bN+trECSllK+lFBZQnu+5yfe2OgEBwwOi9T8upThf
	 EMdb2/pCrHSd1sHKGcQsjzkGAcjBw0B+ej8Nk6kbe44GUmQvLBtngaYop2AbN7iC6Ug28
	 tZDfhZdbNIyyi/loeXYw9yF1PP6WJzv0X3+t9I1D0SOUgdn1OjdlrQi8ntwtRR/UB+K1y
	 Jq3rjooOe4U5wXMVZHU8xkv/osZYTCkx4vg8x9m0tPSFp2zFi+ySCBjBA59hawxhWC9Fo
	 Jmb3bPFVtGuV6sakgrGHyZ/iqgc4XCSQe1nKVMBzNVntHObD7hXAXZ8tP10MzKYOvCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=mg0CzKYF;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9DFB606A682
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 08:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9DFB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=mg0CzKYF
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvQs958Nnz8Xrrb;
	Wed, 23 Dec 2026 16:58:53 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798016333;
	bh=3L5pwfx3pgtYH8ebIqWitg1zZciMgpDog9Rq5Kf1ZwY=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=mg0CzKYFNMrLoLRqpLakKpKuFQU2ySJat0PNKim3nWAc0ztUtAoWJlPhfzLSTEGSu
	 LZUEHw1nj1jmPWw7Zm2aCDs7bvK2hGjOikbGVicrjT4KYYIWX+g0e+ANwtAxaLfGST
	 O3Z3YjCIV1carBdoAr+ATgHGVp8jGbSkjI5xmKWWaCb6Ae1PJAROQl3w+Dy3kYGck9
	 mbF4sUmNa3m5m8peIEiZ+mp8bSwHDgW7jePjnUx7/c1NmxPptLS9PRohm7oRTUQex4
	 8+MFYMUabaiJhSR8P5oAGvgNyF8Bjga+iz3lCAkRX+fsyO1QNfNZHVD2zW4eX22Ud/
	 UkK3zwODiEJwQ==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BN8wkMV021495;
	Wed, 23 Dec 2026 16:58:46 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 16:58:49 +0800 (CST)
X-Zmail-TransId: 2afc6b2b8d49722-68732
X-Mailer: Zmail v1.0
Message-ID: <20261223165849051hSeko0GSu45trGDYcpRV8@zte.com.cn>
In-Reply-To: <sashiko-outbox-284249@kernel.org>
References: 20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn,sashiko-outbox-284249@kernel.org
Date: Wed, 23 Dec 2026 16:58:49 +0800 (CST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-bot@kernel.org>
Cc: <linux-xfs@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0geGZzOiB0ZXN0IFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdW5kZXJmbG93?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BN8wkMV021495
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 16:58:53 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8D4D.000/4jvQs958Nnz8Xrrb

> [Medium] xfs/843: sync does not flush XFS inodegc before reading
> counts.freedata

Agreed. I'll flush pending inodegc work with xfs_spaceman before reading
counts.freedata.

> [Medium] xfs/843: unchecked _scratch_mkfs_xfs can silently mount a
> stale filesystem

_scratch_mkfs_xfs() in xfstests already calls _notrun when mkfs fails, so
a mkfs failure does not fall through to mounting the previous filesystem.

> [Low] xfs/843: comment inverts free block counter behavior during
> reserve refill

Agreed. I'll reword the comment to say the free block counter is not
increased.

I'll send v2 with these fixes.

Thanks,
Shao
