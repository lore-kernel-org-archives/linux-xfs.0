Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663508;
	b=QJkH23ty1IYedRfZ6YtUt9DnPDFtWMOBQrZMp1yKCdfpN0my36S41VB/2SQQyJtO/c/W
	 uS4MGX6p89hMrtKSW2QRFG5cBmGQmQ4gtuv116HSkFJfBN7hnaYEiL8t75klM74U0iI6C
	 1/ZZOLvLGkFNnq4tBiIbhnewQvNY3S2FRhNX0K6HAos4jd/jHN4vHEfKsEDFUtwtWtueD
	 DeS6nVXbiOM9C2vuZwQZykSDWwpFWAJI9hHpbDKqMVDqiKX3bY0F7/jDjDOGZGAgFGms0
	 XB5E9G3hkE3X0FlCLodWUMTiqcbiS+O+GTItu0SyQBbQFlulyPDRXTMmKDJ10QAcDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2SjWUTkxpLzy0QSXLJMkRKv4dbvJq5x96j4k19uJdBk=;
	b=DuH3KzOKS3DkZBTxmRQrPkzHcZPrRhg1WBEx+7XdTo1xeKE5BcOaHr/GMc4UNbhi4rSo
	 kc+jUm9FC5zpjxZgtJdrdbCBvhWT5NSQjO3NVXM+0Mm5jWwn7K/kBck0aD3u/txNxtZ6F
	 Umw23UpMTFWhY0kJYysx1fFSRBoyV3AEEzWRO4QI4iiA0Ylq7g+I0Yf5tn0PPpa8Z0XkL
	 CAYnQzbaRuEVVWKZZZSpo2K/ui6hF3MCqyD1JBW6T0C9vXCaqlh0ktooWW0AAbx7ikFaG
	 3pxEVQk47w5dGyLVNjl410LAqSx+LzMe9d8oVhRzo7qMIvYOISIO4Nm5jh8UYvpF8Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NamuYxSS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE960606A31D;
	Mon,  7 Dec 2026 17:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NamuYxSS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7CC1F0093B;
	Mon,  7 Dec 2026 17:11:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663508;
	bh=2SjWUTkxpLzy0QSXLJMkRKv4dbvJq5x96j4k19uJdBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NamuYxSS7Z6GinqjRKvroL2uUhe6mK5leLweVw4jECadfjK7OSslLseVj8E0WduF+
	 8ZLtcbP6MU8rPbjvb+vF+/68EzxauTJi1/C73TMopyc5DAiHQ+QVLyjKNWDunaLIzF
	 CEJqWpsk6IR/fg0PAtiC5cY+irh5svrvjJWSQhw65CXuR+mHhZzF5MK3dSrCxbeje9
	 OZtWvy4+PP2vfuFYWBQ3SfLPbpqDhlMcihdCZo7vrrmNUCKxE6jhzUAIuKS6CLGD1d
	 pmycA9Q6UOJdEYdkUJvWEOA5A2M9KyzQKUT4cFIqqZOMcYXkFmLjr/lQNt2R6I4Zlh
	 EYTNhMp2Tbocg==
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
Subject: [PATCH v21 17/23] xfs: reject reflinks that would modify fsverity inodes
Date: Mon,  7 Dec 2026 18:10:24 +0100
Message-ID: <20261207171031.147822-18-aalbersh@kernel.org>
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

FS_IOC_ENABLE_VERITY does not hold the IOLOCK while it builds the Merkle
tree and relies on deny_write_access() to keep the file stable.

That does not stop clone or dedupe. These could still race with fsverity
and modify data fork.

Reject clone or dedupe if either file is being sealed, or if the
destination is already sealed. Sharing a source file's blocks sets its
reflink flag and initializes its COW fork mid-build, while modifying a
destination's data fork races with the build or breaks the sealed file's
immutability.

Cloning from a sealed file remains allowed because its data
cannot change.

Also stop xfs_can_free_cowblocks() from freeing CoW fork reservations
while a Merkle tree is being built. The build does not hold the IOLOCK,
so background CoW garbage collection could cancel CoW fork reservations
that the Merkle tree writes are using.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_reflink.c | 18 ++++++++++++++++++
 fs/xfs/xfs_reflink.h |  9 ++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec1..9dfd2c339337 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -1711,6 +1711,24 @@ xfs_reflink_remap_prep(
 
 	/* Check file eligibility and prepare for block sharing. */
 	ret = -EINVAL;
+
+	/*
+	 * Don't let a clone or dedupe operation touch either file while
+	 * fs-verity is building the Merkle tree, or modify the destination
+	 * after verity has been enabled. The merkle tree build doesn't hold
+	 * IOLOCK.
+	 */
+	if (fsverity_is_building(inode_in) || fsverity_is_building(inode_out)) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	if (fsverity_active(inode_out) ||
+	    (dest->i_diflags2 & XFS_DIFLAG2_VERITY)) {
+		ret = -EPERM;
+		goto out_unlock;
+	}
+
 	/* Can't reflink between data and rt volumes */
 	if (XFS_IS_REALTIME_INODE(src) != XFS_IS_REALTIME_INODE(dest))
 		goto out_unlock;
diff --git a/fs/xfs/xfs_reflink.h b/fs/xfs/xfs_reflink.h
index 683c1841e640..0b5f37bd6439 100644
--- a/fs/xfs/xfs_reflink.h
+++ b/fs/xfs/xfs_reflink.h
@@ -6,18 +6,25 @@
 #ifndef __XFS_REFLINK_H
 #define __XFS_REFLINK_H 1
 
+#include <linux/fsverity.h>
+
 /*
  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
  * extents exist in the data fork, because outstanding I/O may target blocks
  * that were speculatively allocated to the COW fork.
+ *
+ * It is also unsafe while fs-verity is building the Merkle tree: the inode
+ * can have COW fork reservations that the build still needs, and cancelling
+ * them behind the build's back corrupts the Merkle tree.
  */
 static inline bool
 xfs_can_free_cowblocks(struct xfs_inode *ip)
 {
 	struct inode *inode = VFS_I(ip);
 
-	if ((inode_state_read_once(inode) & I_DIRTY_PAGES) ||
+	if (fsverity_is_building(inode) ||
+	    (inode_state_read_once(inode) & I_DIRTY_PAGES) ||
 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY) ||
 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_WRITEBACK) ||
 	    atomic_read(&inode->i_dio_count))
-- 
2.54.0

