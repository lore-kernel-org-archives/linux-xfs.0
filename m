Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032301;
	b=2dGCI8xpXlaWbMbKYTd+xtajLJSpFYVisbxsYHK319XsYL7BYoNq42yj5fzsdoF/c5Sq
	 p8jRMJ8fd875Khh2cF4EUDOTNulTZKWan+B+/aocm28zonUWDeC+DJgPqWu6JtWlRuoIi
	 MkeWv9yyM1X3+zvnj7TzroBrWtZ/aUOYKwgtA5GvvzerEcEeXYYCetb+aX3LmYyJxRlua
	 TyDKC1W6iiJ9Ny+YUEl0OLLEMf0EywdnKIhvHqlAXw8a4pbeIM5i6gCI33Fovj9I7C0u/
	 LTlt+WYbuOOqwAuh80nbtMWO4SgUDFWzRBWERKXelNGZvhV4SAwWrf8Pflp2xAd4V9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5QfG9X98nejjnPIDZQTlB7zZmlfhhasS8uftu+igv6E=;
	b=mIEHXzLoiO2KLulww2lmhmKCmEMordNqvtR2ojyqOynrDwB5gFgJozZoO/slthOrq0M9
	 W8DWnOeQNLjI2buMbDdCMAEEneiyCVE9nCOWibFcEEXjSObBuoau3R6HUFqQuNQQAhiht
	 0pg1/CniCm2kluEFhjQS6kIqC1HxJhqJQzLgga3L/GZT0/G1iF1+ra0uYLCbcu36CCoKv
	 X4z6ZvikIzr4/md6SYq0OQfaK/Ou4xWX/j9bs440U+n+a1fid0dFOepRwqPifVBVs1oyC
	 ssivvE+qOIDYUV4ZV+poh4FaT2QLWiBX1HWQKv0frXDHncEcGf/Cj3Sf3L4grf7gFAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmOKMTIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A38606A31D;
	Fri, 11 Dec 2026 23:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmOKMTIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F4A1F01563;
	Fri, 11 Dec 2026 23:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032300;
	bh=5QfG9X98nejjnPIDZQTlB7zZmlfhhasS8uftu+igv6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fmOKMTInFjJluIVgHBP4jP9MpNb+3BMNl/xPbQvqPx1wq87PjcXLsbFJqUx6Y6XqU
	 3zUiLLJeV1sTQIBTdLbelD4WQsv8rk4vyeegGCAkhGCpkCX8ASzFGsk6LnL1kyWQvu
	 Y7ir6z/Jw+GC2DDHSilGd8defpVaRv+nK7AnKWVrLqEuIyeN2LaUBeD+d/avVoqFlA
	 ZXZ1LEkpo/ZKxtGieIJYH7uck3nNgHZnut+Ui2lvDm6p3r/K1xI3NAtfb+VjIBvrQS
	 Ni7mO/ZNidWNvj6b44ipwpPUd5tG7bzwsOozUBP75/ErYtgB1GEKj2L5bPVvObg/wS
	 EWuCwAdOFtG3w==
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
Subject: [PATCH v22 19/26] xfs: don't remove written extents past EOF on fsverity inodes
Date: Sat, 12 Dec 2026 00:32:25 +0100
Message-ID: <20261211233232.76047-20-aalbersh@kernel.org>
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

xfs_free_eofblocks() removes all extents past EOF unless the
XFS_DIFLAG_PREALLOC or XFS_DIFLAG_APPEND flags are set. This is
undesired for fsverity as it stores metadata beyond EOF. However, while
merkle tree is being built, delayed preallocation and unwritten extents
are used. After metadata construction is done, fsverity inodes becomes
read-only and won't be changed anymore, none of these unwritten extents
or preallocations in post EOF region will be used.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_bmap_util.c | 40 +++++++++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
index 4808bb728a95..19aa8cc6f346 100644
--- a/fs/xfs/xfs_bmap_util.c
+++ b/fs/xfs/xfs_bmap_util.c
@@ -31,6 +31,7 @@
 #include "xfs_rtbitmap.h"
 #include "xfs_rtgroup.h"
 #include "xfs_zone_alloc.h"
+#include <linux/fsverity.h>
 
 /* Kernel only BMAP related definitions and functions */
 
@@ -553,6 +554,13 @@ xfs_can_free_eofblocks(
 	if (last_fsb <= end_fsb)
 		return false;
 
+	/*
+	 * Don't clean fsverity inodes as they already have been cleaned up and
+	 * are read-only
+	 */
+	if (fsverity_active(VFS_IC(ip)) || ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return false;
+
 	/*
 	 * Check if there is an post-EOF extent to free.  If there are any
 	 * delalloc blocks attached to the inode (data fork delalloc
@@ -579,6 +587,8 @@ xfs_free_eofblocks(
 	struct xfs_trans	*tp;
 	struct xfs_mount	*mp = ip->i_mount;
 	int			error;
+	int			bmapi_flags = XFS_BMAPI_NODISCARD;
+	xfs_off_t		aligned_size;
 
 	/* Attach the dquots to the inode up front. */
 	error = xfs_qm_dqattach(ip);
@@ -589,17 +599,29 @@ xfs_free_eofblocks(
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
@@ -620,7 +642,7 @@ xfs_free_eofblocks(
 	 * bug).
 	 */
 	error = xfs_itruncate_extents_flags(&tp, ip, XFS_DATA_FORK,
-				XFS_ISIZE(ip), XFS_BMAPI_NODISCARD);
+				XFS_ISIZE(ip), bmapi_flags);
 	if (error)
 		goto err_cancel;
 
-- 
2.54.0

