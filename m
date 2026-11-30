Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043537;
	b=gzjtGBRaGZBVlDH7elHtHwyi6mc0ZCu1CIN+RDOiEddwqeXDXQUKMoqEkTpXVr21M6ZP
	 tGE06TCJjjBDm3K/V5mpBrIPFQrqkg8EJnQdkxoCWgL9Rbjpy1N7BT/fBb3OaNadB2YcX
	 rKzJybfOgZ4Hm5z1nuSsuP6GRpqXh5YjuKEQCz5awh+B25teLRILmHHi2vUXtnY+xdGSv
	 Tjq9XqcyXg98ONQzqrRXd+E0XfYX+jmQzxjqIU5zuDmU/6U8qAVM7lv7mnb27m2Rch84Q
	 0JXRUDc+70Ww+pHHaYTc7G8ptV/LrCiZnpGJsD5tTguYg0UiYmR1WXa++OMDiwpu9gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043537;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KHm35yLPen/ruk+NfNAysUuDWgQiwWCzkZGApBWHO5E=;
	b=4CQYsnLEPXhzFWTC6HfgLmLEctVNC/odpZiIqHY1o9qKR6sG1MyLfuzos5AsrXXzwDkd
	 rClwaXrXKxmtZJ6OS8HcQrCcPPBX3Bg0UxoXB+IOEU459mWZGd7zf5x3iZTmn08XN459R
	 GlzKIg1VotD13puVPSO42Md28B5f3O8vQWe/zq97UckEoWx4Ad6vL3eIrvmbc+VNONjR3
	 kFh2f4sAh+ptFVpxi+sYynIC3ZSrzw43d5YcBTQFAQ9na0iQcU7eQP3vSkz/mxSGx7ZL3
	 LT6ByteFiCgKA2biOYwUcZ9M8nLrIAbPIv4AhxH5R1Ce6H0gUgMItSAS6zPNFBYLuhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byBWO9s8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EECD60A3804;
	Mon, 30 Nov 2026 12:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byBWO9s8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043536;
	b=o3v51nKrYZLDOr18u81fRdpP5lInMiSJ1hPETD5dtIbxdA7EphW0fs1zxNvXsnz2hTST
	 yZP3C+rSHgyJS7JtJJdAOgF1oZYBUba/GpB60jUpdGdI3j7pndkCfODsLnAPjYnOaSZoR
	 0/sVsgIhJycPJQ+dMoWBVkD86vynu2WTIrKdRupgBh735TUwH2mb0a/MzgrQruQevcRPg
	 RnZCnlI2oMmf6MVS4jl+SoDd644RqISAUSFN/gZp8BhSREzxbZDbQ6uqUtJ6m9cADRQld
	 9hyqsZCG1mKfK1qvJt0yo3tAsz1jSvMRVeDOurrI2OR2uHS+t7DuoAhUqRpXEil20ZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043536;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KHm35yLPen/ruk+NfNAysUuDWgQiwWCzkZGApBWHO5E=;
	b=1mDYzHc+Yd7V51Zd9t4t6esTYvBqz6IcOKVo2LcrslZzQ2f9yMYBHYKslvSP5DWOECfI
	 2u2vmkwvzTtbxrN3IYvp+F7q6ZVybzlM+i5LJyUB6Nlz7uSXmaYjvqUaoHUKq/96juUi+
	 tVN9berW3PyXJmBCZDWX5NFwTLVL+SNovlSGyOcW1WpB1GzkRLLCx6MWuyzHLD5OTkSpP
	 Y7KjqElh1PkFbaASjPBrztNIRpQMKutEtLbYWAwMoiypM1WtRMsUdMNXJwWv1rB8zDK4f
	 3kc5OaFGamn3hELohHP7yG1pVsa7+171886yJvbiq/3A8FY/GaVk5StyvTj9nJzHKLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1088C1F00923;
	Mon, 30 Nov 2026 12:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043536;
	bh=KHm35yLPen/ruk+NfNAysUuDWgQiwWCzkZGApBWHO5E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=byBWO9s8vTw8q2dDhFgH4SUuvfy4pN0PZNAM4rpb2L+Lf88fmXtHY3TDW9OtVaMg3
	 heHYyFc2hpSlOysNyby46bR2wd/T6kyEqlpz7NAMGmNmia6OHXUXQWZaIAq5ztZMqU
	 t7JGJ2Y+Hkp1zN2GNrhhDsUJHO82QU0I8ABua/ZFTyGErbLAqyKXeSlV8KCCzoOT8d
	 322gZ0HhB4cKpZpH6f+Plw3aBiB14MF7rMJiXyH6YRAHGj4qFE2TjpnspeZ/ZE5Fl1
	 4RsVNRR5tIzqqTamsTj8VlHZNvNsnP0Hq4cYEdvrDzxb9EPOb+Ud3urBSWqzVLjTLj
	 zK3QCg647dmmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0DE024E87C;
	Mon, 30 Nov 2026 12:58:28 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:33 +0100
Subject: [PATCH v3 10/11] ntfs: zero the rest of a new cluster after a
 short buffered write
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-10-874d34a6f1fe@proton.me>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8448;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Suy0TdC3K0sbN2qnqApRQjoBLBv/muIV4lpD2zt49E0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeoo+zizaLdGUZc6w+1HLRfuWNfy/+zWcpyi7ZO+uk6
 PujAY8UO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRXwKMDCeORk3iWrHmkMln
 p6Y3r/da5nZcdmiYzH9ln9uGjzIu/NMZGTZcET5S/E9N3dOr8fWGazaRjqoNtcnh66cUxdyYuTt
 yCx8A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_simple_iomap_begin_non_resident() turns the holes a buffered
write covers into LCN_DELALLOC runs, and zeroes in the page cache only
the parts of the first and last cluster that the write will not cover.
When the copy from user space stops inside a cluster (the source buffer
runs into an unmapped page, or a fatal signal), only the bytes copied
are dirty.  Writeback allocates the whole cluster and writes the dirty
blocks, and the rest of the cluster keeps what the reused clusters held
before.  Below initialized_size, for example a write into a hole of a
sparse file, reads return that old data.

Reproducer: fill a file, fsync, truncate it to 0 and back up, write the
last byte, then pwrite() 2.5 clusters at a cluster boundary from a
buffer whose readable part ends 5096 bytes in: the write returns 5096,
and after fsync and drop_caches the rest of the second cluster (4 KiB
clusters) or of the first (64 KiB clusters) reads back the old file
contents.

Mark the mappings that ->iomap_begin() made out of a hole, and on a
short copy make writeback write the rest of the cluster the copy stopped
in, before the unused delalloc clusters after it are punched out: under
the invalidate lock, the blocks of that range in folios already in the
page cache are marked dirty as they are, with iomap_dirty_folio_range()
(they hold the zeroes __iomap_write_begin() put there, or data an mmap
write added meanwhile, which must not be lost), and the rest of the
range is zeroed while it is still delalloc (once a write fault or
writeback has allocated it, an mmap write's data may have left the page
cache; a follow-up series makes both zero a partly written cluster on
the disk before mapping it).  The other blocks of those folios stay
clean, so the punch still releases the clusters the write did not reach.
When the writer has a fatal signal pending, iomap_zero_range() refuses
to run in its context (-EINTR), so the zeroing is done from a worker
then.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/iomap.c | 141 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 141 insertions(+)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index fd94d4b34f..928ccb685a 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2025 LG Electronics Co., Ltd.
  */
 
+#include <linux/workqueue.h>
 #include <linux/writeback.h>
 
 #include "attrib.h"
@@ -12,6 +13,9 @@
 #include "ntfs.h"
 #include "iomap.h"
 
+/* iomap->flags: ->iomap_begin() turned a hole into this delalloc mapping */
+#define NTFS_IOMAP_F_WAS_HOLE		IOMAP_F_PRIVATE
+
 static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
 					      unsigned int len, struct folio *folio)
 {
@@ -481,6 +485,9 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		if (lcn <= LCN_HOLE) {
 			loff_t end = offset + length;
 
+			/* The whole mapping was a hole before this write. */
+			iomap->flags |= NTFS_IOMAP_F_WAS_HOLE;
+
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
 					end < ni->initialized_size)) {
 				loff_t z_start, z_end;
@@ -800,11 +807,145 @@ static void __ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 				     ntfs_write_delalloc_punch);
 }
 
+struct ntfs_zero_work {
+	struct work_struct work;
+	struct inode *inode;
+	loff_t pos;
+	loff_t len;
+	int err;
+};
+
+static void ntfs_zero_range_workfn(struct work_struct *work)
+{
+	struct ntfs_zero_work *zw = container_of(work, struct ntfs_zero_work,
+						 work);
+
+	zw->err = iomap_zero_range(zw->inode, zw->pos, zw->len, NULL,
+				   ntfs_seek_iomap_next, &ntfs_iomap_folio_ops,
+				   NULL);
+}
+
+/*
+ * Like ntfs_zero_range(), but also for a writer that has a fatal signal
+ * pending: iomap_zero_range() then gives up with -EINTR, and a write cut
+ * short by SIGKILL is one whose cluster tail must still be zeroed.  Zero
+ * from a worker in that case, which has no signal to see; the caller's
+ * invalidate lock still keeps page faults out of the range.
+ */
+static int ntfs_zero_range_unkillable(struct inode *inode, loff_t pos,
+				      loff_t len)
+{
+	struct ntfs_zero_work zw = { .inode = inode, .pos = pos, .len = len };
+
+	int err;
+
+	if (!fatal_signal_pending(current)) {
+		err = ntfs_zero_range(inode, pos, len);
+		/* the signal may also come while it zeroes */
+		if (err != -EINTR || !fatal_signal_pending(current))
+			return err;
+	}
+
+	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
+	INIT_WORK_ONSTACK(&zw.work, ntfs_zero_range_workfn);
+	queue_work(system_unbound_wq, &zw.work);
+	flush_work(&zw.work);
+	destroy_work_on_stack(&zw.work);
+	return zw.err;
+}
+
+/* True if the cluster at byte @pos is still a delalloc run. */
+static bool ntfs_pos_is_delalloc(struct inode *inode, loff_t pos)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	s64 vcn = ntfs_bytes_to_cluster(ni->vol, pos);
+	struct runlist_element *rl;
+	s64 lcn;
+
+	down_read(&ni->runlist.lock);
+	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
+	lcn = IS_ERR(rl) ? LCN_EINVAL : ntfs_rl_vcn_to_lcn(rl, vcn);
+	up_read(&ni->runlist.lock);
+	return lcn == LCN_DELALLOC;
+}
+
+/*
+ * Make writeback write all of [start, end), the rest of a cluster that was a
+ * hole and that a short buffered write filled only in part.  Folios in the
+ * page cache keep their contents (the zeroes __iomap_write_begin() put
+ * there, or data an mmap write added meanwhile), and only their blocks in
+ * the range are dirtied: other clean blocks of the folio may be holes, or
+ * delalloc clusters the write did not reach, which the caller punches out.
+ * The rest of the range is zeroed only while the cluster is still delalloc:
+ * once a write fault or writeback has allocated it, what an mmap write put
+ * there since may be on the disk only, and zeroing the page cache would
+ * overwrite it.  The caller holds the invalidate lock.
+ */
+static int ntfs_dirty_cluster_tail(struct inode *inode, loff_t start,
+				   loff_t end)
+{
+	struct folio *folio;
+	loff_t next;
+	int err = 0;
+
+	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
+	while (!err && start < end) {
+		folio = filemap_lock_folio(inode->i_mapping,
+					   start >> PAGE_SHIFT);
+		if (IS_ERR(folio)) {
+			next = min_t(loff_t, round_up(start + 1, PAGE_SIZE),
+				     end);
+			if (ntfs_pos_is_delalloc(inode, start))
+				err = ntfs_zero_range_unkillable(inode, start,
+								 next - start);
+		} else {
+			bool uptodate = folio_test_uptodate(folio);
+			size_t off = offset_in_folio(folio, start);
+
+			next = min_t(loff_t, folio_pos(folio) +
+				     folio_size(folio), end);
+			if (uptodate)
+				iomap_dirty_folio_range(folio, off,
+							next - start);
+			folio_unlock(folio);
+			folio_put(folio);
+			if (!uptodate && ntfs_pos_is_delalloc(inode, start))
+				err = ntfs_zero_range_unkillable(inode, start,
+								 next - start);
+		}
+		start = next;
+	}
+	return err;
+}
+
 static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 					loff_t length, ssize_t written,
 					unsigned int flags, struct iomap *iomap)
 {
+	struct ntfs_volume *vol = NTFS_I(inode)->vol;
+
 	filemap_invalidate_lock(inode->i_mapping);
+	/*
+	 * A copy that stopped inside a cluster which was a hole leaves the
+	 * rest of that cluster neither written nor zeroed, but writeback
+	 * allocates the whole cluster and writes only the dirty blocks, so
+	 * the old contents of the cluster would show through.
+	 */
+	if (written && iomap->flags & NTFS_IOMAP_F_WAS_HOLE) {
+		loff_t start = pos + written;
+		loff_t end = min_t(loff_t, round_up(start, vol->cluster_size),
+				   i_size_read(inode));
+		int err = 0;
+
+		if (end > start)
+			err = ntfs_dirty_cluster_tail(inode, start, end);
+		if (err) {
+			ntfs_error(vol->sb,
+				   "Failed to zero [%lld, %lld) of inode 0x%llx after a short write: %d",
+				   start, end, NTFS_I(inode)->mft_no, err);
+			NVolSetErrors(vol);
+		}
+	}
 	__ntfs_write_delalloc_release(inode, pos, length, written, flags,
 				      iomap);
 	filemap_invalidate_unlock(inode->i_mapping);

-- 
2.56.1


