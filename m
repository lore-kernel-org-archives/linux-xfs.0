Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032314;
	b=za9xmI3Ki60/Rg1B5LIj1x7z/OejfCbMoQp5a2YjQwKmu57a4LR/X1G4c8MPkqCj+yfV
	 cn3ULT3pP4dxj1XTFmV7qO4ts5cu0DYumeoI+nnsSn4xBo/zcdCLoc8pWdqqiVxwSxaT3
	 U6v05kC6xrl8fwwL94VW16T0uJjyc6FINQj/s9R7ajTxoRrIyOX6AEsoInAYc8fLHy9TG
	 v+3jv3UwiEeNrI3kh1TSOFZJAZD1ywHTp9pdaii8iWcyscpcqs08pnhMMHU7alXpFj6Cn
	 nkZHnzlMcrBDvWvBmjDS2FtiU0/sEFBW3NRPyy03H9p9sG6D6Nn7ijPyf+08ygG0xJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	b=5l2iv5DX4upaAAlTMD7RclXyiiZ3W9HkfLvVNO4GK0do2aknTC7OKDHjk/kdDOgHZ/Fm
	 FdclGZRnUcxWmlKppbkZa5HasNC/V2KXwjwSMQ99Z3vOrm+MKR+rDhkjUxzOkddMi5Zl8
	 4Yt8PlJLvWP97jRg222Qg/RPcWV+vJMAUVtT1pnZz71xYboS3CCUFlFfL8UymDO1p96u0
	 CfRJfPFZApOS/mCd8R3SICtnhjT0HRsunzefy5iCMVSmt/EE3i1yb6pxLspPy1BnELWxM
	 3EVd1u/QzamjRtaG6rkq75mj5DT71u+RwnrT+HGsPi6ur3t4jIM1/yNSp37XN2lC5lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjAnFSlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2DE606A31D;
	Fri, 11 Dec 2026 23:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RjAnFSlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9FCD1F01567;
	Fri, 11 Dec 2026 23:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032314;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RjAnFSlV8yQkN18JO/IUbZjYzcYN4g3rGk2hR8rWYbFvOzYGSHTxlUo7xVPFotuva
	 h2jkyO60VdeeZIzzaUvhjrnFexEdCyRpaBz/cvU4Zt1UIYkLoP6V2E4OdFRc8C9p3/
	 nDBbCmL8SqJ6WYTg59fEwbZnT2F5RTooF0lcRaHRKB4kssO2TKgcx4Tku4wGF48JSA
	 xdk2Va7NmxtpxXX6W5JlZyJzPBRDCohTzCl65lc1891gpH01vKcm/XgecX7zq3jZ/m
	 d3aW3D2qI8cv41UQKBDahKQuKjppeJeEexbWw+xXEFE42ZKbr8PbxhgaZOwNzIEuza
	 Lei/PnRXSH/Kg==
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
	"Darrick J. Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@redhat.com>
Subject: [PATCH v22 23/26] xfs: advertise fs-verity being available on filesystem
Date: Sat, 12 Dec 2026 00:32:29 +0100
Message-ID: <20261211233232.76047-24-aalbersh@kernel.org>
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

From: "Darrick J. Wong" <djwong@kernel.org>

Advertise that this filesystem supports fsverity.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Andrey Albershteyn <aalbersh@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_fs.h | 1 +
 fs/xfs/libxfs/xfs_sb.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_fs.h b/fs/xfs/libxfs/xfs_fs.h
index 185f09f327c0..c80133784419 100644
--- a/fs/xfs/libxfs/xfs_fs.h
+++ b/fs/xfs/libxfs/xfs_fs.h
@@ -250,6 +250,7 @@ typedef struct xfs_fsop_resblks {
 #define XFS_FSOP_GEOM_FLAGS_PARENT	(1 << 25) /* linux parent pointers */
 #define XFS_FSOP_GEOM_FLAGS_METADIR	(1 << 26) /* metadata directories */
 #define XFS_FSOP_GEOM_FLAGS_ZONED	(1 << 27) /* zoned rt device */
+#define XFS_FSOP_GEOM_FLAGS_VERITY	(1 << 28) /* fs-verity */
 
 /*
  * Minimum and maximum sizes need for growth checks.
diff --git a/fs/xfs/libxfs/xfs_sb.c b/fs/xfs/libxfs/xfs_sb.c
index 7629fc3f499f..3323b8dcc793 100644
--- a/fs/xfs/libxfs/xfs_sb.c
+++ b/fs/xfs/libxfs/xfs_sb.c
@@ -1546,6 +1546,8 @@ xfs_fs_geometry(
 		geo->flags |= XFS_FSOP_GEOM_FLAGS_METADIR;
 	if (xfs_has_zoned(mp))
 		geo->flags |= XFS_FSOP_GEOM_FLAGS_ZONED;
+	if (xfs_has_verity(mp))
+		geo->flags |= XFS_FSOP_GEOM_FLAGS_VERITY;
 	geo->rtsectsize = sbp->sb_blocksize;
 	geo->dirblocksize = xfs_dir2_dirblock_bytes(sbp);
 
-- 
2.54.0

