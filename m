Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692963;
	b=BIXbCx3h4bqL5vp8RXuIyhrEuc4N+5UqjzZ92R/a7yXaW1WFg2cQo6VJMPDQki9jUvR5
	 hTqDTj5TmGo+3bfVUi6VbEeioyh3v3glSOgclrRnsv7FA5R/byGedzqDUbXqtGRss5VMG
	 comZsauS7bDmUeT0EU+4GndUY4rmTLygKUqJ7KgNJSkOUubX4j+TW+t+0zfLh2DlnMCfN
	 ujDfcwdmJcYHC65Aii9KlbBjexeKN6wtrgOhcwyN2KRuL3bwOyUZ87akA6k9sZIui2mn/
	 msazkbnGuTG8bVzhUWm3rEUevO1DJ1LxPRT3ANJh/R6F1qc5/8Aj+tdrkhJ1saZpTbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692963;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0Hx+SK/BkbTXBqSGwf3W5Opw+nAlHt7J1pkVrbsDqeo=;
	b=XSpa0oj4l2gbAeif/0ZoGaChFdfj6auIoBSEeMKkPNLZ3FA+7qObgXVZXb7zFiC1qwLC
	 rrDMwvgAX/uePqD2NFw+pL0LsM487del5bqZlGPjSyI4NGaAuftQ/9BVKzd+9LS5lDtu+
	 3Dk91pYQH1ZJLfprhgev/AyiHoWJ2ja+Kta3RcZUIfKam7QOUeFyLtXd668+r8EJAmoSA
	 6sAtTLkJJR+xyEyJxI9vFQVLOYYKO4BRBSAzhrcY0k1rkGaKvuSPcu/7IWsroNt4gaYHg
	 QZ3K2y4u3ShTKszYDpGN54p7KlST9eeovBWOPqOp8TPnV8hYysb3jCg5dnrHlPP94Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKr+1A9K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC60D606A32F;
	Tue,  8 Dec 2026 01:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKr+1A9K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692963;
	b=TNHATNnMv0EQP5HcMJ6wvnZaP/vXjL5hhg/9lHwDrns+Vcfgiba+Pnkn5Nlo0aJ1hSH0
	 YK07NeLaD7RQmo2QXC0wHW09sC0/ftUnbwAhYHZkMGKHAa35WcBhxxrjHpX8R9jvzjU/r
	 zfhqulNAGddo8VgAEFB+LiKamdXkQQSNyN0ZY8GtZQxfT3RrTouUM20Qz6gOI85vizb1l
	 WWriqTbdtUaYZ6PRgFzJelCVZcXEKB3mr2+ttbviH48EHOXOu3lYSZFJK678PDgxm/t1/
	 Z2EQke257W3jBHHo5UJtNMaOCOhWf4uUOYHRGDogUnI5xH1aeN7VwWssKCQCN9JSz9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692963;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0Hx+SK/BkbTXBqSGwf3W5Opw+nAlHt7J1pkVrbsDqeo=;
	b=zqFiBh0gemSNBjNxFvFGurXrY4R9XMy/anOEW8o6uuVKGAeReVUTyu6vkfXNiptIifN6
	 tPOEs0duUKWkbMq8mkfocvnNhrEzQcw2k4WGJ7eMhLxBvHSfQ6n1JmQTKpdQje4LCrg5E
	 8s0xgw0FdyBVMcTDZYlQHTJkbSVMEHl3zSK5EidQA5sRU8TIKuh1cyp1FO1VAAm9py3yV
	 OBoEGSYo/iGESrT6bGjQ692lUooU/wNzakxP65k/pYOlkvrw+suT3p3XAZukDCtln8yGA
	 f31PMGrb00BtWs/gA7eLicTjJuKWQLJw6fyDKddmBOJsOTA54HuyrHiqjOs5o3l+3XQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEC621F00A10;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692963;
	bh=0Hx+SK/BkbTXBqSGwf3W5Opw+nAlHt7J1pkVrbsDqeo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VKr+1A9K5vPGvLtw/kP7bnl/pTzj9AzpHqH3e/tUWL5F8CJgR1YJiKHlXJfd4agiH
	 aTupE+/kQ5cyzoMOccoHsOeWCHY512K8tEGI0hmH3AA+blYBdHZWw/KQP7Cl87fhGM
	 Ch97/UAdoiMRDDpHpi9XkAgU7iiUVJgOOtM1AzoQP5nCZ0S8sNqZoNEz3dkv7Nb3Qt
	 UCS2LSnBv+4PSsCeSVW50QB3XupvugMGzDq2xE5o87k1abQVTVa/15LgjzkAKi0ZX8
	 7l+idsQmTBkP1SloOc+VsqW6rsryMYeMFJHH/0KpPEoK0Hl0dxOBpXVj5jqHxtBSwR
	 85pS+7FU5Sfig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25BD051037;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:45 +0100
Subject: [PATCH v6 11/16] ntfs: revalidate a buffered write's mapping after
 its clusters were allocated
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-11-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5849;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=k1omUMdLf+L3OwPkCBgXfrxTvwdp7CtraIKWADEiCtM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6Dvashf3dBp+zN/30P0k9+7n15dlB2let7l2X/pgx
 M7S7bIcHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhIRDHD/8JbX6fPm/hmhtpl
 pQ2+P04sPLeUUa3vR0g812XlwLf9j30ZGZbPCxL1VX06+QHP2f7PFiHbo2xrWI6mHVKYdZVdyll
 RlBMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A buffered write turns a hole into an LCN_DELALLOC run in
->iomap_begin() and copies into the page cache afterwards, with only
the inode lock held.  A write fault or writeback does not take that
lock and can allocate the clusters in the meantime.  If the folio the
write has not reached yet is then written back and reclaimed,
__iomap_write_begin() still sees IOMAP_DELALLOC and zeroes the parts of
the block that the write does not cover instead of reading them, and
data that a write through a shared mapping put there is lost.

Reproducer: block the copy of a write into a hole on a userfaultfd page
before its second page, store a byte through a shared mapping next to
where the write ends, sync_file_range() the file and drop the page with
POSIX_FADV_DONTNEED, then let the copy go on.  The byte reads back as
zero.

Give the delalloc mapping of a buffered write a validity cookie.
ntfs_attr_map_cluster() bumps a per-inode count whenever it allocates
clusters, and ->iomap_valid() calls the mapping stale when the count
moved and its clusters are no longer all delalloc.  ->iomap_end() then
releases what was not copied, as for a short write, and the rest of the
write is mapped again.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c |  2 ++
 fs/ntfs/inode.c  |  1 +
 fs/ntfs/inode.h  |  3 +++
 fs/ntfs/iomap.c  | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 54 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 9d719538e2f..5a226be44d9 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5696,6 +5696,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_count;
+	/* Delalloc mappings of buffered writes in flight go stale. */
+	WRITE_ONCE(ni->alloc_seq, ni->alloc_seq + 1);
 
 	if (!update_mp) {
 		u64 free = atomic64_read(&vol->free_clusters) * 100;
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 6da51d5e69a..b1e3879a261 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -557,6 +557,7 @@ void __ntfs_init_inode(struct super_block *sb, struct ntfs_inode *ni)
 	ni->target = NULL;
 	ni->linuxflags = 0;
 	ni->i_dealloc_clusters = 0;
+	ni->alloc_seq = 0;
 }
 
 /*
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 8c1929bebe4..9ccaf556823 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -94,6 +94,8 @@ enum ntfs_inode_mutex_lock_class {
  *   record. For fake inodes, the real (base) inode to which the attribute
  *   belongs.
  * @i_dealloc_clusters: delayed allocated clusters.
+ * @alloc_seq: bumped under the runlist lock whenever clusters are allocated
+ *   for a hole or delalloc run; a buffered write's ->iomap_valid() uses it.
  * @target: symlink buffer.
  * @linuxflags: Linux-specific file attributes loaded from the $LINUXFLAGS EA.
  */
@@ -144,6 +146,7 @@ struct ntfs_inode {
 		struct ntfs_inode *base_ntfs_ino;
 	} ext;
 	unsigned int i_dealloc_clusters;
+	unsigned int alloc_seq;
 	__le32 reparse_tag;
 	__le32 reparse_flags;
 	char *target;
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index bf8962731bb..6f15b503c60 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, loff_t pos,
 	folio_put(folio);
 }
 
+/* Never 0: a mapping with no cookie is not checked. */
+static u64 ntfs_alloc_cookie(struct ntfs_inode *ni)
+{
+	return (u64)READ_ONCE(ni->alloc_seq) + 1;
+}
+
+/*
+ * A buffered write maps a hole or delalloc run as delalloc and copies into
+ * the page cache afterwards, without the locks a write fault or writeback
+ * takes to allocate the clusters.  If one of them allocates them meanwhile
+ * and the folio is written back and reclaimed, __iomap_write_begin() would
+ * zero the parts of a block that the write does not cover instead of
+ * reading what a write through a mapping put there.  Every allocation
+ * bumps ni->alloc_seq; when it moved since the mapping was made, the
+ * mapping is still good only if its clusters are all still delalloc.
+ * A stale mapping ends like a short write (->iomap_end() releases what was
+ * not copied) and the rest of the write is mapped again.
+ */
+static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *iomap)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	struct ntfs_volume *vol = ni->vol;
+	struct runlist_element *rl;
+	s64 vcn, end;
+	bool valid = true;
+
+	if (!iomap->validity_cookie ||
+	    iomap->validity_cookie == ntfs_alloc_cookie(ni))
+		return true;
+
+	vcn = ntfs_bytes_to_cluster(vol, iomap->offset);
+	end = ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->length,
+						  vol->cluster_size));
+	down_read(&ni->runlist.lock);
+	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
+	if (IS_ERR(rl))
+		valid = false;
+	for (; valid && vcn < end; rl++) {
+		if (!rl->length || rl->lcn != LCN_DELALLOC)
+			valid = false;
+		vcn = rl->vcn + rl->length;
+	}
+	up_read(&ni->runlist.lock);
+	return valid;
+}
+
 const struct iomap_write_ops ntfs_iomap_folio_ops = {
 	.put_folio = ntfs_iomap_put_folio,
+	.iomap_valid = ntfs_iomap_valid,
 };
 
 static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
@@ -473,6 +520,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			ni->runlist.count = new_rl_count;
 			ni->i_dealloc_clusters += max_clu_count;
 		}
+		iomap->validity_cookie = ntfs_alloc_cookie(ni);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 

-- 
2.56.1


