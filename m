Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813954;
	b=1FKi/9HtWnzIuSZawNZxcogwsOJeYgAuG/INgorlKEkW/ECag2VAUNeA2kXWlRldDnHS
	 FHcfkdR9mVfXu0tMta6GgitqCLggo4sXofzxF52r8+QLAgBLr/EDJEJi9m5o9kGX/UgtK
	 fA9Z1ay5iaiq+Z5VKor9VbWJXlRJTKGsJyRSP0I9JWR6oAF1rQJpraFhGFqmVaieD0NB3
	 AvbpL8FkvuiEcOlH1D5V9p4Jfmt+8l1UsQMAjgGuJfmPnLKxp0uh/jwGG4CHOjXfKvjUb
	 hrdTVXhRIMzQJh+k4qLVVO4T1RuttUKEtTTC2TMJju/2RWONORNooPi88ZSjyjIMcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813954;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YAyx0f9dEuG6aiVSuYd7rB+T7hC2sseRrYXzY2HPkyE=;
	b=XV5AbWobwWuSNvxy/7zyI81CbNw0Te/QTWlgaxqBaVeJaY/FwTSA5tF//9LiBBe0kqgm
	 87UPX7ouNGh9YFepDk25OemX4mIDOqJlcUQuU4bAGh0BbEhkxCJ1JuMNh0R7/avhtGjSc
	 LX64reYgZDYtvMMl7D9Y+LS936P1CRpzJgiiKbDWpk1J8xmoWYLXAdypHWh/p8Uu5NvmL
	 yfZQn1mwW3fidHPDTIufqFfxABnzI1Ffur8wGbLPKUi7hLe5rOUpOSUQkXGMybHWQHKs2
	 4woH6tiGXP0pYNKyykEC05B2Ekalr6weCbf8zeCPPmudRZ2nq2Jrj0fLU6zSMw4neNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqvbqFN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA8B606A686
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 14:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqvbqFN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D50891F000CA;
	Fri,  1 Jan 2027 14:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798813954;
	bh=YAyx0f9dEuG6aiVSuYd7rB+T7hC2sseRrYXzY2HPkyE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RqvbqFN0e+/tEwMMT9u7HKbRyuRgsPzUM4hsN32KRCn8El6LcD3WUu8+NQAKvePTK
	 jZdOQCDZsG3cwJXP8+QwMht1hj+NqF+UHh8rO3vIjmDPmsTgqfwgFOwWR1bocqAlLu
	 jz20eGm7nexjBQTo4zXMu3Zk2ap/9wucUKqlgcNN2hAqsfolLI06U0WX23fcHXSpHV
	 c7D3kz9xRxXREczEoyPZEZZNh378SmKFgi3W8zyGTJsrmGP9nw7gx/hYo7ZOT+4ap/
	 QSFjwyK/8eU+35IPFtuqIbCqFWPzvy+Rs8uDazN/2LbGvisuHMzza7SfMXInR4mMM3
	 i+Q6NI2tO89gw==
Message-ID: <sashiko-outbox-294778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] xfs: wait for direct I/O in the pNFS layout
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20270101-xfs-pnfs-delalloc-eof-v4-1-60e8e2cb3dcf@samsung.com>
References: <20270101-xfs-pnfs-delalloc-eof-v4-0-60e8e2cb3dcf@samsung.com>
 <20270101-xfs-pnfs-delalloc-eof-v4-1-60e8e2cb3dcf@samsung.com>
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
Date: Fri, 01 Jan 2027 14:32:33 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("xfs: refuse a pNFS layout over delalloc past EOF wit..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-xfs-pnfs-d=
elalloc-eof-v4-1-60e8e2cb3dcf@samsung.com
