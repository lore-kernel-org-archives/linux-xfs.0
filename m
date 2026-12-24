Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798114266;
	b=t3jHbVhjAaPFfi150Vr3kF23mija3MCL6fiq1+34l26aVd2dij2NqPD01qk13V8sf0Sy
	 rEigWdDv2LNyOOGKJft8HEh4wtw4XNkJF/qYsCc04RrWqCHnPYjNQUO58K2iEEMisLkow
	 GIk7VU8DxpbyTzRL+iUjxLd5H2amrpf6Z8HY7ru27Of4afWD0i1DKinGUOS7iTmPO4fy2
	 98lZy/a6O+r3o6O+YpkInziEsyXYSv4ND5onYLv9LP1DlKPlDcEJClPA65R8LugpleUZM
	 532osxw69ixRSIb+qxcjQKe0xej4tLkZ+44xxB4DLLzLwQEZaAt/bUC+/of7q+2NrAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114266;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lSyj4TgNyuOmb/LVxkaYQOyRLtKqG18uOCVLesG6iuU=;
	b=bLwx3LYv0kWsEh+H01xYuKIZXy50bpgW+x8V9U1ouI1Qzycw6ZkesJD4daKiHI0qtdAO
	 l+ceTcROz5rd5vG+01SR3Cy07qQ0WQoovAypx/jxo9fvSBXWwq/sd6P4ZuGtqThYvQTYf
	 24xfqn016ZWBR3GZoRO5ieWHMY3+7kMGWAoHT2Wdk79M02ht3g3IMKEnV/eMgrzOw4ZNy
	 3Kz2ty8Pvh27Va/0RqMi/Pj2Of/kSSrhaBtgRXIV/jNRIpG603gmnWsyb4/2bHTB2m0tZ
	 tDLf57H5WZ7XFyaToyBQyTJbS8HlKuRtFb0j9+1io5pwF8E0GsE4A1+sCOzgq5GdY6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9wkQMkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02298606A337;
	Thu, 24 Dec 2026 12:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9wkQMkO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798114265;
	b=MYkL7yMEQpKRZ0BVyd9Gyhyw70TYyPfClfOHSqnUIOzMZxICmS42qHOMaNms/kycfNUl
	 P/8TDu4HMBuDbra34IWz97dlDhWZdRlhDsm4Hf2HNJZ1ETJv3V8kRod/nq1dq8ZFao60K
	 v/e4ISIe5v1RmCYcvunjQsyU9HN2biy8z9XOc1RMR81HQpRXMu6+14q30f+vDYkB/lcSF
	 v/aqjIDRy8mQYe1PmxY7pQ3gd0K8E5De6jcG6mzEJ6A265F8nB0wMvqBXeowkJtPGR8Er
	 +1ttjsYsgklaiL65v3cpSuAUsm9LOnl4yxWeyRfJq90oXjLJo2gQEC5hazWpKk1ALXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114265;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=lSyj4TgNyuOmb/LVxkaYQOyRLtKqG18uOCVLesG6iuU=;
	b=057FwkYOOFYt0RCjoj0YTOUUYrhmltClGo3OTr7JcEVYzkkgy0LJUjWSL7sn5Cfsp/0C
	 rinIfy3GZH6uf95pSn4+IXtZE0+8/+NbjokdvKWKDwbaVVpi8VfI3mS4UgUJRQ7MrqiHO
	 oQ+IW8CPweIxYpuPVt8u3fdRESanD8XubeXsDGhJhJWPU0ZVl8Q30srrjscGf6MFJ1GCE
	 fy/lM8kDPb6GhpQSTQaqy1K7bF05QNE6e8Lkjri25V2pJkxLNh8KCnSaiPMx2N+Tj0OGb
	 V7nFucdZNziBvTy/FYdiUq/U2Ift95TIfU8pAJc9ViL1amfRN7Rk/n3AM72PCC8MXwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 178861F000DA;
	Thu, 24 Dec 2026 12:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114265;
	bh=lSyj4TgNyuOmb/LVxkaYQOyRLtKqG18uOCVLesG6iuU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=b9wkQMkOE9v2m5X2ddSI1gXNcUJCvT+ebyDLVBqhiusqcLnWXzMrgDNc1u6AnUncX
	 8j6bU7zFK74w4T64DTVpP0hyGoTUBGbzd4wxDjE9w9yIcU2IxHoMjXVqcdBBW/o0jL
	 g1Fvr3lteGbRE61CCupZwpkRp60zn5XqsuT5nfbhcZdJs0Sustv9pnOzXxUHB52X+h
	 hyw45krtm0zKXjhMw5XeH7RhVVE4uyXrZwXfo9ID+SJW4fabP2skGIy93PQ/BAQm6F
	 d8Q8Cr+89KUb6k0p96hIoLkwRqxA6rwiRFxLx/Z6818Yejkmox4GbemUeKC8EIuB3r
	 v/092hn9kQSLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6424A57522;
	Thu, 24 Dec 2026 12:11:04 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/2] xfs: fix log recovery of exchanges that set the file
 sizes
Date: Thu, 24 Dec 2026 21:11:03 +0900
Message-Id: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANcLLWsC/x3MQQqDQAwF0KtI1g04QUR6FXExjt+aRVUSkKni3
 R26fJt3kcMUTu/qIsOhrttaEF4VpSWuH7BOxSS1tEGk4Tw7I6flG3dnQ9oO2I9dTzi3MsYm1mP
 oukRl2A2z5v/eD/f9AFJC7eltAAAA
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Kyuwon Cho <kyuwon.cho@skku.edu>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798114263; l=1180;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=iaW9O3i9vj8QL9vfkdaye+OQUXpUtR5sreIZ/ZSEtb0=;
 b=wQe9mm0KGP27uKP1JNtUZNLQKlnN4Ws72WgmjRis3yuUoiXFtqT43g7gk7zd3GWqNrXvpGtbX
 9whfMXdN1CMCGTChKnwx8R+a4huvGyWFnyQSQLs48Qg2AzZjRE3xH8R
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

If the system crashes during an exchange that sets the file sizes, the
next mount can fail, or it can lose data of the file that grows.

The failing mount is a regression in the v7.5 merge window. Patch 2
fixes it, but without patch 1 that mount would then lose data. So both
patches need to go into v7.5, in this order. I will send an fstest that
covers both.

Recovery still refuses an intent that has only post-op work left. That
bug is older and needs a separate patch.

---
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org
Cc: Dave Chinner <dgc@kernel.org>
Cc: Darrick J. Wong <djwong@kernel.org>
Cc: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: pdaejun@gmail.com

---
Daejun Park (2):
      xfs: set the incore file sizes when recovering a mapping exchange
      xfs: accept exchange intents that start beyond the new EOF

 fs/xfs/xfs_exchmaps_item.c | 60 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 50 insertions(+), 10 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261224-xfs-exchmaps-recovery-sizes-62ba4a0b188c

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


