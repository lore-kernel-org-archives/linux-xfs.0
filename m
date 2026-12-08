Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692964;
	b=vZDitswP0CP5LVek51D/+VD6wnG+qCX0IueR5j50+J/s1BPDXq68Og3v4ppBCSaKi05F
	 bkm6Y9N4tkO122FC5zbcmim5DyOQxJFxlR+DtY3Kv7uoMNq610wpI3QB2+RwCKz5tft+B
	 yV6S5t7T8l7lRLm6B3wX9JzVktDbJbGi/0ty0s7mgSR8XH/jqErSW9lTikmxc/I0BitAe
	 ZgXGq3bflxZoRWtfv1R/wFD5knz1zlkIMZOtDpW14PxPhHd9p1dz9Zg26Ljv0dXSfaCLO
	 CI+HmWvmEAGT2+tGLeoRsbYLinx65MlMBuBb+LxUQ6nMDc6MtU8ILdsdR5mv1s177AQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692964;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/OaTNpGpm2MCke+ydIgZnXqa98rbFS8rujPwSPi2tCI=;
	b=AcJIhZqubSDyQFIu9WiY41EI0zONW4Oo5RveBXNYQv83r3roNF+/DkorI+sIup7RqttO
	 ckhOtDa9RjAXezjRa91S6Sz1B3XK23UcLVRe76Z5suI5dX+HJhWbEU1VlYjIAD5xI2NX1
	 UIlQ+A8BN2gkz2xW3XDim9mLYMGtAOmK9Y+3EYxD3L8G49VX+P63hJPgTPUBW4N6axF1/
	 lV0N7UEpolFtMLpnIl/2ELhS/LBLVddd8tlQA1HoGjveuZZlABfoKue2XcAT8JfvR3Kvf
	 IzpX6/mTHNWBLL8d2DzylYWUgIoBpC12yNejUCyXQxGduS72aLaa2hPoiLLvc/3Wigw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4eKSPOf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FD260A380C;
	Tue,  8 Dec 2026 01:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4eKSPOf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692964;
	b=rw7hO/AUxst3+WUIWMb/wdyQu5OAJalsVeG7LbJIVDVq15od9c33F0IgLWc6WllkxXGz
	 K/KniZx0Okfic03TXmUpGgzLE7B05tGjGiKh8cZUagjZTm+mtAmCljhHf2k/946ZL2d23
	 aDV48hhSDbLNWbYD5KJiPf6olf6yykd5ZoKKtufDwsgegw2dMMBpQ6r+DD4O/p5mMuWKJ
	 2efDlQYLFUau4OUmd0FozYgmv8UKHTjpvE/TcnUl2V7XpsukRq7Ajcxfj69xig1MUaQx8
	 xCfQltVPEbcRDkFNE3GDh4zOrP3+ffXW/IJIBjybiqRPhJJoVigJLQ2CDEqlgmxYi3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/OaTNpGpm2MCke+ydIgZnXqa98rbFS8rujPwSPi2tCI=;
	b=wDMa1Te3KvXA6w/oZ+iElnhZhh+H+DIwam9RRkCb3hXLEAgKaGC5Gxkep2A1pvGyq5SO
	 0HTQAHUzjusm8n5lR6q9UjAZuwHrItCrlJHpDcvAZXDrE4AKBtF7JThsb9FVRYxeTvoGg
	 +PQAyZ0yQKex3OJJpHugRCAPR9akVfq8slwO0fgx5l2OWaQ62mjx6304mCzwbrP9gk/Pt
	 ARTelzGiq5vQ+cP05HND5oIL1jAMLeXKM78DrsDJ155fmjE0sH9J/zILo0dWOIDfLfkYt
	 /5sOmGCbBt8lERjjronnHS9qBvqc1TLM4K9m5BCs5d2DrfcFruC+ltQ1jvY0O7R3nRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E30BC1F00A07;
	Tue,  8 Dec 2026 01:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692964;
	bh=/OaTNpGpm2MCke+ydIgZnXqa98rbFS8rujPwSPi2tCI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A4eKSPOfP8RufXITvELntI01PS7bLEDN4aJHhq06lQlQsHdFfITRSLUO86bOUse6X
	 qj/Sc1PbjyaVqIHuh4hqrx5wtopy9MqTjTq9ow9TLeYarSo0k7j32EGaUbUEO+HCnX
	 H1Wt2E32HWsrtxr0nBeq53qcy9N9tJ0UzP0pQkZ5izgVhdl7vTx+vDa71MKyqwOYmq
	 OHXUWBtbSJB5Kyo20VLB2OqUSHhdoYVhXureP6bwjtfTFby4pXiMDmTOPLvcwZ3THX
	 Ll8CkDeyggQMDsP9FOZS3ei+0GkJQkyZg63hLH8/bRWe6e1JP4sfn18qPdYNLhrUvV
	 HV4jnSvpPnT3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4A2551044;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:49 +0100
Subject: [PATCH v6 15/16] ntfs: keep the allocation of a named stream on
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-15-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4126;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FnD3uTwURWaEtZzUhjduSASMnbkVqvB6BljOhE7noh0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6LsP7ZYVnOZZYt+oL7WyTOGWotvPgBpmK3UXMbbvO
 ywX8W3rKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwESYFBgZdp9p2zu32uDL9Ddf
 p1z4/Tzr1TQfdYY/5xQyXIoqf08x+c3IMO+fUNp+ZaWsIv2O13+3zT8yVzX56HRd/lWzPzDmFUd
 tYwUA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A named stream has an inode of its own, and ntfs_read_locked_attr_inode()
sets its i_blocks from the stream's allocated (or compressed) size, while
the base inode's i_blocks describes the unnamed data stream.  Once the
stream's runlist changes, though, ntfs_attr_update_meta(),
ntfs_non_resident_attr_shrink() and the rollback in
ntfs_non_resident_attr_expand() store the stream's size in the i_blocks
of the base inode.  st_blocks of the stream then stays at what it was
when the inode was read, and st_blocks of the file shows the size of its
stream, until the inodes are read again.

Reproducer: write 1 MiB into the named stream of an empty file and
fsync it.  stat of the stream reports 0 blocks and stat of the file
2048, and the other way round after a remount.

Set i_blocks on the stream inode for named streams.  The other
attribute inodes keep reporting on the base inode, so a directory still
shows the size of its index allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 39 +++++++++++++++++++++++----------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 07b70290b84..2585c367144 100644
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


