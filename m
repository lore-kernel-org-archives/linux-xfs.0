Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604108;
	b=j8j3HuXuBrsNt8iQYCgkE9vyVErOs/Y3W0aRapEc5TeoQzMHfPnBt/pCoK8fUdTGZIew
	 EHJynafgDQMEpgghni/oralE378xdKl7ONTA50VvNDWzHYm4YQ5tlHZUmQQa8YCSF6SOf
	 fpPvOHr6yC7BlqsWTO46WgX6M5kZaeRsYDeBDAldA09wi2FKbR/1pQUbO3v/2W06/exih
	 8meiFWsIxccFgfJJpOZCiH2QC33HELBbgHSmTZXXW1v+0D8Y5mYuj/VQXvbYmn98wSb1x
	 wiqANBekCwnp27PvaCzguhl5KLsW7d1q0ygkoUzR9n0Oh7hmFwksChlSQGCsJvhoX5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B9uGbxYKeCATWdXelNh8Rx4ETJzCESGHSlY/Fq+1fHs=;
	b=aJUd5D7gF2ev+zLHLZODF6KTLqgOFgI6Dth1hgO+CebBBTANbNOGxAtWfNA22mFtOqjb
	 DKlJXaOBp+/CfG5fCFf2EFcRU04RYcBdbUHSXvboy6gAjZEbtZBkfdSMVif71kQAzawJ+
	 YfDDH5IdNF2wj0x8Ry2TdF0DP213NAhEPlk+xj+7x2dNSqRm2yKJ1j2/plkqSwZQBTAr/
	 s42YkoMrDbjcBkuPrNAxk6ipU042X3dPgDsr/VFVzvkfSvAPScu808GpqrDhTV0AAaQ0o
	 MhEK7Mvan6kxRHOyX6jCiJlG6apYwurP7kyNzw5aiFVXSNV6KuqGQssyL5bY0okqCdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcrnPSL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C36606A32D
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 14:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcrnPSL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724931F000DB;
	Fri, 18 Dec 2026 14:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604107;
	bh=B9uGbxYKeCATWdXelNh8Rx4ETJzCESGHSlY/Fq+1fHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JcrnPSL0ST4kxfc4deUJKlyVUu9hmQP92LfSeW+ecGZ68sL7hStGrZvB5Zxf4PXhz
	 1wsfHzt6M093NhgobTW2p5Rc0dfP8Tqeo1DKP1f1CA16znGqBPulib7w2v462b90Bk
	 5YYii2SwFDuHHzsu7/3Uw0l3CB/vqiuXw41Ne0n8d0o7MjI5zuElxC0PhekNT1dkvo
	 PYc5jN1oXr8Y59Bv9dA7WC/HgzAAr2ySuhrqjQXg6uIP55gJZ79RCOUFTaXkzZtGZN
	 2X15Zd9533GDp6bjdLohepRNOXnxKSNW1h235Lf6wafWj3cv+uuh9CjKlXLGcDN9WT
	 Fz7iQX6dNaLZA==
Message-ID: <sashiko-outbox-277924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] xfs: make synchronous blockgc walks killable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kunhai Dai" <daikunhai@didiglobal.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261218141248.69851-1-daikunhai@didiglobal.com>
References: <20261218141248.69851-1-daikunhai@didiglobal.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:28:27 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141248.6985=
1-1-daikunhai@didiglobal.com
