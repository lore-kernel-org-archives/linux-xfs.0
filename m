Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523040;
	b=mAN7kansiOpl2NtaZSNcG2mPTfyhDGN0NGV4m4drrama0WSYKjp59+Q1ozGi11PNeq/r
	 m2+FfayaNXeWV7yVa1MUWf1+p/IKpa75SD4cxd9tE2RGojlIlFZ67yd4DMBGBKqCTNd6r
	 2M1vtGliwttnmYcIGjZ24SLjmew24pVtFiE85TsvjNPNOGkUMTgqhXH6xze41YPdSXMbt
	 ATEX3fMovJzZlaS+WdN91+quBU2nJHHpTGztgduc64jeO/BK6huTnjymoD+yUKL620DS2
	 ecQKkRXMgwStV8Z9viUdJycS65KfUEroMB1shOHwgsKRmoy5fpyzv5JoBeK83SG7sNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523040;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8+EFCzbz3tGvpPfpLF7Xd/unxyGe1+dCPj4dmgJIKqQ=;
	b=0fCezAQeqqC2aAhGimjtOHD871iSP5gedV6ZY7VY70HInvw+o2MlI5b2bwQ0SKqG2y0O
	 u+2byYOGmLbtprqmtxr/ifMZxptocJEnmMS2SfQYIrEHy7zpt8Qc/BbYd1LnXqgGG8yRd
	 dPm4Cy3exqfGsDcmjM/15h3fpCQtDxZTNqdLqi/c7YNzHLyf8Q8vjVhwv4RPi+emExDun
	 GeJ6zqOlUzAU4KRogNUD7mwcaSJSA0TR7u17jme0M7UkYhLP3CxjWiRHTizyDhCsWZGZq
	 ToaSkzdEFh5WKWkbbU3qJ8itGbKLg/Pq08D0687FLSjgqHL322YFR3Tlrsn1T6zeUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=CKDJj+w5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hknUki7S;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D803606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 02:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D803606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=CKDJj+w5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hknUki7S
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 5AC67EC0190
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 21:10:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 05 Dec 2026 21:10:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796523039;
	 x=1796609439; bh=8+EFCzbz3tGvpPfpLF7Xd/unxyGe1+dCPj4dmgJIKqQ=; b=
	CKDJj+w55ohZV+LFmB1lO6XCCuEDjMfv68ftMn3GjM9Et8DCsis9H6NLXbwLQb3p
	e+2KJXtwKA72CgOsszOXCzRJi/XiKU0fK0Pgrij9mFh8UIoC3BY9MceD5ZHwX/mv
	QJ5z06dyZyamRFaB4wm//M1aKxCWoNMNr1U4tmhSwGGFm7+rSGhrEgSVr9f2+YD3
	bfbWPtfUqABlse9tFuTMQL3FgScCQRtbab7dXxiLDfOcy4HhGuNz622sUu04pOCn
	fP7vrG02/xJrEaok/KpT54HRcvWegVjRdXk9QjVc/mLTv2Exp66t73nhre3x/K1H
	BrybRLeIIBD5uxZrrTxOyA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796523039; x=1796609439; bh=8
	+EFCzbz3tGvpPfpLF7Xd/unxyGe1+dCPj4dmgJIKqQ=; b=hknUki7SUw2x3IEa0
	T/NUe3ZJiPEFqmOUq1c31XJsk989+WkjjvBRTL4csw0QaZe+sm9EsUVc5sr/J1OM
	9gkwCw9uxgiROjj9GubSw5sHJ3ZDIeCgYIy0/RfLUQoQHO0iWJAyFn4KuD7HVvpX
	qeVjs3HOUg3vDX6UjGqgb1zNmNXp6O5vwLCXvZ8/j9DZGaAGVwgI5VQ5Jic2Ogub
	IiMvd/p0JMZlBlbXM5K8RBxWw9JtQRuF0WyjrDcEwSF+sh15TPE+lP1Z5+lUTdz7
	Xmtt//UVyVFvXUNpK9I6rjUZY1Fv4agtZYokLWYNUVa9RzAWIUqWZcVZPPZGRP8A
	GX5Jw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796523039; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ENDIoL1A3+oTM8ANmqAOxbtBVaioklu9ElM8NmUbmFEeCnK
	uKKQBdbrWRpkFqI3ns+ZFEgzVYwbOxHY3Cw/0ZQ+9BQqxEakXnOTo30uYEL05MSQ
	k4nnC69sfe8Jfbg+vL2fP57xMG0Q/26UaItjD0maIUY8gBDFeDnX7HqYCntEuW27
	VZD6QIv7wIwRFe8gC1gr7jpc27cNC9Xpmvr9yQZm26XjNpaqiNjF4tJKRTYDjmN3
	AI5UmM+gWI9KZXYKsoZdSu+mUYgIaNhAsZV6zYy0bnaj3itPrByq8UNaLg9kLy6C
	/61HR8PCvhPaN4UmIhL2B8RcwmQhJm72qc0Yuag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:hGIKecPxCnHS5rzsaIvWoei8ZfPIj12TVnztuBYyiuY=:LJZeIrDe+gL0EqT5/2bvPJ1fEi+JF17ZDvjwowhT4ms=;
X-ME-Sender: <xms:H8QUax58Z-Ezj4FqeyLyLALGPuL2qbNfphChtsDSRCFVE8q9mXDS1A>
    <xme:H8QUa13h2ggpJ_1djjzXvDfZyPDc2LIRKd_GWhAEQhkS96svgc-4ZzGAx-HEmc77W
    4Cr154Iryq6GxZA0kX6Ayh0ewdlHk0lgv1i15MnMZ4KlUzdHvUiNSE>
X-ME-Received: <xmr:H8QUa-HtiU_kz5lmyKAfXKmm4VSI1gNR3p6oxml8kuoBidrrcc46hK-f79DDxTdIm-7uX4SeN4LCJJa2msmyZtBy>
X-ME-Proxy-Cause: dmFkZTFVGlbmG9SsS9TKFxMFNo7LWgpRVNU08FwIYOIpMIYALC5rJMHhJ8H2PqGQnCbq5P
    YIliUtuAmSRoCx2sNK2/qyoxULL3myJPMIlSLE3a0yKbpRdnYG30nZ2covon7GpNsgwwk8
    blkhsD91Lq2ULs5mT1eRMxxeUI5ZT+TnnZF0gHnJrI3Oieyy0LgRkGqbO0mhs+u5Zxe6sY
    KA0gt5wKP/B/QDTPz5RDEQbnN6xEaZmqqvvrdYEga4aZe1aBYFMnsmWoOLV/2yijja4/SB
    M6POqv42x8Vbc/N8SSviafDWwXaYWupKKQXeLKqCw3a4zXryxqM5OthWS4fsnrpGT2F1DV
    DNUiP1RNgqA+IbXMDlq3ZVbzQSBl8aca7OuvTIfrSKnjtMjMc2NA9IWWYmnlY16LfLTUCZ
    sXyqPPbfqv2S+YvrNw0hqPzgeS319/Ex5C47cX9i+KeqAntjZtFrtg5ZnNtJUe64me5EaZ
    bDFWs2R3xhaXLgi2ek1YkohQUgroYW879l8u06ZhHRd5gJX+6wmYbY1kWmI04mINy5p0bL
    a0DNHKUv5vq32yIpunHfUx3WU8J0AuuvFcRRYw9G3Yv0QiYJnxtENqusFqoemBaPV5hYvl
    JH6OpGbm5mH/REsu+Vd+v/8nbTsTtiVH2QqP6iy6F+J5IeBurxnfG1730FLA
X-ME-Proxy: <xmx:H8QUa_TvU5uaz8oiEYMLx1nJ5Spykq1q5llHrTfejPVN-E-4n0G-uA>
    <xmx:H8QUa1BYZ_qUnCOQYY2R6MRQUNrUJnDAp676sWvm5nxq4YnUXxwTwA>
    <xmx:H8QUa_1mwwLQXe5g1pQTNfho-_3UZoYUB-Tw-vjkas5fTyWRGYBL8Q>
    <xmx:H8QUazUx9SF0wY2cDZqzfha3fp6y0VtGYtmdq2j672cIuc0xYfeu2g>
    <xmx:H8QUa2YktLTG5SP-DN_UBjcCmf38oSPhZttdbHe3Pba-UYAXFkwVwAyE>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Sat, 5 Dec 2026 21:10:39 -0500 (EST)
Message-ID: <2f64cc0e-c320-4d28-9956-7966ba390dc6@sandeen.net>
Date: Sat, 5 Dec 2026 20:10:38 -0600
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
Subject: Re: [PATCH v2] xfs: reject totally zeroed logs as corrupt
To: linux-xfs@vger.kernel.org
References: <179633801253.494204.1100990545060336375@skku.edu>
 <axKcQOJal4TQsLTC@cronus.toxiclabs.cc>
 <0824c692-66b2-47ee-8698-60b046b21b6e@redhat.com>
 <179643157804.1720722.4849926977923821555@skku.edu>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <179643157804.1720722.4849926977923821555@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 7:48 PM, Kyuwon Cho wrote:
> On Fri, Dec 04, 2026 at 08:48:50AM -0600, Eric Sandeen wrote:
>> So I think the test ensuring zeroed logs are rejected is probably
>> sufficient.
> 
> The xfstests patch is posted as "xfs: test rejection of a totally zeroed
> log" and covers both internal and external zeroed logs.
> 
> In v3 I will use the two xfs_alert() messages Eric proposed, including the
> instruction to run xfs_repair, link the xfstests patch in the notes, and add
> Carlos's Reviewed-by now that the requested test is available.
Great. By the way, thank you for sticking with this through the review cycles.
Much appreciated. :)

-Eric
