Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957638;
	b=HP920FViXYYsPnXXMILKkKS0SloYAnRNkfrg6dzXe5z9ucYPkbQ+Pa96O51sv/9v00El
	 KF3YdSKhHn5ga/KZhg6fcg1gZ9lMDyIFOelXIpIhdEz3sv3YxFjE1EuVO6yRzg61+qfhl
	 ubgbSRQ7482dlj1uKJU5PzPxptXR0F4DFXmrNi860kMn9XoNg102X+bhJWCnff1N3l7cB
	 JOz08U/tO4bknoSQDQGPbl6E662zCU+WPJw6C8peRzNSV9EaMvFqHZb54aaWR50QrQ37d
	 m0CcBEU3+j9VArvc1GE0npGtUUM2xZ3DNiBXGN3G97MHXleRi67SUp0y031//AhRFvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xu5ARRBsARI+sGBo6HUZPTi7MUlUQVs498EGAaLcmZ4=;
	b=FXlr7xyaD3wP3DrRJZn2SGqs3f4NrvoKVljQdjAka9iSPumRGO0apbudBeDHwlcKn+rC
	 u5ZMzyQJjxPYNn4PtEALxiab2jLsZtz2wlneK2i8vkaeHn6SZLqA4ICuR/XtU++rZc1gn
	 CRGBt8BYwFCrjUqVVvgjQDOxOQnfg4RKI6hcoK0NFg3gM/zs/ar67Tli6sr7D7OX7aJpz
	 OFY4Vc2RJ5nzs9vsoAJrMK47cyp96aiyL6LLxaiv6g1ndP4x2Hzif68LNx9JrVDAf8CzZ
	 /y8mQOCxzvFtaI+CRu3ZCIjR4QF7QCRIs8/+1sGQDKA4PAjPLY/aeJqNel09Gl5wQrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8e74ds2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92F960A262D;
	Tue, 22 Dec 2026 16:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8e74ds2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957638;
	b=Am1KPAaLbSByhtkjmeWjbVcm29JodDTLkJr463RxRHVnXhSzcDylcCgg8pxk92owgyMv
	 Gm0NF+78n98LMjgAuprQE6LM1v+77ioNf45znDvUHB9JQGM6J8zZbWHOEgMmRpo2HMPn5
	 4YozMDNsFNvMCYmZLyt1sVKgWg0QQ9aA7SxZiUH354djiLMiVZUDVmL3KBMiO+TGbw5aq
	 HCpT2DbMDA8qgZAEQthW6MQ1QetELHscEWzBkfGuDhV4kJcyintNT5gTImURPotQ68eO/
	 BqgybSB5c4Rr+EMB7amkVDfkSulke0FaW/VD8SKqc/bHtSoRY7I2eNJNVewyPgm9pjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xu5ARRBsARI+sGBo6HUZPTi7MUlUQVs498EGAaLcmZ4=;
	b=PEE05icWJiDMaZ14bKhV3G32uwoAF93OZq5zcnsdcEIdJ6B+YWrbyuMzhgPgNs7yYDjX
	 vGKbtdRyN13zMxUvlPpEHUIGvwfxLhDlMj47DvfAZS5JetX6vBVJqIcqDxA9SbsKtK9dO
	 AC7RnwYf5inXkH7VWhwylgUYu8EE0wzTa11Dk1nxJPQsHBx5m5EVTuX6uFVE1j7SpMLu9
	 mdO5ort0Og2V304ORIID5j2fXD3gXjrS8I9S/r1oDcnEv0i1heL5rpZ4y9HaNRHI7FOH7
	 +ovDO7pTB1+sC/W5tDlAax4BT4ftDSsKd0VAZRWceBSsyE285pDxuXR41XaaU2/rAHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 669301F01545;
	Tue, 22 Dec 2026 16:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957638;
	bh=xu5ARRBsARI+sGBo6HUZPTi7MUlUQVs498EGAaLcmZ4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A8e74ds28JA3eno3vApz/mgDk2F0Q2ix23ihXU/KUHSpjEvaYI5PcCR3TObi92SjR
	 LUJn9EvgLdP7VcW0duOywcC058+2cAo0JdaRBP2cXlULJzXSFu/xW9sYvrVF1TpVyq
	 ybrJZZFg8rD4W9Wfn6yT0mx+1XMOl+rYtqmrrkOfT9hQszs7sB+DGhQHkXk369QVfm
	 a94MjDhRR6YbNvft0gQRZKV2ZxLxqSfkeqnJFo71oUMm0NTgdhwMMEGRlzAqMC1fwj
	 MYNYZwlTuLYAFT/DNAkckKGt3XPrFrbYAejLH9c2/7P43BRBECKjwrm+uwJDOA6vNy
	 fJbbHwAuj8IfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5AB95696F;
	Tue, 22 Dec 2026 16:40:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:41 +0100
Subject: [PATCH v14 16/23] ntfs: keep the allocation of a named stream on
 the stream inode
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-16-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4731;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=tmRpLMLp4OtzXvvcwn/GSOpcURxJNlgDJHuWbARZgms=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5X9E0k7lmdZZcItMnehRvcZUZ94BttgMboH7zzf8v
 Gu+tTuxo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOZKM7wP7U35rjQJD2zeYLa
 3+RWigtEuk3t0v/8o/N66oX5e053GzH8068qMpbx7Hq4xTpHxOBffJnRlZrrbhY7Ht6PezH3/KV
 7zAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A named stream has an inode of its own, and
ntfs_read_locked_attr_inode() sets its i_blocks from the stream's
allocated (or compressed) size, while the base inode's i_blocks
describes the unnamed data stream. Once the stream's runlist changes,
though, ntfs_attr_update_meta(), ntfs_non_resident_attr_shrink() and
the rollback in ntfs_non_resident_attr_expand() store the stream's size
in the i_blocks of the base inode. st_blocks of the stream then stays
at what it was when the inode was read, and st_blocks of the file shows
the size of its stream, until the inodes are read again.

Reproducer: write 1 MiB into the named stream of an empty file and
fsync it. stat of the stream reports 0 blocks and stat of the file 2048,
and the other way round after a remount.

The same functions run for the other attributes of a file. Setting
an extended attribute that is too large for the MFT record makes stat
report the size of the $EA attribute as st_blocks of the file.

Set i_blocks on the stream inode for named streams. On the base inode, set
it only from the unnamed data stream or, for a directory, from its index
allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 46 ++++++++++++++++++++++++++++++++++------------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 40c2835162a..827b3e864b1 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3772,6 +3772,26 @@ int ntfs_attr_record_move_away(struct ntfs_attr_search_ctx *ctx, int extra)
 	return err;
 }
 
+/*
+ * Set i_blocks from the allocation of the attribute @ni.  A named stream
+ * reports its own allocation, like ntfs_read_locked_attr_inode() sets it.
+ * The unnamed data stream and the directory index report on @base_ni; what
+ * other attributes ($EA, $ATTRIBUTE_LIST, $BITMAP) use is not part of it.
+ */
+static void ntfs_attr_update_i_blocks(struct ntfs_inode *ni,
+				      struct ntfs_inode *base_ni)
+{
+	struct inode *vi = VFS_I(ntfs_inode_is_named_stream(ni) ? ni : base_ni);
+
+	if (ni->type != AT_DATA && ni->type != AT_INDEX_ALLOCATION)
+		return;
+
+	if (NInoSparse(ni) || NInoCompressed(ni))
+		vi->i_blocks = ni->itype.compressed.size >> 9;
+	else
+		vi->i_blocks = ni->allocated_size >> 9;
+}
+
 /*
  * If we are in the first extent, then set/clean sparse bit,
  * update allocated and compressed size.
@@ -3890,10 +3910,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
 		a->data.non_resident.compressed_size = cpu_to_le64(new_compr_size);
 	}
 
-	if (NInoSparse(ni) || NInoCompressed(ni))
-		VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-	else
-		VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+	ntfs_attr_update_i_blocks(ni, base_ni);
 	/*
 	 * Set FILE_NAME dirty flag, to update sparse bit and
 	 * allocated size in the index.
@@ -4756,14 +4773,21 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		/* Prepare to mapping pairs update. */
 		ni->allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
 
+		/*
+		 * compressed.size can lag behind the clusters a write fault
+		 * allocated without a mapping pairs update; leave i_blocks
+		 * alone then, until ntfs_attr_update_meta() recounts it.
+		 */
 		if (NInoSparse(ni) || NInoCompressed(ni)) {
 			if (nr_freed_clusters) {
 				ni->itype.compressed.size -=
-					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
-				VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
+					ntfs_cluster_to_bytes(vol,
+							      nr_freed_clusters);
+				ntfs_attr_update_i_blocks(ni, base_ni);
 			}
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		} else {
+			ntfs_attr_update_i_blocks(ni, base_ni);
+		}
 
 		/* Write mapping pairs for new runlist. */
 		err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
@@ -5133,11 +5157,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 		if (__ntfs_attr_update_mapping_pairs(ni, 0, ni, true))
 			ntfs_error(sb, "Failed to restore old mapping pairs");
 
-		if (NInoSparse(ni) || NInoCompressed(ni)) {
+		if (NInoSparse(ni) || NInoCompressed(ni))
 			ni->itype.compressed.size =  org_compressed_size;
-			VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		ntfs_attr_update_i_blocks(ni, base_ni);
 	}
 	if (!runlist_locked)
 		up_write(&ni->runlist.lock);

-- 
2.56.1


