Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032320;
	b=QmezIzpc090uX6/0bPcAwiIfcBT/MQYVJO7/cw30umtLhBUf4bzdAXYrbHi8tqt8U/2r
	 mEQaGv9hcAvkizwtDy2om+4QsvfS/SsvybvtrDEtkCXEGYip4L96H44ccfS+xumv0ylVR
	 peYfgrE89aIOP7iOVf9fs8RD/+t3NLc/PJ6CSmvEsiwW5hRko7KT177ubyoPXsd8XFwcK
	 myn8Pk9CoKythIT5uFaGEQoqnje6omWGua7p6uPungMWQIgsy5BxChGcE2pqnNeO0teAc
	 pXKYYx9c05st248T9oCpFcaUbLmeAzzVDE7iTQ1kVTdDJw2alIUmLhCZ6SxnbL5BnZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/gKOMRKlI53f8nVZahQPFk0nyOcac5qygvsP09wxTiU=;
	b=jdv4amjgI870TsDsVpXuZd/Unrwz84rK5OVizwFIU+NGmjcTV9o4Z85bYb+linNP+Pte
	 e7oosxpuBr8/jjogO5FKQMpVmaiBkcB29bPwudGspINKGVfyEe1GX189FFTtwCugANXSQ
	 CMIb2k07YIv8zQg9k1ltCfrKov63TMBK40DXcjLB03ZvPvSpMN/FcaqZWck8rzQiwRnFm
	 ELMEiBicnW5TSi/83jfNZC/xP4suFqOQFmU2n9DB4MoavWwMVXG/BSxniYiUSHhxsK1YX
	 s12abNzMxiC1VbyNGLsVM+KxDiR8etQYfK8Ea937ox10ahwIQ2RrNSTal4HTcs2Ighw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Viv41Zam;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAE5606A32F;
	Fri, 11 Dec 2026 23:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Viv41Zam
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD12F1F01564;
	Fri, 11 Dec 2026 23:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032320;
	bh=/gKOMRKlI53f8nVZahQPFk0nyOcac5qygvsP09wxTiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Viv41Zam32jvtkEySXwPgM5LkxeDXPZfVW4+hLUroy+1Lo+jUW0MGab9iMgSHdk63
	 9zFoTUUerTwqYhDuWuAy//VoA48VLbTJb5oYZKn6giMfChxSWKrPgS7H7DaZtgh5j2
	 AXD7LM1hykblXdOXx98pvFd4QaUo/J3RKa2X9CqF8JwCc+dPmmpntzkGfGQ8enm2B7
	 A4vQ/I0rHEGq5upIBQoSKYJZCMFo62DQnAB/ju+ImJICbDyvy4AFQBAFi33+0GWtVD
	 GveRSK7TQb5e2x+T5YxjoZ4JDGPum5Rz9guuEPasg1+xTObrEDZXzxk4rVqQxPxpRz
	 /X+9sWYptM7Uw==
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
	david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v22 25/26] xfs: introduce health state for corrupted fsverity metadata
Date: Sat, 12 Dec 2026 00:32:31 +0100
Message-ID: <20261211233232.76047-26-aalbersh@kernel.org>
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

Report corrupted fsverity descriptor through health system.

Reviewed-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_fs.h     |  1 +
 fs/xfs/libxfs/xfs_health.h |  4 +++-
 fs/xfs/scrub/inode.c       | 17 +++++++++++++++++
 fs/xfs/xfs_fsverity.c      | 21 ++++++++++++++++-----
 fs/xfs/xfs_health.c        |  1 +
 5 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_fs.h b/fs/xfs/libxfs/xfs_fs.h
index c80133784419..84d62b7506a9 100644
--- a/fs/xfs/libxfs/xfs_fs.h
+++ b/fs/xfs/libxfs/xfs_fs.h
@@ -422,6 +422,7 @@ struct xfs_bulkstat {
 #define XFS_BS_SICK_SYMLINK	(1 << 6)  /* symbolic link remote target */
 #define XFS_BS_SICK_PARENT	(1 << 7)  /* parent pointers */
 #define XFS_BS_SICK_DIRTREE	(1 << 8)  /* directory tree structure */
+#define XFS_BS_SICK_FSVERITY	(1 << 9)  /* fsverity metadata */
 
 /*
  * Project quota id helpers (previously projid was 16bit only
diff --git a/fs/xfs/libxfs/xfs_health.h b/fs/xfs/libxfs/xfs_health.h
index 1d45cf5789e8..932b447190da 100644
--- a/fs/xfs/libxfs/xfs_health.h
+++ b/fs/xfs/libxfs/xfs_health.h
@@ -104,6 +104,7 @@ struct xfs_rtgroup;
 /* Don't propagate sick status to ag health summary during inactivation */
 #define XFS_SICK_INO_FORGET	(1 << 12)
 #define XFS_SICK_INO_DIRTREE	(1 << 13)  /* directory tree structure */
+#define XFS_SICK_INO_FSVERITY	(1 << 14)  /* fsverity metadata */
 
 /* Primary evidence of health problems in a given group. */
 #define XFS_SICK_FS_PRIMARY	(XFS_SICK_FS_COUNTERS | \
@@ -140,7 +141,8 @@ struct xfs_rtgroup;
 				 XFS_SICK_INO_XATTR | \
 				 XFS_SICK_INO_SYMLINK | \
 				 XFS_SICK_INO_PARENT | \
-				 XFS_SICK_INO_DIRTREE)
+				 XFS_SICK_INO_DIRTREE | \
+				 XFS_SICK_INO_FSVERITY)
 
 #define XFS_SICK_INO_ZAPPED	(XFS_SICK_INO_BMBTD_ZAPPED | \
 				 XFS_SICK_INO_BMBTA_ZAPPED | \
diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
index ebbe11d67c29..e16b2910f3ab 100644
--- a/fs/xfs/scrub/inode.c
+++ b/fs/xfs/scrub/inode.c
@@ -21,11 +21,15 @@
 #include "xfs_rmap.h"
 #include "xfs_bmap_util.h"
 #include "xfs_rtbitmap.h"
+#include "xfs_health.h"
 #include "scrub/scrub.h"
 #include "scrub/common.h"
 #include "scrub/btree.h"
 #include "scrub/trace.h"
 #include "scrub/repair.h"
+#include "scrub/health.h"
+
+#include <linux/fsverity.h>
 
 /* Prepare the attached inode for scrubbing. */
 static inline int
@@ -867,6 +871,19 @@ xchk_inode(
 	if (sc->verity_state == XCHK_VERITY_UNCHECKED)
 		xchk_ino_set_warning(sc, sc->sm->sm_ino);
 
+	/*
+	 * If this is (or was) a verity inode, record that we checked its
+	 * verity state and clear any stale sickness.  After repair zaps
+	 * verity, S_VERITY is gone, so the sick bit is what tells us that
+	 * there is a stale health flag to clear.  Don't touch non-verity
+	 * inodes, and don't clear the sick bit while we cannot activate
+	 * fsverity.
+	 */
+	if (sc->verity_state == XCHK_VERITY_OK &&
+	    (fsverity_active(VFS_I(sc->ip)) ||
+	     xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_FSVERITY)))
+		xchk_mark_healthy_if_clean(sc, XFS_SICK_INO_FSVERITY);
+
 	xchk_inode_check_unlinked(sc);
 
 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
index 5a6779ba00cf..b94be575253e 100644
--- a/fs/xfs/xfs_fsverity.c
+++ b/fs/xfs/xfs_fsverity.c
@@ -165,8 +165,10 @@ xfs_fsverity_get_descriptor(
 	if (error)
 		return error;
 
-	if (is_empty)
+	if (is_empty) {
+		xfs_inode_mark_sick(ip, XFS_SICK_INO_FSVERITY);
 		return -ENODATA;
+	}
 
 	/*
 	 * Make sure we can open large file on a 32-bit kernel
@@ -180,8 +182,10 @@ xfs_fsverity_get_descriptor(
 
 	last_block_offset =
 		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
-	if (last_block_offset <= xfs_fsverity_metadata_offset(ip))
+	if (last_block_offset <= xfs_fsverity_metadata_offset(ip)) {
+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
 		return -ENODATA;
+	}
 
 	desc_size_pos = last_block_offset - sizeof(__be32);
 	error = fsverity_pagecache_read(inode, (char *)&d_desc_size,
@@ -190,10 +194,15 @@ xfs_fsverity_get_descriptor(
 		return error;
 
 	desc_size = be32_to_cpu(d_desc_size);
-	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
+	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE)) {
+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
 		return -ERANGE;
-	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
+	}
+
+	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos)) {
+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
 		return -ERANGE;
+	}
 
 	if (!buf_size)
 		return desc_size;
@@ -202,8 +211,10 @@ xfs_fsverity_get_descriptor(
 		return -ERANGE;
 
 	desc_pos = round_down(desc_size_pos - desc_size, blocksize);
-	if (desc_pos < xfs_fsverity_metadata_offset(ip))
+	if (desc_pos < xfs_fsverity_metadata_offset(ip)) {
+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
 		return -ERANGE;
+	}
 
 	error = fsverity_pagecache_read(inode, buf, desc_size, desc_pos);
 	if (error)
diff --git a/fs/xfs/xfs_health.c b/fs/xfs/xfs_health.c
index 239b843e83d4..be66760fb120 100644
--- a/fs/xfs/xfs_health.c
+++ b/fs/xfs/xfs_health.c
@@ -625,6 +625,7 @@ static const struct ioctl_sick_map ino_map[] = {
 	{ XFS_SICK_INO_DIR_ZAPPED,	XFS_BS_SICK_DIR },
 	{ XFS_SICK_INO_SYMLINK_ZAPPED,	XFS_BS_SICK_SYMLINK },
 	{ XFS_SICK_INO_DIRTREE,	XFS_BS_SICK_DIRTREE },
+	{ XFS_SICK_INO_FSVERITY,	XFS_BS_SICK_FSVERITY },
 };
 
 /* Fill out bulkstat health info. */
-- 
2.54.0

