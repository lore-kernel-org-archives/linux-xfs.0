Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704731;
	b=vJNct3EouMDfRm1Nfv0SUBkSDt8HY2Grp8a7MBy+QJtLeXA3cj7i/EWhIgkn6UA+3eJO
	 +SrQ+auVSciKAINOmqtOMyQD5lKPaN+wz/wjWrKiYTcLIS881ogBdWHH4AVHL2eB5eo3U
	 hQWaGAaWjYMNXJWKHutKDe5MiC5tDOTbV5VY78jdzHgIhqInJPgCkrL7WhnfDZJAZZJcH
	 YHsLmzNDDvyTjTCe+3Nq8JaMiBMZbwya3D5TfJ/0uk8xJFMVDojbkbwwkcIw3loQptKvE
	 jbFTjQ/VsjM3TYdprxPuinXHRYjlast4gUEwx8FhIB+dCnET9ZsxzjvykTIb/2uAQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704731;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Of6ps9MRM+wVc8uMqC1Y90uJaTwLK9V6o/I2L3PkSXQ=;
	b=rkR2FF+/YxgGmCG7o2LwOI22Hp8tXpLE7RktwEQj1Yh6cHHzufMP2TkSV8rIQ1nE+5zq
	 sHmxXQDNwJjKqYNuh05JEJsTeQmtL6TXS7yW/MFbcpt+U3ysasGygvrCncYhmk8H6RJi3
	 bsqsa08fYGJFx0UHwZzROIQ/+CHab9ySGnN6eafP/GCAIJoWp+opzqjQ+u8rvIFTW2yfB
	 5xrxFhDERp89E4Zi2KZ04p7Xr3nv9i6L6/ZMlj3Z/xKrDgg0Im5fUxGh3YsJ9iE7RI2Ie
	 vkNf96B/I0aD5xN0GEikzja0FTtDBtvqG9QYWHvSHreai6JSp5/uG/SvQn+LrW54Kzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ifdb54bU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E90606A684
	for <linux-xfs@vger.kernel.org>; Sat, 19 Dec 2026 18:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ifdb54bU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8FEF1F000D9;
	Sat, 19 Dec 2026 18:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704731;
	bh=Of6ps9MRM+wVc8uMqC1Y90uJaTwLK9V6o/I2L3PkSXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ifdb54bU40oE4wTIOTBmX0jhbeOcwUfjYT5Eafy3W5u3eMCVIFoPrZx5yLCIrW0IK
	 IJPm2jccLRP4LZMunzhKKRV+d3EN6Dx6Na81nHLL5pCJJxHpZyiMqTmZmu9llKilwV
	 Q+/OSRn0mwvmYX2HG8NOSQLjlc0Zla9s/baaNnp8yEKvrMKFLNTjLv2n+hghUpLF2F
	 Wbi+aVzVdKw9YdZ15iI6c8YeKyFSoxD4567F9VSP3XDnPw0q91GLbkslysvfDeHKKc
	 4LNXoNVy2+OzLxbgHLu3jtkMX58Pdo2pGzKZirm/aDjiA4iYPnvmLKeKx1XBwGKxc+
	 VkJgsO3EBaS4w==
Message-ID: <sashiko-outbox-279767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] xfs: attach dquots before joining inodes to
 transactions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrick Boettcher" <p@yai.se>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <cover.1797702462.git.p@yai.se>
References: <20261215231734.1290225-1-p@yai.se>
 <cover.1797702462.git.p@yai.se>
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
Date: Sat, 19 Dec 2026 18:25:30 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("xfs: attach dquots before joining repair temporary f..."): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797702462.gi=
t.p@yai.se
