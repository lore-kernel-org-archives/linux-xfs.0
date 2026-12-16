Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454168;
	b=L/37mmeO5hXv17VJPD+kwd2ZkiDBB7/66mV2fkxy+Vyk6POC+0EbSIjYCUcTMho5sTLv
	 yfrC4x3nXwNN6bnmwpaLdxGVrEfaNbMUVOwfNB3OHaLOn/9pwfx1EGOvSXGj/jH8yzK5X
	 BrUluLPQr0jUtb7TLZt5kotpyGxU5F3usvsVi23T/hNTEgV87WWI+Cz46PGoYDuJV4oxN
	 AIGBpfZ/QQZRNNF5gaoothlky8FDlOxPhoH9OJpAhW1KJmg2TtM+XafHH7T8lJaUfCb8B
	 6l6ElOAtR/LiIy7grPapMCo/Z0jHVuGKRn5h8pWBiZStSM88unw9vvDTA/DqqFE0BzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454168;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=diKXNFpAOiNwGxArARkNgFkyZcWxH0qjhY8nvt5WQII=;
	b=CdLHq4C2n1Y7vc22LzCgKgoDAYQj1cP63CHY0qgODWraxZzF6ISHeluRaLyRCLjB4T1N
	 tt+9wPbQpFkT16taSjVAfwAPNMYPIhiHlzobFY51toCqPIoasYwSX/A4xHpVCMf1xoeaz
	 KGjoPLAtqq/4nNxO7ab4vEN3vV2kWa7XbSDxpLbiScFmD4nTNC6JE0JvREVMhcLSUdbhx
	 +ohoVyYErLek165t2d9RB0WixFNbxweb9+XPSZVAodoe1ODL8R23JKrTTY6LodcmW/Sc6
	 HsXS3nWSQ1QFO53l9xk8pag8LdBBGr6VmNUe1I6cDx1bIkCb4x2TWUoF1lnq3YsKEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+dEXqFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A9A606A33E;
	Wed, 16 Dec 2026 20:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+dEXqFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8D51F01562;
	Wed, 16 Dec 2026 20:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454168;
	bh=diKXNFpAOiNwGxArARkNgFkyZcWxH0qjhY8nvt5WQII=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=i+dEXqFQGHBnMfK6McPDS1AInmC9qHv2X6kNPeln1Aj5c8kRw1NMMRPBcKprkp1bz
	 2v4J8IV35nIl2YCUkyHpM4i2euWrd1B+IAieGuGjxOrqR7uggaaHzsj3R/23lgBXVf
	 g6Wjf7DKRrD1AmUyIXBkGptK2Sc/WU1n/tnsgveTDKdP+TpnassX4DtJQ/bD/3FVo9
	 x1R+15S7qnhyFBzrEarNYRPtA2VaGKcUK6Fw/TVt/dSiXkIVjluoVrJfFA/XX37uGj
	 dBtmz7MSvQpOPj4z5UXnlBSxQBQKJDpbozfOWvjarzTrqbBZDaeHjLctRkMlmVOQb1
	 AUPEx0ZgLGWpw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 807AF780043;
	Wed, 16 Dec 2026 15:49:27 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:49:27 -0500
X-ME-Sender: <xms:V_kiayjPyaf3Ztu8PhR3xYoOHPK9TeWPHoTSrNIPqcrrueTNm9zWAQ>
    <xme:V_kia933eUUCvF6Kt6479JGKes3zDvqBxfZIft5IBYfFy8EiNdRxzjL8EvgauQ25i
    otAAPnyyxXvoQTsMJpc7sSgP5UuoBfNb0Jvoj8g21F0PBvVQ0lsR8k>
X-ME-Proxy-Cause: dmFkZTETvsIq0GHzHRPzOp/fzd3qi3Qw+Wx0acpRC6ADlVmliN7apatCVyGXRQJU/hWZGw
    3bUbtpKPM57gLTUbJWsn70XeJt4IvW5PEFvtALYsNd9bFEKUwUieM+61ZSaArckCE/NRbo
    BWLKNSKSTqpPV1kv81C6MxoAQEkTR/otngpcKQPOGLPaTtvPE2NZp2FJjEmpHTt4IYPg8a
    sTx9sFaZ8K1Uo2s8j5RNynStBqQQ7xqFzFH0g6yyBO2ZRiAdY62tTQsyEtFS2FUiZpuSjs
    fTBw5DWsSP/575ptgFY7Un07Zqziw/xn+SPZ0+6uml4cmVuO/cUvoGUmBDuPvh58DnISpb
    Lcu6oatMKqNehSB3oP/X4oXYKfHdqH6K2iVW3YF2e+U7dwqYe6OKecFEAjxK1AnnPVoc5d
    kUI0spKj/rfNTbMZL4egEXttAxgh6OrHSB62uno1LDuT5OJa2xpMaSbixtNpWi+Ab/zjQQ
    49X7Wme+Hferd45uO1vbZsamgLQeUgPWSacaTHXVRfvImShlFMfC1W2uL5VYr3Z17Z8uzY
    pGuzs2htmrdgdgQNrHD/GP64q4Oz0huo5nHt2vkhiKNoCs+0K1mf1iCv2PMriAwVUc0e7+
    S/apTgqO05XYFl69IkHeWhxz8LWdnDoE5/U2JDjhTI4m/nAqcBkkIoxxUAyg
X-ME-Proxy: <xmx:V_kia7ij0iqlifwLGwurzyR26ygEoMtrWYspBehsP7vjpkAieMu5yg>
    <xmx:V_kia0ADH9lJlRHQ3vewyT36DmJi3CFiFota2SiNCkzCbzym535F4g>
    <xmx:V_kia9Qy41CIARDCThpj9ULjdezT7DYxPKmGgvql9b94Hp7LHDWSzA>
    <xmx:V_kia5X8inY_D-7RreGj5rkD1-WXeBAdwBV2JsggfbE2GOmpybdOdw>
    <xmx:V_kia2c-le5OZnsfYHTVzBADUPfSW4tvGNKpovHTl6IAjLlkuUU9eQgV>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 55323F6008F; Wed, 16 Dec 2026 15:49:27 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:49:06 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org
Cc: "Carlos Maiolino" <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
 linux-xfs@vger.kernel.org
Message-Id: <20261216202328.1409-3-mason@kernel.org>
In-Reply-To: <20261216185153.1409-1-mason@kernel.org>
References: <20261216185153.1409-1-mason@kernel.org>
Subject: [PATCH v2 2/3] zloop: stop using errno_to_blk_status()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Blocking I/O on a zloop device fails with -EAGAIN if a zone file returns
that error.

zloop_complete_rq() passes the file's errno to errno_to_blk_status(),
which turns -EAGAIN into BLK_STS_AGAIN. That status is only valid with
REQ_NOWAIT.

The fix used here is to report every error except -EOPNOTSUPP as an I/O
error. Unlike loop, zloop doesn't keep -EINVAL, because raid1 and
dm-mirror don't support zoned devices.

Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/block/zloop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/zloop.c b/drivers/block/zloop.c
index 03fe6f74962a5..623e27119f703 100644
--- a/drivers/block/zloop.c
+++ b/drivers/block/zloop.c
@@ -1033,7 +1033,7 @@ static void zloop_complete_rq(struct request *rq)
 	}
 
 	if (cmd->ret < 0)
-		sts = errno_to_blk_status(cmd->ret);
+		sts = cmd->ret == -EOPNOTSUPP ? BLK_STS_NOTSUPP : BLK_STS_IOERR;
 	blk_mq_end_request(rq, sts);
 }
 

