Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032278;
	b=xvIbUM5uix57UxgAgSxG3M4K4ZMO1OtIqcspKBUN8GBr+z8xMtDkK9+cuLlZf33CRAwb
	 HXzvLjctL2aS2RcpGoMcRmlg8Hu++nGHb2Wn8gJpbjf401xJLk5tVaAcpSNQ07X/56oNo
	 yCQ+XZWxlPZ/SErPiKYr6f+xUe1Ofzp6vbPtTVJsH3kXYoomc9U+Cro+q31uczLFYRcJP
	 wXOHP9gUZ6nXDbbfBKF3p/oeR5k8ogLkusda2G+00LV84eJ8XpRwACMl2jxNstXMSNu3b
	 qBrymZpCw2koFvN5PtM2SxP2mMkayllw4s0xZmVX45lRNmQBYOMEiqskFchlmqFB9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032278;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=U7PlcQXNG2y/uBqo8rArugE4nJyORMnVKkbLQQEQYa4=;
	b=c8x8/vVXwnv7aHVKrXPOi/rqgzXopzDZXv0KCLr9UirTbJ0LmXEnhOb7OcQ8HYz1yqCK
	 J1VjWalB/h7tX5ymunA/c8c922ENTRp2y2csLOOtEa4gXFLv8wqCl4jmMKAHJcwV7Hl63
	 gmTFfArFz1bVw7pB2cMJfvE6MgqE9HnsMwx26SaYiuwgKqqm8oGFCbAOJbofWvUuuQKqL
	 kAi++oWc8bQFyQz728nyVK+M7bVbVdO8obEV+pCOaa16tPgLXT8Z/OdiHy8Os+g7DPFDO
	 nVpe1TIQ1eAdrk8w3JGi2vHF+Olv/j9g50WzW1e6TyEiz0sGsiTE0/cc1bnLhMyoboA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYGwzrWJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29EF606A31A;
	Fri, 11 Dec 2026 23:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYGwzrWJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622661F0156F;
	Fri, 11 Dec 2026 23:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032278;
	bh=U7PlcQXNG2y/uBqo8rArugE4nJyORMnVKkbLQQEQYa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VYGwzrWJI//RUcD5n873V9L57j50ORqFj/7HT9171AerBTaA/ZMkpFE3DNfPalmKi
	 LPxjeVPOz3NYcZ2swVepxIt5zitMbLOM3tXjMp//j/HOlvnbyX06IVyL0wV0To2nlA
	 JLU44vqN9cf8o+Mj6l7tbwwnxHeOQtEcVFSjfx9Y5qstFerFj8N/NdTekj1kGBFG84
	 vjbwOYIqsTjBL5CXyKxhRxIPMLbC+C456DEqrw84o17UthgHUo540XtcyG4INvJfOa
	 femCknMLBGsH38XT6NyK+Qt6b9t2GI0w8WscvAPPbeVDZIlB6tElGfSr/v9NBamHkf
	 UDpekmvkmS8Kw==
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
Subject: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Date: Sat, 12 Dec 2026 00:32:18 +0100
Message-ID: <20261211233232.76047-13-aalbersh@kernel.org>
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

Introduce XFS_DIFLAG2_VERITY for inodes with fsverity. This flag
indicates that inode has fs-verity enabled (i.e. descriptor exist,
tree is built and file is read-only).

Introduce XFS_SB_FEAT_RO_COMPAT_VERITY for filesystems having
fsverity inodes. As on-disk changes applies to fsverity inodes only, let
older kernels read-only access. This will be enabled in the further
patch after full fsverity support.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h     | 34 +++++++++++++++++++-
 fs/xfs/libxfs/xfs_inode_buf.c  | 58 ++++++++++++++++++++++++++++++++++
 fs/xfs/libxfs/xfs_inode_util.c |  5 ++-
 fs/xfs/libxfs/xfs_sb.c         |  2 ++
 fs/xfs/xfs_iops.c              | 13 +++++++-
 fs/xfs/xfs_mount.h             |  2 ++
 6 files changed, 111 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index 469e879149ac..e6711a486883 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -374,6 +374,7 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_RMAPBT   (1 << 1)		/* reverse map btree */
 #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
 #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
+#define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
@@ -1234,16 +1235,21 @@ static inline void xfs_dinode_put_rdev(struct xfs_dinode *dip, xfs_dev_t rdev)
  */
 #define XFS_DIFLAG2_METADATA_BIT	5
 
+/* inodes sealed with fs-verity */
+#define XFS_DIFLAG2_VERITY_BIT		6
+
 #define XFS_DIFLAG2_DAX		(1ULL << XFS_DIFLAG2_DAX_BIT)
 #define XFS_DIFLAG2_REFLINK	(1ULL << XFS_DIFLAG2_REFLINK_BIT)
 #define XFS_DIFLAG2_COWEXTSIZE	(1ULL << XFS_DIFLAG2_COWEXTSIZE_BIT)
 #define XFS_DIFLAG2_BIGTIME	(1ULL << XFS_DIFLAG2_BIGTIME_BIT)
 #define XFS_DIFLAG2_NREXT64	(1ULL << XFS_DIFLAG2_NREXT64_BIT)
 #define XFS_DIFLAG2_METADATA	(1ULL << XFS_DIFLAG2_METADATA_BIT)
+#define XFS_DIFLAG2_VERITY	(1ULL << XFS_DIFLAG2_VERITY_BIT)
 
 #define XFS_DIFLAG2_ANY \
 	(XFS_DIFLAG2_DAX | XFS_DIFLAG2_REFLINK | XFS_DIFLAG2_COWEXTSIZE | \
-	 XFS_DIFLAG2_BIGTIME | XFS_DIFLAG2_NREXT64 | XFS_DIFLAG2_METADATA)
+	 XFS_DIFLAG2_BIGTIME | XFS_DIFLAG2_NREXT64 | XFS_DIFLAG2_METADATA | \
+	 XFS_DIFLAG2_VERITY)
 
 static inline bool xfs_dinode_has_bigtime(const struct xfs_dinode *dip)
 {
@@ -2031,4 +2037,30 @@ struct xfs_acl {
 #define SGI_ACL_FILE_SIZE	(sizeof(SGI_ACL_FILE)-1)
 #define SGI_ACL_DEFAULT_SIZE	(sizeof(SGI_ACL_DEFAULT)-1)
 
+/*
+ * fs-verity stores the Merkle tree in the data fork past EOF, so the file data
+ * blocks and the tree blocks share the inode's xfs_fileoff_t address space.
+ * Cap a verity file at half of the addressable file-offset range (in filesystem
+ * blocks) so the Merkle tree always fits in the other half.
+ */
+#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
+	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
+
+/*
+ * Largest di_size, in bytes, that an fs-verity inode can have on disk.
+ *
+ * fs-verity stores the Merkle tree and descriptor in the data fork past EOF,
+ * so reserve half of the signed 64-bit file offset space for them.
+ */
+#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)
+
+/*
+ * Alignment of the fsverity metadata placement. This is largest supported PAGE
+ * SIZE for fsverity. This is used to space out data and metadata in page cache.
+ * The spacing is necessary for non-exposure of metadata to userspace and
+ * correct merkle tree synthesis in the iomap.
+ */
+#define XFS_FSVERITY_START_ALIGN	(65536)
+
+
 #endif /* __XFS_FORMAT_H__ */
diff --git a/fs/xfs/libxfs/xfs_inode_buf.c b/fs/xfs/libxfs/xfs_inode_buf.c
index 8c9d296ebfe9..3037089299a5 100644
--- a/fs/xfs/libxfs/xfs_inode_buf.c
+++ b/fs/xfs/libxfs/xfs_inode_buf.c
@@ -587,6 +587,60 @@ xfs_dinode_verify_metadir(
 	return NULL;
 }
 
+static xfs_failaddr_t
+xfs_dinode_verify_verity(
+	struct xfs_mount	*mp,
+	xfs_ino_t		ino,
+	struct xfs_dinode	*dip,
+	uint16_t		mode,
+	uint16_t		flags,
+	uint64_t		flags2)
+{
+	uint64_t		di_size;
+
+	if (!(flags2 & XFS_DIFLAG2_VERITY))
+		return NULL;
+
+	if (!xfs_has_verity(mp))
+		return __this_address;
+
+	if (!S_ISREG(mode))
+		return __this_address;
+
+	/*
+	 * fsverity is only allowed on user regular files, exlude
+	 * metadata inodes
+	 *
+	 * Pre-metadir filesystems do not mark quota and rt metadata
+	 * inodes with XFS_DIFLAG2_METADATA, so reject them by inumber.
+	 */
+	if (flags2 & XFS_DIFLAG2_METADATA)
+		return __this_address;
+	if (xfs_is_sb_inum(mp, ino))
+		return __this_address;
+
+	di_size = be64_to_cpu(dip->di_size);
+	if (di_size > XFS_FSVERITY_MAX_DI_SIZE)
+		return __this_address;
+
+	/*
+	 * fs-verity stores the Merkle tree past EOF, so it cannot
+	 * coexist with a realtime allocation unit larger than a single
+	 * filesystem block. This is because we remove any unwritten
+	 * extents beyond EOF for fs-verity inodes. The realtime inode
+	 * with larger extents could have EOF in the middle of the
+	 * extent. Enabling fsverity on such inode could lead to removal
+	 * of data before EOF.
+	 */
+	if ((flags & XFS_DIFLAG_REALTIME) && mp->m_sb.sb_rextsize > 1)
+		return __this_address;
+
+	if (xfs_has_zoned(mp) && (flags & XFS_DIFLAG_REALTIME))
+		return __this_address;
+
+	return NULL;
+}
+
 xfs_failaddr_t
 xfs_dinode_verify(
 	struct xfs_mount	*mp,
@@ -758,6 +812,10 @@ xfs_dinode_verify(
 	    !xfs_has_rtreflink(mp))
 		return __this_address;
 
+	fa = xfs_dinode_verify_verity(mp, ino, dip, mode, flags, flags2);
+	if (fa)
+		return fa;
+
 	if (xfs_has_zoned(mp) &&
 	    dip->di_metatype == cpu_to_be16(XFS_METAFILE_RTRMAP)) {
 		if (be32_to_cpu(dip->di_used_blocks) > mp->m_sb.sb_rgextents)
diff --git a/fs/xfs/libxfs/xfs_inode_util.c b/fs/xfs/libxfs/xfs_inode_util.c
index f486b23a9b52..a717b19558af 100644
--- a/fs/xfs/libxfs/xfs_inode_util.c
+++ b/fs/xfs/libxfs/xfs_inode_util.c
@@ -73,7 +73,8 @@ xfs_flags2diflags2(
 	uint64_t		di_flags2 =
 		(ip->i_diflags2 & (XFS_DIFLAG2_REFLINK |
 				   XFS_DIFLAG2_BIGTIME |
-				   XFS_DIFLAG2_NREXT64));
+				   XFS_DIFLAG2_NREXT64 |
+				   XFS_DIFLAG2_VERITY));
 
 	if (xflags & FS_XFLAG_DAX)
 		di_flags2 |= XFS_DIFLAG2_DAX;
@@ -125,6 +126,8 @@ xfs_ip2xflags(
 			flags |= FS_XFLAG_DAX;
 		if (ip->i_diflags2 & XFS_DIFLAG2_COWEXTSIZE)
 			flags |= FS_XFLAG_COWEXTSIZE;
+		if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+			flags |= FS_XFLAG_VERITY;
 	}
 
 	if (xfs_inode_has_attr_fork(ip))
diff --git a/fs/xfs/libxfs/xfs_sb.c b/fs/xfs/libxfs/xfs_sb.c
index ce44123c98ce..7629fc3f499f 100644
--- a/fs/xfs/libxfs/xfs_sb.c
+++ b/fs/xfs/libxfs/xfs_sb.c
@@ -164,6 +164,8 @@ xfs_sb_version_to_features(
 		features |= XFS_FEAT_REFLINK;
 	if (sbp->sb_features_ro_compat & XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
 		features |= XFS_FEAT_INOBTCNT;
+	if (sbp->sb_features_ro_compat & XFS_SB_FEAT_RO_COMPAT_VERITY)
+		features |= XFS_FEAT_VERITY;
 	if (sbp->sb_features_incompat & XFS_SB_FEAT_INCOMPAT_FTYPE)
 		features |= XFS_FEAT_FTYPE;
 	if (sbp->sb_features_incompat & XFS_SB_FEAT_INCOMPAT_SPINODES)
diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index 8e387b748fdb..65943c2f2a4a 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1398,6 +1398,15 @@ xfs_inode_should_enable_dax(
 	return false;
 }
 
+static bool
+xfs_inode_should_enable_verity(
+	struct xfs_inode *ip)
+{
+	if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return true;
+	return false;
+}
+
 void
 xfs_diflags_to_iflags(
 	struct xfs_inode	*ip,
@@ -1420,9 +1429,11 @@ xfs_diflags_to_iflags(
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
 	if (init) {
-		mask |= S_DAX;
+		mask |= (S_DAX | S_VERITY);
 		if (xfs_inode_should_enable_dax(ip))
 			flags |= S_DAX;
+		if (xfs_inode_should_enable_verity(ip))
+			flags |= S_VERITY;
 	}
 
 	/*
diff --git a/fs/xfs/xfs_mount.h b/fs/xfs/xfs_mount.h
index cbcfb89c67a4..700964048587 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -403,6 +403,7 @@ typedef struct xfs_mount {
 #define XFS_FEAT_EXCHANGE_RANGE	(1ULL << 27)	/* exchange range */
 #define XFS_FEAT_METADIR	(1ULL << 28)	/* metadata directory tree */
 #define XFS_FEAT_ZONED		(1ULL << 29)	/* zoned RT device */
+#define XFS_FEAT_VERITY		(1ULL << 30)	/* fs-verity */
 
 /* Mount features */
 #define XFS_FEAT_NOLIFETIME	(1ULL << 47)	/* disable lifetime hints */
@@ -460,6 +461,7 @@ __XFS_HAS_FEAT(exchange_range, EXCHANGE_RANGE)
 __XFS_HAS_FEAT(metadir, METADIR)
 __XFS_HAS_FEAT(zoned, ZONED)
 __XFS_HAS_FEAT(nolifetime, NOLIFETIME)
+__XFS_HAS_FEAT(verity, VERITY)
 
 static inline bool xfs_has_rtgroups(const struct xfs_mount *mp)
 {
-- 
2.54.0

