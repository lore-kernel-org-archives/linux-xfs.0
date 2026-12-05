Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435314;
	b=XaeiW4on6HSmpph5aXkAm28B+qs5JWZ328Ps7SpzTZ85G2pp0zC3SxJzc/4vdx2fXQ3h
	 c3mIFujbD/Qtj8YRNrjfSocj85y7Vr4+Jk6IW6gmNXn1RFkvs+rAoRq+3qAXWOlSD7WOJ
	 Nw9Iek/KsoqUd2DVfi/U9lfvU7yOIC1SuBbenopjykkmccleOBpHMXNZhcaRFgQmcWQdO
	 f7h6ReBJenVU/CMs5P2KueVETqewzDUHtsuwjBcUBgL4mWDItUe9ztlSCjILpN6mPX9RU
	 ZxtFTQavzrLWxVT3qTTKPl846B16vkYEJQpCGvF3K5sBdJSXLL3ACbO+cavXqPiFikw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435314;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:Date:
	 X-Works-Smtp-Source:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=ErZU9fgu1ytKqksIEIrQZ2dbHLX07CzKi79Pcjk/cIc=;
	b=HgaJl65RvtxGvu+B2LAJE42Fm0rVlaQtYZuJFoSmSkDFRnzTJROLfQkv9EsMw9OlQ/qq
	 GHoMS9HuGpMrHJihXcxZHdoGqT9ZZc6OZtYgeomSsWCRZ6RFi6Kf9hKQOA4HIhkgs7wPA
	 Dy9N2j3jQWq0BMvKOEzy3ZUonmM4tUHrW9IQ+X91kUvdTOnvpUbGFsCz981GsZPTc2/92
	 VkcVOtNQET8pdfZb8vhtlzWUfdGkbu3AynPi2100X7/UdsCEbPiy5ShXjSrLE/d5qfVn2
	 p0jEGYsj1jnpyUjsT+hRb42hKyrAUkIJjCKppFBoSuPZFQ42ayW7KHXzTUX7yvzD38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SPtAjwI7;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=lqqPFOdB;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA83C606A322
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 01:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA83C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=SPtAjwI7;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=lqqPFOdB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796435305;
	bh=ErZU9fgu1ytKqksIEIrQZ2dbHLX07CzKi79Pcjk/cIc=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=SPtAjwI7oGKHwXuYs1FC+EsQ69z72IfaH4QFE+dpHtws9C37tbdJFUPmCm7Ghd0TS
	 YlTeV9J0CGhO+UcWaBbRk2cyJnAAyR6TZwoOlIrLVFL2PGm8QA63YRkUH84zBCkE8k
	 ZEQxcDU1V3v+syzhTsSUTizSJrRUkG4TeWK/kAmjb6hG981FusQ1m5kusyDaF8b6Gs
	 CA8/41H0VSpMO3X882yDqSGPqMWCERTsP1Ymgig70tE/vX9tcvB7cLs9kBF6tk9HME
	 6bhOftrw0UxLLrXHkftOA84JRtoDEcYAHsPMH3TO2lKYjl2PpBiAuFrbXCKruepj0g
	 r1M1PfQDcxmzA==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id U9Xtd2a6TOyK59cZpM+3xQ
  for <linux-xfs@vger.kernel.org>;
  Sat, 05 Dec 2026 01:48:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796435305; bh=ErZU9fgu1ytKqksIEIrQZ2dbHLX07CzKi79Pcjk/cIc=;
	h=Date:From:To:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=lqqPFOdB6lg+h+7YyDg+Rj8rm4Q9OV74aYQ2Y/yiu65siFwIJez5OTac4Tm6yg2zO
	 hRKeg5XSCgqo+zQpNJsp03oxE0KBzyhYQpb/7hH6txSunlv1FyQ+BDpPSDSbvUAFI0
	 92nmX80nYlDJD0FuTFFIczboKeeL/+/P9YyTSVNlleHWcqTG8DQI9Er7eh8phDaoho
	 FmtvoKcHC8T1WoC9MsTGJli6zk8vYUWV3oTVizQ957y/Gi1MnlDCEXDHiQOPe9MG1c
	 SraAUqHg9cvZUM4nGmYg7GQP4Wh1XJhslhcDV9D94hTo+kwh+2r9cN6jGI9ptlN5+C
	 id0IdktarZddQ==
X-Session-ID: 4l4yjOOvSgKTiIkfnDUfIQ
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
Date: Sat, 05 Dec 2026 10:48:25 +0900
X-Works-Smtp-Source: sqKmFAMlFqJZ+Hm9KAvZ+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id 4l4yjOOvSgKTiIkfnDUfIQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 05 Dec 2026 01:48:25 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Eric Sandeen <sandeen@redhat.com>, Carlos Maiolino <cem@kernel.org>
Cc: Eric Sandeen <sandeen@sandeen.net>, Dave Chinner <dchinner@redhat.com>,
 Dave Chinner <dgc@kernel.org>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH v2] xfs: reject totally zeroed logs as corrupt
In-Reply-To: <0824c692-66b2-47ee-8698-60b046b21b6e@redhat.com>
References: <179633801253.494204.1100990545060336375@skku.edu>
 <axKcQOJal4TQsLTC@cronus.toxiclabs.cc>
 <0824c692-66b2-47ee-8698-60b046b21b6e@redhat.com>
Message-ID: <179643157804.1720722.4849926977923821555@skku.edu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 08:48:50AM -0600, Eric Sandeen wrote:
> So I think the test ensuring zeroed logs are rejected is probably
> sufficient.

The xfstests patch is posted as "xfs: test rejection of a totally zeroed
log" and covers both internal and external zeroed logs.

In v3 I will use the two xfs_alert() messages Eric proposed, including the
instruction to run xfs_repair, link the xfstests patch in the notes, and add
Carlos's Reviewed-by now that the requested test is available.
