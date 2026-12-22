Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919838;
	b=YgjvpGH71NdrIJzyDehOb/pg0KCq0Qz+PBv9RaDoCjFLo5ousuDi2x18CJ/kccnR5q4O
	 ThhJs3LBSJTsNWvOejXUrK/kMvevQX/cVI9UPfiFWAjzQF8cZOdY7dTnliraiGcfvrn7n
	 xGDG2D0rRiAHjutPoKmzjPcxcXtYp05VuM7yDfJXkf9HWijyHZsdMJhuwWp6aa/gjM4oY
	 +BCRu5kch19Wtp0M8E15d2Ns3vuayvvzOhXlDjXezD8JXoHPKRg6wpNhj6CH/e+FnHQal
	 BTyGoZfeTNGPVf9QCtiIonQa327Dp0Okb4b2oaMP6EChjM517io78vMyGawshKu1GQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=Ue18AAlwQd+vHiky/DKuHPB8wG+bGE4NV7EIuxhTWYQ=;
	b=1mTWP/OfuDxUaMaA7AEz65XwsGVS8LGb2kgRt4QQdYV4fwsaR68hutgU4ZJrLTGJVErN
	 BXyXu9QJ2F5VtI6bO1vJ3iPdMpXSCLZY4vtS46Ig8kQRrzyTj6UdRYX4DzqAaE5KPIpZ9
	 tc/JoLP1Gz3Gj3qDS8t4J0AA4GcMjqEidLSn8H9EiQWYm3sBRJzISoqlN7iuiFIZhZu6u
	 1hSqVMQNWH0RyS5bODh3ICaZY4CAqM+BI9XENleQEd15jJx0QAykmgvMfTtaiqtjapfwB
	 xoUt9yNS/YjzD7P7wkmFOw0EI8mos5ArhRb2hNFeAgtF4BPns0Kn6svxovzVpqC5PNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=TtFdxAGd;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC642606A31A;
	Tue, 22 Dec 2026 06:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC642606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=TtFdxAGd
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jtl9H6GXlz8XrrJ;
	Tue, 22 Dec 2026 14:10:27 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797919827;
	bh=cSUUzhazBvnpfoJfYeui0sIVCDQd/Tgh9MJ/uBYAeVc=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=TtFdxAGdS45UZMvgB9zMiu0KEP8tdjioO/bob/9jZs+jMd8udQw0eNZKErnPj3uQI
	 HmgHoqesRV89oKeDYbIAD6oK9U+kbLROLSxYimRffn6H4Nl9WwSHsyrCHXgwEdyUox
	 2xL8ewNHG/AfrUB+i6xMg9UGB94/1BA1JDPz3dW00rG+wLBN0CPRlMJbcR5WSA1/My
	 y3ogY6txwupAVgGKTAAc/vy5bg+yp54Sg5PTKX63xWh95rbtgub8ssKPNs/kFsfR0P
	 jHjo8ble2Usm5r3e+ytPcL5pIa1OyueC9/TBlz2tqMEj6uiXMGPvGwjAtpMNJhcfXs
	 O17Vqh/bIyKHw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BM6AIS4017033;
	Tue, 22 Dec 2026 14:10:18 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 22 Dec 2026 14:10:20 +0800 (CST)
X-Zmail-TransId: 2af96b2a144cc31-0559c
X-Mailer: Zmail v1.0
Message-ID: <20261222141020220SRK7hR1a_rruuYRcca6xz@zte.com.cn>
In-Reply-To: <ayKLRbbR-WkBauwG@infradead.org>
References: 20261215202321957gMPzwzHLKudZhnVRvhNPh@zte.com.cn,ayKLRbbR-WkBauwG@infradead.org
Date: Tue, 22 Dec 2026 14:10:20 +0800 (CST)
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
To: <hch@infradead.org>
Cc: <cem@kernel.org>, <linux-xfs@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSF0geGZzOiBjbGFtcCBYRlNfSU9DX0ZTQ09VTlRTIGZyZWVkYXRhIHRvIHplcm8=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BM6AIS4017033
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Tue, 22 Dec 2026 14:10:27 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2A1453.000/4jtl9H6GXlz8XrrJ

> Overly long line.  But I think it would be good to factor this into a
> single helper that also brings over the comments from the statfs side.

Agreed. I'll send v2 with the clamp factored into a shared
xfs_freecounter_available() helper and the statfs underflow comment moved
into the helper.

> Also can you wire up your reproducer for xfstests?

Yes. I'll send the reproducer as a separate xfstests test that checks
XFS_IOC_FSCOUNTS freedata does not exceed the filesystem block count.

Thanks,
Shao
