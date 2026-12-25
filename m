Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157852;
	b=gF1k6kiJ36J0LoqcfeOwTONRRF7RlmX2buFLPoCZToavpbXq9WiZ/tcLIvfovbAZ+Tnb
	 Xou2GOpKH8E+lnXi9iKD9rnWd+lcSg4NXY3VBBwpDpwy56Unm1/S1h4A3h7sahkhlPuRG
	 dp2N9HldMuq24QgXhMS4FYvXXTfnGzLSCRobr6ZwMnefzZrv2z8S0Nti9+z0ILX0BJKxj
	 7IAoGcy+BuR8/70kHcO7e7X9gJMzi8bgUOFoaC8yWd0WFFBP+d4k2ou3jjZ7p4dxWGObu
	 RSReoNB/WkH4+zRHC6PVfUbWRcRl/Ct2nAO313D/LE+h+VmXnOq9OkC6TnW9j+KUPbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157852;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9We52EuQtmRQXX9XDDXjLuTe2DRiqKWk09lkZH8YZzQ=;
	b=3qyJt2GaUu2cw/bpfI3hqUtNsnhTIxoqJW7vhlrWRjA+fC+e2UL9aagcB3ETfRqGaLNZ
	 E/SJ5EEd2LhOyTtvrtlETx7awJMVaNJL2lbo8bCfSHTgsLl75gwEk6YNgxiSG/viRB8/A
	 2ZGMwgeXnyNU5hT5hUQVIXjDLRMdF1BG6PqHCip8Xl2bJrfoBkc3GnA/54grSm4Tm/NNO
	 LN383TSNhmNBWVW3wEihKBnqGmlzbNJoQNRy8xZXTlVHP37IxSrfv4cj8tWIie0SXdw18
	 8RHNWbO4fBSUmdN84fRGS/Sf7vS7zNVRJapuRdYU4qeM01h1gB8UQGkSctsLkhWah8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuKrvyi6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBFB606A31A;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuKrvyi6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157852;
	b=k1eVRBP6lw6unoQPmkAQkacRjoMF0Vtc684+nmIs4KLiajZ0iVton+p6MNuVUJeDRuoK
	 x8/HclQIImoWoO5Ush+LGT40iQGGWxqnsP0cbstSaerQvaxD/jucx9cdTKN0A4BbDcwia
	 NrFDPgS2BR7tzYZ4pD7Bx2dM67FgQY8VUA/u89m9mt32OUhb7V0UKAbzeRdj6ugF+fFRx
	 Fm6MmWnL3XUXZIJTPLLMo7D8598+euhf1iRheSW3sMd6l0jO6qiSylERidDywnqkHVLRK
	 NoclgZXWCgUpk0w/oz/3ibJpvUNB18aM9sXa58xd+RWBCn3K+1a43FeUzcEOnZUJf0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157852;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9We52EuQtmRQXX9XDDXjLuTe2DRiqKWk09lkZH8YZzQ=;
	b=gfL5WC/y8R7l+JP9L8e+IDYAFqum6tkR50/It0HpPxNzdLkX1Bc8To6/F4BD/uyGl+BH
	 xwQ8rcMJdix4C9uJgC9mSPxCumKF1IqC7Us9ySHwouJBQdnG/jRkMzHAwp8yINBeceU8r
	 6a4xmTclphPcfPxvVIssF8pVj8JCs2vzGsI7YtJBdII5MnN5hYpqiu/XIGBmkdu/nTY3C
	 8qF/F3VQkBcnjLstW3tlx6v1KtaGKmviPfeo3sAaxDvT9+mZwB2KY0pQItSnnTix7okoZ
	 FPrn3JuOiEGcvpJ+d7WjFPVV5CVQ+MagyR32bp9rroUsiGVuawWfdT+IbQ2ZlFC0Pgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 056EF1F000D9;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157852;
	bh=9We52EuQtmRQXX9XDDXjLuTe2DRiqKWk09lkZH8YZzQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XuKrvyi6yK9TPgISzdjcD7FFpMzgohDqt7hW32+6HbArx9ko5FpmzsTktqhEnQ920
	 eU20EOjV54VJnC9WbO4271lZt5MWGDxP8fFdtIg5WsPyVQ7Y/00l1qZ72lFcdfBXBE
	 9xB6rsWtbrCGuhuETggnoPyl4k9OaoZa9pZvg//VH/lvMbYaS92gyRmApAoRBkdtrI
	 fpOmKj0WjKGXNA7/IgHMO6xEBgHr3xNEqSbromtO4jX0OFMOUZ2i5aTW7qV8IUNHyJ
	 Jt049TLnMgLXhUIPVVDYYFnf67mJg1bVNJkoQfq/fBfVL1MydAkHDuoUVsf/TgvZio
	 CVIEIwNglsiNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5646857738;
	Fri, 25 Dec 2026 00:17:31 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 00/12] xfs: fix failure and size handling in realtime
 growfs
Date: Fri, 25 Dec 2026 09:17:30 +0900
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIABq2LWsC/x2LSQqAMAwAvyI5G7DF1uUr4kE0ai4qiWhB/LvB0
 zAM84CSMCm02QNCFyvvm4nLMxjXYVsIeTIHX/jovA+YZsVF9tsgJ86cSLGppoqiC7EOJdh5CP3
 Bxq5/3w+UOHUzZQAAAA==
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=2460;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=r/xbpAUJUm/MZQ0bPMy46gf53AWF4MzF6F5YvmgohGA=;
 b=QfUbppVUCUeFOT1ZOcbvDjM9LBqrLEXOYDOts57Go7o+mu/yAbQiBoiSAvO6E2B4d1nwXtXco
 jwPNR9L13pUCTvPsgjY8folimpc+UFa+y9pCVUoIavw2/Q2225t4qDq
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

This series fixes problems in growfs of the realtime section with an
unusual size, a full data device, a failure, a crash right after growfs,
a parallel allocation, or two growfs calls at once.

Please take it after patches 1 to 8 of Dave Chinner's log recovery
series [1]. With patch 7, recovery sees every finished growfs, and the
first mount then has the old realtime geometry. After the first growfs,
that mount fails, or realtime writes fail without reflink. Without
rtgroups, xfs_scrub reports the summary. A second mount works. With
Dave's patches none of this happens.

Patch 3 builds on patch 2, and patch 9 on patches 7 and 8.

All problems reproduce on the base, and none with the series. Patches 2
and 9 needed fault injection, patch 11 a realtime thread that preempts a
caller, and patch 12 a patched mkfs.

No new failures in fstests -g auto, without a realtime device and with
rtgroups, or in the growfs tests without rtgroups. xfs/609 fails there
(known recovery bug).

If growfs fails in a new rtgroup, xfs_repair can report its inodes. With
reflink, adding the first rtgroup can keep failing after a remount, like
on the base.

[1] https://lore.kernel.org/r/20261116231707.3625263-1-dgc@kernel.org

---
Daejun Park (12):
      xfs: check the rtgroup size when growfs sets the rt extent size
      xfs: keep the new rt summary cache when growfs fails
      xfs: size the rt summary cache for the whole bitmap in growfs
      xfs: grow the realtime section by whole rt extents
      xfs: raise rtg_extents under the bitmap lock in growfs
      xfs: keep an rtgroup that the superblock counts when growfs fails
      xfs: force the log before rt growfs updates the secondary superblocks
      xfs: keep the metadata btree reservation if it can't be resized
      xfs: update the secondary superblocks when rt growfs fails
      xfs: check the new rtgroup count in 64 bits in growfs
      xfs: read the rtgroup count under m_growlock in growfs
      xfs: compute the rt bitmap inode size in 64 bits in growfs

 fs/xfs/libxfs/xfs_metafile.c |  17 ++++--
 fs/xfs/libxfs/xfs_rtbitmap.c |   2 +-
 fs/xfs/xfs_rtalloc.c         | 127 +++++++++++++++++++++++++++----------------
 3 files changed, 92 insertions(+), 54 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261225-xfs-growfs-rt-fixes-97d7e6156854

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


