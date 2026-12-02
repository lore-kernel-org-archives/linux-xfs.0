Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230738;
	b=mjlIbFPO8YY1upRfR6zuMr2tI8lqPclx5NKuj6PBMZBNyQQAReZCseFs7Q/g8tjuEJiX
	 CVgifG5a04xAtEearUaRCWszmYJOVVUJIwfs+iTNv2VBEXYBA9NB9L8syYf8+fFeJGQY4
	 6i6urNntLXk8e3TEVKioUh1kdTh66+NqS7lDIXqsuZmW/N5cGHUXLtEjyu03E37Ddv83w
	 DZLkU1b4JbLqzxERRR/GIZvkITIuD8perBYLZaKVgArjNmCoX64ejEiMbNSUy+TcoMRnA
	 ccgb0B4VjIUDL0XRpJ3cEdNdTaSBcvMMpWLTBUdPA5lYyKexBBkLdBI63VLXUhqEJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ysCPRUMusITTyTpWxidOrjceFPUZSXDfkTktr/aaBxU=;
	b=G7UC4dEgQ5XBG+UPl4OhhDN/wFih3HZUN+D8NFd5Trp2NLCJ7AwRPdhX6nmeFIYNBKu1
	 j01HhXWm6N+H8Zxm1uKZUNIAks/nF/IJBYNPb5QNmgn+XTxSPygWNhQUzzJMflUc+Yjaa
	 g6PhR7jEprFmgs9/ObliQAvTvAIA6vOhJig5DOFrb0agJ+HUYiVLKJPmdr/sntOViWUwD
	 ZGjU9t7rhMxPwRK5hp9eDH57W8d9mJM+HR8VHoVWvI8D2pJ+hs/mqp2cGz/WVSVMZJgkc
	 hJej9Lw4I8Hnht0H4UlEAtS5/3C7iJjijkkSHu4wdX1ZwtEizquCv9xjDqKBZIRPgTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnE3uZ1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDAA606A327;
	Wed,  2 Dec 2026 16:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YnE3uZ1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5C41F00893;
	Wed,  2 Dec 2026 16:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230738;
	bh=ysCPRUMusITTyTpWxidOrjceFPUZSXDfkTktr/aaBxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YnE3uZ1ClGLMl4ebo9Ekdd8sAuIA89vi/qEToM1169kQ7Khz756HqPyq56aaTQWHy
	 QfmbyNgsigqvaBiHkQnpNHAIYvqYgMExWxCWbZnti6gGsHBlZFWnPehTqYsTfy2J9t
	 S/Znfa3hD7QRljP3poYG4rTErFUMVIwQ7Fd1IckXzDwyc0KaGMC20jyCfnazbx6VfR
	 D0wtm3Nr1VqHQIeC2obwf3K0BzXwR9yw48mqcg4+jBEl/6O5TX+PfxOAArTSD/mqHa
	 AJ8MlJWdc60pmTlr6gOV/BjBg0YtXybfn4smbADXK8H2u0eZMhQjbLK+j1TNb6/CCs
	 AdqvpgPZUFxEA==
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
Subject: [PATCH v20 21/23] xfs: check and repair the verity inode flag state
Date: Wed,  2 Dec 2026 17:56:51 +0100
Message-ID: <20261202165653.767961-22-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202165653.767961-1-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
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

If an inode has the incore verity iflag set, make sure that we can
actually activate fsverity on that inode.  If activation fails due to
a fsverity metadata validation error, clear the flag and delete
fs-verity metadata. The usage model for fsverity requires that any
program that cares about verity state is required to call statx/getflags
to check that the flag is set after opening the file, so clearing the
flag will not compromise that model.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_inode_buf.c |   8 +++
 fs/xfs/scrub/common.c         |  59 +++++++++++++++++
 fs/xfs/scrub/common.h         |   2 +
 fs/xfs/scrub/inode.c          |  40 +++++++++++
 fs/xfs/scrub/inode_repair.c   | 121 ++++++++++++++++++++++++++++++++--
 5 files changed, 226 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_inode_buf.c b/fs/xfs/libxfs/xfs_inode_buf.c
index fdcfc1f3f472..295639796b9c 100644
--- a/fs/xfs/libxfs/xfs_inode_buf.c
+++ b/fs/xfs/libxfs/xfs_inode_buf.c
@@ -775,6 +775,14 @@ xfs_dinode_verify(
 		 */
 		if ((flags & XFS_DIFLAG_REALTIME) && mp->m_sb.sb_rextsize > 1)
 			return __this_address;
+
+		/*
+		 * fs-verity doesn't work on zoned filesystems, where all
+		 * data writes are directed to the sequential zones of the
+		 * realtime device.
+		 */
+		if (xfs_has_zoned(mp) && (flags & XFS_DIFLAG_REALTIME))
+			return __this_address;
 	}
 
 	if (xfs_has_zoned(mp) &&
diff --git a/fs/xfs/scrub/common.c b/fs/xfs/scrub/common.c
index cbfe5e6f779d..29b7d67a270c 100644
--- a/fs/xfs/scrub/common.c
+++ b/fs/xfs/scrub/common.c
@@ -45,6 +45,8 @@
 #include "scrub/health.h"
 #include "scrub/tempfile.h"
 
+#include <linux/fsverity.h>
+
 /* Common code for the metadata scrubbers. */
 
 /*
@@ -1765,3 +1767,60 @@ xchk_inode_count_blocks(
 	return xfs_bmap_count_blocks(sc->tp, sc->ip, whichfork, nextents,
 			count);
 }
+
+/*
+ * If this inode has S_VERITY set on it, read the verity info. If the reading
+ * fails with anything other than ENOMEM, the file is corrupt, which we can
+ * detect later with fsverity_active.
+ *
+ * Callers must hold the IOLOCK and must not hold the ILOCK of sc->ip because
+ * activation reads inode data.
+ */
+int
+xchk_inode_setup_verity(
+	struct xfs_scrub	*sc)
+{
+	int			error;
+
+	if (!fsverity_active(VFS_I(sc->ip)))
+		return 0;
+
+	error = fsverity_ensure_verity_info(VFS_I(sc->ip));
+	switch (error) {
+	case 0:
+		/* fsverity is active */
+		break;
+	case -EFBIG:
+	case -EINVAL:
+	case -ENODATA:
+	case -EMSGSIZE:
+	case -EFSCORRUPTED:
+	case -ERANGE:
+	case -EBADMSG:
+		/*
+		 * The nonzero errno codes above are the error codes that can
+		 * be returned from fsverity on metadata validation errors.
+		 *
+		 * EINVAL and EFBIG are not always mean corruption. For example,
+		 * missing hash algorithm could mean kernel doesn't support it
+		 * or fsverity descriptor has corrupted value. Let's clear it.
+		 */
+		return 0;
+	default:
+		/* runtime errors */
+		return error;
+	}
+
+	return 0;
+}
+
+/*
+ * Is this a verity file that failed to activate?  Callers must have tried to
+ * activate fsverity via xchk_inode_setup_verity.
+ */
+bool
+xchk_inode_verity_broken(
+	struct xfs_inode	*ip)
+{
+	return fsverity_active(VFS_I(ip)) && !fsverity_get_info(VFS_I(ip));
+}
diff --git a/fs/xfs/scrub/common.h b/fs/xfs/scrub/common.h
index 181028f0c655..b59d4792a805 100644
--- a/fs/xfs/scrub/common.h
+++ b/fs/xfs/scrub/common.h
@@ -261,6 +261,8 @@ int xchk_inode_is_allocated(struct xfs_scrub *sc, xfs_agino_t agino,
 		bool *inuse);
 int xchk_inode_count_blocks(struct xfs_scrub *sc, int whichfork,
 		xfs_extnum_t *nextents, xfs_filblks_t *count);
+int xchk_inode_setup_verity(struct xfs_scrub *sc);
+bool xchk_inode_verity_broken(struct xfs_inode *ip);
 
 bool xchk_inode_is_dirtree_root(const struct xfs_inode *ip);
 bool xchk_inode_is_sb_rooted(const struct xfs_inode *ip);
diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
index bb8d2bc008e0..09770fec70ca 100644
--- a/fs/xfs/scrub/inode.c
+++ b/fs/xfs/scrub/inode.c
@@ -33,9 +33,28 @@ xchk_prepare_iscrub(
 	struct xfs_scrub	*sc)
 {
 	int			error;
+	struct xfs_inode	*ip = sc->ip;
 
 	xchk_ilock(sc, XFS_IOLOCK_EXCL);
 
+	error = xchk_inode_setup_verity(sc);
+	if (error)
+		return error;
+
+	/*
+	 * If we're going to repair a file whose fsverity descriptor cannot be
+	 * activated, drop the stale Merkle tree folios. Once the
+	 * post-EOF Merkle extents are freed during repair, those uptodate
+	 * folios would otherwise sit over a hole and could be exposed as file
+	 * data by a later extending write or truncate.
+	 *
+	 * The lock would be unlocked by global scrub machinery.
+	 */
+	if (xchk_could_repair(sc) && xchk_inode_verity_broken(ip)) {
+		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
+		truncate_inode_pages(VFS_I(ip)->i_mapping, XFS_ISIZE(ip));
+	}
+
 	error = xchk_trans_alloc(sc, 0);
 	if (error)
 		return error;
@@ -388,6 +407,24 @@ xchk_inode_flags2(
 	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
 		goto bad;
 
+	/* no verity iflag without the filesystem feature or on non-files */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
+		goto bad;
+
+	/* verity and DAX do not mix */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
+		goto bad;
+
+	/*
+	 * no verity iflag on realtime files that cannot support it, i.e.
+	 * zoned files and files with a realtime allocation unit larger
+	 * than a filesystem block
+	 */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags & XFS_DIFLAG_REALTIME) &&
+	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1))
+		goto bad;
+
 	return;
 bad:
 	xchk_ino_set_corrupt(sc, ino);
@@ -833,6 +870,9 @@ xchk_inode(
 	if (S_ISREG(VFS_I(sc->ip)->i_mode))
 		xchk_inode_check_reflink_iflag(sc, I_INO(sc->ip));
 
+	if (xchk_inode_verity_broken(sc->ip))
+		xchk_ino_set_corrupt(sc, sc->sm->sm_ino);
+
 	xchk_inode_check_unlinked(sc);
 
 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index a9ccf763c059..e7e9cecf912b 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -136,6 +136,13 @@ struct xrep_inode {
 	/* Must we remove all access from this file? */
 	bool			zap_acls;
 
+	/*
+	 * Did we have to clear the fsverity flag while repairing the ondisk
+	 * inode?  If so, free the orphaned Merkle tree after reloading the
+	 * inode.
+	 */
+	bool			zap_verity;
+
 	/* Inode scanner to see if we can find the ftype from dirents */
 	struct xchk_iscan	ftype_iscan;
 	uint8_t			alleged_ftype;
@@ -542,14 +549,15 @@ xrep_dinode_nlinks(
 /* Fix any conflicting flags that the verifiers complain about. */
 STATIC void
 xrep_dinode_flags(
-	struct xfs_scrub	*sc,
-	struct xfs_dinode	*dip,
-	bool			isrt)
+	struct xrep_inode	*ri,
+	struct xfs_dinode	*dip)
 {
+	struct xfs_scrub	*sc = ri->sc;
 	struct xfs_mount	*mp = sc->mp;
 	uint64_t		flags2 = be64_to_cpu(dip->di_flags2);
 	uint16_t		flags = be16_to_cpu(dip->di_flags);
 	uint16_t		mode = be16_to_cpu(dip->di_mode);
+	bool			isrt = ri->rt_extents > 0;
 
 	trace_xrep_dinode_flags(sc, dip);
 
@@ -577,6 +585,24 @@ xrep_dinode_flags(
 		dip->di_nrext64_pad = 0;
 	else if (dip->di_version >= 3)
 		dip->di_v3_pad = 0;
+	if (!xfs_has_verity(mp) || !S_ISREG(mode))
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+
+	/*
+	 * fs-verity does not work on zoned inodes or on realtime inodes
+	 * with a realtime allocation unit larger than a filesystem block.
+	 * The realtime flag cannot be cleared here because the file's data
+	 * is already stored on the realtime device, so the fsverity flag
+	 * has to go.  Free the orphaned Merkle tree past EOF once the inode
+	 * can be loaded again.
+	 */
+	if (IS_ENABLED(CONFIG_FS_VERITY) &&
+	    (flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
+	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+		if (xfs_has_verity(mp) && S_ISREG(mode))
+			ri->zap_verity = true;
+	}
 
 	if (flags2 & XFS_DIFLAG2_METADATA) {
 		xfs_failaddr_t	fa;
@@ -1621,7 +1647,7 @@ xrep_dinode_core(
 	if (iget_error)
 		goto write;
 	xrep_dinode_nlinks(dip);
-	xrep_dinode_flags(sc, dip, ri->rt_extents > 0);
+	xrep_dinode_flags(ri, dip);
 	xrep_dinode_size(ri, dip);
 	xrep_dinode_extsize_hints(sc, dip);
 	xrep_dinode_zap_forks(ri, dip);
@@ -1659,6 +1685,22 @@ xrep_dinode_core(
 	if (iget_error)
 		return iget_error;
 
+	error = xchk_inode_setup_verity(sc);
+	if (error)
+		return error;
+
+	/*
+	 * If verity activation failed, the descriptor read above may have left
+	 * uptodate post-EOF folios in the page cache.  Drop them before
+	 * xrep_inode_verity frees the Merkle tree, as xchk_prepare_iscrub does
+	 * for the normal setup path.
+	 */
+	if (xchk_inode_verity_broken(sc->ip) || ri->zap_verity) {
+		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
+		truncate_inode_pages(VFS_I(sc->ip)->i_mapping,
+				XFS_ISIZE(sc->ip));
+	}
+
 	error = xchk_trans_alloc(sc, 0);
 	if (error)
 		return error;
@@ -1893,6 +1935,14 @@ xrep_inode_flags(
 	/* DAX only applies to files and dirs. */
 	if (!(S_ISREG(mode) || S_ISDIR(mode)))
 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
+
+	/* DAX and fsverity do not mix. */
+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
+
+	/* APPEND and fsverity do not mix. */
+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		sc->ip->i_diflags &= ~XFS_DIFLAG_APPEND;
 }
 
 /*
@@ -2198,6 +2248,60 @@ xrep_inode_reset_dquots(
 # define xrep_inode_reset_dquots(sc)		(0)
 #endif
 
+/*
+ * Disable fsverity on this file and free the Merkle tree, which XFS stores
+ * in extents beyond EOF.  The stale Merkle tree page cache must have been
+ * dropped before calling this function.
+ */
+STATIC int
+xrep_inode_zap_verity(
+	struct xfs_scrub	*sc)
+{
+	struct inode		*inode = VFS_I(sc->ip);
+	struct xfs_mount	*mp = sc->mp;
+	int			error;
+
+	error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
+			XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)), XFS_MAX_FILEOFF);
+	if (error)
+		return error;
+
+	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+	inode_set_flags(inode, 0, S_VERITY);
+
+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
+	return 0;
+}
+
+/*
+ * If this file was a fsverity file, xchk_prepare_iscrub or xrep_dinode_core
+ * should have activated it.  If it's still not active, then there's something
+ * wrong with the verity descriptor, so turn verity off and free the orphaned
+ * Merkle tree that XFS keeps in extents beyond EOF.  We also free the Merkle
+ * tree if dinode repair had to clear the verity flag.
+ */
+STATIC int
+xrep_inode_verity(
+	struct xfs_scrub	*sc)
+{
+	struct xrep_inode	*ri = sc->buf;
+
+	/*
+	 * If we had to clear the fsverity flag while repairing the ondisk
+	 * inode or we failed to activate the fsverity descriptor, clear the
+	 * fsverity flag and free the orphaned Merkle tree that XFS stores
+	 * past EOF.
+	 */
+	if (!xchk_inode_verity_broken(sc->ip) && !(ri && ri->zap_verity))
+		return 0;
+
+	/*
+	 * The post-EOF verity folios were dropped by xchk_prepare_iscrub or
+	 * xrep_dinode_core before we got here.
+	 */
+	return xrep_inode_zap_verity(sc);
+}
+
 /* Repair an inode's fields. */
 int
 xrep_inode(
@@ -2247,6 +2351,15 @@ xrep_inode(
 			return error;
 	}
 
+	/*
+	 * Disable fsverity if it cannot be activated.  Activation failure
+	 * prohibits the file from being opened, so there cannot be another
+	 * program with an open fd to what it thinks is a verity file.
+	 */
+	error = xrep_inode_verity(sc);
+	if (error)
+		return error;
+
 	/* Reconnect incore unlinked list */
 	error = xrep_inode_unlinked(sc);
 	if (error)
-- 
2.54.0

