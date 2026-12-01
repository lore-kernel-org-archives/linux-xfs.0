Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145458;
	b=z48QEYigCi9gJtZ0hAxlVl4cclF9FXnPamaew7T/kHHiFosiNtk1YYsiTN7IJvzPahQb
	 KToJ7s1KtuQPRBWkKLtHrji05qgB0WLxf/tB/Apa0pumC1rUHRLgjQKQZaMik48YrpMvF
	 /ZDqJFHbbX0Lq3fKOOfRxe0dMZ/iXhvQ1karMzkj/qKM9N1K+HDHuaDV+8VFv/oOJWjf7
	 gn7gI9g5zvX4/XVX3Ru5xa4ljIczz/wM45N/GGYZma0gWcyyiiSSOGjL9zVYINlilSxcx
	 kRYXXaZ8AVHtQUymXvLMXa77/PVFGdGp6+JnchgUgxVskR9r8QNlMtnPuoPzvVIEpmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2SYnub6KsyT+YQQhymHeLnTOcn/DcNbzzB6zQFgeRYo=;
	b=QJ/583hQvKdMcy9LiffkXGIpsMfnFniiK9T78MLpylzvqHc7Yvo7UuRJFUvwwPTPVKsi
	 OXfqHOd/CIhmL6OQOPJgTAcFwzpfmKXuGDIEOe6VRhhrDtNDdSf41IzOz+MOXmPGp8QJM
	 gT6TH2Cf2DypqfehPEcxRuO1UUc1UCmumHI/nwdh+I64YSeubfxdGCq23jEKNfDn0wueW
	 WaJ14LJGEyX5Uqh0IaYyLy0TeqlggFErq0OnBFYkxKzv9FaghwzEOhhMncd96CbhZmc2J
	 4mYQo/DgHGtDowNn3T7Mu1M8GR3QEeppl5rI7H6EmfMh8EdfgnwMuv+zAOeSgG/ytVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm3 header.b=Zub6T4V0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="4/Nt04CT";
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156F2606A33F
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 17:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156F2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm3 header.b=Zub6T4V0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4/Nt04CT
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 453B2140033A
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 12:17:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Tue, 01 Dec 2026 12:17:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796145457;
	 x=1796231857; bh=2SYnub6KsyT+YQQhymHeLnTOcn/DcNbzzB6zQFgeRYo=; b=
	Zub6T4V0dSE7wPT9vaO1Bx0O8UhseMVus+t/bTThAWNqRn0fx6PUngx5vs0u+PqK
	6zK6XrzR90atwpjryMkijlVOuHBg+5zp/05ZBJdDKapJQ6wSHwodwpu1Rc3w2V0q
	0T+cZJN1QqjkXSymlSo44azk5Lj1O0R64MUXLaTt9v3QJL4JoYHvSiCZQ+jr0eS2
	DEAl7SfoyY8cuyjqtv1lE46W59ICWw9CAeQ2JeAFYdGpfzVSaZatQPqx92nq8c+z
	T7Uv+91Rvi5DakAtUywBLTXe8uSUwl4qj91GOXGXRWa9NRdCXPF2Fund2lfyKy5J
	ppFbumP9WzTplOI7eB6jJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796145457; x=1796231857; bh=2
	SYnub6KsyT+YQQhymHeLnTOcn/DcNbzzB6zQFgeRYo=; b=4/Nt04CT+vu96pWRJ
	nM7OcRXvAfVgTZ26jouXXw2rSBYjAse/KSUZ6LuLgAHlNt8TwKMj1B3n1zvBg4GR
	IK9ohb8g+Fy5Agco7cY1hqGzl5kbHFbf8lO9SAz1bT4F7glq2bItbLH7lAN2n9uM
	+q0kImWWDE0MM+M23cRUwwzXscXQUPUb0ZL5CWWB07GVzgSE70bLGJfhDyfFLBfs
	4gD/MX3ze/bzg57U0u8psTLhFDwZ1O6HdxaT+cEdzK/qkhZp/xih3qM6OpWPuOsV
	Mji1E64xoxVsVmO0BTjPHZYIWZbjeBCskuJOXfzoR102VXJKCEyb7RF5nzVYQIRE
	FmyZw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796145457; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Dz9M6M/YMz1+nwaC2wGmoR4Qs+EJSykUaqwSiM0pPL7df9W
	Qe7IkrXt1sHOzpz5D5OI1QWtRXIg2F1n3jJ484SjLpF4klsUuyLFw8TThfl3lSyr
	0V/zwAecYKOTr/7u3118+8H6r7bwAIkrM+UsaBQJ9mzCLlIwQZRzUuAW9Ix4etAx
	bL9OW7Ems6X5TTag5QTuk3wOXwvztKsYPh9Z3ySIX5PpIZNp/uqOrfswHCemsysh
	PB5ynuiYSBAaTdgFdZEVtfFDEmXpZzKNzEBVjkq23Ea62cn1ZIZOKDbz3BZhIj2k
	dkB2rwokS3fk8+dndWYE/t+Yd7i3N84obhS1g5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:Kyz+kjfKAtqqiU9gKO0UBI2fgCnyF9j6/OWxLgTCMZ0=:MGRgINJpgmAAxJLgd6PhMy89Ex14v0qNIzZcBfmrNL0=;
X-ME-Sender: <xms:MQEPay5r3mOpjAfQBqPpW8chhVmPnt7r-GPff83lmaS-m9v4FgQNMA>
    <xme:MQEPay0LB7ObRr76UVRivLFt2lEitF_6TDqJ6UxLoj3Ry-mz-SwTr3HlGTAaSU-HT
    SI8cg4gCf_nh7ALiDDdyDvX5yJy8tqfqW7S_KES5Z7ufoQRAz0wCavL>
X-ME-Received: <xmr:MQEPa3GbqF2P5QAy9-cVnqYB6-th7DtmzdxV83mzSb3XCs8OQwqBHZ_B6XVSfLYjmBBUfeZRIJStO1fyBnVwkays_XzJ3w>
X-ME-Proxy-Cause: dmFkZTEzPaTogkc7vYU7iwdN9Or6IsK8yRKBqty/7CJeHSsv7e3vBSygb9VmTLJLqGhwT5
    0+HJahwKqps+YXnRJZfxoXOXIN3OAtimkC8l1fWXHsuWkDWUFWR1IrRdoF/3MMEqccRJJN
    OoEKhzFrRTGCvlRrmdli/zXBJc7qPm5VTOkbgMuHpE4FdQ8ib1aYm9Dr+qnbPqGnmO9mAV
    YUE2wGvSs2hUotJjMLP5/Sj8UXmOYKyRN80C/DbEofOXlNZFiWyGfzNXU5IRwuGbYDoQCe
    Ml8WTPpNdUvvyZy9J7JaZgUtf1+hmjCsUOb0HcNdlRUfXl36S2lw9eekfbNZaPJld9gQjw
    jG92j4ZAznq4wZL+z0zTW7SRffeXIWq9Us7DGWhTOY+PahFJKLPF2//fTSm/9P+7KBOoHG
    nn/Ep/a+ZWU9DbmMqGZd3fBHb7vG7voh+7iufRuUf02/22yNNMy2hXgU2kduOr/z/4EEGy
    4ESvoeJ3MWW8itJELP4Gv0p2eCyadTkW+KiSq8gMBe/Pzo0v/CAHBXIaWXxnXe+ELSYwUx
    3S0Oe1TbkAfc8V+0hmikJ7LzXHz5KoSYVGBiOmvLtIabEZai17pM/NShjURpfLdCfv6aj4
    Gc5gdrSrnIS2jDLc8/Ztlg3unQesJ5vMdVlbkEeGY+gAGo6PeI7WkHTdNVfA
X-ME-Proxy: <xmx:MQEPa0Q2Ew9OWM4aqNv3Fvtw9rCdPOaxXs-QWBiDxtMsQDzz1NrrAA>
    <xmx:MQEPa2AoxE22DsUeaEeIYXlV_kJeBC_bS-tFztk1F_MZ0fDmS4SL2g>
    <xmx:MQEPa81d9pKyKSIQp9AqwnEP3ojbjHox3GtmpVxNWoEz5VyfrNRomA>
    <xmx:MQEPa8UnJzmSmpXfxM3flKWKT1azONLE3xkForHTCRygy-8KqD_4BQ>
    <xmx:MQEPa7aeEXOKypoN1sJnec3o8j8RKU2yp9d1bZ03SWYbUxU75Og_5fVW>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Tue, 1 Dec 2026 12:17:36 -0500 (EST)
Message-ID: <ad082784-91d4-4a56-9cdc-0c9a1381558b@sandeen.net>
Date: Tue, 1 Dec 2026 11:17:36 -0600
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
Subject: Re: what should we do about xfs/136?
To: linux-xfs@vger.kernel.org
References: <awaK2LnBPb8f36Ig@infradead.org>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <awaK2LnBPb8f36Ig@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/25/26 1:14 AM, Christoph Hellwig wrote:
> Hi all,
> 
> I stumbled upong xfs/136 because it is the only test in the attr2 group.
> It also isn't in any other group, and takes more than 25 minutes and to
> run in my usual test setup, and then the output doesn't match the
> expected one at all and it fails.

Looking at this a bit, the insanely long runtime is due to a very old
regression in the loop counters, $k grows ~forever due to a j-vs-k typo.
:/ fixing that drops it to about 90s for me, but it still fails.

It's also going to fail due to hard dependencies on old geometry and
allocation behavior; simply forcing "-m crc=0" is not enough.

I'm seeing if claude can write a replacement test which validates the same
things, without over-reliance on low-level metadata/allocation specifics,
if we think that's worth it.

In any case I agree w/ Donald that I'd like to see a a mechanism which allows
us to remove a test without risk of recycling the number; numbers are free,
this doesn't happen very often, and recycling an old test number into a new
test can occasionally cause problems with old exclude lists, long-running
regression tracking dashboards, etc.

-Eric

> It goes back to:
> 
> commit 7dcf3ce6f95603965b51c53d0a48864b0c6e8268
> Author: Tim Shimmin <tes@sgi.com>
> Date:   Tue Oct 17 06:10:19 2006 +0000
> 
> and apparently wasn't run much at all for a long time.
> 
> Should we just kill it?
> 

