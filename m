Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603209;
	b=SoYBXhI/yeyMLtWUvsilAS9RBTjFaRItCSb62QmxFIKnvwalKmSlHg/+ABMatBV/csSy
	 9x5x0PEsygKOTph5oqZWd/MsE6Wj1jxDKI3KuGmTFQAnZAjqpIgJaG7WfIEZGWxx9y0lI
	 ZrldYHBgmbmJPLanKkED3Vy/5bqj4jlKFzk81q+Te4EKhWxE4m60gM6GdD2ytU4zKKEQr
	 QoOBl3FcFSDmKAPRJSN26TMtg4R+AaeSDe+wd+6nEOR3tXleCCba3XztqGhaQY5LhZb7Y
	 XCr9SasW2yRWXz1p5H8KgjdmoFg5xi4skR0+yx2jnqopEZ2vaJLeOX4h0EYO6WGpQrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603209;
	h=DMARC-Filter:Received:Received:Received:X-MD-Sfrom:X-MD-SrcIP:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=zx1iaZG/2ldGN1A3GDHPyXObKFGDWMxFQ1zmkvRG3sU=;
	b=uj8XVJ9h1LGWeg5o1grC6XZkiK43p10yE395rMBG1T/dJnCnPcIo67DYV6jfhZw3pRxD
	 vJ4j4yWjmdfHYRxia89jt9or37oNLm8wX5dfCBoPYTyLQ3JPu1sWmdJX0P2YXvANzQHaN
	 N10Z5g9aQlIqb1+KfX+mmbRuCeSnEeoPjUduDkKvkHQufR2YQTyl30XW8ZEVBzF45NbZe
	 P9j0KuvYiqmfyqLrNSNkoihf110FKNRSugBmU1QHhrvadVXu0h/x7eItfNV2znmoYt5sI
	 mZQ+hNlzMY8GeOjTvOF/yjWQeGiY/X1nLW0Rh2qr6QaRAmuVZp1Fng/t6oMnyD2ftXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=KFKayYNg;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 6DFC2606A33A
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 14:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DFC2606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=KFKayYNg
Received: from mail.didiglobal.com (unknown [10.79.71.37])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id 48B0A1880AC141;
	Fri, 18 Dec 2026 22:13:15 +0800 (CST)
Received: from BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) by
 BJ03-ACTMBX-01.didichuxing.com (10.79.71.37) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 18 Dec 2026 22:13:14 +0800
Received: from localhost.localdomain (10.79.65.101) by
 BJ01-ACTMBX-05.didichuxing.com (10.79.64.32) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 18 Dec 2026 22:13:14 +0800
X-MD-Sfrom: daikunhai@didiglobal.com
X-MD-SrcIP: 10.79.71.37
From: Kunhai Dai <daikunhai@didiglobal.com>
To: Carlos Maiolino <cem@kernel.org>
CC: <linux-xfs@vger.kernel.org>, Brian Foster <bfoster@redhat.com>, "Dave
 Chinner" <dchinner@redhat.com>
Subject: [PATCH v2 0/2] xfs: make synchronous blockgc walks killable
Date: Fri, 18 Dec 2026 22:12:46 +0800
Message-ID: <20261218141248.69851-1-daikunhai@didiglobal.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
	s=2026; t=1797603197;
	bh=zx1iaZG/2ldGN1A3GDHPyXObKFGDWMxFQ1zmkvRG3sU=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=KFKayYNgZIHfUV50Cx+pi1JEQVGc5cjKl61h4TEh+SF6pYqlUThi5tfNSoXwwHPgH
	 tJw+yPOY3AFBszt8VUTNupbN6smWIhGlRM6TwkuCeQQzQimkBSOjhDSiYMyN2o2Ixi
	 OzdHonF4B8PeljZ297sC02AEKMA++bDiIFX5sEcY=

A synchronous blockgc walk can keep retrying an allocation group
after the caller receives SIGKILL.  On our container hosts, buffered
writers stuck in these retries held overlayfs inode locks and blocked
PID namespace teardown.

Making the scan killable also affects read-only remounts.  An
ordinary remount can fail and restart blockgc, but the VFS sets
SB_RDONLY on a forced remount even if XFS returns an error.  Patch 1
handles both sync and cleanup errors before patch 2 makes synchronous
blockgc walks killable.

Changes since v1
 - Handle read-only remount errors separately, as Brian suggested.
 - Use XFS_ICWALK_FLAG_SYNC for all synchronous blockgc callers,
   including remount.  Drop the private flag and ioctl changes.

The series is based on next-20261217.  It depends on Christian
Brauner's "xfs: allow remounting read-only after a shutdown".

Testing on x86-64 UML used v7.4-rc6 with that prerequisite applied.
The series passed generic/224 and xfs/014, 017, 420, 421 and 440
without fault injection.  After shutdown, remounting read-only
succeeded and switching back to read-write failed.

With EIO injected at sync or cleanup, ordinary remounts failed and
the filesystem remained writable.  With SB_FORCE set in the test
kernel, both errors led to shutdown and a read-only mount with
blockgc and inodegc disabled.  Neither case triggered the VFS warning.

With repeated EAGAIN injected for ten seconds, SIGKILL interrupted
both a synchronous XFS_IOC_FREE_EOFBLOCKS scan and a read-only
remount.  With patch 1 alone, both scans ran until injection ended.
The interrupted remount left the filesystem writable.

Codex assisted with the patches, commit messages and test harness.

v1: https://lore.kernel.org/linux-xfs/20261214062341.30489-1-daikunhai@didiglobal.com/
Discussion: https://lore.kernel.org/linux-xfs/ayKSCOBRR5wUOyOc@bfoster/
Prerequisite: https://lore.kernel.org/linux-xfs/20261113-work-fs-sb_rdonly-v3-33-0be92bb73709@kernel.org/

Kunhai Dai (2):
  xfs: handle errors on read-only remounts
  xfs: make synchronous blockgc walks killable

 fs/xfs/xfs_file.c   |  8 ++++++--
 fs/xfs/xfs_icache.c | 16 ++++++++++++++--
 fs/xfs/xfs_super.c  | 27 +++++++++++++++++++--------
 3 files changed, 39 insertions(+), 12 deletions(-)

base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
