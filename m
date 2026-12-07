Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663502;
	b=i9Is9mp8U2VLU9S8dA1fkFO7lIG08RVRTRkp74fyUeWYX7O/NwSxaPB4rZokn0XK2b2I
	 w5uypx8XFlGHqilpaujShDP+xoyE65k9Qaum19eEYy4Os/C6ANcZkyrg/2EC84Qk/XxB4
	 1tKprEnXqspbMeUSij5x1z9F55YTZXGNLH2B68HF9BeraQZvrRm/AP03lvwV7Co6n3W/f
	 s/aihbr+OLGFZMgEkmMhT13GkgJb5sD4dCzgEX8+DtN0iEvAN081ejXJA9hlEGbQae5Yx
	 Wi7OnvMCp5/OoUrMNhAaNY+l0+HB14ODUm0yKevJDE2dkLhAWDIQ0nmK1P6laD0tuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FXM7coQSqRAQhvx9ES2Fj4Pe5a2dLnVTzSHYhH7TnqA=;
	b=UyBcT1DtBv761ww6FQf/VMQbD5BLtTgXP5hFfxt5CrSPhBmQR+13VBQSeBw0XzSTDwat
	 MoAFNi8+QMEAU7ZG2DZimzKz9cTjp0LK012rJR4G9wbKo+9lAuOweILdkK5JR32i+h608
	 K9tqOIdmoq86qXl5AAGcNNSbBVssm+rLGQ5mjuxaASRWO1Vn+obAEVmtBnvjzOqQ5nxFZ
	 s/A5F/ldg+XPndWTnhHFF7qagG17UJtOb/gzBBuGS6Z4JkakmCV6qJzNsTbjMS6qygU9b
	 c/qmZZvj4j4xLitjxZTQF4ZTYtWkYg7kSbuY8Y5l/TJg/qeqbCe8dpRdG9EcinqF8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=np7kQPzn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49240606A682;
	Mon,  7 Dec 2026 17:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=np7kQPzn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B02F1F00A20;
	Mon,  7 Dec 2026 17:11:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663502;
	bh=FXM7coQSqRAQhvx9ES2Fj4Pe5a2dLnVTzSHYhH7TnqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=np7kQPznYcohgNp6c/SBmzpBIuYtbnC7ngn0MXOAD5I1Ss3T6L1EpmDB1xOMxjcA4
	 lFNb/kUyVslNBtiPvzQ6GugJCBSX8u4wm7yOi1279Ko369oblu2puhKtKXXrIARxCe
	 QyMrjrxQ+4sJER5Bv/LilAsl/AsSbvGa8HWxifxgfXwdsdI1j8SV8b3dUvtYGBlkHp
	 evtpB6gAxC3mF448lOD8LuhlWD3lOcZl5UfIPoPtXbbmizTK7SijwW1JImYCCln6FA
	 j76ebCXcnWAOKbqFzdunN3e7It97YLIRqMQyO8ETXJke5XUhJlwoWicG1PW6FkQkXc
	 N+CyxvCqwSfWQ==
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
Subject: [PATCH v21 15/23] xfs: don't remove written extents past EOF on fsverity inodes
Date: Mon,  7 Dec 2026 18:10:22 +0100
Message-ID: <20261207171031.147822-16-aalbersh@kernel.org>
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

xfs_free_eofblocks() removes all extents past EOF unless the
XFS_DIFLAG_PREALLOC or XFS_DIFLAG_APPEND flags are set. This is
undesired for fsverity as it stores metadata beyond EOF. However, while
merkle tree is being built, delayed preallocation and unwritten extents
are used. After metadata construction is done, fsverity inodes becomes
read-only and won't be changed anymore, none of these unwritten extents
or preallocations in post EOF region will be used.

Inodes which are undergoing merkle tree construction or have fsverity
enabled need to be skipped in case reclaim takes place.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_bmap_util.c | 44 +++++++++++++++++++++++++++++++++---------
 fs/xfs/xfs_icache.c    | 11 ++++++++++-
 2 files changed, 45 insertions(+), 10 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728a95..2289d77e3323 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -31,6 +31,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_rtgroup.h"
 #include "xfs_zone_alloc.h"
+#include <linux/fsverity.h>
 
 /* Kernel only BMAP related definitions and functions */
 
@@ -553,6 +554,17 @@ xfs_can_free_eofblocks(
 	if (last_fsb <= end_fsb)
 		return false;
 
+	/*
+	 * Don't clean fsverity inodes as they already have been cleaned up and
+	 * are read-only. Skip inodes which have merkle tree being built, the
+	 * merkle tree is written beyond EOF. Skip inodes which have
+	 * XFS_DIFLAG2_VERITY in case this kernel has fsverity disabled.
+	 */
+	if (fsverity_active(VFS_IC(ip)) ||
+	    fsverity_is_building(VFS_I(ip)) ||
+	    ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return false;
+
 	/*
 	 * Check if there is an post-EOF extent to free.  If there are any
 	 * delalloc blocks attached to the inode (data fork delalloc
@@ -579,6 +591,8 @@ xfs_free_eofblocks(
 	struct xfs_trans	*tp;
 	struct xfs_mount	*mp = ip->i_mount;
 	int			error;
+	int			bmapi_flags = XFS_BMAPI_NODISCARD;
+	xfs_off_t		aligned_size;
 
 	/* Attach the dquots to the inode up front. */
 	error = xfs_qm_dqattach(ip);
@@ -589,17 +603,29 @@ xfs_free_eofblocks(
 	inode_dio_wait(VFS_I(ip));
 
 	/*
-	 * For preallocated files only free delayed allocations.
+	 * On fs-verity inodes, while fs-verity builds metadata past EOF, it can
+	 * leave delayed preallocations and unwritten extents. Clear delayed
+	 * preallocation here and tell bmapi to remove unwritten extents.
 	 *
-	 * Note that this means we also leave speculative preallocations in
-	 * place for preallocated files.
+	 * The xfs_free_eofblocks() is called by fs-verity when building is
+	 * complete but fsverity_is_building() is still not cleared.
 	 */
-	if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND)) {
-		if (ip->i_delayed_blks) {
+	aligned_size = round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize);
+	if (fsverity_is_building(VFS_I(ip))) {
+		if (ip->i_delayed_blks)
 			xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
-				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
-				LLONG_MAX, NULL);
-		}
+					aligned_size, LLONG_MAX, NULL);
+		bmapi_flags |= XFS_BMAPI_UNWRITTEN;
+	} else if (ip->i_diflags & (XFS_DIFLAG_PREALLOC | XFS_DIFLAG_APPEND)) {
+		/*
+		 * For preallocated files only free delayed allocations.
+		 *
+		 * Note that this means we also leave speculative preallocations
+		 * in place for preallocated files.
+		 */
+		if (ip->i_delayed_blks)
+			xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
+					aligned_size, LLONG_MAX, NULL);
 		xfs_inode_clear_eofblocks_tag(ip);
 		return 0;
 	}
@@ -620,7 +646,7 @@ xfs_free_eofblocks(
 	 * bug).
 	 */
 	error = xfs_itruncate_extents_flags(&tp, ip, XFS_DATA_FORK,
-				XFS_ISIZE(ip), XFS_BMAPI_NODISCARD);
+				XFS_ISIZE(ip), bmapi_flags);
 	if (error)
 		goto err_cancel;
 
diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e987..ca74c9b4f8d3 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -28,7 +28,7 @@
 #include "xfs_da_format.h"
 #include "xfs_dir2.h"
 #include "xfs_metafile.h"
-
+#include <linux/fsverity.h>
 #include <linux/iversion.h>
 
 /* Radix tree tags for incore inode tree. */
@@ -1260,6 +1260,15 @@ xfs_inode_free_eofblocks(
 	if (xfs_can_free_eofblocks(ip))
 		return xfs_free_eofblocks(ip);
 
+	/*
+	 * The above xfs_free_eofblocks() is skipped for inodes with fsverity
+	 * tree is being built. However, we don't want to clear EOF tag in this
+	 * case. If building the tree fails, inode will have EOF blocks which
+	 * needs removal.
+	 */
+	if (fsverity_is_building(VFS_IC(ip)))
+		return 0;
+
 	/* inode could be preallocated */
 	trace_xfs_inode_free_eofblocks_invalid(ip);
 	xfs_inode_clear_eofblocks_tag(ip);
-- 
2.54.0

