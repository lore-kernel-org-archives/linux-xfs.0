Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663529;
	b=NBDiHgCewmGA7iP6vtDIqOQhxkPxy4uplaRC6t3i44759J2TmR8yf0F58BGX+Cg0r1bi
	 kgs0NHmO6QFAp6mQ6Nyq2+h0Sa3xTpOF0OeDpJFs6jWIwjMXm2pZbqC5tJ5BSv27UYCbD
	 E2ASjOEChNcDe8zbDTuz+XDQQ8dOpGasLocqy6dzv13X6w28cji3nbOEXx+ANt0Arbe0N
	 Qtm56ssyWwPmat0++krVyKQ5YmaFan/UvAs4aaLV7z+QNp5KaTOtyyWYNLM/Wl8uDj49Y
	 wfmMKy6HguO3mYCsp5HY09oN9hK4eNge0wbJ8dIIKtMwA5ych5c7ZpNS+iyDjK16TxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663529;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=;
	b=1FDJW/ny1QLTv3vIz/ypkE8Ax/aqW91BhyiS1G8CBUNoDtqXJiehY+6QjgW/Oqot+DmM
	 qKvS4F6RBVM+1PxheHCDnYDp9ifZwUlKfmNwNPDlHsZn/+FloBSRB4HiLPrPFAGGZDLqF
	 blz7fEuQ/ZdxXIZj+ILlTpOHjDePc9AcMOTCVEI4aZLLauJ7avvC1lFLhDpwAHgHpVNHl
	 9gdUEpRbei0sDAMkruDibzkrikE/968LNTE5/A09SMbt2z5VPlk3RjXFvnvCGg7c8wh1v
	 n4NleHLO/eEUzFd8zr4VYNjcM97haMvIqsCDJ2tGpf3xuHkB/zoEqKgAt8kwSrf3Ovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx1oxZac;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C10606A69A;
	Mon,  7 Dec 2026 17:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx1oxZac
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C90161F00A12;
	Mon,  7 Dec 2026 17:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663528;
	bh=mG9nxTkz03Ju4GTBzSH131doCFw0LTUTNPOnkmtLwjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tx1oxZacqFi4kFqBW16LizIkoytOIZEp0KEZf1Gn9+guXlCvw32rwHouPugkuxp9F
	 c1h4Q5lDlcOA5lmbb3dABunfFx9hNKAMBVNslKp4uHnYiGjVvVUy5JF+0TjKGi8LkQ
	 bZ7U0TzdbyOY/eaWXWD4vOk7afKyQImqP7GWRAno4xrUYWAM70gEh8+wyrXcm1LGEw
	 2b+mmbWQsQNhRUfe4sBmN2hTFMGZ1qMHxPPkkm7VYSiB29gUASn3E8b/b7Vy8hrrwJ
	 AxTo63PuX6XpmbI9owhUOwxSLE4N0sg51hC11Z8GYLOkdLjN49S2MXE0hkcg/f7qSw
	 9xASYQ2C5AhZg==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com
Subject: [PATCH v21 23/23] xfs: enable ro-compat fs-verity flag
Date: Mon,  7 Dec 2026 18:10:30 +0100
Message-ID: <20261207171031.147822-24-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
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

Finalize fs-verity integration in XFS by making kernel fs-verity
aware with ro-compat flag.

Guard addition of RO_COMPAT_VERITY with CONFIG_FS_VERITY=y. This way new
kernels knowing about fsverity but without fsverity compiled will not be
able to mount filesystem read-write.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index e6711a486883..692c72aec986 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -375,11 +375,23 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
 #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
 #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
+
+/*
+ * Kernels built without fs-verity support don't know how to work with
+ * fs-verity inodes, so don't claim the feature is supported.
+ */
+#ifdef CONFIG_FS_VERITY
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
+#else
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
+#endif
+
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
-		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
-		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
+		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
+		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
+		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)
 #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
 static inline bool
 xfs_sb_has_ro_compat_feature(
-- 
2.54.0

