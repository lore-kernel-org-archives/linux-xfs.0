Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951212;
	b=eYqYdpI74kLURtrAbc3GdetknwfTZ0QTyI/D+OshAExU3yGvxk9yidhwSkT/vVi4ydrO
	 UiLJdhtcVMxuMZPHy9vB3qNgrrw5jjelFidujsrfhPAlr9aaFF6yjJBzEQ4BQNYY15jrk
	 pMBK13okU2Vg6pCaWKam20HD0aDYB9Y9N45kCwrx9RmUHExVx6j83rcPb0NGq1i07XRLU
	 OBIWyCQW62V8aBMzCyRrDAoN+Ha6EXeNpFkdzLLD5zB5cFpU7/+6Pt4k7x9G1pFZc2mkJ
	 BXSXx/5IcLYOFknN4pZKupUqHonYjTyZrJ16CeaW6nnfNZjH5iV8vfZKf67bKEOwIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fNU+ggt55aWUp1aE+UKqaritpGxFXMU/gnwR8MR8ZU=;
	b=V4G3EBp3lbKsKHn0fj56WzyFw2sZuf9raazHYybAhVmvoprpYYpHpPhHedKwz8fAileV
	 +YMHl7QnZi9i804ZD062Wc3qALiXgLHOYAYB4P3Uk594DVcDbp0kYKR9yC9pkc/FNuqCX
	 xdu/l+/YMCq548VTiSKSxti+yjRrbuktnJXdHQ9me+AJNCFwJncFhrlFKnkmoMGTTyab6
	 oXPV/i3qkKrf1njDoXyKtnh28Y+yRLy/2fLcWV7eMIbgpEtO99rGTSHLYsH0h3ZTEPXpJ
	 lyMuhS3zNm7hPYTvb7jgXKsb61WqScUlQJL8n2avfbDnSKhngljnST+gVpDTuPfoU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzsREGYb;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A24E606A691
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A24E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rzsREGYb
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4d5e645d1so2608507b3.1
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951211; x=1797556011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/fNU+ggt55aWUp1aE+UKqaritpGxFXMU/gnwR8MR8ZU=;
        b=rzsREGYbuyytHB3RG0A1djxluqaPXfNjrYAKxjbWvJkFBsin9Nh6xEKlNENGxhLRkP
         vU898chm4yXiDRuKW0iot9Qpj9Ip/Fv6vi2UowWaDaIj5EQA2hVXC0XezEJAmm0gDVEC
         YSoB+SoxqVoy9ZJT084cMAVZcjqgHw1HbC5ifWL28w6e7AMf+9aj/FKixDLlssGvzF1f
         YH0ntiF2NKEBYe+UQiX939wBbJVEU+dqRUZYGj3LI3/2CgXG3YXskI1RvO8axzggXsh0
         X+8rP2/y2M/l4jV3XcFdtd5Lbk/T51LNa9XHIgP0/iJEKEgho8CBenCsAihOiliGoEGk
         imEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951211; x=1797556011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/fNU+ggt55aWUp1aE+UKqaritpGxFXMU/gnwR8MR8ZU=;
        b=BWBGDYQMKwrVvFRWVN1Zit8xymj1XWpSX5zVwLvVtGstT/PNEEXHf3yvDXxxPFVRRB
         m3jTwRp/DGY61kT3hUJs5YF3LvPe7FziW0Pk3aUdqHFxYoouTqZSBdX4FilCQ1TLGy0k
         YWkLsMoDWuWaIq/KzrBHyNd+nsgkMrzZd9FHLBR6BrSXwF1oRieOfNwsvvhO4GT2E3U6
         ZyxsIlaAgqdUB8XEvbTm5UhPnsYuGz8NiikAOgEEtue1tZD0ZlJEYVog4R10aA/vO2JB
         MIwOXYBN1wsjZohso5og9jt9izfAfundP2cUGmMJcLvGbE2LLMeyO8wdHuh7n9A19quq
         WkCA==
X-Forwarded-Encrypted: i=1; AL+hErEryy4TroS+H1vImvY/9VQ1Jpg/NQ8BsTfmvgWj0pn5LtF1i+SOinqTSYv5MZNwmQXpKqUWTzlSKqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+D5p9EOwWI0aD0izbi6wpwH1c/IFdrOlUt5C4L4qHshXBMsXxF
	G5BBy2Fn+vvw/TE6x8eEUZIsnRfsK+zXlP5PZnV1w6wrxbk1bw+ImeVJl/B4dM9whv8=
X-Gm-Gg: AZFdTZeEH2ew4HMib+Iw5an0eMCGAJ8BkU7cx/PSvc1xD8RwYpSIMT1z4jOi80hHPDJ
	P54RZqf9SdAjnfaKkyvbnqwQIKF0Z42p98YH2+MOzmemZ7HuC0Nm1bpwyGCW0sf5Qbxb1laUuk6
	xtSyOXiwYj3/ZVvBSt+rvkaTczbHzRXfZuV1Wez41g2FPgHeXzM6km6W9hh5sPMnS/RjpmzJhqb
	yHM++fetmZ4c4mZloZnuM08sKfpwfz2Ggp94q7uATYQcfUeExajHuDCe7KdiuTgOrRznTxvLW6r
	WhzGuVLmvFPpjvzy5XSBJEHtdjyo6Eys+d6dE0BM1fwSMCOri9jQo9tIrpthwKkCv+UPBrQ4IyR
	iPE+HUoFLvIiN9WJ/5CzeEhWGK65JIB24aa62PPxSoyth+8tRuQYj5Jsq3QRod46xpWaPGmE7G7
	cdcTVIfV9qqS80fNLa6WRqwj4VK05TjDWx6rp4T/eeIu1pdPjGzVnPWidxKEHtW9uuXASUzoKEz
	fQ6icFgvjaUurtFWdrd4P5adSRuEckx9Jv8z9Dlf9cX4Feh7DPDdjthtnsxuypr8LWWtdmZyHpA
	auUWhnzycGs9pXczbQd2y2lPhP+VVMw/b5jqU8EaHvYrmWNil4fbwi7psQtSyg1sG7crM7u/Zka
	jlkyweXdpwBUY50/j6ipGEu74OvdueWdaQ98GwF5UA161aDpKA1/sH9iu0Dr9M7hiwWCsHKY=
X-Received: by 2002:a05:690c:c05c:b0:8b3:2d65:2c80 with SMTP id 00721157ae682-8b75eb080f5mr3221737b3.54.1796951211315;
        Thu, 10 Dec 2026 17:06:51 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:50 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v6 04/11] hfsplus: rework hfsplus_get_block() logic
Date: Thu, 10 Dec 2026 17:06:26 -0800
Message-ID: <20261211010633.502503-5-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

Split the extent-lookup/allocate logic out of hfsplus_get_block() into
a new hfsplus_map_extent(), which reports the mapping as
(dblock, max_blocks, balloc) instead of filling in a buffer_head.
hfsplus_get_block() becomes a thin wrapper around it for the
buffer_head-based callers (B-tree metadata, symlinks).

No functional change to the existing buffer_head path. This is
preparation for the iomap-based regular file I/O path added in a
later patch, which will call hfsplus_map_extent() directly.

cc: Christoph Hellwig <hch@lst.de>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Acked-by: Darrick J. Wong <djwong@kernel.org>
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfsplus/extents.c    | 133 ++++++++++++++++++++++++++++------------
 fs/hfsplus/hfsplus_fs.h |   2 +
 2 files changed, 96 insertions(+), 39 deletions(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index f910699338e5..7410704b9fe3 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -48,18 +48,27 @@ static void hfsplus_ext_build_key(hfsplus_btree_key *key, u32 cnid,
 	key->ext.pad = 0;
 }
 
-static u32 hfsplus_ext_find_block(struct hfsplus_extent *ext, u32 off)
+/*
+ * Find the disk allocation block for 'off' within an 8-entry
+ * extent record, and the number of further allocation blocks
+ * that are contiguous with it in the same extent entry.
+ */
+static u32 hfsplus_ext_find_block(struct hfsplus_extent *ext, u32 off,
+				  u32 *dblock)
 {
 	int i;
 	u32 count;
 
 	for (i = 0; i < HFSPLUS_FORK_EXTENT_COUNT; ext++, i++) {
 		count = be32_to_cpu(ext->block_count);
-		if (off < count)
-			return be32_to_cpu(ext->start_block) + off;
+		if (off < count) {
+			*dblock = be32_to_cpu(ext->start_block) + off;
+			return count - off;
+		}
 		off -= count;
 	}
 	/* panic? */
+	*dblock = 0;
 	return 0;
 }
 
@@ -302,9 +311,12 @@ int hfsplus_ext_load_alloc_file(struct super_block *sb)
 
 /*
  * Map @ablock of the allocation file, which lies beyond its extents in
- * the volume header. Returns 0 if it is not allocated.
+ * the volume header. On success, *dblock is the disk allocation block
+ * backing @ablock and the number of contiguous blocks starting from it
+ * is returned. Returns 0 if @ablock is not allocated.
  */
-static u32 hfsplus_ext_alloc_file_block(struct super_block *sb, u32 ablock)
+static u32 hfsplus_ext_alloc_file_block(struct super_block *sb, u32 ablock,
+					u32 *dblock)
 {
 	struct hfsplus_alloc_file *alloc_file = &HFSPLUS_SB(sb)->alloc_file;
 	struct hfsplus_overflow_extents *overflow = &alloc_file->overflow;
@@ -315,44 +327,55 @@ static u32 hfsplus_ext_alloc_file_block(struct super_block *sb, u32 ablock)
 	for (i = 0; i < overflow->count; i++) {
 		start_block = be32_to_cpu(overflow->extents[i].start_block);
 		count = be32_to_cpu(overflow->extents[i].block_count);
-		if (off < count)
-			return start_block + off;
+		if (off < count) {
+			*dblock = start_block + off;
+			return count - off;
+		}
 		off -= count;
 	}
 	return 0;
 }
 
-/* Get a block at iblock for inode, possibly allocating if create */
-int hfsplus_get_block(struct inode *inode, sector_t iblock,
-		      struct buffer_head *bh_result, int create)
+/*
+ * Find or allocate a sequence of allocation blocks.
+ *
+ * Looks up the allocation block at 'ablock' for inode, extending the
+ * file (via hfsplus_file_extend(), in clump_blocks-sized chunks) when
+ * 'create' is set and 'ablock' lies beyond the current allocation.
+ *
+ * On success, *dblock is the disk allocation block backing 'ablock',
+ * and *max_blocks is the number of further allocation blocks that are
+ * contiguous with it (i.e. the remaining length of the extent entry
+ * that contains 'ablock'), which may be smaller than the whole file's
+ * remaining allocation when the fork is fragmented across several
+ * extent entries. If a new extent had to be allocated to satisfy the
+ * request, *balloc (when non-NULL) is set to true.
+ */
+int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
+			u32 *dblock, u32 *max_blocks, bool *balloc)
 {
-	struct super_block *sb = inode->i_sb;
-	struct hfsplus_sb_info *sbi = HFSPLUS_SB(sb);
 	struct hfsplus_inode_info *hip = HFSPLUS_I(inode);
-	int res = -EIO;
-	u32 ablock, dblock, mask;
-	sector_t sector;
-	int was_dirty = 0;
+	int was_dirty;
+	int res;
 
-	/* Convert inode block to disk allocation block */
-	ablock = iblock >> sbi->fs_shift;
+	if (balloc)
+		*balloc = false;
 
-	if (iblock >= hip->fs_blocks) {
+	if (ablock >= hip->alloc_blocks) {
 		if (!create)
-			return 0;
-		if (iblock > hip->fs_blocks)
 			return -EIO;
-		if (ablock >= hip->alloc_blocks) {
-			res = hfsplus_file_extend(inode, false);
-			if (res)
-				return res;
-		}
-	} else
-		create = 0;
+		res = hfsplus_file_extend(inode, false);
+		if (res)
+			return res;
+		if (balloc)
+			*balloc = true;
+	}
 
 	if (ablock < hip->first_blocks) {
-		dblock = hfsplus_ext_find_block(hip->first_extents, ablock);
-		goto done;
+		*max_blocks = hfsplus_ext_find_block(hip->first_extents,
+						     ablock,
+						     dblock);
+		return 0;
 	}
 
 	switch (inode->i_ino) {
@@ -360,11 +383,11 @@ int hfsplus_get_block(struct inode *inode, sector_t iblock,
 		return -EIO;
 
 	case HFSPLUS_ALLOC_CNID:
-		dblock = hfsplus_ext_alloc_file_block(sb, ablock);
-		if (!dblock)
+		*max_blocks = hfsplus_ext_alloc_file_block(inode->i_sb, ablock,
+							   dblock);
+		if (!*max_blocks)
 			return -EIO;
-		else
-			goto done;
+		return 0;
 
 	default:
 		/* continue logic */
@@ -384,11 +407,44 @@ int hfsplus_get_block(struct inode *inode, sector_t iblock,
 		mutex_unlock(&hip->extents_lock);
 		return -EIO;
 	}
-	dblock = hfsplus_ext_find_block(hip->cached_extents,
-					ablock - hip->cached_start);
+	*max_blocks = hfsplus_ext_find_block(hip->cached_extents,
+					     ablock - hip->cached_start,
+					     dblock);
 	mutex_unlock(&hip->extents_lock);
 
-done:
+	if (was_dirty)
+		mark_inode_dirty(inode);
+
+	return 0;
+}
+
+/* Get a block at iblock for inode, possibly allocating if create */
+int hfsplus_get_block(struct inode *inode, sector_t iblock,
+		      struct buffer_head *bh_result, int create)
+{
+	struct super_block *sb = inode->i_sb;
+	struct hfsplus_sb_info *sbi = HFSPLUS_SB(sb);
+	struct hfsplus_inode_info *hip = HFSPLUS_I(inode);
+	u32 ablock, dblock, mask, max_blocks;
+	sector_t sector;
+	int res;
+
+	/* Convert inode block to disk allocation block */
+	ablock = iblock >> sbi->fs_shift;
+
+	if (iblock >= hip->fs_blocks) {
+		if (!create)
+			return 0;
+		if (iblock > hip->fs_blocks)
+			return -EIO;
+	} else
+		create = 0;
+
+	res = hfsplus_map_extent(inode, ablock, create, &dblock, &max_blocks,
+				  NULL);
+	if (res)
+		return res;
+
 	hfs_dbg("ino %llu, iblock %llu - dblock %u\n",
 		inode->i_ino, (long long)iblock, dblock);
 
@@ -402,9 +458,8 @@ int hfsplus_get_block(struct inode *inode, sector_t iblock,
 		hip->phys_size += sb->s_blocksize;
 		hip->fs_blocks++;
 		inode_add_bytes(inode, sb->s_blocksize);
-	}
-	if (create || was_dirty)
 		mark_inode_dirty(inode);
+	}
 	return 0;
 }
 
diff --git a/fs/hfsplus/hfsplus_fs.h b/fs/hfsplus/hfsplus_fs.h
index ea2b5ac75c71..ca28f79f0140 100644
--- a/fs/hfsplus/hfsplus_fs.h
+++ b/fs/hfsplus/hfsplus_fs.h
@@ -479,6 +479,8 @@ int hfsplus_ext_write_extent(struct inode *inode);
 int hfsplus_ext_load_alloc_file(struct super_block *sb);
 int hfsplus_get_block(struct inode *inode, sector_t iblock,
 		      struct buffer_head *bh_result, int create);
+int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
+			u32 *dblock, u32 *max_blocks, bool *balloc);
 int hfsplus_free_fork(struct super_block *sb, u32 cnid,
 		      struct hfsplus_fork_raw *fork, int type);
 int hfsplus_file_extend(struct inode *inode, bool zeroout);
-- 
2.53.0

