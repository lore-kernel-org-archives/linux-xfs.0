Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032317;
	b=zWJ+GQrXGdCFUALIlI1U1C+MltH/tuuS68VartZuqrqUaAfo+TqubekwAKC1jQ2qCVTu
	 Dv9a5s9OcOQ4xO55/CNiSprJYW31el1ZmAkpH0+rqYjQN7L4b+Ygd+GqYTML8XPmXhNCf
	 x5wuXVn3JGOazHN7r8/e7ayTGN1mezPtFvprvHuH+UhR722kevHNq3OMw24OCiqOWPMbj
	 Jzj10WKPAcEZzIPrU9h9o5VOSTR5aMX+TYbhDfcNd/MX2jg2IrHmWNCbauGIRl4NdelvZ
	 6p+vkb4JYqHVPuBNye2RLATD611AnS5Syg8lr6aeQ8eImGlmXNsdZKvogf8+jpUqmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bWrTV7Q7W7J/iKzECu/g8YIYLTawqcssF3o35/eCuSs=;
	b=ekspZdc6x6WhDLMJW3aIDTVK6GK98M9vfpMDWMCCybIEkSsFT8FGdUSIG1VhYl9UoILo
	 3CT1auf7ztjmHzewapzqSMPt9ff9UXcmhVKhVR9xK420GFU28WnAzY82Va8jphep7JGIJ
	 KDmm1empEmdWdEagsi5Kg4aV2mIXv4dFam1Kkwd/yhjKOBtee3JfXwVjzDHcbKkiPiLsu
	 bgZ6LqAHeMTmUSsdTwIB3hCgNtV4bTiXG/GMiU+P9z0KZ7x5r5wr07kToeAxyUpnmg2DY
	 /9OhYEq62oOJBleQzFg0X+6FFmmWPBN42Sdx0NJGR5C4enRGxE2erUFiB+Wb9sLtqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha3zLVgl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D02606A31A;
	Fri, 11 Dec 2026 23:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ha3zLVgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A461F01562;
	Fri, 11 Dec 2026 23:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032317;
	bh=bWrTV7Q7W7J/iKzECu/g8YIYLTawqcssF3o35/eCuSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ha3zLVglXDzK9cm4ggnYRXrxbOmRKUvg8f+R45KYIIiLz3qg1+5Bfp7gKNUxSO+qq
	 P+rx7FJpyom0PzwtMxhi6H2c78RwsT0LDWm/EGzn0F/23T9qCYHCrf9kpAPsCUcNxc
	 G0uFrtG3U2Q56km7tGBC9Jom5X4xHbGgkIX6MB6WCB5Yi+aKhPtOhTezsPSY70hhu8
	 kzsgPVtDBZB0f79qw3L2upzM6dQnlZWOee7sebmahbww6x0CkpyOQQt3lxoi0FZ5gP
	 z12YZxOs1QJ75rbnaLg0uw8ZhQRoY60t/7Si3neuTv1RfpouitwmvcU4I5fc5xxuQw
	 RiKNS18tpkkrQ==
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
Subject: [PATCH v22 24/26] xfs: check and repair the verity inode flag state
Date: Sat, 12 Dec 2026 00:32:30 +0100
Message-ID: <20261211233232.76047-25-aalbersh@kernel.org>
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
 fs/xfs/scrub/common.c       |  87 ++++++++++++++++++++
 fs/xfs/scrub/common.h       |   1 +
 fs/xfs/scrub/inode.c        |  34 ++++++++
 fs/xfs/scrub/inode_repair.c | 157 +++++++++++++++++++++++++++++++++---
 fs/xfs/scrub/scrub.h        |  11 +++
 5 files changed, 277 insertions(+), 13 deletions(-)

diff --git a/fs/xfs/scrub/common.c b/fs/xfs/scrub/common.c
index cbfe5e6f779d..814ef452022b 100644
--- a/fs/xfs/scrub/common.c
+++ b/fs/xfs/scrub/common.c
@@ -38,6 +38,7 @@
 #include "xfs_rtrmap_btree.h"
 #include "xfs_bmap_util.h"
 #include "xfs_rtrefcount_btree.h"
+#include "xfs_health.h"
 #include "scrub/scrub.h"
 #include "scrub/common.h"
 #include "scrub/trace.h"
@@ -45,6 +46,8 @@
 #include "scrub/health.h"
 #include "scrub/tempfile.h"
 
+#include <linux/fsverity.h>
+
 /* Common code for the metadata scrubbers. */
 
 /*
@@ -1765,3 +1768,87 @@ xchk_inode_count_blocks(
 	return xfs_bmap_count_blocks(sc->tp, sc->ip, whichfork, nextents,
 			count);
 }
+
+/*
+ * If this inode has S_VERITY set on it, read the verity info and record in
+ * sc->verity_state whether activation failed and why.
+ *
+ * - ENODATA: the data fork was read successfully, but nothing is mapped past
+ *   EOF
+ * - EFSCORRUPTED: the data fork mappings could not be loaded
+ * - EINVAL, EMSGSIZE, ERANGE, EBADMSG: the descriptor was read and is
+ *   invalid. EBADMSG is also EFSBADCRC for a bad bmbt block checksum, so the
+ *   sickness check below catches that case.
+ * - EFBIG, EOPNOTSUPP, EPERM, ENOKEY, EKEYREJECTED, EKEYEXPIRED,
+ *   EKEYREVOKED, ENOPKG: this kernel cannot handle the file (too large for
+ *   the page size or 32-bit page cache, unsupported block size) or the
+ *   signature policy or keyring rejects it.
+ *
+ * If the data fork is damaged, we cannot tell if the verity metadata is bad,
+ * and we must not disable fsverity because the post-EOF Merkle tree could not
+ * be freed.
+ *
+ * Callers must hold the IOLOCK and must not hold the ILOCK or a transaction.
+ */
+int
+xchk_inode_setup_verity(
+	struct xfs_scrub	*sc)
+{
+	struct inode		*inode = VFS_I(sc->ip);
+	int			error;
+
+	sc->verity_state = XCHK_VERITY_OK;
+
+	if (!S_ISREG(inode->i_mode) || xfs_is_internal_inode(sc->ip))
+		return 0;
+
+	if (!fsverity_active(inode))
+		return 0;
+
+	error = fsverity_ensure_verity_info(inode);
+	switch (error) {
+	case 0:
+		/* fsverity is active */
+		return 0;
+	case -EFSCORRUPTED:
+		sc->verity_state = XCHK_VERITY_BAD_FORK;
+		return 0;
+	case -EFBIG:
+	case -EOPNOTSUPP:
+	case -EPERM:
+	case -ENOKEY:
+	case -EKEYREJECTED:
+	case -EKEYEXPIRED:
+	case -EKEYREVOKED:
+	case -ENOPKG:
+		sc->verity_state = XCHK_VERITY_UNCHECKED;
+		return 0;
+	case -ENODATA:
+	case -EINVAL:
+	case -EMSGSIZE:
+	case -ERANGE:
+	case -EBADMSG:
+		if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
+						   XFS_SICK_INO_BMBTD_ZAPPED)) {
+			sc->verity_state = XCHK_VERITY_BAD_FORK;
+		} else {
+			sc->verity_state = XCHK_VERITY_BAD_DESC;
+
+			/*
+			 * Repair will free the Merkle tree, invalidate them or
+			 * they would sit over a hole.
+			 * Scrub teardown releases the MMAPLOCK.
+			 */
+			if (xchk_could_repair(sc)) {
+				xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
+				truncate_inode_pages(inode->i_mapping,
+						     XFS_ISIZE(sc->ip));
+			}
+		}
+		return 0;
+	default:
+		/* runtime errors */
+		return error;
+	}
+	return 0;
+}
diff --git a/fs/xfs/scrub/common.h b/fs/xfs/scrub/common.h
index 181028f0c655..3507073e44f3 100644
--- a/fs/xfs/scrub/common.h
+++ b/fs/xfs/scrub/common.h
@@ -261,6 +261,7 @@ int xchk_inode_is_allocated(struct xfs_scrub *sc, xfs_agino_t agino,
 		bool *inuse);
 int xchk_inode_count_blocks(struct xfs_scrub *sc, int whichfork,
 		xfs_extnum_t *nextents, xfs_filblks_t *count);
+int xchk_inode_setup_verity(struct xfs_scrub *sc);
 
 bool xchk_inode_is_dirtree_root(const struct xfs_inode *ip);
 bool xchk_inode_is_sb_rooted(const struct xfs_inode *ip);
diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
index bb8d2bc008e0..ebbe11d67c29 100644
--- a/fs/xfs/scrub/inode.c
+++ b/fs/xfs/scrub/inode.c
@@ -36,6 +36,10 @@ xchk_prepare_iscrub(
 
 	xchk_ilock(sc, XFS_IOLOCK_EXCL);
 
+	error = xchk_inode_setup_verity(sc);
+	if (error)
+		return error;
+
 	error = xchk_trans_alloc(sc, 0);
 	if (error)
 		return error;
@@ -101,6 +105,8 @@ xchk_setup_inode(
 	if (xchk_need_intent_drain(sc))
 		xchk_fsgates_enable(sc, XCHK_FSGATES_DRAIN);
 
+	sc->verity_state = XCHK_VERITY_OK;
+
 	/* We want to scan the opened inode, so lock it and exit. */
 	if (sc->sm->sm_ino == 0 || sc->sm->sm_ino == I_INO(ip_in)) {
 		error = xchk_install_live_inode(sc, ip_in);
@@ -388,6 +394,28 @@ xchk_inode_flags2(
 	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
 		goto bad;
 
+	/* no verity iflag without the filesystem feature or on non-files */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
+		goto bad;
+
+	/* no verity iflag on metadata inodes */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && xfs_is_internal_inode(sc->ip))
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
@@ -833,6 +861,12 @@ xchk_inode(
 	if (S_ISREG(VFS_I(sc->ip)->i_mode))
 		xchk_inode_check_reflink_iflag(sc, I_INO(sc->ip));
 
+	if (sc->verity_state == XCHK_VERITY_BAD_DESC)
+		xchk_ino_set_corrupt(sc, sc->sm->sm_ino);
+
+	if (sc->verity_state == XCHK_VERITY_UNCHECKED)
+		xchk_ino_set_warning(sc, sc->sm->sm_ino);
+
 	xchk_inode_check_unlinked(sc);
 
 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index a9ccf763c059..88340f9da9a2 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -90,6 +90,11 @@
  *   fork data is inconsistent.  It is necessary to run the bmapbtd or bmapbta
  *   repair functions to recover the space mapping.
  *
+ * - fsverity is disabled and the Merkle tree is freed if the verity metadata
+ *   cannot be activated.  If the data fork is damaged, fsverity is left
+ *   enabled so that the bmapbtd repair reattaches the post-EOF Merkle tree to
+ *   a verity file; the verity metadata is checked again afterwards.
+ *
  * - ACLs will not be recovered if the attr fork is zapped or the extended
  *   attribute structure itself requires salvaging.
  *
@@ -136,6 +141,13 @@ struct xrep_inode {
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
@@ -542,14 +554,15 @@ xrep_dinode_nlinks(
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
 
@@ -589,6 +602,22 @@ xrep_dinode_flags(
 		}
 	}
 
+	if (!xfs_has_verity(mp) || !S_ISREG(mode) ||
+	    (flags2 & XFS_DIFLAG2_METADATA) ||
+	    xfs_is_sb_inum(mp, sc->sm->sm_ino))
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+
+	/*
+	 * The realtime flag cannot be cleared here because the file's data
+	 * is already stored on the realtime device, so the fsverity flag
+	 * has to go.
+	 */
+	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
+	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
+		flags2 &= ~XFS_DIFLAG2_VERITY;
+		ri->zap_verity = true;
+	}
+
 	dip->di_flags = cpu_to_be16(flags);
 	dip->di_flags2 = cpu_to_be64(flags2);
 }
@@ -665,6 +694,17 @@ xrep_dinode_size(
 	case S_IFREG:
 		/* Regular files can't be larger than 2^63-1 bytes. */
 		dip->di_size = cpu_to_be64(size & ~(1ULL << 63));
+
+		/*
+		 * A verity inode with an impossible size cannot have valid
+		 * metadata.  Clear the flag so that iget can succeed, and let
+		 * xrep_inode_verity free the orphaned metadata.
+		 */
+		if ((be64_to_cpu(dip->di_flags2) & XFS_DIFLAG2_VERITY) &&
+		    be64_to_cpu(dip->di_size) > XFS_FSVERITY_MAX_DI_SIZE) {
+			dip->di_flags2 &= cpu_to_be64(~XFS_DIFLAG2_VERITY);
+			ri->zap_verity = true;
+		}
 		break;
 	case S_IFLNK:
 		/*
@@ -1621,7 +1661,7 @@ xrep_dinode_core(
 	if (iget_error)
 		goto write;
 	xrep_dinode_nlinks(dip);
-	xrep_dinode_flags(sc, dip, ri->rt_extents > 0);
+	xrep_dinode_flags(ri, dip);
 	xrep_dinode_size(ri, dip);
 	xrep_dinode_extsize_hints(sc, dip);
 	xrep_dinode_zap_forks(ri, dip);
@@ -1659,17 +1699,22 @@ xrep_dinode_core(
 	if (iget_error)
 		return iget_error;
 
-	error = xchk_trans_alloc(sc, 0);
-	if (error)
-		return error;
-
-	error = xrep_ino_dqattach(sc);
-	if (error)
-		return error;
-
-	xchk_ilock(sc, XFS_ILOCK_EXCL);
 	if (ri->ino_sick_mask)
 		xfs_inode_mark_sick(sc->ip, ri->ino_sick_mask);
+
+	error = xchk_inode_setup_verity(sc);
+	if (error)
+		return error;
+
+	error = xchk_trans_alloc(sc, 0);
+	if (error)
+		return error;
+
+	error = xrep_ino_dqattach(sc);
+	if (error)
+		return error;
+
+	xchk_ilock(sc, XFS_ILOCK_EXCL);
 	return 0;
 }
 
@@ -1890,9 +1935,26 @@ xrep_inode_flags(
 	if (!xfs_has_reflink(sc->mp) || !S_ISREG(mode))
 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_REFLINK;
 
+	/*
+	 * fsverity only applies to regular user files; these inodes should not
+	 * have a Merkle tree
+	 */
+	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
+	}
+
 	/* DAX only applies to files and dirs. */
 	if (!(S_ISREG(mode) || S_ISDIR(mode)))
 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
+
+	/*
+	 * DAX and fsverity do not mix.  Verity flags with bad verity metadata
+	 * were already cleared by xrep_inode_verity, so any remaining verity
+	 * flag is either valid or waiting for the data fork to be repaired.
+	 */
+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
 }
 
 /*
@@ -2198,6 +2260,71 @@ xrep_inode_reset_dquots(
 # define xrep_inode_reset_dquots(sc)		(0)
 #endif
 
+STATIC int
+xrep_inode_clear_verity(
+	struct xfs_scrub	*sc)
+{
+	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+	inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
+
+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
+	return xrep_roll_trans(sc);
+}
+
+STATIC int
+xrep_inode_zap_verity(
+	struct xfs_scrub	*sc)
+{
+	struct xfs_mount	*mp = sc->mp;
+	int			error;
+
+	if (S_ISREG(VFS_I(sc->ip)->i_mode) && !xfs_is_internal_inode(sc->ip)) {
+		error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
+				XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)),
+				XFS_MAX_FILEOFF);
+		if (error)
+			return error;
+	}
+
+	return xrep_inode_clear_verity(sc);
+}
+
+static inline bool
+xrep_inode_can_unmap_verity(
+	struct xfs_scrub	*sc,
+	struct xrep_inode	*ri)
+{
+	if (xfs_inode_has_bigrtalloc(sc->ip))
+		return false;
+	if (ri->ino_sick_mask & XFS_SICK_INO_BMBTD_ZAPPED)
+		return false;
+	if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
+					   XFS_SICK_INO_BMBTD_ZAPPED))
+		return false;
+	return xfs_iread_extents(sc->tp, sc->ip, XFS_DATA_FORK) == 0;
+}
+
+STATIC int
+xrep_inode_verity(
+	struct xfs_scrub	*sc)
+{
+	struct xrep_inode	*ri = sc->buf;
+
+	/* xchk_inode_setup_verity dropped the Merkle trees in page cache */
+	if (sc->verity_state == XCHK_VERITY_BAD_DESC)
+		return xrep_inode_zap_verity(sc);
+
+	if (ri && ri->zap_verity) {
+		if (!xrep_inode_can_unmap_verity(sc, ri)) {
+			xfs_inode_set_eofblocks_tag(sc->ip);
+			return xrep_inode_clear_verity(sc);
+		}
+		return xrep_inode_zap_verity(sc);
+	}
+
+	return 0;
+}
+
 /* Repair an inode's fields. */
 int
 xrep_inode(
@@ -2232,6 +2359,10 @@ xrep_inode(
 
 	xfs_trans_ijoin(sc->tp, sc->ip, 0);
 
+	error = xrep_inode_verity(sc);
+	if (error)
+		return error;
+
 	/* If we found corruption of any kind, try to fix it. */
 	if ((sc->sm->sm_flags & XFS_SCRUB_OFLAG_CORRUPT) ||
 	    (sc->sm->sm_flags & XFS_SCRUB_OFLAG_XCORRUPT)) {
diff --git a/fs/xfs/scrub/scrub.h b/fs/xfs/scrub/scrub.h
index b093945f3631..8b809aed82fe 100644
--- a/fs/xfs/scrub/scrub.h
+++ b/fs/xfs/scrub/scrub.h
@@ -132,6 +132,14 @@ struct xchk_rt {
 	struct xfs_btree_cur	*refc_cur;
 };
 
+/* fsverity state on inode */
+enum xchk_verity_state {
+	XCHK_VERITY_OK = 0,	/* not a verity file, or activation worked */
+	XCHK_VERITY_BAD_DESC,	/* verity metadata is bad or missing */
+	XCHK_VERITY_BAD_FORK,	/* data fork is damaged, can't judge verity */
+	XCHK_VERITY_UNCHECKED,	/* this kernel can't validate verity metadata */
+};
+
 struct xfs_scrub {
 	/* General scrub state. */
 	struct xfs_mount		*mp;
@@ -194,6 +202,9 @@ struct xfs_scrub {
 	 */
 	unsigned int			healthy_mask;
 
+	/* fsverity activation state of the inode being scrubbed. */
+	enum xchk_verity_state		verity_state;
+
 	/* next time we want to cond_resched() */
 	struct xchk_relax		relax;
 
-- 
2.54.0

