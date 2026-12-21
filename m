Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.87.16.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869711;
	b=mr4RYYAICYB86lUGFT+2QjXnLsbzT5dcTOV9KQ/rwAl1lV5dfpmRNKX7ohY2AgMXA+5w
	 YCTCZvI7gu5y8l00EgiXLvtCIadld8VyS4xkk4c3zP32tLT4SG52a1RnHWEIAO1U1sQ1k
	 uPLeS79rsewcqin5cDuC7eo8GASe/fHYeXeTF+UVw7sVSPWZYKHbIbvpalHNZvjU8nzCt
	 l+8f2qcQ7xN4cR8dIzlyYCQSNyu8UMtRDZoPXYAM/cAwKuyC8sYwORbO+cxbNM0/2huvC
	 t7MJhA22GjHEMMkB73471MuXOlZ6llv8R6ueZ6g8bbD+VkQuruFsuBiH5wMBHAHqGDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869711;
	h=DMARC-Filter:Received:X-Loop:Subject:Reply-To:Resent-From:Resent-To:
	 Resent-CC:X-Loop:Resent-Date:Resent-Message-ID:X-Debian-PR-Message:
	 X-Debian-PR-Package:X-Debian-PR-Keywords:References:
	 X-Debian-PR-Source:Received:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:X-Spam-Bayes:Received:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:Cc:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:X-Debian-User;
	bh=d6OEl85Ha3brHQlQy9MXEH1QwCpsS12VrAbuawUy7Mk=;
	b=1XTPNHbMBZCzvQVD3kSoKljtelZHuonkccx7NioxEYh4vcQxP0FamGCek2zBJoFQSHkP
	 XENU05jmDqrYOXNRweGbc2iUyZZT7jJYt5MyjdWsi4g115JipDAc+ivhNYwlJcG3RQVQ9
	 NKtYNjrEI2r1I3JdIupaHnwQhYUkW+YKw/4q493ABKu16izMzZytLFWJhSCUvtMvZuMTr
	 IVh//jqHjsHx0aLus/yuFK8MzRIg50Q4GQM95CbENCPjYg2GjUuaaYmvftIIHdSK8pcG0
	 3PuO4rbTVQ35I6574nfl6Yr7Y0uFju/l2Gm4S21qmhpmfwl52HsZvRajdctHCdOAOwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=buxtehude.debian.org;
	dkim=fail reason="signature verification failed" header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b="tK3Q2i7/";
	arc=none smtp.remote-ip=209.87.16.39
Received: from buxtehude.debian.org (buxtehude.debian.org [209.87.16.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D831F606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 16:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D831F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buxtehude.debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=tK3Q2i7/
Received: from debbugs by buxtehude.debian.org with local (Exim 4.96)
	(envelope-from <debbugs@buxtehude.debian.org>)
	id 1xfg2Q-0044eT-1A;
	Mon, 21 Dec 2026 16:15:02 +0000
X-Loop: owner@bugs.debian.org
Subject: Bug#1149571: [ANNOUNCE] xfsprogs: v7.2.1 released
Reply-To: Michael Biebl <biebl@debian.org>, 1149571@bugs.debian.org
Resent-From: Michael Biebl <biebl@debian.org>
Resent-To: debian-bugs-dist@lists.debian.org
Resent-CC: linux-xfs@vger.kernel.org
X-Loop: owner@bugs.debian.org
Resent-Date: Mon, 21 Dec 2026 16:15:02 +0000
Resent-Message-ID: <handler.1149571.B1149571.1797869598969646@bugs.debian.org>
X-Debian-PR-Message: followup 1149571
X-Debian-PR-Package: xfsprogs
X-Debian-PR-Keywords: 
References: <20261218235824.771b4822@crunch> <179080491253.7201.8697529754428195540.reportbug@mars>
X-Debian-PR-Source: xfsprogs
Received: via spool by 1149571-submit@bugs.debian.org id=B1149571.1797869598969646
          (code B ref 1149571); Mon, 21 Dec 2026 16:15:02 +0000
Received: (at 1149571) by bugs.debian.org; 21 Dec 2026 16:13:18 +0000
X-Spam-Level: 
X-Spam-Bayes: score:0.0000 Tokens: new, 16; hammy, 145; neutral, 22; spammy,
	0. spammytokens:
	hammytokens:0.000-+--Hx-spam-relays-external:sk:stravin,
	0.000-+--Hx-spam-relays-external:311, 0.000-+--H*RT:sk:stravin,
	0.000-+--H*RT:311, 0.000-+--H*RT:108
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108]:46500)
	by buxtehude.debian.org with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <biebl@debian.org>)
	id 1xfg0k-0044F4-23
	for 1149571@bugs.debian.org;
	Mon, 21 Dec 2026 16:13:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Type:In-Reply-To:From:
	References:Cc:To:Subject:MIME-Version:Date:Message-ID:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=d6OEl85Ha3brHQlQy9MXEH1QwCpsS12VrAbuawUy7Mk=; b=tK3Q2i7/en8+qD3sfzFRVAC8sT
	x3k84jPZ+v7GCYtMcZpyxHbFQ3tU5z5JRNF3hBMdGdHrbtDr8YqDdl6qdDDjYDvihZfGypFtGiVLl
	RQhKFHzdP2gqbzziDzWwAp7Bb0XdKl5Uu+xo7ztr+UDf6Cb8EFwbrR2WfH0vhbO2NqmK2SYbSzMNj
	ut6mS7OshEPll5j3m6aL5uJQznz6Qr8RjJodCOW7UKW88PhVbmcCkjO7I3dscDKn5yQiyAXg8q5Yd
	IsN9/BhwMItusvCsEWLfI/7RbU1DINQZ47AP0vkZ2J9niL7iCtCxysBt2lz3EamNWJlQ3gLYPrv+Z
	UkNs6wqw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128)
	(Exim 4.96)
	(envelope-from <biebl@debian.org>)
	id 1xfg0i-000qsV-1L;
	Mon, 21 Dec 2026 16:13:16 +0000
Message-ID: <bf5aa4b5-e092-43f4-900b-ccdd3cba1ad4@debian.org>
Date: Mon, 21 Dec 2026 17:13:14 +0100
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
To: Francesco Poli <frx@free-vortex.org>, 1149571@bugs.debian.org
Cc: XFS Development Team <linux-xfs@vger.kernel.org>
From: Michael Biebl <biebl@debian.org>
Content-Language: en-US
Autocrypt: addr=biebl@debian.org; keydata=
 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
In-Reply-To: <20261218235824.771b4822@crunch>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------LTkZ1nsevh4NgrzZ5DNumhRn"
X-Debian-User: biebl
Message-ID: <20261221161314.FG0sn_61VOY9KLj-T3KICD8fW9_Px8A-S0m7ZJP6vhM@z>

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------LTkZ1nsevh4NgrzZ5DNumhRn
Content-Type: multipart/mixed; boundary="------------Dryx2Hv4zMOabwkYHM00XL1L";
 protected-headers="v1"; hp="clear"
Message-ID: <bf5aa4b5-e092-43f4-900b-ccdd3cba1ad4@debian.org>
Date: Mon, 21 Dec 2026 17:13:14 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [ANNOUNCE] xfsprogs: v7.2.1 released
To: Francesco Poli <frx@free-vortex.org>, 1149571@bugs.debian.org
Cc: XFS Development Team <linux-xfs@vger.kernel.org>
References: <20261218235824.771b4822@crunch>
From: Michael Biebl <biebl@debian.org>
Content-Language: en-US
Autocrypt: addr=biebl@debian.org; keydata=
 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
In-Reply-To: <20261218235824.771b4822@crunch>

--------------Dryx2Hv4zMOabwkYHM00XL1L
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

QW0gMTguMTIuMjYgdW0gMjM6NTggc2NocmllYiBGcmFuY2VzY28gUG9saToNCj4gT24gTW9u
LCAxOSBPY3QgMjAyNiAwOTowMTo0NSArMDIwMCBBbmRyZXkgQWxiZXJzaHRleW4gPGFhbGJl
cnNoQGtlcm5lbC5vcmc+IHdyb3RlOg0KPiANCj4gWy4uLl0NCj4+IEFuZHJleSBBbGJlcnNo
dGV5biAoMSk6DQo+PiAgICAgICAgWzViMWI4MDY0NmZhYV0geGZzcHJvZ3M6IFJlbGVhc2Ug
djcuMi4xDQo+IFsuLi5dDQo+PiBEYXJyaWNrIEouIFdvbmcgKDcpOg0KPj4gICAgICAgIFtk
MjhlZGY4YjM3MjJdIHhmc19oZWFsZXI6IGNvcnJlY3QgeGZkXyBBUEkgdXNhZ2UNCj4+ICAg
ICAgICBbZmRlMWVlZWQyNTNhXSB4ZnNfaGVhbGVyOiBmYWlsIGVhcmxpZXIgb24gbm9uLXhm
cyBmaWxlc3lzdGVtcw0KPiBbLi4uXQ0KPiANCj4gSGVsbG8sDQo+IGNvdWxkIHlvdSBwbGVh
c2UgY2xhcmlmeSB0aGUgc3RhdHVzIG9mIERlYmlhbiBidWcgWyMxMTQ5NTcxXT8NClRoZSBm
aXggaXMgaW4gNy4yLjEgYW5kIGxhdGVyLiBUaGUgY3VycmVudCB2ZXJzaW9uIGluIERlYmlh
biBpcyA3LjIuMC0xLg0KDQoNCg==

--------------Dryx2Hv4zMOabwkYHM00XL1L--

--------------LTkZ1nsevh4NgrzZ5DNumhRn
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsF5BAABCAAjFiEECbOsLssWnJBDRcxUauHfDWCPItwFAmspUBoFAwAAAAAACgkQauHfDWCPItyl
IA//e3erUMSMXmTASXIGxcN5zBjFh7vJFLcWUWUZtK/ugGKnz3OeZFDx1qTLOY9yWnVaZJA30w4V
ADYUmgj4lm3AnxJqEHQUofd9EwicDg3EJvvS3GPVOHDnelvF09WB6xMpZiXtSZ8+PS+42FBS0qLI
64cbX7kixhjiHTOLe/kY+aKSZzS9dhiEAM92SL2fGlcT13/1E0zMorRsQxKl4CC1D+GiFpRirP5l
IXKkhr3qgYTIoiYB7xvo9XqCub+0AblQNUSnQkdfByo69JLVHdMJg+BxKM29jVz5aGVhF+PTyaWv
Mr7qvsEUE7hXH7SBlgXShWd87KqQ97b+u1MHuBTJqwlu+vYAVPeDWhPfEt/SlCTOrBSMXAbpT7cj
RpdjuxSVtioUWdzjJfU+tGV3YNfsDDsQnd+euEIWGLo69MEPRr8N1aZiV2f14C3X+luyfuIfGzrc
gMTRIae0DRB92RXrVZt60ZZDiGQwWpcC1gxfoFLd9iQ9NtGZTkOMkVciGa20yKxNGBrgeFnvgpaP
k+VDedzue8PcfPFGAegTMvnRK9ZBLPXq8vw9Q8mSaIPqon1sZDzgU89i885XRNjx3J9MnSgQLhFz
ENsxsAhBLubK6lSlB7RH+OREaA67Xr7EBH3aEXuaGAzZexgafwwazMGS/wvTSG83GSskd5PVRc6b
C8g=
=37K3
-----END PGP SIGNATURE-----

--------------LTkZ1nsevh4NgrzZ5DNumhRn--
