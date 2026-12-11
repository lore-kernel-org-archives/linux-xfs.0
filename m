Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026572;
	b=rm2nzPMtsFeodTPKVgtG1vHEDjNURibyCCPqd5EWc+HWrZ+AbhOOK4vNBPIGoAdB/7dI
	 cJ78DMf/P+arIBH/BI3V11/3njKZQfgwLp+H4F1rz3o0IysVZeBOiUkhkX9FpOkcLmcJk
	 EsJ5cewKElLfYfH3kTNgEiIyHHP6hIbCInUDK/oAJ9tzk9j2GRhHrVjd/tfZqEnt8feS1
	 ZvQm4j9xsz1K43tRenwsEWCeAvRItzh+71HdBAGVMKbnwzoxk/KavY3QJlz5az6/c0EJG
	 Mp6DmeYmJROGZATid2VGqqsBffLwzH9CtZpBqyxZ/XPZ6/KYM4m57UzzYRQqj7AUxog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026572;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hl9JhrexR+0wx9RCbV29WJfe+Tm6IMdJZAmNg00TBA=;
	b=fL8h8EiqYIYQWbSdGOZMmHj7WIf29uPgDq66oIiEswi2637IIrWabh5y1nOwZz4iScNU
	 qPfnnyue6o7mwp1kh9C1XJQ2/RN9Hbg/N3sIyVmE8Y94ou8ImupEXy4QAt31upwOb4Bt3
	 YkTw5MlzMX133b1Gxj8+QACJCkoF5UrCEqWoUvJYSUmdys/CFVVxKr+K8Jvj+NbpIyT2c
	 QvQIUPSFuMCgjFsAGmturqLONF2cJ5W1VPdHXHV2uxJlXEnQN0LuI0t8cPv/zCObTA3p1
	 TqDoONTAI9Lx0HYFJzTsLyyLAZI3A/79Itq9ExBU5pzKdlCuYmw7nAYaZGr3DZ8Mtvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WJ/AyhPn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828C660A3831;
	Fri, 11 Dec 2026 22:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WJ/AyhPn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026572;
	b=fi0gSsPmOqxCm1mZDdCBnfRVz6ZscrAD4lVexVizq0b9bD6ZVu8/Lggqqn3fcxVr01cH
	 Msuynf/4L5exv5L9bhvaRIKVMzJUD7olDpvoO0eBwi9ZaQDyE23Y3SgI+EZ5Zt7AwoXer
	 xIFOLuBTTrQ4ZMI8n5835WtVr4YnAYZZyn9iY4tLdzjj/lpvX4jnUaENZHB7h6u4EudSV
	 hsMUYvM1QAF1VVrLyaZD1NEiAM9zpDQ472hu0vcp9WS+PLeDG1bCzVPp4RWzO3VBRsEJi
	 l7TZve1tBwSv0AaHxhby6Zhx65QBspnDFa19RFK0DLpoIOs1NWBuad9s32ELw67sQHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026572;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7hl9JhrexR+0wx9RCbV29WJfe+Tm6IMdJZAmNg00TBA=;
	b=0hGxhe6b4DJJr4/Qe51xUfdl3SUozR/D5YcTReQFla2Ap4KdWCMCBCsuRL41+EBJ/ooX
	 9xOvXAUFqONqbEF0MGOMZZdCHB5Hma0bpuaGjaE8W5xt/BfwyGsx6mDyYICny7jYpi289
	 Ce4zG24a54lOT6arxTXytPRjF7sbTTIpHMRe3HPIiSnEe+f7SL6nmfdcGFyyut0T2Nkns
	 Ztz9+S/pRQPR8GcWIqV36IWw5TZl47UYs1mg/xHLWw2yYfe/5evqUYIUbHgcjopVMBLRs
	 GHAVAQ5pyaWkr+7KIxizY8ObSGHopm2xd7WBQgZfAV4/qlIXuNHyaXJJnVsB1KZ6dfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 864201F01565;
	Fri, 11 Dec 2026 22:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026572;
	bh=7hl9JhrexR+0wx9RCbV29WJfe+Tm6IMdJZAmNg00TBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WJ/AyhPn+t6ABh5syukQDw2qOZQgAxe8ZNF+0VhkFHolHHjwK9PgjZ50GW9dwmw8g
	 9V66zjbPvgUDmdMmcgiwSVRbrwd2dKPPeX/FwdMVIL6FoFirYCxHINwkKREleU1ptH
	 gMo9Pvq0kp4kKe92KuNLJtKKg9+i+5+/rJ+YEv3ECEARz3fuDlglBuAPm0eNMeLGe+
	 g7UzOcnLl71IdqvwqEeAx1xS+8jk7MabGD1w0ZODwe4Qm4eLTEVpPwGG2Ljb0F4VQ1
	 ECZP8ih2NMwiQ/TINc0qDam0cyJQvU6N6PSJtHuXfjJvUDAV0TlyTc/ryE3kHMQnXm
	 2IWbBOFVk8TzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B9B152B21;
	Fri, 11 Dec 2026 22:02:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:54 +0100
Subject: [PATCH v9 15/18] ntfs: keep the allocation of a named stream on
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-15-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYiZ3t22zukO6PHpc5LVnXPCfYx14Tzub+zb/nbA3d
 r8P3g7vKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwESm5jEy7Jq7JPE8t4bB/idv
 5IzbLjS4c71Q6StvapRcOGk60/XjoYwMH2/sWcZ16J6W98qbGXe3cq+OKVvaySTr9N3408lSl4X
 NzAA=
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


