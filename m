Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624990;
	b=QmnHYfPYJMTJPDTPWKTv87u5nT0fKQ1cRrqCm+7NCreHQ0fADMpvQmHZhi6D9ZEyZYAL
	 6PM2dD10uBAWaxW8D40jQyusHLz7Fplpquw16uRtbQGAWBD+WO8ilbElNt7JjLRGcvN25
	 Taajgv5qdQ6AqyKZiAUfskR+Nu2GAMIxFafGi4ik5rHV2GXyWoIrUgVrGDdoHNvJlkRuK
	 FN2YKNk5uM4ZXbITQZbqUz8lfXBLC5001/LNoViR7chKGiy3TkX0J3pW3BjTYkOVXfbxQ
	 eg3PMaJSe29DlZq4eR5DXQD4Ni1M9/mCBR89mn+kqR8nwWuKrJOwDvBP9F3YYWOt4Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=seVjlbOziBfRt51xBxoM17ibdNIeKmKRqGf028626JQ=;
	b=msaQAK+bEw1W3gkEUZOQ8G9nFOA6//upC9wcPez6jq6a7nsJSmCfWnj9I4GvKdsCt51e
	 mfr2//2e4MDy5FoS6iEbRB+dcCbeT9usNeto+ygXL2KiPKIDw9L7VJBDSOiHN8n2kP89O
	 iwRXO9XuGiYbDsZ9DY3GL77dwbyhCy9wHJ1efzZe66DU4IZWbjR+R+xj22tF7xDH4cM1W
	 mTpq0mc10K/0oHSlIIbM1vWYTZEaT5Plepsfh6CxDEJD8yvqbSJX7g9AW2ATPBXaBGvPJ
	 8FKP2eXsIW+yYlQXe09T2EE1nY3YQJAB8sTqiGIxS2UjYNM7a9fxR6mOW5y/cthLIpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7Ne8elR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19683606A31F
	for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 10:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O7Ne8elR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6F71F000D9;
	Wed, 30 Dec 2026 10:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624989;
	bh=seVjlbOziBfRt51xBxoM17ibdNIeKmKRqGf028626JQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O7Ne8elRUnzRbukN3Gklh7ycJS6rgpIg3wZD7ipKL2brbNwPP0quhOfWwRpMk3cNy
	 oPDSCwL0wdrg2YFMTxwYLXzv0aFQWH4J1aL7lrtebEAyaZ2dBtcPfWL7aA1HhalwaZ
	 vhR5ii/DNoXyg0ryM4P3cq7gV+jW89fN9XfG+xXgc1hm96w7YEf6v0ONs15Ey8ir81
	 Eddl0QbKVpcCTZzGIrFuxq2Wh6zxw3i/2015YbqaAJqqblSSKlIfnKNAGhGaqIAY7/
	 Qsv7uTLnTmAtJMrfHPEIyN4rQqHZw/rIh2Naf4hcLBRN4XNbTOeGUnJG5RSzi7KTbK
	 Wu7X1Y3ymLLpQ==
Message-ID: <sashiko-outbox-292662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] xfs: fix pNFS layouts over delalloc and
 in-flight direct I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
References: <20261230-xfs-pnfs-delalloc-eof-v3-0-c04e646b0abe@samsung.com>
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
Date: Wed, 30 Dec 2026 10:03:04 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("xfs: handle cached and delalloc blocks past EOF in a..."): 6
  potential issues (5 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-xfs-pnfs-d=
elalloc-eof-v3-0-c04e646b0abe@samsung.com
