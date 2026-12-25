Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157856;
	b=wa6PrdeZxBHZjAhxnquWPAQPrRkV+n65IgZcMSeJaYG7bkmNlqIFTAzAAZp8Onub2wNx
	 k5sVVGi8oHw3LaLNFLIacTcaAac4LKUCWxeoOkgnxPugt3ikaGOFThO/ifsDKws3fhS+v
	 iJbMfzkUEOJ/t77CmrNg7VlehHmgzbuBfRkx65hspjICWmAymEV3GAnDz4Ld2lyKLA3cK
	 7S8RJKuqJVzj6bN0whFWXVAmo8K38BrxtBniwk5mOqRiU8dcpqnELCwuH2ilodD9Xy6st
	 tBH+xqQ74ZhsbbLBRICcxgobojnNLZt3ZdEkoW6N19EuXh9yzFm+x34GsDvn3Vq2aLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157856;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=48xNiRpF2Nfu6QPR4u1fKwpvBHvdmxhftwSR3w52EOA=;
	b=csu1ttfrXLDza3nYZQEPhkcO+2b/oJdXXqB8Hcmx2lRKHHnJyIassidz6gkPPS9SBgmt
	 ANsKPmVcSDz1y8x6Ll0xULibzpZfQ/5AmY3XeBU+Jb6u1A4eqVDOqlPYFt+2uI1Oxubiy
	 Yh3CWmwXYWXjXqqa6ytZTsHTQhMcC3+XCDJ1NHsjg4dU/L6rBKy6AtBQ1M4lztvxJrJd/
	 d1v9miCvQ0mkrOpCBlFgYfNNT/SytReVO3yFtwNyLNLkPl7sL8U9KG/fa95Xk9mrQq2HJ
	 N2lzxd3W/2saLQcb0B7d1zGwl20g5TozaHoyZZ8YEoLhnmsigjYt2K+KkTWATrz9FNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdkVSCuj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134C0606A686;
	Fri, 25 Dec 2026 00:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdkVSCuj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157856;
	b=LWhU6XLnDTslLPJHCcv1yu4Oot5To+k2eKxP5HpqOkDHGqG8YkpnmrTADQq1Yg0PNQt3
	 2OctQ3j6FKsY2snDAMnF3qZsUmz8RR03ijIiB6xXd/0XIJ5r0m1hjn/NsvuC60Y+KLEnd
	 G282ZnDhZS0yVmInhViCcqd7T2KsadfQrnxXCt/vZFSdSD+FqSod2EA54KUppZLg2gjNJ
	 xn0BAJ+7BlkVwB86xxwMVyQkMtwm8EyQlRTUUg2uHPNqKs120y6VnZz49Gfb4qbueTYma
	 SOhYzvy4jByzS37dX6qr35pUk+72mFUH/0DzyuOIqQdTE9+cm7XnX29eSkwjvb1IYAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=48xNiRpF2Nfu6QPR4u1fKwpvBHvdmxhftwSR3w52EOA=;
	b=mWaaf7PwzuphKgO/b+CvqCPHezWMUxGISIA33GFPR/bRReSpV050tJTz7tMQQNnElQGt
	 DC+hE6/+F/yGDahD3BNNNiJSEWRxWDrTQwqOKfrnCbt9BEd6vH+KFDPHXA/LKomwcV39b
	 bjW2rS5nM6WZ8sJmxRlYjlSIMHSGlZCSYl9i2m93un1021OWCJ55BMdL7+tYWIi0gtwuZ
	 hCsWrfWPVx8T04CNLgV0uiBzGXNZB6viQKuHkNtsDiFxkLPJ+qgEp+fHAUNq77LqB46aj
	 mvAkvvA4l6Pgkmbvtn0BzBu+oQ6lk1+Qdll+/Oo9w5yGfdC6g5W31WmYAFJHAzMj3XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E51B1F000D9;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157855;
	bh=48xNiRpF2Nfu6QPR4u1fKwpvBHvdmxhftwSR3w52EOA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DdkVSCuji5617jBTrSDk8S+C7UDOEb4DAp0TckqYmcYpvoh3V5EfUNHtcn49Nsn/2
	 rFJIFo6rGAdTyd1B6OknH1CkjbFVJNj0hSi93hnOXp7NdWlIK2XTwaMqeukGagA/JV
	 veumQRWNGVSFCaInB3pbeO9qKS65paXY9X5p9qMR5w2rr+OKFYFvCDhb3P+/f8dYFy
	 Uvl6k/oNc+Wrt46qmmIadgenaUcKjKZ4HsK6zeFJuR0ZQ7YJWB6sJVadElmeFQDMNJ
	 HIQ9D1BBpUHvxbnyyR4P6qGYPhyxp8cd+gU9n7cQeMv487w0It9Iu6smly3UHee9x9
	 vgA6+xWfe6PJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F3D485775E;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:42 +0900
Subject: [PATCH 12/12] xfs: compute the rt bitmap inode size in 64 bits in
 growfs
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-12-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=2567;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=rAR3u8fRLufmNQhUzY+7FAKaSeeWU7YDMS8XxJ1C7Pc=;
 b=v1oWTKQkeGzJCXsyG1ZO3xgPcAyQcXU/didddLNoKCVipokxljudyght90sD038AujnupnvYG
 YiBXGPOltBJCDLQOB8AprZ6jC02UgkmpbXMQCq3DWAocmoJvixT06av
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The size of the rt bitmap inode is a product of two 32-bit values, so it
wraps at 4GiB. Without rtgroups that is 128TiB of 4KiB rt extents. The
next growfs takes the wrapped size for the old one and zeroes the bitmap
blocks above it, so the free space in them is lost.

Compute the size in 64 bits, also in xfs_rtbitmap_create() for mkfs.
Take the old block count from the superblock, because the wrapped size
can already be on disk.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: <stable@vger.kernel.org> # v2.6.12
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/libxfs/xfs_rtbitmap.c | 2 +-
 fs/xfs/xfs_rtalloc.c         | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_rtbitmap.c b/fs/xfs/libxfs/xfs_rtbitmap.c
index 7fbfca2a5e..99f8b1942c 100644
--- a/fs/xfs/libxfs/xfs_rtbitmap.c
+++ b/fs/xfs/libxfs/xfs_rtbitmap.c
@@ -1490,7 +1490,7 @@ xfs_rtbitmap_create(
 {
 	struct xfs_mount	*mp = rtg_mount(rtg);
 
-	ip->i_disk_size = mp->m_sb.sb_rbmblocks * mp->m_sb.sb_blocksize;
+	ip->i_disk_size = XFS_FSB_TO_B(mp, mp->m_sb.sb_rbmblocks);
 	if (init && !xfs_has_rtgroups(mp)) {
 		ip->i_diflags |= XFS_DIFLAG_NEWRTBM;
 		inode_set_atime(VFS_I(ip), 0, 0);
diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 870e0a12f5..fb41f339b9 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1018,7 +1018,7 @@ xfs_growfs_rt_bmblock(
 	 * the incore size so that inode inactivation won't punch what it thinks
 	 * are "posteof" blocks.
 	 */
-	rbmip->i_disk_size = nmp->m_sb.sb_rbmblocks * nmp->m_sb.sb_blocksize;
+	rbmip->i_disk_size = XFS_FSB_TO_B(mp, nmp->m_sb.sb_rbmblocks);
 	i_size_write(VFS_I(rbmip), rbmip->i_disk_size);
 	xfs_trans_log_inode(args.tp, rbmip, XFS_ILOG_CORE);
 
@@ -1171,7 +1171,6 @@ xfs_growfs_rt_alloc_blocks(
 	xfs_extlen_t		*nrbmblocks)
 {
 	struct xfs_mount	*mp = rtg_mount(rtg);
-	struct xfs_inode	*rbmip = rtg_bitmap(rtg);
 	struct xfs_inode	*rsumip = rtg_summary(rtg);
 	xfs_extlen_t		orbmblocks = 0;
 	xfs_extlen_t		orsumblocks = 0;
@@ -1203,8 +1202,10 @@ xfs_growfs_rt_alloc_blocks(
 		/*
 		 * Get the old block counts for bitmap and summary inodes.
 		 * These can't change since other growfs callers are locked out.
+		 * Older kernels and mkfs can leave a wrapped size in the bitmap
+		 * inode, so don't rely on it.
 		 */
-		orbmblocks = XFS_B_TO_FSB(mp, rbmip->i_disk_size);
+		orbmblocks = mp->m_sb.sb_rbmblocks;
 		orsumblocks = XFS_B_TO_FSB(mp, rsumip->i_disk_size);
 	}
 

-- 
2.43.0


