Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663499;
	b=ioOR/ym2a9TZ7U1cEHyZyopN4HIhrwZgZ6e06TZR1vhjEI+wptX/DMF4CT2c6RnS8quQ
	 JPJO8QV33mJ2w4ViUfoOquB9hIaLwk72NkM0eH6qZTCUey8J3lUBMhe/LuI/ZMEB6CxBA
	 hMGn1bxZDcGsTBNbR0A/p0vnAftlWy7lw3oxhtjOTANi34KGhBWZE9+gAFreuGzt09tlL
	 QORtTe5UwWsALFjARiXeFb8i74NlFZaTLQANb9ww28FdB+/xYqA5LqSSlfbJPnCivU4/g
	 igT7sLqBACUp9ipxl97nLqUxIkxL7v4VQcC1EgUoCA0zzdGppNzD/J7OY2gEOEbUsFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/ZQ0ciru+xdDvK/REuNK7/ojkWvWYU/fmwY/A1LeVHc=;
	b=Kd/CZIHamyA0t2UM2dAVhPcZXz8q8D3s1HAjZlFJPRS1biXZAStGJ6rHHH6TKMep/015
	 yk9J/WyOp9fFcUmRGNEyCSij3u3s0/0WlDx6Y2Pnav5bh+VEeFumVCEu2tM7ZjqlbRAX6
	 8pbHUVzPYiwQljR5SIr0dNhBZyrm9ar1fMSguo1+lZ1HRZmZ4FlSvf1RjE5P1oesPbsD6
	 o7FtI3TSy401nsW2ekkifA7bHVCOoHRRvziadJWTHr26pbcdiZucgudisI33P/WnSDNrE
	 8eRIQi6OwxoWu/hUMxPMpOx0WVDbamYLRzigyLClpTQgPkqLwDr+BKAGoqXRrIaNrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDrNNhFv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3904F606A334;
	Mon,  7 Dec 2026 17:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDrNNhFv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 796B11F00A1F;
	Mon,  7 Dec 2026 17:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663499;
	bh=/ZQ0ciru+xdDvK/REuNK7/ojkWvWYU/fmwY/A1LeVHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDrNNhFvPXj01liEx8Bq583sK2piCPZB7Y9LKyW7cvBAiEvXNlc7wgZXW7QIHgG9+
	 TMaMuoFP94SNzwYiIwWP/UcuENCyxobYuKqu6J7thtmGekSye03M5uuEGC4YMHhmR6
	 csBzFg/cuzNTT9QfpeXIdVBCudoCLAtYQWnc1foT21YpIQBWb8kGxhpiPdIDrC4abm
	 DWHqD5gv+w9hRX5FmFZbl5g044vidYXMOZcx1lG8GV+XHJGqVvvCARxMkdFe0D2r9W
	 qAm8NI+BL5kq3m2kyrdB+cb6eqjueIQR9C3iNVoHb8Vx1ggkcC7iTECcUARNO9PQFi
	 Ibwj4TygrTHVg==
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
Subject: [PATCH v21 14/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()
Date: Mon,  7 Dec 2026 18:10:21 +0100
Message-ID: <20261207171031.147822-15-aalbersh@kernel.org>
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

The __xfs_bunmapi() is used to remove all extents past EOF. Add
XFS_BMAPI_UNWRITTEN to remove only unwritten extents, while leaving
written ones in place. This will be used in following patch to clean up
unwritten extents on fsverity inodes.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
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

