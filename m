Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875290;
	b=dV5BZWoubumSFqV0mrDAMORGcqgYXq74AYYe2nQBn11wBjfjxnadq2+PnQIPwXHzbZt2
	 mIKb2Q1Cn6qGTSG7/OlgjIO2pBrw2C3krjmiCv+fPYlz8L7QFuva8PefpUN6IvqWnVh/q
	 UjR/Z3PY4EyZhgn05lIjoJpPsrcmnC+RV9f4cLHGcj1p6mUa2TPvTreV2iQDShNQBFyLp
	 9F9OWqRrWrlMB3ARGaH8tx0ZM1ynIBW3mdc0uVNqWFCT4BDhbC37p2gISxAdneCYJ+WST
	 9kcp1G3YPxXjhKqVA4vOBwuQhTXNtZzSL+gx0co2jpzoMjGE4r3W/zsxB8LqdlhAjdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G5qHm71Sm4t2DLPRny1BjGHiWGfWB8aWDCvAcnhOU50=;
	b=WDskUg61brG4UFwW2JNsfB14+He4RbBshXIagiBoSGioHI8pNhNNc7s2JGdojkL2fI95
	 zWmFnMVaqAmeE4R66tMiu/5Cq4/kxb+Q0dd6JlLOhOBIrEOgwBgMQQEJWYq6JYjkssQnB
	 XJUPDNvrvJuspq7xTMscT1vhcBHFTe6VEKjWoibcvAY0Adv6UilHMPO+9eMmeK6aFAYFI
	 XqlxMitSj/KeQPJCP3qRNAGEhH0iP42BRuzZJe65X6/S50vNoPzdFx+gWFVIy6bsm2LWO
	 R31fuBWFH9OSQ73yNcBvg8CWU1eNHq/ZcPTDmi3eC/59xkh4HoAoc5g3+6Cj6dgVFGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyBULLY2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7D660D4CDF;
	Mon, 21 Dec 2026 17:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyBULLY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CCDA1F000D9;
	Mon, 21 Dec 2026 17:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875290;
	bh=G5qHm71Sm4t2DLPRny1BjGHiWGfWB8aWDCvAcnhOU50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hyBULLY2kQVtZhGgkAVl2xfrd7ENcHf6GZPkGlSICee3bDpjyUmwXhMDeZrw1QCd2
	 vvvvSgkUzAyj5he5I1AR9xnX/jJBo5nB2s7jj7E8L9rn3gK8emuOtE7kc71wvQ5e3k
	 2RUIdddyHnWrZqJLwt3v0wzZb36kGKd7I2ZtSj0mtYNNel7ey6EcbroOf4uNZdmD2A
	 SIREK0+048p0fOf4tfqhMbmNl3sT1ruxM0MAM3MQdG3UKDd0WpxEzIDa9i++InG3H0
	 waGOwCt57NqsGLsjCfZ7OPxBoKZVn1BuDYIU+34TtjpZFWIZ3xmC0YHxH3dOc6FIFD
	 NTLL31ApSCxRg==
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
Subject: [PATCH v23 24/27] xfs: scrub fsverity metadata
Date: Mon, 21 Dec 2026 18:46:42 +0100
Message-ID: <20261221174645.47242-25-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

Introduce fsverity scrub type. The scrubber check fsverity metadata on
an inode by trying to get fsverity descriptor.

We can not always check the descriptor, if data fork is damaged, we mark
inode as fsverity-unchecked. The other case is if kernel don't have
fsverity compiled. Also, runtime errors returned by core fsverity are
also lead to unchecked state (signature policy, missing key etc.). The
fsverity-unchecked scrubbing state just prints warning to the user.

The following patch introduces fsverity repair machinery which will
remove fsverity past EOF metadate and indicate this health state with
XFS_SICK_INO_FSVERITY_ZAPPED.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/Makefile            |   1 +
 fs/xfs/libxfs/xfs_fs.h     |   4 +-
 fs/xfs/libxfs/xfs_health.h |   8 +-
 fs/xfs/scrub/common.h      |   1 +
 fs/xfs/scrub/fsverity.c    | 232 +++++++++++++++++++++++++++++++++++++
 fs/xfs/scrub/fsverity.h    |  22 ++++
 fs/xfs/scrub/health.c      |   1 +
 fs/xfs/scrub/scrub.c       |   7 ++
 fs/xfs/scrub/scrub.h       |   1 +
 fs/xfs/scrub/stats.c       |   1 +
 fs/xfs/scrub/trace.h       |   4 +-
 fs/xfs/xfs_health.c        |   2 +
 12 files changed, 280 insertions(+), 4 deletions(-)
 create mode 100644 fs/xfs/scrub/fsverity.c
 create mode 100644 fs/xfs/scrub/fsverity.h

diff --git a/fs/xfs/Makefile b/fs/xfs/Makefile
index dd712c521862..2dcc8043fd30 100644
--- a/fs/xfs/Makefile
+++ b/fs/xfs/Makefile
@@ -181,6 +181,7 @@ xfs-y				+= $(addprefix scrub/, \
 				   dir.o \
 				   dirtree.o \
 				   fscounters.o \
+				   fsverity.o \
 				   health.o \
 				   ialloc.o \
 				   inode.o \
diff --git a/fs/xfs/libxfs/xfs_fs.h b/fs/xfs/libxfs/xfs_fs.h
index c80133784419..6a618ab1182b 100644
--- a/fs/xfs/libxfs/xfs_fs.h
+++ b/fs/xfs/libxfs/xfs_fs.h
@@ -422,6 +422,7 @@ struct xfs_bulkstat {
 #define XFS_BS_SICK_SYMLINK	(1 << 6)  /* symbolic link remote target */
 #define XFS_BS_SICK_PARENT	(1 << 7)  /* parent pointers */
 #define XFS_BS_SICK_DIRTREE	(1 << 8)  /* directory tree structure */
+#define XFS_BS_SICK_FSVERITY	(1 << 9)  /* fsverity metadata */
 
 /*
  * Project quota id helpers (previously projid was 16bit only
@@ -743,9 +744,10 @@ struct xfs_scrub_metadata {
 #define XFS_SCRUB_TYPE_RGSUPER	30	/* realtime superblock */
 #define XFS_SCRUB_TYPE_RTRMAPBT	31	/* rtgroup reverse mapping btree */
 #define XFS_SCRUB_TYPE_RTREFCBT	32	/* realtime reference count btree */
+#define XFS_SCRUB_TYPE_FSVERITY	33	/* fsverity metadata */
 
 /* Number of scrub subcommands. */
-#define XFS_SCRUB_TYPE_NR	33
+#define XFS_SCRUB_TYPE_NR	34
 
 /*
  * This special type code only applies to the vectored scrub implementation.
diff --git a/fs/xfs/libxfs/xfs_health.h b/fs/xfs/libxfs/xfs_health.h
index 1d45cf5789e8..179e24f5bcde 100644
--- a/fs/xfs/libxfs/xfs_health.h
+++ b/fs/xfs/libxfs/xfs_health.h
@@ -104,6 +104,8 @@ struct xfs_rtgroup;
 /* Don't propagate sick status to ag health summary during inactivation */
 #define XFS_SICK_INO_FORGET	(1 << 12)
 #define XFS_SICK_INO_DIRTREE	(1 << 13)  /* directory tree structure */
+#define XFS_SICK_INO_FSVERITY	(1 << 14)  /* fsverity metadata */
+#define XFS_SICK_INO_FSVERITY_ZAPPED	(1 << 15) /* fsverity metadata erased */
 
 /* Primary evidence of health problems in a given group. */
 #define XFS_SICK_FS_PRIMARY	(XFS_SICK_FS_COUNTERS | \
@@ -140,12 +142,14 @@ struct xfs_rtgroup;
 				 XFS_SICK_INO_XATTR | \
 				 XFS_SICK_INO_SYMLINK | \
 				 XFS_SICK_INO_PARENT | \
-				 XFS_SICK_INO_DIRTREE)
+				 XFS_SICK_INO_DIRTREE | \
+				 XFS_SICK_INO_FSVERITY)
 
 #define XFS_SICK_INO_ZAPPED	(XFS_SICK_INO_BMBTD_ZAPPED | \
 				 XFS_SICK_INO_BMBTA_ZAPPED | \
 				 XFS_SICK_INO_DIR_ZAPPED | \
-				 XFS_SICK_INO_SYMLINK_ZAPPED)
+				 XFS_SICK_INO_SYMLINK_ZAPPED | \
+				 XFS_SICK_INO_FSVERITY_ZAPPED)
 
 /* Secondary state related to (but not primary evidence of) health problems. */
 #define XFS_SICK_FS_SECONDARY	(0)
diff --git a/fs/xfs/scrub/common.h b/fs/xfs/scrub/common.h
index 181028f0c655..4cb515c87f98 100644
--- a/fs/xfs/scrub/common.h
+++ b/fs/xfs/scrub/common.h
@@ -80,6 +80,7 @@ int xchk_setup_symlink(struct xfs_scrub *sc);
 int xchk_setup_parent(struct xfs_scrub *sc);
 int xchk_setup_dirtree(struct xfs_scrub *sc);
 int xchk_setup_metapath(struct xfs_scrub *sc);
+int xchk_setup_fsverity(struct xfs_scrub *sc);
 #ifdef CONFIG_XFS_RT
 int xchk_setup_rtbitmap(struct xfs_scrub *sc);
 int xchk_setup_rtsummary(struct xfs_scrub *sc);
diff --git a/fs/xfs/scrub/fsverity.c b/fs/xfs/scrub/fsverity.c
new file mode 100644
index 000000000000..7000ea4619b6
--- /dev/null
+++ b/fs/xfs/scrub/fsverity.c
@@ -0,0 +1,232 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#include "xfs_platform.h"
+#include "xfs_fs.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_trans_resv.h"
+#include "xfs_trans_space.h"
+#include "xfs_mount.h"
+#include "xfs_log_format.h"
+#include "xfs_trans.h"
+#include "xfs_inode.h"
+#include "xfs_bmap_btree.h"
+#include "xfs_health.h"
+#include "scrub/scrub.h"
+#include "scrub/common.h"
+#include "scrub/fsverity.h"
+#include "scrub/health.h"
+#include "scrub/repair.h"
+
+#include <linux/fsverity.h>
+
+/*
+ * If the inode has the ondisk verity flag set on it, read the verity info and
+ * record in the scrub buffer whether activation failed and why.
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
+ * be freed.  Repair drops the page cache for those blocks before it frees
+ * them.
+ *
+ * Callers must hold the IOLOCK and must not hold the ILOCK or a transaction.
+ */
+static int
+xchk_fsverity_activate(
+	struct xfs_scrub	*sc)
+{
+	struct xchk_fsverity	*fsv = sc->buf;
+	struct inode		*inode = VFS_I(sc->ip);
+	int			error;
+
+	fsv->state = XCHK_VERITY_OK;
+
+	/*
+	 * Use the ondisk flag instead of IS_VERITY() because repair clears the
+	 * ondisk flag but leaves S_VERITY set until the inode is evicted.
+	 */
+	if (!(sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY))
+		return 0;
+
+	/*
+	 * Kernels built without fs-verity can only mount verity filesystems
+	 * readonly and cannot validate the verity metadata.
+	 */
+	if (!IS_ENABLED(CONFIG_FS_VERITY)) {
+		fsv->state = XCHK_VERITY_UNCHECKED;
+		return 0;
+	}
+
+	error = fsverity_ensure_verity_info(inode);
+	switch (error) {
+	case 0:
+		/* fsverity is active */
+		return 0;
+	case -EFSCORRUPTED:
+		fsv->state = XCHK_VERITY_BAD_FORK;
+		return 0;
+	case -EFBIG:
+	case -EOPNOTSUPP:
+	case -EPERM:
+	case -ENOKEY:
+	case -EKEYREJECTED:
+	case -EKEYEXPIRED:
+	case -EKEYREVOKED:
+	case -ENOPKG:
+		fsv->state = XCHK_VERITY_UNCHECKED;
+		return 0;
+	case -ENODATA:
+	case -EINVAL:
+	case -EMSGSIZE:
+	case -ERANGE:
+	case -EBADMSG:
+		if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
+						   XFS_SICK_INO_BMBTD_ZAPPED)) {
+			fsv->state = XCHK_VERITY_BAD_FORK;
+		} else {
+			fsv->state = XCHK_VERITY_BAD_DESC;
+		}
+		return 0;
+	default:
+		/* runtime errors */
+		return error;
+	}
+}
+
+/* Set us up to scrub fsverity metadata. */
+int
+xchk_setup_fsverity(
+	struct xfs_scrub	*sc)
+{
+	unsigned int		resblks = 0;
+	int			error;
+
+	error = xchk_iget_for_scrubbing(sc);
+	if (error)
+		return error;
+
+	/* The dinode verifier only allows verity on regular user files. */
+	if (!S_ISREG(VFS_I(sc->ip)->i_mode) || xfs_is_internal_inode(sc->ip))
+		return -ENOENT;
+
+	sc->buf = kzalloc_obj(struct xchk_fsverity, XCHK_GFP_FLAGS);
+	if (!sc->buf)
+		return -ENOMEM;
+
+	xchk_ilock(sc, XFS_IOLOCK_EXCL);
+
+	error = xchk_fsverity_activate(sc);
+	if (error)
+		return error;
+
+	/*
+	 * Unmapping the Merkle tree can split the tail written realtime
+	 * extent and convert the part beyond EOF to unwritten, which can grow
+	 * the bmbt.  Reserve blocks for that split, like xfs_setattr_size()
+	 * does for truncate.  xchk_trans_alloc() ignores this unless we are
+	 * repairing.
+	 */
+	if (xfs_inode_has_bigrtalloc(sc->ip))
+		resblks = XFS_DIOSTRAT_SPACE_RES(sc->mp, 0);
+
+	error = xchk_trans_alloc(sc, resblks);
+	if (error)
+		return error;
+
+	error = xchk_ino_dqattach(sc);
+	if (error)
+		return error;
+
+	xchk_ilock(sc, XFS_ILOCK_EXCL);
+	return 0;
+}
+
+/* fsverity metadata. */
+int
+xchk_fsverity(
+	struct xfs_scrub	*sc)
+{
+	struct xchk_fsverity	*fsv = sc->buf;
+
+	switch (fsv->state) {
+	case XCHK_VERITY_BAD_DESC:
+		xchk_ino_set_corrupt(sc, I_INO(sc->ip));
+		return 0;
+	case XCHK_VERITY_BAD_FORK:
+		/*
+		 * The data fork is damaged, so we cannot judge the verity
+		 * metadata.  Leave the health state alone; userspace has to
+		 * check this file again after the data fork is repaired.
+		 */
+		sc->sm->sm_flags |= XFS_SCRUB_OFLAG_XFAIL;
+		xchk_set_incomplete(sc);
+		return 0;
+	case XCHK_VERITY_UNCHECKED:
+		/*
+		 * This kernel cannot validate the verity metadata, so it must
+		 * not be recorded as healthy.
+		 */
+		xchk_ino_set_warning(sc, I_INO(sc->ip));
+		xchk_set_incomplete(sc);
+		return 0;
+	case XCHK_VERITY_OK:
+		break;
+	}
+
+	/*
+	 * Verity and DAX don't mix. Only clear DAX after we have
+	 * successfully activated verity, otherwise DAX wins
+	 */
+	if (fsv->state == XCHK_VERITY_OK &&
+	    (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY) &&
+	    (sc->ip->i_diflags2 & XFS_DIFLAG2_DAX)) {
+		fsv->clear_dax = true;
+		xchk_ino_set_corrupt(sc, I_INO(sc->ip));
+		return 0;
+	}
+
+	/*
+	 * If inode repair cleared the verity flag, the Merkle
+	 * tree and descriptor may still be mapped past EOF.
+	 */
+	if (!(sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)) {
+		if (xchk_file_looks_zapped(sc, XFS_SICK_INO_FSVERITY_ZAPPED)) {
+			if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
+						   XFS_SICK_INO_BMBTD_ZAPPED) ||
+			    xfs_iread_extents(sc->tp, sc->ip, XFS_DATA_FORK)) {
+				/*
+				 * We cannot find the orphaned metadata until
+				 * the data fork is repaired.
+				 */
+				sc->sm->sm_flags |= XFS_SCRUB_OFLAG_XFAIL;
+				xchk_set_incomplete(sc);
+				return 0;
+			}
+			xchk_ino_set_corrupt(sc, I_INO(sc->ip));
+			return 0;
+		}
+
+		/*
+		 * There is no fsverity metadata to check, so tell userspace
+		 * that this file has nothing to scrub.
+		 */
+		return -ENOENT;
+	}
+
+	/* There is no orphaned fsverity metadata left to remove. */
+	xchk_mark_healthy_if_clean(sc, XFS_SICK_INO_FSVERITY_ZAPPED);
+	return 0;
+}
diff --git a/fs/xfs/scrub/fsverity.h b/fs/xfs/scrub/fsverity.h
new file mode 100644
index 000000000000..aa7dffc5375e
--- /dev/null
+++ b/fs/xfs/scrub/fsverity.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * Copyright (C) 2026 Red Hat, Inc.
+ */
+#ifndef __XFS_SCRUB_FSVERITY_H__
+#define __XFS_SCRUB_FSVERITY_H__
+
+/* fsverity state on inode */
+enum xchk_verity_state {
+	XCHK_VERITY_OK,		/* not a verity file, or activation worked */
+	XCHK_VERITY_BAD_DESC,	/* verity metadata is bad or missing */
+	XCHK_VERITY_BAD_FORK,	/* data fork is damaged, can't judge verity */
+	XCHK_VERITY_UNCHECKED,	/* this kernel can't validate verity metadata */
+};
+
+/* fsverity activation state shared between the scrub and repair functions. */
+struct xchk_fsverity {
+	enum xchk_verity_state	state;
+	bool			clear_dax;
+};
+
+#endif /* __XFS_SCRUB_FSVERITY_H__ */
diff --git a/fs/xfs/scrub/health.c b/fs/xfs/scrub/health.c
index 487ecc5f9f3c..4d6a344ad3bb 100644
--- a/fs/xfs/scrub/health.c
+++ b/fs/xfs/scrub/health.c
@@ -116,6 +116,7 @@ static const struct xchk_health_map type_to_health_flag[XFS_SCRUB_TYPE_NR] = {
 	[XFS_SCRUB_TYPE_RGSUPER]	= { XHG_RTGROUP, XFS_SICK_RG_SUPER },
 	[XFS_SCRUB_TYPE_RTRMAPBT]	= { XHG_RTGROUP, XFS_SICK_RG_RMAPBT },
 	[XFS_SCRUB_TYPE_RTREFCBT]	= { XHG_RTGROUP, XFS_SICK_RG_REFCNTBT },
+	[XFS_SCRUB_TYPE_FSVERITY]	= { XHG_INO, XFS_SICK_INO_FSVERITY },
 };
 
 /* Return the health status mask for this scrub type. */
diff --git a/fs/xfs/scrub/scrub.c b/fs/xfs/scrub/scrub.c
index 4a2d9bdc087b..51f0d9700f9b 100644
--- a/fs/xfs/scrub/scrub.c
+++ b/fs/xfs/scrub/scrub.c
@@ -488,6 +488,13 @@ static const struct xchk_meta_ops meta_scrub_ops[] = {
 		.has	= xfs_has_rtreflink,
 		.repair	= xrep_rtrefcountbt,
 	},
+	[XFS_SCRUB_TYPE_FSVERITY] = {	/* fsverity metadata */
+		.type	= ST_INODE,
+		.setup	= xchk_setup_fsverity,
+		.scrub	= xchk_fsverity,
+		.has	= xfs_has_verity,
+		.repair	= xrep_notsupported,
+	},
 };
 
 static int
diff --git a/fs/xfs/scrub/scrub.h b/fs/xfs/scrub/scrub.h
index b093945f3631..a74a63f1e0ff 100644
--- a/fs/xfs/scrub/scrub.h
+++ b/fs/xfs/scrub/scrub.h
@@ -279,6 +279,7 @@ int xchk_symlink(struct xfs_scrub *sc);
 int xchk_parent(struct xfs_scrub *sc);
 int xchk_dirtree(struct xfs_scrub *sc);
 int xchk_metapath(struct xfs_scrub *sc);
+int xchk_fsverity(struct xfs_scrub *sc);
 #ifdef CONFIG_XFS_RT
 int xchk_rtbitmap(struct xfs_scrub *sc);
 int xchk_rtsummary(struct xfs_scrub *sc);
diff --git a/fs/xfs/scrub/stats.c b/fs/xfs/scrub/stats.c
index dfdac4e7b4ad..d8c0e04b3dca 100644
--- a/fs/xfs/scrub/stats.c
+++ b/fs/xfs/scrub/stats.c
@@ -85,6 +85,7 @@ static const char *name_map[XFS_SCRUB_TYPE_NR] = {
 	[XFS_SCRUB_TYPE_RGSUPER]	= "rgsuper",
 	[XFS_SCRUB_TYPE_RTRMAPBT]	= "rtrmapbt",
 	[XFS_SCRUB_TYPE_RTREFCBT]	= "rtrefcountbt",
+	[XFS_SCRUB_TYPE_FSVERITY]	= "fsverity",
 	[XFS_SCRUB_TYPE_HEALTHY]	= "healthy",
 };
 
diff --git a/fs/xfs/scrub/trace.h b/fs/xfs/scrub/trace.h
index 6b14b149b600..2ceebb7cce10 100644
--- a/fs/xfs/scrub/trace.h
+++ b/fs/xfs/scrub/trace.h
@@ -78,6 +78,7 @@ TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_METAPATH);
 TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RGSUPER);
 TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTRMAPBT);
 TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTREFCBT);
+TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_FSVERITY);
 
 #define XFS_SCRUB_TYPE_STRINGS \
 	{ XFS_SCRUB_TYPE_PROBE,		"probe" }, \
@@ -113,7 +114,8 @@ TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTREFCBT);
 	{ XFS_SCRUB_TYPE_METAPATH,	"metapath" }, \
 	{ XFS_SCRUB_TYPE_RGSUPER,	"rgsuper" }, \
 	{ XFS_SCRUB_TYPE_RTRMAPBT,	"rtrmapbt" }, \
-	{ XFS_SCRUB_TYPE_RTREFCBT,	"rtrefcountbt" }
+	{ XFS_SCRUB_TYPE_RTREFCBT,	"rtrefcountbt" }, \
+	{ XFS_SCRUB_TYPE_FSVERITY,	"fsverity" }
 
 #define XFS_SCRUB_FLAG_STRINGS \
 	{ XFS_SCRUB_IFLAG_REPAIR,		"repair" }, \
diff --git a/fs/xfs/xfs_health.c b/fs/xfs/xfs_health.c
index 239b843e83d4..5127fdf8d354 100644
--- a/fs/xfs/xfs_health.c
+++ b/fs/xfs/xfs_health.c
@@ -625,6 +625,8 @@ static const struct ioctl_sick_map ino_map[] = {
 	{ XFS_SICK_INO_DIR_ZAPPED,	XFS_BS_SICK_DIR },
 	{ XFS_SICK_INO_SYMLINK_ZAPPED,	XFS_BS_SICK_SYMLINK },
 	{ XFS_SICK_INO_DIRTREE,	XFS_BS_SICK_DIRTREE },
+	{ XFS_SICK_INO_FSVERITY,	XFS_BS_SICK_FSVERITY },
+	{ XFS_SICK_INO_FSVERITY_ZAPPED,	XFS_BS_SICK_FSVERITY },
 };
 
 /* Fill out bulkstat health info. */
-- 
2.54.0

