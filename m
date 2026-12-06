Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600928;
	b=3zPzaaKgdihHzuBTXh6xlcm5WZ4bf1dCI7WZgRbWrT4GRoQC5Dkw+H0swg9VNUFoc17y
	 OyN2+/XcLptQL209WxdYXNjRxBUtNSZb88OAXEdazPaw9KugE2KuR7YFokUhVE8LYqjVr
	 cCrpDI0cNc5QntbG5u4ETELz7fL16JIp0CKGz7hKroPpxO6Gyhkhb9S8o5uzNJ9H0w324
	 8GlKqVyayGK2D0ktRzkDWzCl2/kEfftATOa/7X+iri/T3AQ+s5jYgqE2zTxkunTBl/ooq
	 SYJMBm9h56oPYFNLk6cRnjUEBRKSNkNkqrV1QN7dgDn/XQUPLHHNNd2IUpms0i2jdTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600928;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BlPNEBHuW5RTuzYlE9Sr7BY1Y+otXCtNzrAP4ExC+vI=;
	b=IP79nXNFqNsJ1dWGiCtPWgPCK8v5MspV6amU+J1k/21hDQwMcIoueVm5O37tb3XWKi7L
	 lfWF2PoSYbteh71IiSdzy+SIUR7+qZEvpC5C8Rls/9HgrV4+101Q5bjVK0uUnwwu9tfRi
	 pn5fwRBu0WCWDuOG1PYvX9xg8ABHkiS5+zVsT4wIWV0aMws8uHJtEAoP6q7QPjCaBGOLJ
	 jIAAuRD5Tvv+7eKaFJlm3V2R1gw/EnV8xHhgUwcfFfWehKI0Z42jImyGcpgp5Ut+bTiRL
	 kz7GZUHFB6t8hDEjFvpcvjMrystfIyAdE5lMLoAqK+Zea805ARTBsCGyJpP/hw0uWdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=CHawILsK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="TEb/KYM9";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF25606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 23:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=CHawILsK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TEb/KYM9
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 920031D001E6
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 18:48:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 18:48:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796600926;
	 x=1796687326; bh=BlPNEBHuW5RTuzYlE9Sr7BY1Y+otXCtNzrAP4ExC+vI=; b=
	CHawILsKFyiVW7nLNKD0Djoud3Ukyw9btxinsS9D4cqcuuOrfSAHHylXKkp8X1xC
	osRrfRwD1+gU4C8hoCa0wkBM/spttV88cuimRWrP6P54oD2TQYyqmGH7XOEwICHX
	vFJdDJoXbP0lEKF6d6cc1bQE+stWWyBq3eKGTmYL14MPn5DFsDWd/rJlpOUXt3H4
	qqi4t0KAKaRZN0XbuJ8Eemu2GiLauIrfZgWYQnmizICxtzum3z0BZVR7gdibuebr
	+uzO91OGQNtPl6HXAZE8CQQCt1v5YBJ+T7SFupyilsmVqVhWrpH0msCJVJODz2bN
	mFmHIEar8Ki24EoJfXPX9A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600926; x=
	1796687326; bh=BlPNEBHuW5RTuzYlE9Sr7BY1Y+otXCtNzrAP4ExC+vI=; b=T
	Eb/KYM9rvqevaoI9rcW5jYL05my4M4KHUNDhh+nOm5uvPlc1lYMjmRV22+9L8rPF
	PsdJPaaW+PnltUnIT8SnwtJeLEh9Z2oRxUxX+Eqi8vlStYs2/fpR3t+GdeZeHp5V
	M0EnMzNC8PKT1ZMfidVfw9Cef2GQQL8M1gx1bhzWMIbNtHr+xoXRx3O2h6+Gwe2q
	yZozISs0+X6ohA7jCyH8BAMs8nyyIsQmNe1Lp5GqCc73bYD2M6QxJqulIdhsMTlC
	Vw4oFBDhen3F+QHn5q8P6ZfXFbPqDBeM1F0+0MAWGpRftsVArMSxC7MBF4okl6YE
	ru+DCaVxTKKp2y2dR7LTQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600926; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:vAEmp+e4KqVs/fdxxOF6oRnGeples00/5/dH71IikX7YvAy
	gpZxi7Dw/AZNeNa09ZAig+PZWMkcrf5BJh4tboKeyJS+3OLXUviMfQXyaATp2N7e
	QZl2NmTcv5tS5QktCnl3StKh1PSkF4iQfp0n64m3lPQv/dOiXDR3+OfLspMxIws+
	FvVD/FA415gjUHRmli5CcqEa30orj8Z18GEnofHsn2Bph6f2sxD+IwivAdQtnfic
	+EAcyrgEbeoU2h+fMPpfiXj1zI6GDU3kD0+fJpWbhyHJ3SNZ5A/awrzRUjSzUzsA
	c237016MLU04hL5+LUbRg0Ek5DGuqOIKmHWKkIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ao7ktcPBJ+1WqLN7kF92HLLSgmoxyCRt0WGXn8S03F4=:BlPNEBHuW5RTuzYlE9Sr7BY1Y+otXCtNzrAP4ExC+vI=;
X-ME-Sender: <xms:XfQVa-BPDtVsO19qsAL_sG4Wfor_HmqXy7c7P045gzLp1PHDiKjHdQ>
    <xme:XfQVa3k9xAN7jbpPARxO6QW6zVLrk_VyNaeUVyOLfPg56Sels8jRMNO9ooqFzSVhf
    ySaF5eMRr5JJcbrj3AHKXo3HOQf6w3dn1D5pHhURzoRSIeyXs-naW9R>
X-ME-Received: <xmr:XfQVa3yg4RZXg1bhIPRiMOkazENT6rJYlOn6hUdloIOdjmiZInlVa8NBqUc_lRs3NCCtdUtrRESQDLht5DOs-mSd>
X-ME-Proxy-Cause: dmFkZTGGahjDLKmGoNpjcklnJZRt++AnL+YZ0kFMgcljVZZLFcUiy6q5QiJRRil4B1A7Uq
    DQjpCpgzD4oLHNCiqoDXI+xkU6XdwBAJq0E+oAb9mp2arEQNr1L/GA48w8B8x3x/1T1ttC
    6enKsLtrn8JHNjjhUKtumJbSAYkq2H8CHRWgejnMge1FcplYfKMEd8d6Gss5AWLNhUcjS5
    Me3gfrMt7kT4D/MaInsXSU4zli7iMxT8PK1HYHcgKQqLMwsmr1p5QZGA0B7ee/aeOuZHXb
    29d46rC9w+QN2Y1r/YDG9icj1qzBXnKbVx6KcQfsprSPZx6rOTPdiGRFCbKRnK6wHbk/dM
    T3FmovalzcLh9KUUDdPFvImItS/t91+/NHwJlNCTRU6133FykixzQfSN8LsL1u7llIw8bB
    RZub6TiK6excVLWhUA8QlnvcZMgqIVtbCWpMPR41ZKSDY4vUsK28guK6daCLrpHJY7+mM8
    s6HEJUBn4sz6C/daVQIYX3+e/adRqVKSP+BPVEDpQn9KK13dmN12FJQmOGQjYIP2tGEeiR
    4YeiWA9HLtamtOMh0Bc19V8wgm9JLUBMdtiEuiQMMsrHuQuFbPbL3MXazYXxvKoXi9yrVP
    8SCktG15uIrINdAjxHQ+4ptkbD5Px6UQ7hawNCQG2iF7JkKL4v0FKs1CDm8w
X-ME-Proxy: <xmx:XfQVa5TaeWPGwofmX9cg840GRUGllOSOMjMliI4Dk1I6AGq8Ti74jg>
    <xmx:XfQVa3-X8dVZJ8yaYUfVXR7cMWuEL8Cdvzt0-kSakXeoCJ-AcwSk4w>
    <xmx:XfQVa_uYxdFJtGr5dyhNVBK4cedCts_3m83AeX4ukrKSXZmlx6-Wqw>
    <xmx:XfQVa3P1ugxXWffYEGrH0JYy_Vt18Lly18oZGvqNx3VPSazlhZIjpw>
    <xmx:XvQVayQBzg-oeLx1pPhwzJu2J1Kwtq7kDgx2PkbV4N49QAbi1J9kKy7y>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:48:44 -0500 (EST)
Message-ID: <efb6c28a-3547-4e0f-91e3-c5ba3499fa6a@sandeen.net>
Date: Sun, 6 Dec 2026 17:48:44 -0600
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
Subject: Re: [PATCH v3] xfs: reject totally zeroed logs as corrupt
To: Kyuwon Cho <kyuwon.cho@skku.edu>, Carlos Maiolino <cem@kernel.org>
Cc: Dave Chinner <dchinner@redhat.com>, Dave Chinner <dgc@kernel.org>,
 Eric Sandeen <sandeen@redhat.com>, "Darrick J . Wong" <djwong@kernel.org>,
 Chandan Babu R <chandanbabu@kernel.org>, linux-xfs@vger.kernel.org
References: <179653694340.214440.11811679133529038009@skku.edu>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <179653694340.214440.11811679133529038009@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 2:02 AM, Kyuwon Cho wrote:
> xlog_find_head() accepts a totally zeroed log and xlog_find_tail()
> returns without a valid record header to pass to xlog_set_state(). This
> leaves the in-core log state incomplete. Since grant heads started
> tracking byte counts, the stale AIL head can make returned log space
> underflow and cause later reservations to hang.

LGTM, thanks.

Reviewed-by: Eric Sandeen <sandeen@redhat.com>
