Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297200;
	b=qkPj7tAb2LFj2tl/47Z3YXAJYW9H9UMJHjLCFiQQayaBjL7aEO63UUpmEagvzY0YOg2u
	 Oi0PSBUN7qzTfeQJUZFAecn/LhpLPLdG+6P52ULzAxNi1cyHOLAEUj2VN/Tz/5139UBaS
	 algnkruR/Buv6I9sotx+NMnqHTVaaH9e4p/lU5fJpXx3j/UfMHV3050drc/YOgY0q+HTX
	 6gi5qMpoEWZnfiOvpXh9EJV+HO4O97rycvSdbbKN72glkqa32/uJY7nl9eGQqphIk/d0E
	 9s/17PQSZweyAPQA52Q2J2owQlGgIJ9mDAi2CNx9f0x9y17z+IINa15dxANP34//S1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hl9JhrexR+0wx9RCbV29WJfe+Tm6IMdJZAmNg00TBA=;
	b=pMV4ROrE2xliSKY0rfyK4IiaXAoO3TnDiHPzANspoN/q55Gco/fdyn/Ll8sQ1VvDUcQg
	 2KEDVmhg12HkkDSSVanimh5cAx26Vv+cUT2Z+VuugoPpG0cmqdEZAx0W+Z5uPHQbGd+j9
	 GX3idmv4zoLTuCSsXwGbhe8ZqkBzk09BOQ3V3FC1cdehyUoJLQg5Ui5cuvwL2BuTNr1R6
	 d4Dl3nKJjJ7M/IV5EuKbebBd9cM4tBeNm0Tx/ePqwTfc2vSJToZEqJa/5ved3PYQPE1Yi
	 aaYdIy7WE128BfsI/vbQthuARcfotdFWCklHI5avTLQuYG/7aVmSN74449QvuPYPr+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPSDUWgv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B4960A2618;
	Tue, 15 Dec 2026 01:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPSDUWgv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297199;
	b=CSiLp0cXH4LtRiRuj8LIZ+qUc/UcmybXy0F/fKsle+ZLnTGrjna6oRX/Io+iTrPKelTC
	 gL5HfOdRT73xIa3sOfgNQi8yVR0wXwpLP3rgtXgoHu9AIfBkYuk1BFPts/TiIF9Bd9Mx/
	 l51hack6GknqMbHlVwHxO2vNU+lh1HehsOZGuSZKoCoxyX30/gkZjosgebuOsD698cZxu
	 NJHY0OtXyoWbWA2Ed9iSTuRrH5fFDnSfUBNj/Pol9QgsRTXtUAgRUkzQg60m5gWY1+LYa
	 tScERsypFRl/K1DzTHVf+/tE95c7Er2QkKxW3nuNb71vBrkIXnemsKBePm+cizgZpYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297199;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hl9JhrexR+0wx9RCbV29WJfe+Tm6IMdJZAmNg00TBA=;
	b=KaMqOaSnS79PaZqRbHJXRVv7oQh5oVchQnWYVXpuCEGS0vymgtE3vVV1HUkC67qS5SW6
	 FapicPKB8c5zy4finbc5ivQQVK6Tkpt8juVy1Fg6rFNhyfxYmkGDVkt+sd4cmN2vN9xT/
	 MOYXuMeFR/hYBTUa3u6mUxohE5tup4ffKygsgKzlnNg2/5AGoGQIJtov1mzflyEgS3pNo
	 F8AISSfDx4atdoNbWhRJwjIz43+tKWZ6A6hG+ADR40xcC0uWv5a/Ztptgkr79wF7rpY64
	 ab72BP2DA/z38bvgsr1P4Zh+UgMzMGHLP3/xMZ548T+oWWu3i7cHi27PQGtnknrCAhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59CBE1F01806;
	Tue, 15 Dec 2026 01:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297199;
	bh=7hl9JhrexR+0wx9RCbV29WJfe+Tm6IMdJZAmNg00TBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CPSDUWgvT4FEoQFpVNSml0CUfF4qSX2P6AhxKaNfUOrJJUNvJRwd3rs37+O9VeonO
	 UXfsoanzZvTamAr0jTpJe54bmXNbOqsx5ipBCxMwqNXaEVzcxH+DLZQa2E2BWsSPSG
	 hhRUsoP7njdjCAt5nakMOa7fkuxy33IfDpYchnm3fn9v4sB1S8pKV5SrbZsu+y5XU3
	 2bi9hChqnGHcKFehN6w8+nSyk3rZ95xtI5X7GsiD07+4tNCE8Y5udYML5BpeETFZqO
	 Vc6yDnUj7yqY72EltTj5nbTUQG1pIfADudwWGhFpzegJ7LC11g4Hx+omjAtBVMouep
	 F7bpltL3IRuGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31E8453EC3;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:21 +0100
Subject: [PATCH v10 15/18] ntfs: keep the allocation of a named stream on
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-15-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4317;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=dhI/8Isa//DautZdjM9gjCR/EV6ybeZNKM4P1XiMbXU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKWqXTJdy/VvL/fCQW+3l5+Y3Xx5kuybi/mgeV3fH4
 ZWq305M7yhlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEjBcz/DNv+P90cuisAE+j
 9vxU/o0pfTJsIb3m53f+nXqUZYnelRUM/x1CFyx8PWPbC385izPPJ6j63I766uHS/3PDUt3nndt
 ZXfgB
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
 fs/ntfs/attrib.c | 42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 60fe4a7d4e8..9d09277bc31 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3771,6 +3771,22 @@ int ntfs_attr_record_move_away(struct ntfs_attr_search_ctx *ctx, int extra)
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
@@ -3889,10 +3905,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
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
@@ -4738,14 +4751,21 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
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
@@ -5115,11 +5135,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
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


