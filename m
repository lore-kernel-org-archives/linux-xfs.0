Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875270;
	b=mUaYkLU325iq9ULhqvtg07ZfQkIFqO72Ad1fkuS+fTdAvvvszofZG+FAK3X4vM7cBZgt
	 DHkpd41jAM+tXAIPJX0rIu/FaB3Qv2F6q/6lI2Lu7jHViK6ZUJ4OR7lry8iPZN2fPoVsa
	 ptXC2cV+bO1FA3Qu/YDs58LGp/HQ342jZzkKUIizwfv7GzMp2jboJJn8dbLkgkGfztnkj
	 xhWCMUVOioaWAPxSZx84uSU31JhO1ARJbejy3jv0vKHsJ29MiC6VwleMg7okOG+80zq9s
	 VFKNuD833eaMSnan+witiF93rV3CIKRKW4uHkkUlrB3yIkhdeG2Y85qDxY4SqpYb9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=siQhfPTq626P6+DDgvFSPJlsEZKeIMz5tpDkoDk57vk=;
	b=tCa23nMjdyIIcmkpvCH/j2ZMBNAx4SJWboAffLXayJi76O9kpN18d1YSYlKkHOpdxKis
	 1eC6ZqbVJ4DfVcDdqKPJxHAQlDhtUM7o+L+RrFCdv8Jq+FG6Y1rk0nqhastVM89SIct/V
	 qbA/91gXs5jZeMGH3FKN73wUiIzTJEtJJCBJWsUb8MgbIz6L2BLwyr9rW2pfiVQOb/uab
	 6ejnWNbR1Bob75WYgPx5LpP2XB55+3Avk/k7e2rvx4vwHuvymcJZ8eMyxoFGihtRAdZ06
	 DiNjh/NGEtOau0ZrWaR2l6XJI6j8K7bdLjcEExv4Rydn1+JWi69cxP5h0qFiTB+cdrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6JPOFqd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B4F608CAEF;
	Mon, 21 Dec 2026 17:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6JPOFqd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BFFD1F000DA;
	Mon, 21 Dec 2026 17:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875270;
	bh=siQhfPTq626P6+DDgvFSPJlsEZKeIMz5tpDkoDk57vk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P6JPOFqdAIBXKirefcNGqon5e0OjTy5l66/+GpBH1CY4UlCfXLEaWWrMK9BST+rGC
	 wm6zGI3uvdTUupQVZ/lND4ksrfJhIcMZW+FLji2k+WEP5JinHvHuDkBM1oDJJQgHxN
	 0j9yaxqcv6WfMILkUNq1S+y16JnkznXDQwNQfTULYXfq4cHLZbruNyWVCwm6keTjZX
	 NXjpjVmuLuc0B//r0hCbGLGj0W9Oc0m5Hf8FXdWUbqY+8gRzYXJwl1qzhnO2PDWc2H
	 lvqOPPK3E8pJ5B3ubWTNUbPpNOSyKtWjhyMJHe6cnXy1iO2pq64esWXoV1h9j035FF
	 dYZKnpsIbWEKw==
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
Subject: [PATCH v23 18/27] xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()
Date: Mon, 21 Dec 2026 18:46:36 +0100
Message-ID: <20261221174645.47242-19-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

The __xfs_bunmapi() is used to remove all extents past EOF. Add
XFS_BMAPI_UNWRITTEN to remove only unwritten extents, while leaving
written ones in place. This will be used in following patch to clean up
unwritten extents on fsverity inodes.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/libxfs/xfs_bmap.c | 22 ++++++++++++++++++++++
 fs/xfs/libxfs/xfs_bmap.h |  6 +++++-
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index f74411312901..09e772d552e3 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -5220,6 +5220,22 @@ __xfs_bunmapi(
 	ASSERT(len > 0);
 	ASSERT(nexts >= 0);
 
+	/*
+	 * XFS_BMAPI_UNWRITTEN is only used by fs-verity to drop unwritten
+	 * blocks past EOF while keeping written ones (fsverity metadata).
+	 *
+	 * The XFS_BMAPI_UNWRITTEN could not be used with realtime inodes with
+	 * realtime extent larger than 1 filesystem block. This is because the
+	 * realtime inode with larger extents could have EOF in the middle of
+	 * the extent. Removing these unwritten extent beyond EOF could lead to
+	 * removal of data before EOF.
+	 *
+	 * fs-verity is not allowed to be enabled on realtime files whose
+	 * extent size is larger than 1.
+	 */
+	ASSERT(!((flags & XFS_BMAPI_UNWRITTEN) &&
+		 xfs_inode_has_bigrtalloc(ip)));
+
 	error = xfs_iread_extents(tp, ip, whichfork);
 	if (error)
 		return error;
@@ -5281,6 +5297,12 @@ __xfs_bunmapi(
 		if (del.br_startoff + del.br_blockcount > end + 1)
 			del.br_blockcount = end + 1 - del.br_startoff;
 
+		if ((flags & XFS_BMAPI_UNWRITTEN) &&
+		    del.br_state != XFS_EXT_UNWRITTEN) {
+			end = del.br_startoff - 1;
+			continue;
+		}
+
 		if (!isrt || (flags & XFS_BMAPI_REMAP))
 			goto delete;
 
diff --git a/fs/xfs/libxfs/xfs_bmap.h b/fs/xfs/libxfs/xfs_bmap.h
index fb7481e8190c..f1df6b4b695e 100644
--- a/fs/xfs/libxfs/xfs_bmap.h
+++ b/fs/xfs/libxfs/xfs_bmap.h
@@ -97,6 +97,9 @@ struct xfs_bmalloca {
  */
 #define XFS_BMAPI_CONVERT_ONLY	(1u << 12)
 
+/* Process unwritten extents only. Used for unmapping */
+#define XFS_BMAPI_UNWRITTEN	(1u << 13)
+
 #define XFS_BMAPI_FLAGS \
 	{ XFS_BMAPI_ENTIRE,	"ENTIRE" }, \
 	{ XFS_BMAPI_METADATA,	"METADATA" }, \
@@ -110,7 +113,8 @@ struct xfs_bmalloca {
 	{ XFS_BMAPI_NODISCARD,	"NODISCARD" }, \
 	{ XFS_BMAPI_NORMAP,	"NORMAP" },\
 	{ XFS_BMAPI_EXTSZALIGN,	"EXTSZALIGN" }, \
-	{ XFS_BMAPI_CONVERT_ONLY,	"CONVERT_ONLY" }
+	{ XFS_BMAPI_CONVERT_ONLY,	"CONVERT_ONLY" }, \
+	{ XFS_BMAPI_UNWRITTEN,	"UNWRITTEN" }
 
 
 static inline int xfs_bmapi_aflag(int w)
-- 
2.54.0

