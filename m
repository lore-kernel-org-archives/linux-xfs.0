Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604341;
	b=KDDJdWn1tBHuK5CViVR9nCHkpj6TP3zZ8hsfglIWezC8aOppEynCMVFVAaZGx1U35zTg
	 51mCnEJo33Y/Q6BEA8M0RTIiGLZwa1njFT9FnohQ6VIHhY9xbAReBn7IpQtseLqRwBA3E
	 hjGDSyN5Dve7fOD2xHKC74S+8/WGRUrvhTtkZS1feaI8jqF+dzU5kykzszPkoO7PdjEwL
	 s0RyvZB9JPWOAyvAIDWgVjta8en5rH60YUn3jByFtt90nXi21igIG6ZLX5QXYAALaMppj
	 VQN4RmPXO0gwK0uWkYUj0ysb8Xu6Lf4jOVqGHg/XH4hshZ4wcYrKcmdM/RQhYsl62vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=G7p+ij9R7N+LliANSpSJkPlne8Ou25Bp3a9P0Fe3Y3U=;
	b=syxr1FLRjPKJSmHkHPyil576yk6eUpA5vas+TNsZuoJfcT8iHimoUUwdlM/nJYId2e76
	 /psDyRo7qymKqV5Gh1/l641toeLtZQ7L6B8tVLz+A+/CEtFSWu7guZ2RifmAyC1scALn+
	 ivjxbeJSHLgY1WMjvGJQCBD+MvZ3bEig+sYxKNCMhApUOrLXrj1Zp93SxWq9KB5lcukmR
	 a77HQvIBdwDgRZdAYPV3gU5NxcdSMMT6IcoJa7kn8uF7zJYfmriqrdBWembDi6NCr2B+M
	 X0fBNmhCCig96opmyl33RfIXCDam0xPRUQG8czB37utdcSgwmofppugY2MFkrUpfHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WVYZoBuk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oEcLLsMU;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585BC606A680
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 14:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585BC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=WVYZoBuk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oEcLLsMU
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id CC97513006B8
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 09:32:20 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 09:32:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797604339;
	 x=1797607939; bh=G7p+ij9R7N+LliANSpSJkPlne8Ou25Bp3a9P0Fe3Y3U=; b=
	WVYZoBukFK4yl6ZvOiD5XIz/l+g2S85citW+bYpAwyIf6Ueo8WKb7AcTrURBfC7k
	UpyJ74EDW8tQwMrA2TGdTgTZxirF8k98gfEkP2o99UUzD3Yzy/ZOoUwimwiYbx93
	+FVvqIj/Ou4pWibz2aYlR4Z0HrrK6QeUBssQ3FZ0ngHD6l8cSZrSyv7kJ4rzLj9e
	Z03QhnuUm7M4qTb9gfcjPPWTQ0ADPAi/IPTk0kivcYAmi0NVr3P8Ekh1pTS9u9zr
	KQ+OR660kWb9td31z9IJ2565ls6z+aT+NVBZrH6c70uXkIlIUI2nGz7+sQ6/R9P3
	ibsmXF4FFRX5j3onojT/Jw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797604339; x=
	1797607939; bh=G7p+ij9R7N+LliANSpSJkPlne8Ou25Bp3a9P0Fe3Y3U=; b=o
	EcLLsMUVx9yJsOv4ecZ+xWrqmNiMtlFcbla3fseb/WFDcQ6Bvt+DV024tu3PnPPK
	oNaz8YnG+NlwTCzQcKlUaiXsoAgvz2mMWTE8jm7eYayKo+7HZrVnb+hDQ9IvWbmG
	BEs4WI69Ef7x9MK3vvtPbNe0o+/HCw1tqlifUJatJWNcUsay+suGhBwd0hHjZqFc
	iVbhuM4PVCLC/catpeMFN+QLyzN9w5m0aReHX0VfIBaoIk3w5c+K06u9M0le4aLq
	HVi3nkIY9bsCWB1v/bPZ8l+QN3DQr/CEkrDIMYhpcNUY02yzUgwWB2ITM9/xRgi/
	xLuYpCDfV/L5p2vGvNM9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797604339; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BcFB8mB8K8NbhBF3zZq+WKuL94+0g2zaMgZDBGIlJQVCZe4
	ZBDdkP33myhkm8z9T9OmkH5FIxQ0KiiSOKYKa9NITlerF/CdKCqzRxmPvH08h44V
	VGXAAZjhyUH23OLpKf5U4cUu3LBak6d6M1/Dq85i0Wuh+ZZHi7vXWMpJeu3gMODk
	dakfYikLsqX/qxxooqoa8S6kvNtK3n329dmKUlbOqhpD419VpQHwt7RYPYPs8zq3
	svj2h3b5yqjAZ76lsUDz+1hUx9AOA4GRRnJtLqWaMWyCfI6Ckbd/aq5Kdl3PPaKZ
	k6V5np3lTAAPbGRjYVVrMnzo+zxKBRu3Y8/SA4w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dsHfhL8k28+UKv7tN0FjqSrPr3iTo2URq1Qoaa+IU3M=:vY5bn8H/kRuSzro97H82o7ua/RQzUzoQBG/WpbTD74U=;
X-ME-Sender: <xms:80Mlazz75DJctmrQntUU8nvgIVWFjvXtVuL2Juc9iHL5MmAJIkzZfA>
    <xme:80Mla2G0FeS1JpQ5IHlH3RaD2vmDIuuOeOT0qoa3XsPbGIVPDz9IvwAzUxmBMwpuo
    Rd64EHHqm-OKoKsOBYtI6qBkLr9NcB4Y2t34EitYOEYGrKUy390fb6N>
X-ME-Proxy-Cause: dmFkZTGN+g8vS3aR5Jai/C5szJ6gIRv9dRJQjk3ciW5Uk1JbN5RWSf7A/rZyyDBC9pB8LW
    1UWHP+t4xKsS1diRQZQ3EOwaFN6wdOW38cUYKVIhsTCEI08cWS0ciZO5Xp6yBG3SBNlkNm
    2m90ORViYga3QiJ3mPIuOJgkOfTsPPnhHKoJ8EyttgrsTL0r013Q8bPmHcX7uUZUfe0onI
    /Xn5rLAE2nd6Hr4pAeNV73GDq/V89idtXnBQHH2hBFMElnwod97pFoQmyHZmyTukpr3EzY
    PriGBYpXHJ6ITp+06mf/WoOGWgzRtgXcQdps0Vvwnk3ZndaOVQf8F59dtiIBYXsne2eqbk
    sAtOn12XlSDDTVsUf/CB08NI4FKJdIgtpDFUCl/Up1k3phnSRr40e1w55mLbsd7H0goBDz
    VCNFnLJmjVIi6BkSfOjDKgv863Fk3sltXLEoqScJuPqt185TNK5ZRx398YBOzpH+5EG0rN
    XUtaeDlvDVJWueYAJbkUlrPcnz8Nc39Ht+DnsON4rHnTwMWPIaMz+2GpChPh4usAIA4Y8K
    ghpqmtUQ9edGSj7BUniNO3jcY03bv3YF1aVxX74INUdPDDCIfqZhSpGBC13M2Twman6A42
    eEDlZkOkd9JB3rlHPnX4GkBdHP36MT29nYT8rrOtN1a/UhwCdmyetv7ULDng
X-ME-Proxy: <xmx:80Mla3yIjeeazN3D4flOMHpdiUU1JNHsGW0ecR_Yf78qExEOjLgvJQ>
    <xmx:80Mla6OjYqmeRgCfGXkEy9UROERHvqEgx-y-lOg-EzTtFJE-X-9p5g>
    <xmx:80MlawWVUAAhA8g3jLfEgPuHlJse6I-mKjgmWrVmrV5pYdgvbJmAMw>
    <xmx:80Mla231mz1MSQ2ofS87kRZOkI31pdHVpIJ1FEslijcSbWid2pyFqg>
    <xmx:80Mla-BoeqG6bA7ym1q8PSktZOJyGfUzsvCC93dRl_lhkkWtSEhyEXR3>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 64DBAB6006F; Fri, 18 Dec 2026 09:32:19 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIjx2vDhBIFk
Date: Fri, 18 Dec 2026 09:31:59 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <dgc@kernel.org>,
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <1797603829.7f0571a8d39a528b@bacik.io>
In-Reply-To: <20261218080419.GB12238@lst.de>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
 <20261216-b4-xfs-syncfs-flush-v3-2-dbb6cec5c271@bacik.io>
 <20261218080419.GB12238@lst.de>
Subject: Re: [PATCH v3 2/2] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 18, 2026 at 09:04:19AM +0100, Christoph Hellwig wrote:
> I'd much rather take the previous version of this to fix the missing cache
> flush, and then do this policy change (which looks somewhat reasonable) as a
> separate patch that includes fsync as well and stands out.

Yeah that's fair.  Carlos, can you take v2 then?  It has Christoph's reviews
and still applies to for-next:

https://lore.kernel.org/all/20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io/

We haven't hit the case that I added the shutdown for, so I'm leaving that out.

Thanks,

Josef
