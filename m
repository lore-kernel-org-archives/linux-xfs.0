Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160419;
	b=o3TajhiFyJoYA4JUJVEeVJVCAUJUD27B6xQU5V5+eVHqgocIdVktUwkoN4VQsRdELNgL
	 5r+yxuFfkdXNBbIuK/fWTqjl8graSz4dX5+/LjSiwf5SKumsmoRrLS1bj/g87bm6b5Fqw
	 SuUrcf8krDY1PruDCvl4G1bVkTfOSITqwcfJfqMtHVyYmudQ1EUFZ9+rpl92IJeo9+tPM
	 sT0l3eUjiI4PGpqGNCdYhhIttq9UkW99tOwZraLLXxb5WJ1GlYDKUUVbPkhh7tOfS+5Wk
	 dhBGyDS4INu5TZBgwOl21Rse7mWD8cigROV0yvv1edyOBKny6fJdhWitx/cQi1IdtRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160419;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dMFs2uGlBr0ChBGiOIhhn/XsBbQS9X9gQUbxS+zSPYM=;
	b=wd4HNnkPO1HdZqaJSC3RPxXRbDBvV/dBmDo5GVk6wnY5fV1U6eoXr22dzwN4v41lkH1l
	 orvtAc7XifyQJAody57Ljvgaqjlbj80XDFtoPWrN1HC1Q8xjQeu50/ToITpf2pGZGltF1
	 1kPWoRbi1yCPtZGVzBsvXncKPPFurbLT8qH1AbCUDpsk89cmCXxvPkbAUv0vGmlwQq3Pk
	 ZJWyBTxg5i2ONw6sFb20i9oi4Iw0bkbWf4Lj33fi8CJ9oVIdhyr07GBzBfLOeRP7GVuQQ
	 XcFRpYq0TKrJDIOqNcyA39ldRFACZ1iKIHKo/fnhOQQSpfaGVZwGjzftzbkyz64s1iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0u9vXbk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB2B606A320
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 01:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0u9vXbk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858FB1F000D9;
	Fri, 25 Dec 2026 01:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798160418;
	bh=dMFs2uGlBr0ChBGiOIhhn/XsBbQS9X9gQUbxS+zSPYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X0u9vXbkhHScpTwstr4Qt53QZCxO3OlHvYiIqVuh/h2CsGyGQxgQ0hLRxV4/PsfAT
	 8pdOO9LrsjGFzl00nvhQ/swAVX3asYX1OW5BHxjqnqsQGXFMPpD4NeKr0ZpuFRazXv
	 Qox4vkUFxOGnUIs5cBuZ7kTjV8em3dBydmHjwh5MxXQVIvpGjEbYN9kZHvoEoRIkEO
	 /Vr6StXKcQc85yLcnFE8uT19ifoEsPJRxe8ntTv9A5HngnWL9+ZyhVU/KQP+ljisJ7
	 DJqvsGWQZxLvoGqVaVAsRCXHMEtZITXSn2MbL6Bd2+shdGIKxiz4f6PVn25suT7+/z
	 TwYKELy+Gqm4Q==
Message-ID: <sashiko-outbox-287802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] xfs: fix failure and size handling in realtime
 growfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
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
Date: Fri, 25 Dec 2026 01:00:18 +0000

Sashiko has reviewed this 12-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-growfs=
-rt-fixes-v1-0-57918f3ac3bc@samsung.com
