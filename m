Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933148;
	b=VWhSLA/FjP+Zt8JcRpHfuY0TgscapSF4XZDcq7qtbQrCI7w+X60g6vPfeOpU36am1DIu
	 R95GqL69K8BYUBpYjdUtM3Rgs+XKfskBte0SaHqZ2q6FxHPD32zdIu5ZR98wqPmARRy0X
	 lyr5/PZVyQJrgyZopR4x0l45lWKXOPm3am71IgTyZymV4FSHfXDiNqn298J7nHq+uSZBH
	 D4xiYfu825USVxvWlctB4ZO/R+VNgTAj6DEqja6mxMaKv7br1GMU5630PysADv+1PiN0o
	 EvxNZUdBEoNuFAXJ3sySH/x34FWW8TUaOBMdsEkZklTQ4vtzFOHgFdHcv34y1F1ErFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=;
	b=1bbLkI5+sTdNq3cDLnW3K8x3OiioEf9F4h/MajIdLsHkQBjVuD6UVfzi0NNc8hyQFh2+
	 iTp/pI6s3fI/S6D1G08wmAELHaBHgUueLgpJWdrb+A+BQLxaFkdaRNnuVweOUTFw/Z7tO
	 2FVRqX2ton7bdzXn2HjJ3cXlDKz9W7M+OgOxuCLOlkn+p8ey8fmu3oRXeDNDAqop4AGkN
	 BYDQbF/IB+c6rcv0RXRlsajZmtuSEcRqA8AsfxOpgv0AD5l4JafxOfZTk4MVu/fmzL0Xt
	 5FBsswDxLoQBFaYdWP3Z1ipv80LAQE5hGhscRCpRqKuaVzSn4PRGVTVClr/VtHKvDWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXINNgRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583F1606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 09:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXINNgRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53A11F000D9;
	Tue, 22 Dec 2026 09:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933148;
	bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=;
	h=From:To:Cc:Subject:Date;
	b=aXINNgRqLMtKSJYxcM/5gVrbSSTh9/V7RuMeH9F/MfsAnymL4qAL1LaUSXN8+XVOt
	 lT4j2kgZtVC0wRtFPF2pGT1/wULv74lywD9wau+K/n5gPpsIC4j0TN/1L2h94IOOrY
	 3u8Reee4L77wTObH+0cfrEOZJFRfIHM37EIn9y3ze2rp2MDvESu2UKI2fBR5Twz465
	 SrIrydQlIjVPV4pB5UJueM5ecoxoQSswuu3y03yV6SP4TdtejiCCrrXSmu2ki/uuDA
	 kwkCO0H4EjoUCdmvtoLQzkg+ZjQmxx4DCGn2DT00DHxlYduPeSgZSonrcMMZHWULyO
	 JjSbnJomYbFCg==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: Andrey Albershteyn <aalbersh@kernel.org>
Subject: [PATCH] xfs: don't read-modify inode flags
Date: Tue, 22 Dec 2026 10:52:20 +0100
Message-ID: <20261222095222.464780-1-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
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

The read-modify without lock and inode_set_flags() is racy. Other
threads can modify flags in between.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Fixes: 840d493dff1a ("fs/xfs: Combine xfs_diflags_to_linux() and xfs_diflags_to_iflags()")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index e04b7d9d212d..8e387b748fdb 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1406,6 +1406,8 @@ xfs_diflags_to_iflags(
 	struct inode            *inode = VFS_I(ip);
 	unsigned int            xflags = xfs_ip2xflags(ip);
 	unsigned int            flags = 0;
+	unsigned int            mask =
+		S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME;
 
 	ASSERT(!(IS_DAX(inode) && init));
 
@@ -1417,15 +1419,17 @@ xfs_diflags_to_iflags(
 		flags |= S_SYNC;
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
-	if (init && xfs_inode_should_enable_dax(ip))
-		flags |= S_DAX;
+	if (init) {
+		mask |= S_DAX;
+		if (xfs_inode_should_enable_dax(ip))
+			flags |= S_DAX;
+	}
 
 	/*
 	 * S_DAX can only be set during inode initialization and is never set by
 	 * the VFS, so we cannot mask off S_DAX in i_flags.
 	 */
-	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
-	inode->i_flags |= flags;
+	inode_set_flags(inode, flags, mask);
 }
 
 /*
-- 
2.54.0

