Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341924;
	b=eQZ1rXTBNiwwBH3ScjlSmOMgknW4DRFR/0fEZc0BWqO9dbh84WZvTtVPLLu4UPGfw6ky
	 V7VZwtRBdeXZxXp8IntXprJGXT1JGHjZkGUDspIq+x/iqt3qeOkU2hz5EoQ9lD7/5lMQY
	 FKO+GY/mBbodTxgdxMwmoa13lKDyfQG0eb12QQFtocF+reKhJhTyIuVeKopgSC4K02Wgh
	 Km2mLOvtxFrKxmF0dnGhO1kyrA/0s7kaFqZKjGuHxl/t0Gx3kC/1zDpfdran2dq3hlqvI
	 YWTXfUigkdafk5UNAnP+kmonIT0MCZPhLUxJASxCOgzCN7yYq5XuQDCU8x65x8nQOIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341924;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=QZ7oUDQBEdc4Q28BVTciqrlMHUGTPWqTZGD6Gkj47IA=;
	b=Hl03hZqLZlfQbNJzWOoCvHn7QsemuhtmOD73zYlLHhumNsozLdvu6eWEOeFKpiLk4TEA
	 17YGcoNh4HzEWvWgy5XrEfR8mETKxwJ6M2siEZpJmWH+K29pKLgzhSGMfqvTmMf4tGzms
	 On12+63neAbs+CAadrfG1co6jgA1NUVTjivgIqEheflARTQ2MlM1LZfP23k3M0KzPAwDd
	 PY5ZWdxr4Ps8vBZ3gm+vg6aAFxrqJ5Udjmmp0d3dVyccVI7iMIRjd5I+5y8WxtYLC6ZAh
	 DfwSlzcWSnBuoTAJcwvM3PonpTRUNRdoA8W/ndjeahglg/GjLEgMXnT3cFlS84IZzcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uz1Y+hDn;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEA2606A334
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 13:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEA2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uz1Y+hDn
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261215133839epoutp04f6a00e9ec3ffb1e20d721fda7a3a9212~xcPQW5RzT0526305263epoutp04a
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 13:38:39 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261215133839epoutp04f6a00e9ec3ffb1e20d721fda7a3a9212~xcPQW5RzT0526305263epoutp04a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797341919;
	bh=QZ7oUDQBEdc4Q28BVTciqrlMHUGTPWqTZGD6Gkj47IA=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=uz1Y+hDnFbvCbXcVflOEqCpX0HfDgO97sY552AA1S9hNEkrRE8s6Sw/yC+Gj59ddA
	 TR4QJknW1dsbffnWwbIiRQ2MUS2dMELU0IRyOj7/tjJe+bG7H7/4FVE0WEV2P2htXN
	 j+RNr7eLwfQvKg3BYBZ7TCeQ1kLAGLFWVk4Zt2xo=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261215133838epcas5p22af8f45d31fe4dd6a1cc2ed928555e03~xcPPI25oM0475704757epcas5p2r;
	Tue, 15 Dec 2026 13:38:38 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.90]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jpdRd6b1Jz3hhT3; Tue, 15 Dec
	2026 13:38:37 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261215133837epcas5p28d9f833ef669b5daa726e78173edf0ef~xcPOBORGd1432214322epcas5p28;
	Tue, 15 Dec 2026 13:38:37 +0000 (GMT)
Received: from [107.122.11.51] (unknown [107.122.11.51]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261215133835epsmtip2ea1f55d0a95c0f6308eb5945a7a6812e~xcPMZhgvx1357313573epsmtip2K;
	Tue, 15 Dec 2026 13:38:35 +0000 (GMT)
Message-ID: <6cc1170a-a775-4a62-8f87-e790736263c4@samsung.com>
Date: Tue, 15 Dec 2026 19:08:34 +0530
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
Subject: Re: [PATCH v8 0/9] write streams and xfs support
To: Christoph Hellwig <hch@lst.de>, Christian Brauner <brauner@kernel.org>
Cc: djwong@kernel.org, dgc@kernel.org, cem@kernel.org, jack@suse.cz,
	hans.holmberg@wdc.com, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, anuj20.g@samsung.com, gost.dev@samsung.com
Content-Language: en-US
From: Kanchan Joshi <joshi.k@samsung.com>
In-Reply-To: <20261214083448.GA9610@lst.de>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261215133837epcas5p28d9f833ef669b5daa726e78173edf0ef
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261214083456epcas5p22021f1da6804b10bd0ce094ccf657523
References: <20261125083313.106334-1-joshi.k@samsung.com>
	<20261211-werten-distribuieren-sagte-71f8def036c1@brauner>
	<CGME20261214083456epcas5p22021f1da6804b10bd0ce094ccf657523@epcas5p2.samsung.com>
	<20261214083448.GA9610@lst.de>

On 12/14/2026 2:04 PM, Christoph Hellwig wrote:
> On Fri, Dec 11, 2026 at 05:29:01PM +0100, Christian Brauner wrote:
>> I've taken this now but I looked through it and the xfs bits are missing Acks?
>> Christoph?
> 
> Please don't rush it in.  There's still outstanding issues form Hans'
> review, the zoned xfs bits are missing and I really need to do a proper
> review which I won't be able to rush in this week.

As noted in cover, Zoned xfs is added by a separate RFC that Hans sent. 
It needed no changes to the interface. And this round already contains 
few changes that simplifies adding zoned xfs bits [1].

As for outstanding comments from Hans', I can fold into v9. Or do it 
after your review.

[1] 
https://lore.kernel.org/linux-xfs/4a91a430-63c9-48ab-939d-e5fca0c2c794@samsung.com/ 


