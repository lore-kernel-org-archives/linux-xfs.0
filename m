Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692964;
	b=vNj5y4qj07QOV8hRnzx2FFCfY+2FyXk8WoXQVXgtccL/91Vv0YpiXO+r8cHTGLb538/F
	 8NKa2XJVp7KUwk7unvSEQrKUwFPApS0OiP/zH4CKI6102mYnxhAiDGRCAJ1b/s/292oyn
	 jJFhcCXWb9N+kbf1vI9c+o04h6NJG+4apDeETVYKIXZ2zeAvPAZJ3JtsouBa5uTyQakrl
	 mAV7S+SxD3SEIG4ax+35kKePAEAUknV1jTcdgCR5tWOFEJ0Phms6Dpzyiu/ZVN7qnaO3q
	 gdPMpE5LEjiYRVEhFOMdOERYCDAYH3V/8UG5RZWOowO1GIWtTyKRUnIZYmktfEAkVJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692964;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AiX9tDlfDN6BmEFdAPX48c2B0PUf1t0w9NVsAWVoKg4=;
	b=SHTpNUDDzjUStyFstIpkpMsHx+9tV+ilc7Nk7DtieA5gO0VjrHwVW3UedEOq/tlsHU9U
	 bGUTWJalyvvj9JBVDhq7rhOMEsjUokYIrZku3SNOYZaG1aFB4kZ8vbv8XaCVMC0vdb43M
	 nSfRSQOKTUXPlatTu+zjsirWeBi11RFX31qvqQP8TBIXx0muljDCQ3OQn5OXTHuPWgq0W
	 Mlqbs8JEiw/sJhAuu6gVdT2FHlbAp93a+PGp5falDAfuOCC0ANOpcm0IYYbeOloJQkr5O
	 FeH3cDBn66YXexiXG864+Qtq7y5yl8D91tcfm4O+hWwKrqJcQdITexxqygOJbZYUy4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJf65NPH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C997560A3816;
	Tue,  8 Dec 2026 01:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PJf65NPH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692964;
	b=MQUdmtKkXjI8SErIXSvj2jEwjy4OfXbkZkqfB50/0U/Va+cfcAfUXLhjsolD06pJRRYv
	 ZJetxqgLsGknPVE540TOZaDQpZmeBuD3dPFd/xO8raZbJMUmd+EmyUik6udMnnl3m9rTU
	 I51/j9dyjGkXxhg3/f9JHcDH5Atk2enP6wkpz6x5AORDELEbxOSuM5+YyLdfkFINK33xy
	 rF8MziKOubzEBmRRaa1Lo5Ra4ls1hKY1CwrgJaCwIUZvm6ed0yAAZzTp+ivVtG98bcLiP
	 w8pCFbrXmxlrZ36lTTCNvX0HrjOoszso9ZcDB5UF5zBA6pOUxACMOO2G4kMTkrkOCqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AiX9tDlfDN6BmEFdAPX48c2B0PUf1t0w9NVsAWVoKg4=;
	b=DebMcxEGC87kbKP1rkXA0rzNY4vS4qnbMZElRtzg3U2a8gZohxF/kOAK0YMmd+V3wS7o
	 RVPXeNNKWYVFl04ZdhMoLRnXJqMMjSbdp+PikJEpS+a+bZBZtTXbnWdmgljQTObS491/o
	 LJf4UmQ2TaC5esiqlMrAA0QyTikZ5Wx63KflyLZJKIScpUJGal6yjCTqwmCMeT4zavAre
	 8g6KOxSp14No/ocv+PW1A6m7lTLIMdqAjumMguuoF6i+e3EOm7VUrDTpaB5Bx3ewNwOzS
	 gMfXZ1tw8FKXye4zHNVssFGHizwdQcVbj/exfPbIowsfJJE7LJ+pxWHi/WQyWkP5/6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E89F41F00A14;
	Tue,  8 Dec 2026 01:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692964;
	bh=AiX9tDlfDN6BmEFdAPX48c2B0PUf1t0w9NVsAWVoKg4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PJf65NPHB3fw9luIkN/qfVqbyh2/5z96Ys1lDgXwg7wURZR6LmOYfzzamjRolbodF
	 tCg8CB3LwlEZDvXxPz1FBn7t1lfjRL3IYPNwLtdeRx/6cB3gYJqyOKYLYTiPsQSTpa
	 f40tu/GOqFYFSC1F2t4vKPNJbRrqa82cmX5qmZiVkYXvlALLpgXdGq3X/K/W9HgWNs
	 mWwrpjh6JZ9u7DtcaEIRIQy/DQ+RHEV59kIZb4zKApCxJmAem+IXjIJE8fZvA/cR8o
	 9IP8P/xmRX7U4XCadhogbOVWF/KquAyp/e3mWtKoir2XjajyASfCj75g8fs2eg+YAD
	 JRgnwaWIysS1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B21A51048;
	Tue,  8 Dec 2026 01:22:42 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:50 +0100
Subject: [PATCH v6 16/16] ntfs: write through the page cache when direct
 I/O hits a hole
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-16-90dd30989711@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4748;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=GiD7E8Ztp1HirzlYZrk5Maz04n1lk5N7umo7qFpZ2bU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6Lv3Z5pz5Ee6ad24cCHslvPzK0+POTouXsChe/Tux
 pVXi4ovd5SyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiZ3gZGQ7OeDw/Z5XSCf4w
 r8gyzSnnmW5r7Iuf0MrVZrjgZlj2qlSG/4HvvuXOWF27q27m2YmL5dWXXUiu2Rd7YuYk4dPvkrW
 XhfAAAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A direct I/O write into a hole allocates the clusters in
ntfs_write_da_iomap_begin_non_resident(): ntfs_attr_map_cluster() puts
the new cluster numbers into the runlist, and the data reaches them
only when the bios complete.  Buffered reads that do not take the inode
lock (page faults, splice()), and any read once an asynchronous write
has dropped it, map the new clusters in that window and read what they
held before, data of deleted files.  The partial clusters at the start
and the end of the write are zeroed on disk only after the runlist
shows them, which opens the same window for the parts the write does
not cover; a reader can leave the old data in the page cache there.
initialized_size covers the write before it is issued, so appending
writes are affected as well.

Reproducer: fill the free space of a volume with a marker pattern and
delete it, create a sparse file, and fill its holes with O_DIRECT
writes while other processes read the clusters being written through
new mappings and splice() after dropping the page cache.  The marker
shows up within the first two writes, with 4 KiB and with 64 KiB
clusters.

NTFS has no unwritten extents to hide the clusters until the data is
there, so do what ext2 and gfs2 do: ->iomap_begin() returns -ENOTBLK
for a hole instead of allocating, and ntfs_dio_write_iter() writes the
rest of the request through the page cache with delayed allocation,
then writes it back and invalidates the page cache as before.
Overwrites of allocated clusters stay direct.  The only clusters direct
I/O still allocates are those of a delalloc run whose folios are gone
(writeback failed to allocate it); zero them on disk before the runlist
shows them, like a write fault does, instead of zeroing only the partial
clusters at the edges after they are mapped.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/iomap.c | 37 ++++++++++++++-----------------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 949a1dc6849..4a648c0aa8c 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -718,6 +718,16 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	zero_new = (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
 		    (offset | length) & vol->cluster_size_mask) ||
 		   ntfs_iomap_flags & NTFS_IOMAP_FLAGS_ZERO_NEW;
+	/*
+	 * Direct I/O does not fill holes: the new clusters would be in the
+	 * runlist, readable by buffered reads, page faults and splice(),
+	 * before the data reaches them.  ntfs_dio_write_iter() writes the
+	 * rest of the request through the page cache instead.  It can still
+	 * allocate a delalloc run whose folios are gone (writeback failed to
+	 * allocate it), so zero what it allocates before the runlist shows it.
+	 */
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO)
+		zero_new = true;
 	down_write(&ni->runlist.lock);
 	/*
 	 * ntfs_writeback_range() checked the uncopied range under an earlier
@@ -733,11 +743,14 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	}
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
-			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
+			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
+					    NTFS_IOMAP_FLAGS_DIO), zero_new);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
 		return err;
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn == LCN_HOLE)
+		return -ENOTBLK;
 
 	iomap->bdev = inode->i_sb->s_bdev;
 	iomap->offset = offset;
@@ -757,28 +770,6 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
-	if (balloc == true) {
-		if (flags & IOMAP_DIRECT) {
-			loff_t end = offset + length;
-
-			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
-					end < ni->initialized_size))
-				err = ntfs_dio_zero_range(inode,
-							  start_lcn <<
-							  vol->cluster_size_bits,
-							  vol->cluster_size);
-			if (!err && lcn_count > 1 &&
-			    (iomap->length & vol->cluster_size_mask &&
-			     end < ni->initialized_size))
-				err = ntfs_dio_zero_range(inode,
-							  (start_lcn + lcn_count - 1) <<
-							  vol->cluster_size_bits,
-							  vol->cluster_size);
-		}
-		if (err < 0)
-			return err;
-	}
-
 	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
 	    iomap->offset + iomap->length > ni->initialized_size) {
 		err = ntfs_attr_set_initialized_size(ni,

-- 
2.56.1


