Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756534;
	b=pUgb8o1lyqABXTacoZHOCfn7jBRicVOH8a5QdqgZDHJ2kIjW0vmRLRoe8bdakWWT0FDd
	 +6tCJiakA3o1bMF94s0PQJ8CB3g/1M3xDdeS1K26ZkesTQxB1p1tFYs/lYTbQEXNP9I2k
	 xHRpUHqy5j7YcmFOLhbmt71HDSQgF9mUBoZV1tK1KBEOQwai1/h8vpGpAPPwdt2S9K9Ck
	 +Nw9geM/fZnE+x4dp1JbXY4Y+Fd4ogjYkLfzpnbIsz0vEyt/ZLw94vlPHdoejTyxo54qZ
	 XA+cBfhtmAqKDYqNfiHASfZzIJbUb9yB4IT995Lk3Mjm4EAC3qllmquaDG+d9AUXepQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756534;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pOxLuCbBQd/WGX/BDbUlqEgyzosMXLoDlK7LRffql2I=;
	b=PP3Bgh+5rs9jDmbAOX1gswXby6ZlQW7iznS5K/YOM2eolJH2S3CSji6qX2v2E08C0Lp5
	 HFUM552v0Z4Ld5OagzQAfO78p4eOr4xeM/6zPM1G3W/eyd4hnbEq0K6CNbZc9/LqvV6dW
	 MSbzj+LHo4rmf6yZ4QD1UKrglvphsiX5ESzS/n4UZj43NGBNSXKr9BbkbG8g8E3tg8ZI/
	 fvXfDS9yTRfPbVawbi2TsNYERa9Cds92uYCyn0+zosTcK0HXMcdGM17JJPym6blL8BdUq
	 uyFzlwoWL/G3MuXM9rEbBI5jppO3gG4/5QJ+DvIgaSbA5M4MylhBgXcYFK7/8mbfshw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzKFlM1n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A6860A382F;
	Tue,  8 Dec 2026 19:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzKFlM1n
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756534;
	b=jNz/s6bo/MfoD266RG0Sf+q9JlskUBVS7IDN6SZ9JHA1jebN+X3nrtPKslZ8njKHPRWJ
	 qHk3TwNOAIJOXDKHkC6YTiEYhCQN5FHRxiPWGx80GrGGDkAmZiA/rkQR88Q+9LyopHKD3
	 wpuSpSs2WokokeeplkQE5ady6/s0etYWMrc0H7gdKRBudFa8JtNl3BB1TsYxrAfemFR5J
	 x7C8zgSaXTxze1PbTJv9hXtx8WKh40iJh7rEBYZM4yRLGZLRMkFUoEHxMNfK0i2s7ts5N
	 7AcD5BcGR5ffM4GWBLE03vXIGbLvbAFBUG3FlpsHaVorbzx8+PPpYrNku7bXSo5vDAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756534;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pOxLuCbBQd/WGX/BDbUlqEgyzosMXLoDlK7LRffql2I=;
	b=VoEiTQj8HMH4BrnRg+vxPNZ/D5+Ep1YBbCbiITM5NlyTB7Pii6nxfXckzd7dTfHyLGLd
	 fn5Oq9ViPoGTNu9c/gMVmN240dqmetcG6b6P2F7Z0ajgn3ug4uFfvHf2AnjakX6K8c9ts
	 OSm7F7UvxJ9MSRIi2WvMWYm++PhWRqKRJ8A8sySZaFY3+87ha1a4u7zkcBJRAA6YE0WG9
	 mbTUKUBS82ZistkOk4vIoemEId1zrKc6R1ppn0G2QLHjyluxNyv82UvoiGr+oWJV91x4i
	 Miott6k1kogz9ruAX73JR4sAEb6g+u4qPYK/L97NYj4MUHIC6529psw3UYsONJtCsuQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 781D21F00A1B;
	Tue,  8 Dec 2026 19:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756534;
	bh=pOxLuCbBQd/WGX/BDbUlqEgyzosMXLoDlK7LRffql2I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XzKFlM1nx25euJqSsk+5vv4Eufmnaihgjcr1QnP3vVyCGfY/L1vi+YDabFsmDHWBR
	 WpNIQcdppt8fDtdeigzLavt26gNUNPFzYcuau3L6l1e5/2qDsRhmyVAzmTmspNYW1i
	 H6yIM4/yqM951fXHPWAwjYbrlXrYkG/gD3rayLOpI90ArJunKtTtPgs1NmVZtlpmtR
	 bHuMtrAqCGEdF51S8x7YfVVLAES1XPHhiH0XKt2A/fmselJukbynW1UyiXr5kRnOSU
	 iNNL+YAbldjx0rhvGKIvGyFIYVNF+wiBuqauE70dEC0ugxwL+BzjsGPDONRLXNc23j
	 Yfl5oER9Zwqzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEAF3514EC;
	Tue,  8 Dec 2026 19:02:09 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:17 +0100
Subject: [PATCH v7 15/17] ntfs: keep the allocation of a named stream on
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-15-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4129;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=M8/Sf2CLzXGPnMy5O/pxQjqpzZ5+MQV9DbRjV30A9Sg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEN38wJ73LzaLfHC9371lna9UzQ7lneXPJcMSYl6yM
 Agpep3uKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwETC9BkZWp3OaUx/72sS8U3L
 V6vu7dsSVRf7wMYXn6RUujcuZNBbzciw5LuveSlft0XWdPbwlSW3p89b4PBkXZ1pm+8Oxg+XT/B
 zAwA=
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

Set i_blocks on the stream inode for named streams. The other attribute
inodes keep reporting on the base inode, so a directory still shows
the size of its index allocation.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 39 +++++++++++++++++++++++----------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 48bf12b24e6..6af2934ad56 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3757,6 +3757,22 @@ int ntfs_attr_record_move_away(struct ntfs_attr_search_ctx *ctx, int extra)
 	return err;
 }
 
+/*
+ * Set i_blocks from the allocation of the attribute @ni.  A named stream
+ * reports its own allocation, like ntfs_read_locked_attr_inode() sets it;
+ * other attribute inodes (the directory index) report on @base_ni.
+ */
+static void ntfs_attr_update_i_blocks(struct ntfs_inode *ni,
+				      struct ntfs_inode *base_ni)
+{
+	struct inode *vi = VFS_I(ntfs_inode_is_named_stream(ni) ? ni : base_ni);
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
@@ -3875,10 +3891,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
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
@@ -4646,14 +4659,10 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		/* Prepare to mapping pairs update. */
 		ni->allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
 
-		if (NInoSparse(ni) || NInoCompressed(ni)) {
-			if (nr_freed_clusters) {
-				ni->itype.compressed.size -=
-					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
-				VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-			}
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		if ((NInoSparse(ni) || NInoCompressed(ni)) && nr_freed_clusters)
+			ni->itype.compressed.size -=
+				ntfs_cluster_to_bytes(vol, nr_freed_clusters);
+		ntfs_attr_update_i_blocks(ni, base_ni);
 
 		/* Write mapping pairs for new runlist. */
 		err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
@@ -5050,11 +5059,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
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


