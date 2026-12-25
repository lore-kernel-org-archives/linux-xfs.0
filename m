Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157855;
	b=0BP+gtQzDxkyNw5ZhZ0fv2D85Jmh7Azoy5BvgqqcA0itaF85HUIow8Fc2Ip5HmMHYl3v
	 YkAn3qYjZLwZd+DOD1gfa5V1Tojz7h/HcqQIdei+EPTHNxh3VRhaf+DyPPlipCCgb87Ba
	 adEh/+ZkBgZXaDjSb/u/SIi+nMEzNfny6hNrhHpQ0q6VdyGqZUd8lW6HQpPddormbqush
	 yM5R6kfpbqAyWr5QD8Nij6QR3pzDCysuiMCAFuA7LEFYh7cTn6MQKq9Uvncz1K6SM2DGg
	 r2OTAmGo/wiG8A8MSCXjbPoMcb8mVaf/13cwETDdQs8KnHZstU1BUYldwo3XDzE6yKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157855;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lcTugPjo7D/AErUXrWKxBWt67EUfsBY8L0raXHgfyZg=;
	b=a3yYJcnJPl20JZA2ONRqe99mB0tyR7139IkR+97vP2cHg88aakvf1nQdrlaoQLb7sG/m
	 ifC0UpVmr1V2PSoTPwCl2zw+j3PC2FO5oEFH8nLJgCT/Q4+geV22QfsFxiPBuAf5JR8AV
	 XHlBm2t4xz47wP/EMwmF28JkpTswlNTUHW2BtZ53GkXbqM7XStKaQ7GWNG7sucxDzI0LY
	 XuIP7pL6KfGTbaub2pR4x0pNUTuKL5OxqTcNoRSu900GdFDKF5G5uQEGFh3bFwZV75uUG
	 pf8f1+Rx/oNCOmXFvXJQtWd2V7546Z3X0jkUkwfAUl8XuW0FEHdQ6Lr9otSekmOxBuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzAAv2HO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24E2606A33E;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SzAAv2HO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157854;
	b=J0ONEZvFsAfoFfzf5ZAqOVbI4yTw15rHQ8zvWrLnMaxkdSfTvMxpCSmh6O9QRpEriHwN
	 qtsKVWXOFtdCfrEjmZ35kVDfE215nymcUxwDa1NF6Z8FdQ2HVijCGYt9ukb/j+jA71GFV
	 AcbZb700SfkfdbYauZ8FJgde2SZH05UY8LXs/tH2ik2o0ylU9APeM/lyVBa2fiRsGLl7e
	 0fpiVHBDSMJ0VHM0t7mACE2K2fVG8yJ57DDTF+gpxrCLSQ0kbvJiDY44Rdty/wIou9rSP
	 v43R4KEVUrtMO9tyMX+x0Nx+dF1XJD843948z5Sv2loZMoEayFNnrYKI18zsuA9Gq0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lcTugPjo7D/AErUXrWKxBWt67EUfsBY8L0raXHgfyZg=;
	b=L+SFlOkxqPoFTxcavG0PFxLKZxOVfq5yVS/Y+v2ngsEGxmLYdJJUUcmUZrLGl9LA5UQ+
	 fsh4M60HtLOqrIRyx/LTRj58snxi99luSv2vDqo75tts++dwVC3kIHLVD7/8JlAdVGnpu
	 AyyID7BXTHLaAV1q7CSAnVVJCVhErgLdqdqBm5K2N8meVGMOGAmNlpcWqaeUe5fa8oGT0
	 QAwxZhqKZkeXZQNHc67kHC2FtnQ3weI8MJqxhXULx98fj9yaG+EFARmBiMlHhNSRWHcwj
	 8iDAegdN/TEdiiC5AnI83Sm2xBbGghHA83MsdO4uHuj5lMOs9mvg2jHNXq5y3Gftdaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27DAF1F000E7;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157854;
	bh=lcTugPjo7D/AErUXrWKxBWt67EUfsBY8L0raXHgfyZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SzAAv2HO3DN5hrnCmC4lwv0BK4MXhVWoel73JHpOVYMO7RPgbD5jIP9klTuaf/sVg
	 iZFury/yOH3HxZ5x+RkKOSZR7AMg0Hb6mhScrkbrGKAEqMCVc6s0yYq9oBCAt7W5nk
	 GXwoT8Yxm1vgxkJIELm3Qy8QVb08WaYLb8n/fIqM/dXTchtgN2a2CI3uzJZk/m+tDL
	 XW4K1gvxOgoJixxPItmjgf4mPnLQLnV3+AoWww9gxT531wCmV+WknKHsPcrS9Y01F6
	 ObzK0A5/na1C5sgZa75YyvM24syEmljrbhkX9D1zNvFbVtChA5HXyn0cwv+a3/Hb1S
	 i+ebGQNt2FQoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD00F5774E;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:37 +0900
Subject: [PATCH 07/12] xfs: force the log before rt growfs updates the
 secondary superblocks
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-7-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1511;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=9QrNytPQnkma2k/mhdLuENX1m7zLqHj7qTcjfcc4JE8=;
 b=SoWeFg1DDu9IpqQDC9TNZqflNl7kuQBWwwe8YVT0u30jZiNPY+ucREp1y3xUa8oW8xIh+bLa7
 eSKCE17GsZwCl5nRWYvuUnCxOjLuKR6YuKU+G7fQ8/E6Y87TdGCRAKR
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The transactions of an rt growfs are not synchronous. After a crash, the
primary superblock can have the old size while the secondary superblocks
have the new one. xfs_repair then reports corruption, and xfs/610 can
fail.

Force the log first. A data device growfs makes its only transaction
synchronous, but an rt growfs has one per bitmap block.

Fixes: 7249c95a3fd7 ("xfs: make xfs_growfs_rt update secondary superblocks")
Cc: <stable@vger.kernel.org> # v5.10
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index c62d0acfec..bd346fb647 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -24,6 +24,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_rtrmap_btree.h"
 #include "xfs_quota.h"
+#include "xfs_log.h"
 #include "xfs_log_priv.h"
 #include "xfs_health.h"
 #include "xfs_da_format.h"
@@ -1535,8 +1536,15 @@ xfs_growfs_rt(
 	 * successfully updated one or more RTGs and incremented sb_rgcount.
 	 */
 	if (!xfs_is_shutdown(mp)) {
-		int error2 = xfs_update_secondary_sbs(mp);
+		int error2;
 
+		/*
+		 * Recovery updates the primary superblock only if the new size
+		 * is in the log. The secondary ones must not get ahead of it.
+		 */
+		error2 = xfs_log_force(mp, XFS_LOG_SYNC);
+		if (!error2)
+			error2 = xfs_update_secondary_sbs(mp);
 		if (!error)
 			error = error2;
 

-- 
2.43.0


