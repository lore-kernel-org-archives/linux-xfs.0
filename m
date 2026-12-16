Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454162;
	b=J1rsYMklEkZ6BRGPkGSwpNmicxt/a3Pk+fS05kHm1cgR92X4RuUQXb6v2IZqxxFIKb/A
	 9vokOqasLLrlJFodQaIVt4LqGGFPyyGJAIvvuxp5qKypp8j+mluUHFM+UnOCqIB9d3wdF
	 aTou7niHFZzK1X1NYWgAKL+E6bKOJztYqIX3k4kFyKcvgJ7ilejG5HUFcUbpslkr658bL
	 3BvcYCaHBjw7m+TYpR5e/yxlBwYd0nwqUI6GCOpiCeFGHlhmrbE7h5IDNh+PSfafPDH5/
	 mLdS4QOTGfP6xC7w9/af/sX2Zjrt23QEOc1pvZKX9nuGe9Kv5zBo8T1Y12Uib/iGjcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454162;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=U9U0Eqrc4v3Pp2TkZjLKnEebpEXqG1niHTFwmGG9GAk=;
	b=g7sC87QXaEciwGh2C3gM6UkpM1UkRtHTithib7Dydz8QqrWrMV8uzpH111hq6ImA1bCS
	 WYsvJMPr9fJS+YDautJAMfm+WvenYuqfbRMzyNufJtxUp5FSAflHm6H3/C9SiQ5oQPxgi
	 sGhVFrcmsU6P1iQQyl10sKOrZ4vxcQeSlvUwqjsclN83Vc0WsJZkp74oQGtMuX1sAN37/
	 tIKaL5/eEcyugBsNT9+es1IQj6X/lcj7rKim8GdPm1ivNmco51nLgkgOB84rOxxMKHQGC
	 knBvUkkKhXOQewVaMJGlT6dPzW/WnQ1p05vefhH6rMIKFXFO70v4buQCRVOwWj6rV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyjJwb4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BA6606A33A
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyjJwb4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 881D81F01562;
	Wed, 16 Dec 2026 20:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454161;
	bh=U9U0Eqrc4v3Pp2TkZjLKnEebpEXqG1niHTFwmGG9GAk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=oyjJwb4uasAPys51T3/MxsuU+WVW3vbPj5grC08lNHT6zdOnxgAqCg56bSq1jgyZO
	 nQPxgaxPafumn/ugvwU2iqBe7XUcwP4SzX17jhTvJXXzL60Hp3f81ZkHZFpZL8DsjY
	 hJRzmL1EKqDGvlXeFZKUcwpluwBmSWBgZz+9aaCvB2djcoyP3cFjle2KC+RL7yf3KG
	 Ukb1d2q091CyMgS8taljEjM3mzdYEzF/FCHj4G3D05KcP8RIFMSO19jRLzFZsg8S/q
	 PUHolfuafkFBT4G9fwQBstUx7PiHo+RUl+Vkb6/WpDAqiSu+7KskeDwt9ekaW0Ja/H
	 iFAtOd9wdk3tg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 12515780043;
	Wed, 16 Dec 2026 15:49:21 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:49:21 -0500
X-ME-Sender: <xms:UPkia851sqL-MRdiiav0luMesT2e9p-gNh56u7KU3v2ZXcm7RZnzCg>
    <xme:UPkia4sQSrXP_39ZVaYEAQ5lrzJNxiCEz1CMcM8GKgUld_Ni8mY_daucOp1-78DMI
    PvVph0UoAQDduzI-hJjTJlf_RvWApr53Wok9_sSe3FviES48ux0z-I>
X-ME-Proxy-Cause: dmFkZTGhBt7zrShfSM2wKcSIkl1LPyh0sV5ajso6uozr/GWsb5qjdYTMSmKSqY9C3bqFFB
    Hcr3BB6RyPY5zlV0u5wGEZvKCabGyjroYZQCz7PcLUrnAw/oIriVQcw0ws6FD/10LdoSrp
    OqWHhNpo5jYUNvZKWDB+w/FCi+OFJHRRGb5dgG94qhY1GM8Ye8nTi4CL/YJjkjCJnX3Pur
    1wap3IOfA8Bb17i2Lj+P81NRZ2r77dUOs91ImOqanKBYEBY2WnEvQXK0ym1wC0vG3Z2bl6
    JHl+JPED7v9KEbJslFZTUpBZOrN/wPY91vR6G7l3aaaWm/4RFmAKaWiRe1iRpjcsTxSYfx
    QM+mFeYPev2BRGAqz4T0OM48MOet+N6xKAvsS+etETRxUPB2T1uXdt5EPNd1e5FuNu6wwT
    Oit+Sh3ab9sBFZL2Y0tLhARPpT94SzhjZuKsweRT7VfluDr4rWBUWPXqhR4t7Z3a5eWMdn
    88tfHIHAFqoFQgpb/ogisCKBmvcQzVF6Qf67mJg4lnJg1ArP4YACr917GqYEJqRqdbDUIL
    1vJtmKI3Vry9TycHiXzp3hwZQTf0dAKiBByP6OblbBnnSqAcBil3DkanEbWsYt83yWrkW0
    U+2KQtBLBcTvM6sA1NASTQz7Zqn2O/PuNr8tjyEUzFtqUxo/DKdnDTYwXeIw
X-ME-Proxy: <xmx:Ufkia64B6w6K12BASH95jN2Mzy64kxsvdMTwtUCV6W6eqsYJjCYp-w>
    <xmx:Ufkia_4Iss7VANXhtmcw7PstNXlF_e31gh55H2XLPmg42Js2O6X9kg>
    <xmx:Ufkia7pYzQa3Hq3edugtLmziMNqQYc1E4yUKPGYaBgY3YlEQWuu_rQ>
    <xmx:Ufkia4PDUa28RjXPpbcbbUg9BUKmAeouFsY5U_Qoexy7RPDqIVCf1Q>
    <xmx:Ufkia73FWZ_OXbxSgjWsWoSrbeMuccNktU3wYOlCR8c2HqJL1lSuHQB0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id DA4E8F6008E; Wed, 16 Dec 2026 15:49:20 -0500 (EST)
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
X-ThreadId: ADl4otzht0SN
Date: Wed, 16 Dec 2026 15:48:59 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org
Cc: "Carlos Maiolino" <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
 linux-xfs@vger.kernel.org
Message-Id: <20261216185153.1409-4-mason@kernel.org>
In-Reply-To: <20261216185153.1409-1-mason@kernel.org>
References: <20261216185153.1409-1-mason@kernel.org>
Subject: [PATCH v2 3/3] ublk: don't complete requests with BLK_STS_AGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A blocking direct write to XFS on a ublk device corrupts file data or
loses the error if the server fails it with -EAGAIN.

__ublk_complete_rq() turns -EAGAIN into BLK_STS_AGAIN, which is only
valid with REQ_NOWAIT. XFS itself uses -EAGAIN to retry a direct write,
so it restarts this one at the same offset, with whatever is left in the
iov_iter. If that's nothing, write() returns 0.

The fix used here is to report -EAGAIN as an I/O error, even with
REQ_NOWAIT, because the server never sees that flag. Other errors keep
their status, since an errno is the server's only way to report things
like a medium error or a zone limit.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/block/ublk_drv.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 7560badbe02d0..61a5b69d19106 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1582,6 +1582,9 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 
 	if (io->res < 0) {
 		res = errno_to_blk_status(io->res);
+		/* only valid with REQ_NOWAIT, which the server never sees */
+		if (res == BLK_STS_AGAIN)
+			res = BLK_STS_IOERR;
 		goto exit;
 	}
 
