Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841239;
	b=Nofx4+EmoIOXYB0jJu1ZrTp/4eeyr35+TmXSDSLozAL/EWLD3Jlg07+HIFWZoguvmOsl
	 e+qsF1o4rQm1EOkU2qA3tJfGiV0p0eH9sIZ1+r0mjJRntRuOSXOwsdM+nEvNTmqmOKHg3
	 ZZkVbLk06uMn1rq4B+SLf30ACuUXauZEAR/+wB1H8AF5dXZWEfMwzDfdtmLEvN6RTuEPf
	 nxzf77x4H76rCacx8dzHmUVmjyPZCiP+blTMUQbeBJfJPdVQa3zaEbCu16YEC8fOZ9Psv
	 Ah8Di2F7bfbEsdl/j44ZMpO0gpoNn/elOnGPLQfXYoWeJThD6Nr4OxtDD97S5zhdI9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841239;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZAfWWbSo++0tteloEijlm4GkibH/1FpJ1XfL8evVhfM=;
	b=2Dom0cPU3UBbwwoDubgdBjwhVF+vuZQJ51akcvVsv/E7qOBnmboa15ndG1MajjrvbWV6
	 XTYGYfALfxwpgbUrvNEjRlNp7vgVnRHjCn9G5Hk7abwE4WtuvXarIwbcWGRfK7dVpfzNE
	 o65VcAHahW0sel0+3Fy/Upx3tCSgnxDDioPH3KbypOqdBzQyMoDI1wBsmUgvW2DeT8Yz6
	 sgmAbthdL9inCzPPHQFVNGP+wkV+Un0vhmJKu7hNXj2IRZ5O2WLG9OkVfzJpwYebu0mEx
	 TFhQcCGBiiackZjgEIEW0S2ULnfXOXAkmaH2pA/QvpJF8rXTzucs2vcen5WBts1kKwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCRhf0wh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB5D60A382F;
	Mon, 21 Dec 2026 08:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCRhf0wh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841238;
	b=PMltYo8bvuVfbGYDPUcBF9IEiMp9D8B0Uftfhjqo+zGsjFSNcoqn0dukxhPn0YVkk02V
	 2IASG6jKLcdn89kJRWOItckqTl6a5vBlIQ7K9kKUQFkRTzStbGYBhJth2zOWgbUWbKEcV
	 T5gp1sZ0o4QILyL+qJYBuAALVkqOyUFwGMQBLISw/D7ZKej8k0uYCW0O7SHYe4ewdl4V/
	 XY7pxpy1IHeyGbUksM0GyqHg1hFQ0tByz4qfZsEjRno8cv+AzCrWAmW4zm+NFT+4czm9E
	 Fvh0KF4p+X10YQf1vVmy4rSSC2uCZljlJSjjHp3g/zdb74SNtLf43OmZXsO6ozWwW+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841238;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZAfWWbSo++0tteloEijlm4GkibH/1FpJ1XfL8evVhfM=;
	b=XVeznzXRyyJj/WuyBpUf/hc/XHuu2FwYxyqPM7pyCRAokInjo3F0dWd2yoA9+ytz9TAp
	 suRemNySNftKe9fNmrGhz/YWtwkGV7QHWgTmn9wjCYdrStb3lUWp0lTE9wZMZb9btTTCm
	 tUCP2Sm0QfCul59+bLpdhX920VYbVfcPgum5sabbX8BpxSjxG0Rbgmj1BV1aa+2iUidMs
	 /VZ4nB0wP7uqgsISGEyW48i4vruv2byjK9karAktbh2XkGxdp4biE9zUfD2GeJw3X1D6R
	 9oKH/AwsmuOEXoDfk39jSsM8CjR1VbYQBME91vUrhKh+MfTz8rrSlJckesK2fDHQDuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A71D1F000DB;
	Mon, 21 Dec 2026 08:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841238;
	bh=ZAfWWbSo++0tteloEijlm4GkibH/1FpJ1XfL8evVhfM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XCRhf0whAHA35Loga6mZEVjHaNlbcpslPFbFfzIjQEcj2yq9vnuuvuySOmAebjxrG
	 fcfb2Xw6+e2oh6TEohhrkpEbGDH92pL5j1oq2ZYuJi7G5xsyOtXnnjLuduNMqG2Lds
	 1Gl2stzfsZYKSQ9QIog4drYLhVpcfKMy4P/D1kDvIsJImgjjFhq7g5IY1qp4HR9u3i
	 TT0VAWN61OlmrHUU6mL4UN6LBZtUwkhq/yJgDycSB6Afd/xehlVQpZ8jvKEczskI/T
	 C6hAMwdg3vPYmWbC73SsPRDaNlAFQeCRxyN0wAjuVdeEL8FXlaVT/DIXcf/03noFpt
	 6MsaQXmLgLKaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0467D560E3;
	Mon, 21 Dec 2026 08:20:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:41 +0100
Subject: [PATCH v12 15/21] ntfs: keep the allocation of a named stream on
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-15-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 bh=DIo+eDV42OEjxbLl1OLOFU+X5Q6mp0KHVlPGAl92knY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh77i+xY/+++Q05hhI6R/0+FUyQz7ZSeTOaw//JzEs
 GqP6L/FHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhIVQsjw7uluU77/CODK+Ie
 3v0w/2uo8+ojF5Ymxc7zXshhaP++4C0jw7mEPAfbjq4owZSA/1KT8n6v7W+dmsP99ony45pQ3qw
 kXgA=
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
index 7451757e47b..10066880300 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3771,6 +3771,26 @@ int ntfs_attr_record_move_away(struct ntfs_attr_search_ctx *ctx, int extra)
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
@@ -3889,10 +3909,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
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
@@ -4738,14 +4755,21 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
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
@@ -5115,11 +5139,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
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


