Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032291;
	b=rT1kCzyOfPYZuYfqpvNuuLfQzNrLpqXrlKj/3jCexJVTNOYLxpb1o7Ie1Xz6FrWqDWHc
	 ESCh1kKzVnOpCrGiXdeMqQKNYRuSynBBb/2dYC3p7cjoBsr5niHh32ooCJ1IkIn293YTw
	 jYDsLlOjI0U2OzLakJvGdL4IhQ5tf4nc7vrLdTvMMIQROd4TYXVppJ+vUKkmw/UV8+XC9
	 pM7ewMs6gcrKIt2X56Ee8d65+KzHOcCacGDwlbAf6v6Gra/GJfCEGoT6FHvFm66EKVgik
	 uYLGOz9ZlHXtvbYQwAJP+WshqRU4WoT91FedaxKyjPnMkSo8ws/3bXf+EIUKcPrbXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Df7zWvsro0SdgASo5FqVvQxCFDj9WvppjgP/hgMp/og=;
	b=pnUjenYJD37ZUBeXvC9qGpymeVrlAdRe2uTr4M4LkWvsxiJhyahdW6pqWLEkQcHjJXYT
	 a1mjGYdlp9Vvfk1Wgc4cn5oYfZ3UDUO65HfdSPQbSKqJB/kM5l8sXnLWOhBgbVbf5WR5B
	 E9hienk0XyTnMe3lQQDJq9B0RJC4sjUlWFiBA+Zd+CDNeS17dKVpu/NeEFm/tbUdnHvVY
	 oEz3Im+FQXeRSTX3RBmtHfsRkPCiJeQEmrEec6FscFXsO3iQW7mSdEzp1M+jsY0BocoHL
	 OM8foCEiASlxWdCkHR+f8TwSAI+b7TUM0Z0b1DEiXNAuY9JkyMtb+f03fLOvUifbNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRIcImQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E3C606A31A;
	Fri, 11 Dec 2026 23:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRIcImQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85CCD1F01562;
	Fri, 11 Dec 2026 23:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032291;
	bh=Df7zWvsro0SdgASo5FqVvQxCFDj9WvppjgP/hgMp/og=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aRIcImQoYMyf27Whs9m/WFtqLMmCJSQmsfHweBmRIPxjxeC2NEj/ElPOoZcSUkDFG
	 dn1jyMaDUAuwozh3TDuXEfGsx7lUuzM9VI+hjPymB9KcgbkW5fktA9Kqkbhi3A9QnC
	 JrhF9gjH6p30g58BQpVgjsZWg59CGREBHk7yOO3dDK1yijLzZnh32nxcKkXTihbkmJ
	 ThkQDNNOHpW1Dz/qx++3RauS/M0SW1yH3DtnZO6rm2c+ewHB+rQ5SDMYdfQZAs1oNN
	 paIDfjLTgrqeHynQrZAqyFszUQVHbsezcIYGUm3f9pXeKPUta/pPokA+xN3M1maDXu
	 jW2O3tshGviJw==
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
Subject: [PATCH v22 16/26] xfs: handle fsverity I/O in write/read path
Date: Sat, 12 Dec 2026 00:32:22 +0100
Message-ID: <20261211233232.76047-17-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

For write path set IOMAP_F_FSVERITY flag telling iomap to not update
inode size.

For read path let iomap know that we are reading fsverity metadata. So,
treat holes in the tree as request to synthesize tree blocks and hole
after descriptor as end of the fsverity region.

The xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY for every caller which
tries to write to the fsverity metadata region, on fsverity inodes or
ones which are enabling fsverity.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/Makefile          |  1 +
 fs/xfs/libxfs/xfs_bmap.c |  4 ++--
 fs/xfs/xfs_aops.c        |  5 ++--
 fs/xfs/xfs_fsverity.c    | 36 ++++++++++++++++++++++++++++
 fs/xfs/xfs_fsverity.h    | 14 +++++++++++
 fs/xfs/xfs_ioend.h       | 18 +++++++++++---
 fs/xfs/xfs_iomap.c       | 51 +++++++++++++++++++++++++++-------------
 fs/xfs/xfs_iomap.h       |  5 ++--
 fs/xfs/xfs_pnfs.c        |  2 +-
 9 files changed, 110 insertions(+), 26 deletions(-)
 create mode 100644 fs/xfs/xfs_fsverity.c
 create mode 100644 fs/xfs/xfs_fsverity.h

diff --git a/fs/xfs/Makefile b/fs/xfs/Makefile
index 399a207f2d0e..dd712c521862 100644
--- a/fs/xfs/Makefile
+++ b/fs/xfs/Makefile
@@ -150,6 +150,7 @@ xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
 xfs-$(CONFIG_SYSCTL)		+= xfs_sysctl.o
 xfs-$(CONFIG_COMPAT)		+= xfs_ioctl32.o
 xfs-$(CONFIG_EXPORTFS_BLOCK_OPS)	+= xfs_pnfs.o
+xfs-$(CONFIG_FS_VERITY)		+= xfs_fsverity.o
 
 # notify failure
 ifeq ($(CONFIG_MEMORY_FAILURE),y)
diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index 050522c58b16..f74411312901 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -4414,7 +4414,7 @@ xfs_bmapi_convert_one_delalloc(
 	 * the extent.  Just return the real extent at this offset.
 	 */
 	if (!isnullstartblock(bma.got.br_startblock)) {
-		xfs_bmbt_to_iomap(ip, iomap, &bma.got, 0, flags,
+		xfs_bmbt_to_iomap(ip, iomap, &bma.got, offset, 0, flags,
 				xfs_iomap_inode_sequence(ip, flags));
 		if (seq)
 			*seq = READ_ONCE(ifp->if_seq);
@@ -4462,7 +4462,7 @@ xfs_bmapi_convert_one_delalloc(
 	XFS_STATS_INC(mp, xs_xstrat_quick);
 
 	ASSERT(!isnullstartblock(bma.got.br_startblock));
-	xfs_bmbt_to_iomap(ip, iomap, &bma.got, 0, flags,
+	xfs_bmbt_to_iomap(ip, iomap, &bma.got, offset, 0, flags,
 				xfs_iomap_inode_sequence(ip, flags));
 	if (seq)
 		*seq = READ_ONCE(ifp->if_seq);
diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index 1db6f3640c53..328fbb8cbad0 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -265,7 +265,8 @@ xfs_map_blocks(
 	    isnullstartblock(imap.br_startblock))
 		goto allocate_blocks;
 
-	xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, 0, 0, XFS_WPC(wpc)->data_seq);
+	xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, offset, 0, 0,
+			  XFS_WPC(wpc)->data_seq);
 	trace_xfs_map_blocks_found(ip, offset, count, whichfork, &imap);
 	return 0;
 allocate_blocks:
@@ -441,7 +442,7 @@ xfs_zoned_map_blocks(
 		imap.br_startblock = HOLESTARTBLOCK;
 		imap.br_state = XFS_EXT_NORM;
 		xfs_iunlock(ip, XFS_ILOCK_EXCL);
-		xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, 0, 0, 0);
+		xfs_bmbt_to_iomap(ip, &wpc->iomap, &imap, offset, 0, 0, 0);
 		return 0;
 	}
 	end_fsb = min(end_fsb, imap.br_startoff + imap.br_blockcount);
diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
new file mode 100644
index 000000000000..c7e30e4ce0ac
--- /dev/null
+++ b/fs/xfs/xfs_fsverity.c
@@ -0,0 +1,36 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#include "xfs_platform.h"
+#include "xfs_fs.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_log_format.h"
+#include "xfs_trans_resv.h"
+#include "xfs_mount.h"
+#include "xfs_inode.h"
+#include "xfs_fsverity.h"
+
+loff_t
+xfs_fsverity_metadata_offset(
+	const struct xfs_inode	*ip)
+{
+	return round_up(i_size_read(VFS_IC(ip)), XFS_FSVERITY_START_ALIGN);
+}
+
+bool
+xfs_fsverity_is_metadata(
+	struct xfs_inode	*ip,
+	loff_t			offset)
+{
+	struct inode		*inode = VFS_I(ip);
+
+	if (!(fsverity_active(inode) || fsverity_is_building(inode)))
+		return false;
+
+	if (offset < xfs_fsverity_metadata_offset(ip))
+		return false;
+
+	return true;
+}
diff --git a/fs/xfs/xfs_fsverity.h b/fs/xfs/xfs_fsverity.h
new file mode 100644
index 000000000000..448574358717
--- /dev/null
+++ b/fs/xfs/xfs_fsverity.h
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#ifndef __XFS_FSVERITY_H__
+#define __XFS_FSVERITY_H__
+
+#include "xfs_platform.h"
+#include <linux/fsverity.h>
+
+loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
+bool xfs_fsverity_is_metadata(struct xfs_inode *ip, loff_t offset);
+
+#endif	/* __XFS_FSVERITY_H__ */
diff --git a/fs/xfs/xfs_ioend.h b/fs/xfs/xfs_ioend.h
index 7c2a1ea3e6ed..3d74c1b77fb9 100644
--- a/fs/xfs/xfs_ioend.h
+++ b/fs/xfs/xfs_ioend.h
@@ -2,13 +2,25 @@
 #ifndef __XFS_IOEND_H
 #define __XFS_IOEND_H
 
+#include "xfs_platform.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_inode.h"
+#include "xfs_fsverity.h"
+
 /*
  * Fast and loose check if this write could update the on-disk inode size.
  */
-static inline bool xfs_ioend_is_append(struct iomap_ioend *ioend)
+static inline bool xfs_ioend_is_append(
+	struct iomap_ioend	*ioend)
 {
-	return ioend->io_offset + ioend->io_size >
-		XFS_I(ioend->io_inode)->i_disk_size;
+	struct xfs_inode	*ip = XFS_I(ioend->io_inode);
+
+	if (IS_ENABLED(CONFIG_FS_VERITY) &&
+	    xfs_fsverity_is_metadata(ip, ioend->io_offset))
+		return false;
+
+	return ioend->io_offset + ioend->io_size > ip->i_disk_size;
 }
 
 void xfs_end_bio(struct bio *bio);
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff6145..e6c1eda5e840 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -32,6 +32,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_icache.h"
 #include "xfs_zone_alloc.h"
+#include "xfs_fsverity.h"
 
 #define XFS_ALLOC_ALIGN(mp, off) \
 	(((off) >> mp->m_allocsize_log) << mp->m_allocsize_log)
@@ -101,6 +102,7 @@ xfs_bmbt_to_iomap(
 	struct xfs_inode	*ip,
 	struct iomap		*iomap,
 	struct xfs_bmbt_irec	*imap,
+	loff_t			offset,
 	unsigned int		mapping_flags,
 	u16			iomap_flags,
 	u64			sequence_cookie)
@@ -152,6 +154,15 @@ xfs_bmbt_to_iomap(
 			iomap->flags |= IOMAP_F_INTEGRITY;
 	}
 
+	/*
+	 * Tell iomap when this I/O covers fs-verity metadata so it handles size
+	 * updates and post-EOF folios correctly.  The attr fork uses a separate
+	 * offset space, so exclude it.
+	 */
+	if (IS_ENABLED(CONFIG_FS_VERITY) && !(iomap_flags & IOMAP_F_XATTR) &&
+	    xfs_fsverity_is_metadata(ip, offset))
+		iomap->flags |= IOMAP_F_FSVERITY;
+
 	/*
 	 * If the inode is dirty for datasync purposes, let iomap know so it
 	 * doesn't elide the IO completion journal flushes on O_DSYNC IO.
@@ -1006,7 +1017,8 @@ xfs_direct_write_iomap_begin(
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
 	xfs_iunlock(ip, lockmode);
 	trace_xfs_iomap_found(ip, offset, length, XFS_DATA_FORK, &imap);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, iomap_flags, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags, iomap_flags,
+			seq);
 
 allocate_blocks:
 	error = -EAGAIN;
@@ -1037,7 +1049,7 @@ xfs_direct_write_iomap_begin(
 		return error;
 
 	trace_xfs_iomap_alloc(ip, offset, length, XFS_DATA_FORK, &imap);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags,
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags,
 				 iomap_flags | IOMAP_F_NEW, seq);
 
 out_found_cow:
@@ -1045,13 +1057,15 @@ xfs_direct_write_iomap_begin(
 	trace_xfs_iomap_found(ip, offset, length - offset, XFS_COW_FORK, &cmap);
 	if (imap.br_startblock != HOLESTARTBLOCK) {
 		seq = xfs_iomap_inode_sequence(ip, 0);
-		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, flags, 0, seq);
+		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, offset, flags,
+				0, seq);
 		if (error)
 			goto out_unlock;
 	}
 	seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
 	xfs_iunlock(ip, lockmode);
-	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, IOMAP_F_SHARED, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags,
+			IOMAP_F_SHARED, seq);
 
 out_unlock:
 	if (lockmode)
@@ -1270,7 +1284,8 @@ xfs_atomic_write_cow_iomap_begin(
 	trace_xfs_iomap_found(ip, offset, length, XFS_COW_FORK, &cmap);
 	seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
-	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, IOMAP_F_SHARED, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags,
+			IOMAP_F_SHARED, seq);
 
 convert_delay:
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
@@ -1622,8 +1637,9 @@ xfs_zoned_fill_srcmap(
 	 */
 	xfs_trim_extent(&smap, offset_fsb, *end_fsb - offset_fsb);
 	*end_fsb = min(*end_fsb, smap.br_startoff + smap.br_blockcount);
-	return xfs_bmbt_to_iomap(ip, srcmap, &smap, flags, 0,
-			xfs_iomap_inode_sequence(ip, 0));
+	return xfs_bmbt_to_iomap(ip, srcmap, &smap,
+			XFS_FSB_TO_B(ip->i_mount, offset_fsb), flags,
+			0, xfs_iomap_inode_sequence(ip, 0));
 }
 
 static int
@@ -1796,7 +1812,7 @@ xfs_zoned_buffered_write_iomap_begin(
 	trace_xfs_iomap_alloc(ip, offset, XFS_FSB_TO_B(mp, count_fsb),
 			XFS_COW_FORK, &got);
 done:
-	error = xfs_bmbt_to_iomap(ip, iomap, &got, flags, iomap_flags,
+	error = xfs_bmbt_to_iomap(ip, iomap, &got, offset, flags, iomap_flags,
 			xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED));
 out_unlock:
 	xfs_iunlock(ip, lockmode);
@@ -2104,7 +2120,8 @@ xfs_buffered_write_iomap_begin(
 found_imap:
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
 	xfs_iunlock(ip, lockmode);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, iomap_flags, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags, iomap_flags,
+			seq);
 
 convert_delay:
 	xfs_iunlock(ip, lockmode);
@@ -2119,8 +2136,8 @@ xfs_buffered_write_iomap_begin(
 
 found_cow:
 	if (imap.br_startoff <= offset_fsb) {
-		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, flags, 0,
-				xfs_iomap_inode_sequence(ip, 0));
+		error = xfs_bmbt_to_iomap(ip, srcmap, &imap, offset, flags,
+				0, xfs_iomap_inode_sequence(ip, 0));
 		if (error)
 			goto out_unlock;
 	} else {
@@ -2131,7 +2148,8 @@ xfs_buffered_write_iomap_begin(
 	iomap_flags |= IOMAP_F_SHARED;
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
 	xfs_iunlock(ip, lockmode);
-	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, iomap_flags, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags, iomap_flags,
+			seq);
 
 out_unlock:
 	xfs_iunlock(ip, lockmode);
@@ -2238,7 +2256,7 @@ xfs_read_iomap_begin(
 	if (error)
 		return error;
 	trace_xfs_iomap_found(ip, offset, length, XFS_DATA_FORK, &imap);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags,
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags,
 				 shared ? IOMAP_F_SHARED : 0, seq);
 }
 
@@ -2298,7 +2316,7 @@ xfs_seek_iomap_begin(
 			end_fsb = min(end_fsb, data_fsb);
 		xfs_trim_extent(&cmap, offset_fsb, end_fsb - offset_fsb);
 		seq = xfs_iomap_inode_sequence(ip, IOMAP_F_SHARED);
-		error = xfs_bmbt_to_iomap(ip, iomap, &cmap, flags,
+		error = xfs_bmbt_to_iomap(ip, iomap, &cmap, offset, flags,
 				IOMAP_F_SHARED, seq);
 		/*
 		 * This is a COW extent, so we must probe the page cache
@@ -2322,7 +2340,7 @@ xfs_seek_iomap_begin(
 done:
 	seq = xfs_iomap_inode_sequence(ip, 0);
 	xfs_trim_extent(&imap, offset_fsb, end_fsb - offset_fsb);
-	error = xfs_bmbt_to_iomap(ip, iomap, &imap, flags, 0, seq);
+	error = xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags, 0, seq);
 out_unlock:
 	xfs_iunlock(ip, lockmode);
 	return error;
@@ -2370,7 +2388,8 @@ xfs_xattr_iomap_begin(
 	if (error)
 		return error;
 	ASSERT(nimaps);
-	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, IOMAP_F_XATTR, seq);
+	return xfs_bmbt_to_iomap(ip, iomap, &imap, offset, flags,
+			IOMAP_F_XATTR, seq);
 }
 
 DEFINE_IOMAP_ITER_NEXT(xfs_xattr_iomap_next, xfs_xattr_iomap_begin);
diff --git a/fs/xfs/xfs_iomap.h b/fs/xfs/xfs_iomap.h
index 071fff666507..c9bd6de1bfda 100644
--- a/fs/xfs/xfs_iomap.h
+++ b/fs/xfs/xfs_iomap.h
@@ -22,8 +22,9 @@ xfs_fileoff_t xfs_iomap_eof_align_last_fsb(struct xfs_inode *ip,
 
 u64 xfs_iomap_inode_sequence(struct xfs_inode *ip, u16 iomap_flags);
 int xfs_bmbt_to_iomap(struct xfs_inode *ip, struct iomap *iomap,
-		struct xfs_bmbt_irec *imap, unsigned int mapping_flags,
-		u16 iomap_flags, u64 sequence_cookie);
+		struct xfs_bmbt_irec *imap, loff_t offset,
+		unsigned int mapping_flags, u16 iomap_flags,
+		u64 sequence_cookie);
 
 int xfs_zero_range(struct xfs_inode *ip, loff_t pos, loff_t len,
 		struct xfs_zone_alloc_ctx *ac, bool *did_zero);
diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index 945f7a3e11ca..f364835e3b58 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -258,7 +258,7 @@ xfs_fs_map_blocks(
 	}
 	xfs_iunlock(ip, XFS_IOLOCK_EXCL | XFS_MMAPLOCK_EXCL);
 
-	error = xfs_bmbt_to_iomap(ip, iomap, &imap, 0, 0, seq);
+	error = xfs_bmbt_to_iomap(ip, iomap, &imap, offset, 0, 0, seq);
 	*device_generation = mp->m_generation;
 	return error;
 out_unlock:
-- 
2.54.0

