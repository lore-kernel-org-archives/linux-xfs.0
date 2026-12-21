Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875297;
	b=fjxbpW2Q9CdClz8J0rRKIKZkgMQ/O0tqWBDxFBowTIJ/YWpPQSA3S6Tw+w56IdfsGF+C
	 REroeqlEwESuWOqwSDQMcv/89LMcaPEzsd6ZvYH/w6wfxCKCbWKp7g5iv6XJ1nCv+c7sr
	 6kLFS/xiOK4xzRgG6weIFCFkgs2An6aooBWABEO9afWf5WMH0zOVg5qq5Syx1hdVAgoaZ
	 /GRzhtAE2d7SynGrLZb9vBkKRV1peye3qAWt1RtON6ZcRX5f7NA2CuxoVqHTFDShG6MAS
	 6FrlnRWmMNqOSjXcEPvNs/X2OlLv/1LjKofDrqVZqgm5+ggvWYVGTjN9Q7gyqg77cmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mXOGRRwg2krRW/cVNU9B4EGRN8FBTTmi5XFpiFB7te8=;
	b=I0toOjKJ3RU/DN2gIhRPdvwNPvsTwLKxx7oZ1YmhVDp0XyUXH7aq28uTvSv8vGoAfVZf
	 GekDkx9//i6anydvENGkqONvA6lnfcgMWTIusvqWC4t3xYtOuqg/LFzsPx8ummimtdPZr
	 dAbKUKIsLrquf49PCduLzm2T1OS2X4oCSfBjQP/dU9r9q2CkTk4ud5JvhLVmsXxr3I34a
	 OVisJiUcnn30QWSaKDHSXGDVahjpLMdSQKikyvfZaQbwaPCu/ZMj6WMPBhy2nKnbmfg1K
	 WGbKefnunoe/FBXRq8BxTkqeJA/GGuVsKASjCiAJvIdKX4gntj4/Nc+duJ6DhTBQ+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uv5HTtmc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AAA6074F93;
	Mon, 21 Dec 2026 17:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uv5HTtmc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17331F000D9;
	Mon, 21 Dec 2026 17:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875296;
	bh=mXOGRRwg2krRW/cVNU9B4EGRN8FBTTmi5XFpiFB7te8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uv5HTtmcYAjFCmG+GWBV8t46jE/c2IbTGiUtlYkYEJIwEeQt0T4MeBRp+lZwaibJo
	 e9G6OSkuZGW4b8VdKB5o1pjEyV6Tt7mJUTkpQYHkI6nftoT+HuGnOurjQv5vV6Hmd+
	 i1gsTkKnT29zd1wmRCmXc2J4VMhke529vAZA168uK9STgoYxBWv6DICgJU+C66XTdg
	 r86DFCWVBJatmZavD9eWfz9zImdhPTngeNQipGATFkhH2ve6ijuBkkzpbzuiSE3v9Y
	 FWdd2prCgae7N2cx7ZrHzciRbrRrLr+jnlbmU3RTRrEmTz8rJ1LcV8H7DCvDowFeBS
	 6F4ddT4xMVPDw==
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
Subject: [PATCH v23 26/27] xfs: check and repair the verity inode flag state
Date: Mon, 21 Dec 2026 18:46:44 +0100
Message-ID: <20261221174645.47242-27-aalbersh@kernel.org>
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

Make sure that the combination of features, file type, and other inode
flags can actually work on inode with fsverity and try to fix it.

The verity flag also cannot be valid if the file size is too large for
fsverity to store its metadata past EOF. We have to strip fsverity flag
as we don't know how to fix the i_size.

Clearing the flag orphans the Merkle tree and the descriptor that are
mapped past EOF. These inodes are marked with
XFS_SICK_INO_FSVERITY_ZAPPED, so that repair can free metadata blocks.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/scrub/inode.c        | 28 +++++++++++++++++++++++++
 fs/xfs/scrub/inode_repair.c | 41 +++++++++++++++++++++++++++++++++----
 2 files changed, 65 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/scrub/inode.c b/fs/xfs/scrub/inode.c
index bb8d2bc008e0..1e0b4babd0c0 100644
--- a/fs/xfs/scrub/inode.c
+++ b/fs/xfs/scrub/inode.c
@@ -388,6 +388,34 @@ xchk_inode_flags2(
 	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
 		goto bad;
 
+	/* no verity iflag without the filesystem feature or on non-files */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
+		goto bad;
+
+	/* no verity iflag on metadata or internal inodes */
+	if ((flags2 & XFS_DIFLAG2_VERITY) &&
+	    ((flags2 & XFS_DIFLAG2_METADATA) || xfs_is_sb_inum(mp, ino)))
+		goto bad;
+
+	/*
+	 * Verity and DAX do not mix.  We cannot tell from the dinode alone
+	 * which flag is the valid one, so warn here and let the fsverity
+	 * scrub type resolve the conflict after it validates the verity
+	 * metadata.
+	 */
+	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
+		xchk_ino_set_warning(sc, ino);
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
diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index 8e00bff6b704..2210a6e0ecff 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -90,6 +90,10 @@
  *   fork data is inconsistent.  It is necessary to run the bmapbtd or bmapbta
  *   repair functions to recover the space mapping.
  *
+ * - fsverity flags that cannot be valid are cleared and the inode is marked as
+ *   having orphaned fsverity metadata.  The fsverity scrub type frees that
+ *   metadata once the data fork is known to be intact.
+ *
  * - ACLs will not be recovered if the attr fork is zapped or the extended
  *   attribute structure itself requires salvaging.
  *
@@ -542,14 +546,15 @@ xrep_dinode_nlinks(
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
 
@@ -589,6 +594,22 @@ xrep_dinode_flags(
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
+		ri->ino_sick_mask |= XFS_SICK_INO_FSVERITY_ZAPPED;
+	}
+
 	dip->di_flags = cpu_to_be16(flags);
 	dip->di_flags2 = cpu_to_be64(flags2);
 }
@@ -665,6 +686,18 @@ xrep_dinode_size(
 	case S_IFREG:
 		/* Regular files can't be larger than 2^63-1 bytes. */
 		dip->di_size = cpu_to_be64(size & ~(1ULL << 63));
+
+		/*
+		 * fsverity cannot store its metadata past an EOF this large,
+		 * but the size is valid for a regular file.  Clear the verity
+		 * flag so that iget can succeed, and let the fsverity scrubber
+		 * remove whatever metadata is left past EOF.
+		 */
+		if ((be64_to_cpu(dip->di_flags2) & XFS_DIFLAG2_VERITY) &&
+		    be64_to_cpu(dip->di_size) > XFS_FSVERITY_MAX_DI_SIZE) {
+			dip->di_flags2 &= cpu_to_be64(~XFS_DIFLAG2_VERITY);
+			ri->ino_sick_mask |= XFS_SICK_INO_FSVERITY_ZAPPED;
+		}
 		break;
 	case S_IFLNK:
 		/*
@@ -1621,7 +1654,7 @@ xrep_dinode_core(
 	if (iget_error)
 		goto write;
 	xrep_dinode_nlinks(dip);
-	xrep_dinode_flags(sc, dip, ri->rt_extents > 0);
+	xrep_dinode_flags(ri, dip);
 	xrep_dinode_size(ri, dip);
 	xrep_dinode_extsize_hints(sc, dip);
 	xrep_dinode_zap_forks(ri, dip);
-- 
2.54.0

