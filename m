Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510905;
	b=v7JTjuFt+EPzjgu3qs9RMErbSUc3VCN6jFp3a2kRTvbC0rjVZh7gO3X13+kYwHakRt1t
	 SE0KLh3DtDhWbRxiSBIiFunb3xU+dOne4g0SNgZtR1+CcXHgGt4dbZGBY/1XDJBnemYlr
	 iMu1PdhInV9nEx2WEflu7rhFPdJVbJrl6Vx9iFDbqzEZTEeIq09OKnEqgX/I4VuXXXe9y
	 hHLOoSKLE9E9Km0I4A4Dpf4v7RwkJKCClouQWvm35lQNbvKqn68DNsp6qOaoRM0pQM92Z
	 HLRd+cYyfHd5UD9MYFMmyLC486GGGOd3pJAOQWQvtWGrVPlM5lJC6H1aJzMKRQvPZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510905;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=cZoPwS6WW1Sqaj3bQjEz9WTxhyjpOW4mYLDd72/x0U4=;
	b=ESIoZWIwxL7GBNrotxloRxNQ7T3nKkO/f0ekaJl0kK1azI9Ael8FSgoX9B413UP/8DTR
	 ufhRQa2Sizoyldv8UiF8HxDfnf048MabTyxDmhM5fZ/cKlI1E4xtYksiRdIN7GAIKgwgQ
	 PQYaD+FJqJoKIHtp6zcOplb7I/sYKz9koAhtKF5MsG8BC+vL7egEX3HwpffBco70hZ0/C
	 Nj6PLdigS4K1zqqm6hgv17MdJh+Cg7nsThIhGbjpv8EX6lbV6zFHAphiJ0NJ7e+RG7emI
	 b75/4cj1fjWtSbRkcbX5y6se46O6sWUisY0Oz6+j/4nescKFl1vSOumKDjTS8trPpbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=iO2Kgcxi;
	arc=none smtp.remote-ip=111.202.70.124
Received: from mx9.didiglobal.com (mx9.didiglobal.com [111.202.70.124])
	by smtp.subspace.kernel.org (Postfix) with SMTP id D0C65606A31F
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 02:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C65606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=iO2Kgcxi
Received: from mail.didiglobal.com (unknown [10.79.64.21])
	by mx9.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 334F4180740918;
	Tue, 29 Dec 2026 10:16:32 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ01-ACTMBX-02.didichuxing.com (10.79.64.21) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Tue, 29 Dec 2026 10:16:31 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Tue, 29 Dec 2026 10:16:31 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.64.21
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Carlos Maiolino <cem@kernel.org>
CC: <linux-xfs@vger.kernel.org>, Brian Foster <bfoster@redhat.com>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: Re: [PATCH v2 0/2] xfs: make synchronous blockgc walks killable
Date: Tue, 29 Dec 2026 10:16:05 +0800
Message-ID: <20261229021613.78440-1-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218141248.69851-1-daikunhai@didiglobal.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BJ03-PUBMBX-01.didichuxing.com (10.79.71.11) To
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1798510890;
	bh=cZoPwS6WW1Sqaj3bQjEz9WTxhyjpOW4mYLDd72/x0U4=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=iO2Kgcxirtjh90JKIC67WQs1NiDfqm31IUlrbzm1H+JRrhxb13mGBGqZGnGoU9sPY
	 ZwhHTkAT1JDjRa2nc0z5pRBaxihKXDiByKyhmVOCm4niHkLSJBRjNPwEp2SfJWWHTZ
	 AOQircKzZKL75wnF29FEsiUA+t7ME/uRcjSY6c3A=

Hi all,

Just a gentle ping on this series.

In particular, is SHUTDOWN_FORCE_UMOUNT the right flag to use in
patch 1 if sync or cleanup fails during a forced read-only remount?

Thanks,
Kunhai
