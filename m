Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452967;
	b=ak8bT0AciC98F0lVOKzqh/sF+/f3wvBu5F4XTJsXXG5m3mFv2MEbbNzdqIt27dEQyFxj
	 +PNKcOcAdGVxkn+2ignGt23y0Lyg4eDfR5hAC64V+xLgYJkTpOFrp3CiHUUi2vODMW72A
	 Nlx/wkuvhl1Aux6ntsD2cQ1cZWer4s39i6sGTkzH5qjlGV0+fTmwcfGDlulMYwgq0yRBH
	 HAUylla+gzpqguBj7tqe3LmQxDHVJ+e15PAmgPPed1hWbBp8j5Liu1hsNUsSd0mmaN3oO
	 wNu1VYhCGWQbRpfyQcp8LbByhevOaMEgB4S9P/PyvXZYJoBLxHFb3kmOX0pZ7GV8zAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E+UQY1dzNlAnKAiLeKpXPAzZ67sFXsmuDfkR4KaaX/E=;
	b=hhcYfZBDRhYczuZVlXzHfdHAbmerO6SjBKX9khub3vgWBVV0jbO+puM5ZdqikOkbB9fp
	 QGcXjEu6irCFTCZGqh1LUuvB9W/wyBqpaozCoinYgGpx3+o3kBWMHc4sLuuKfxwcxSpVw
	 feiEEzZ3PDyIIvAWnTzakpwuwkXmzyHHqnTJeAmUj3ljKrPldyve+BpFW06Y9Gcp4V9TC
	 meqy9IzpL8Ig1PoaIRLBAUnLK4tuSGUuj7ReLKnSKt/LIWWzCVjwKU4+/bgAn7YO714F6
	 NEG2dox/nZ9KhFIm34IMjbI0p3LyRDsXwnLhaKzk5cuCZUTHltsPsUt4m7KYvsXkIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Go8v1wM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E539606A336
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Go8v1wM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89761F01562;
	Wed, 16 Dec 2026 20:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452967;
	bh=E+UQY1dzNlAnKAiLeKpXPAzZ67sFXsmuDfkR4KaaX/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Go8v1wM9KPJfTGusWpcsRRzhFklfvlmi/YQA40tdzN6vosbiaTOa5r6AYqbULlUKS
	 TRXIA9iM50zLTbUkl1Djv3K3Yg80YOaETpHOWdtphIEmJVArrZwYfltFKUOztjww1a
	 OKjTrunasUrxiAShh8MQ6LK5ahVBePhs4D8iVKN0BgbBTYWlVwce8ixyCIjUXgp8Cm
	 usGnE+ylXKMwEJOjxWLAo0wTn2xqT3S1mutyCWSMGj02wB71E69j178v2QF+t7y1DX
	 WihoFMhzT4a4FuD3F0OtBxxf1SbtlKjNokw1WKIws/OUYf9zHoO/cLOby+8ETJx8am
	 bhpP2t27YFtxA==
Message-ID: <sashiko-outbox-273831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] xfs: flush device caches in syncfs to avoid data
 loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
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
Date: Wed, 16 Dec 2026 20:29:26 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("xfs: flush device caches in syncfs to avoid data loss"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-b4-xfs-syn=
cfs-flush-v3-0-dbb6cec5c271@bacik.io
