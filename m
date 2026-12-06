Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543265;
	b=dC9rNsXpog18K11CHdlFjiyzTRZ8f1LigPhsDbAXY0thjiVHZhiqzyzKaDDJ6SON+wA5
	 Ddtf5ZUyCK73Q+AdOlafvSyuY9wkQNs+cTBr3vnqzu4CUNaSL7xB5+RW6NZ53Mmype6Fu
	 fztMywyl8OcT09S7jzbwJlp7f+PaU8TNKdR3HkN/xLBxwFXXoGYjeF3IGKcQgRTuIbFk2
	 OhEhBdZZeWCwV6Puhkr+slGVSI9Dv6pWHJ8y4E13MUXzEloZR64zHlYOQmle1vRC7DHZg
	 xvlmrTd9B0dgkahe6kGZGYRCYmfqNkcJJg2kGCGec+rSSkR3O+oWvuSgrseQceUqJLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYsrqSOLJuKDsLuRkjTqM/E1CWiUzMV1LaozxdpViEA=;
	b=ap1H4yXDfhmROPNHUkQgNQAIRK5FWnvc/EBZARIKA0/0ObvP08CHAs+uupududJUuTdI
	 20CKOPhARn6G4mhKjAE+tOJyi5+ATK/0S4zij3E7hwzw5r6kPMDIyDgb3caQYN40ugf/J
	 4zsG6bnO+L6k5ESeZE2Z3jO/xOQ3cq3W1b8EuFzEiy3ZQxLP3jPNs56H5Eel7c5tZ4UjK
	 4iP+gd0OZv6VNqyCOTtPf+n9HXP00ncjKPDrUvycTFcJ2xd5UuW0I1zpydvmdRoL9focA
	 44gjmDpaWKJVx5EtD3RtoLxcdv7PVOenc1MyX2oLhH9+l7b+dnW0y+sPXGZo8sER1Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NGXYUs42;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3341606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 07:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3341606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NGXYUs42
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b546061d58so5365736c88.1
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 23:47:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796543264; x=1797148064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nYsrqSOLJuKDsLuRkjTqM/E1CWiUzMV1LaozxdpViEA=;
        b=NGXYUs42lI0oyDt1DZCcrithPpKeV8zQXFIMmSH1RhAbNh+jtMzFOQp5oYO4yo4BCg
         luskJdR+JEgJK6ZTEAL30KyQCeActZaVfhsX6UT8eRdxNgHxLJVuDEwtSeQ5tWvyheiD
         Lb7Mlvdvvqodpf8MfkzswtYKJuRP8nS26gxbQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796543264; x=1797148064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nYsrqSOLJuKDsLuRkjTqM/E1CWiUzMV1LaozxdpViEA=;
        b=F12P/RC1HPqYiMGjROP4naATVvfhhRF9NCP+/oI7QEnJT1xcMcCgu4+O+wgnyKI+RK
         Ln09tu0OIAC6P3IJYA+u8uzF65lUr1qMYciITK9OyPRUWlYLOBXnDJeJBKJ3TC/AA4eJ
         M2nZ1iAON+OCpiGM4p3ZWMoIBG7Vcl9DjQN9ZHDv6AIFarrAYXRuRXifI02N9slg0wuB
         d2+p73S9fIo49+rf4J/hfcz0R7oppMgrbabB0jijn9WnUoE/hFXZWHgnx0dP3cycJzIH
         HF9ulg9b8W55xe5xCkknOyRwLGLtfsn326FDOQiihM+y1VOtRfgauDYau5NzNhTrsE4m
         lpQQ==
X-Forwarded-Encrypted: i=1; AL+hErE78Wr6ucfONI32BaD+EbxHfYK9YzbSPzoLwLKhWoz73LiedgDlLt8ExcxEGeGCzL7D24qwjNyK9Nw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iOp7QHdOgy5ZTo2OhxGfZqoaUkrMcXFdPbucPJw1SJlGyl+ds
	HkgmcPGMVxMY88iqpnAVH+7LC15BuklWV+dcZfE9kDMkXQUzXYB1mOcUDiCHgnELTFg=
X-Gm-Gg: AZFdTZenVWqJF6wM/2fsh9SkU1bAK/Tab5Y51gjrr29Co1vQuqckW94OHb2yzJ7o8zJ
	P4LpSyLxTG9JrBWPXpUiLYotmk4jEc8pTmDphBOuxbwJGNQuF3nr3z2/O/NcxoSMxHBjJh8LLrr
	ULU1PuBqFh8xSPg1ff4jfRBbEPT+C9h4CtMnZZLCLtNrQgYm3DkBYwRWGpZZWEptYkI3P/9HtnZ
	4+OfkGu8PzEe9472UJU+0CipHoUtvXRYkm26g9xK6DRvl19EmlCRqi0o7Xda2LtKl+j7ILxqnnX
	SHHrExh2dRA712I6vggm8aRRhK8kx9/487Sj5U/qM/azpmkOM4l+2isOC4CA0iF6mOWaFDSQQaR
	GnTbzRnx2wITb85ypuVv6bsriRc8KK4QD/laWhzu65dEInsYITIr7wGUgB2SZL8CxDRbS6hJg7M
	DyoyqNqMGvcXULvGrS69NPtnN0nOzgOkrWhBhadhULLcQOppqw/ZwXf8JhCEwpKifpFCpMZyGY4
	Jo3TjbkAWB4vjMA5QAVo6MB1srekxrB2O+jiopf/duCgUwLYWJzC/9HcPoVqEjpq4geiM1AQQZp
	LeGg3fmG8LnCQHo/weAMzJjJ+/YUU6fvuC/lU6+wDsbJb4nOp2ZtdZM3AfYUkbJ8OqVYP1Aiajt
	++Yd/X0emIRZ5k/NQA3oHmacClbqll7x4fbty8ef63OxZkGSZOGZHpjNStedtgbOw
X-Received: by 2002:a05:7022:282:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1b5d70f1982mr6715851c88.19.1796543264047;
        Sat, 05 Dec 2026 23:47:44 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm23375149c88.2.2026.12.05.23.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:47:43 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: bound the attr node entry count in the other dabtree walkers
Date: Sun,  6 Dec 2026 13:17:39 +0530
Message-Id: <20261206074739.958022-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-attr-node-count.20261206@iiitd.ac.in>
References: <xfs-attr-node-count.20261206@iiitd.ac.in>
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

xfs_da3_node_verify() bounds a da node's entry count only by the larger
of the directory and attr node_ents, since a buffer verifier cannot tell
which tree a node belongs to.  When directory blocks are larger than fs
blocks, an attr node, one fs block, can claim more entries than it holds
and still pass: with "mkfs.xfs -b size=1024 -n size=65536" an attr node
holds 120 entries and the verifier accepts up to 8184.

Commit 3df5e5aaa3bc ("xfs: bound da-node entry count against the correct
geometry") bounds the count by args->geo->node_ents in
xfs_da3_node_lookup_int(), but three other walkers index an attr node's
btree[] by that count without going through it:

 - xfs_attr_node_list_lookup() compares the list cursor's hash with
   btree[i].hashval for every i below the count, so a cursor hash above
   the node's hashes (XFS_IOC_ATTRLIST_BY_HANDLE takes the cursor from
   the caller) reads past the node:

     BUG: KASAN: slab-out-of-bounds in xfs_attr_node_list_lookup+0x2ef/0x760
     Read of size 4 at addr ffff888000a63c00 by task poc/9453
      xfs_attr_node_list_lookup (fs/xfs/xfs_attr_list.c:271)
      xfs_attr_node_list (fs/xfs/xfs_attr_list.c:399)
      xfs_attr_list_ilocked (fs/xfs/xfs_attr_list.c:579)
      xfs_attr_list (fs/xfs/xfs_attr_list.c:596)
      xfs_ioc_attr_list (fs/xfs/xfs_handle.c:456)
      xfs_attrlist_by_handle (fs/xfs/xfs_handle.c:486)

 - xfs_attr3_node_inactive() drops btree[0] with
   xfs_attr3_node_entry_remove(), whose memmove() moves count - 1
   entries down and whose memset() then clears btree[count - 1]:

     BUG: KASAN: slab-out-of-bounds in __xfs_da3_node_remove.isra.0+0x12d/0x270
     Read of size 960 at addr ffff88805432b048 by task kworker/0:1/11
     Workqueue: xfs-inodegc/loop0 xfs_inodegc_worker
      __xfs_da3_node_remove (fs/xfs/libxfs/xfs_da_btree.c:1537)
      xfs_attr3_node_entry_remove (fs/xfs/libxfs/xfs_da_btree.c:1585)
      xfs_attr3_node_inactive (fs/xfs/xfs_attr_inactive.c:229)
      xfs_attr3_root_inactive (fs/xfs/xfs_attr_inactive.c:285) (inlined)
      xfs_attr_inactive (fs/xfs/xfs_attr_inactive.c:371)
      xfs_inactive (fs/xfs/xfs_inode.c:1484)

   and, with kasan_multi_shot, a write of size 8 just past the buffer
   from the memset() (xfs_da_btree.c:1542).

 - xfs_da3_path_shift(), coming down into a node it has not walked
   before, reads btree[count - 1] and may leave blk->index there.  A
   removexattr(2) whose leaf join shifts the path into such a node reads
   past it, and the join's xfs_da3_node_remove() then does the same
   memmove() and memset() on it:

     BUG: KASAN: slab-out-of-bounds in xfs_da3_path_shift+0x801/0x8a0
     Read of size 4 at addr ffff888052db0400 by task poc/9461
      xfs_da3_path_shift (fs/xfs/libxfs/xfs_da_btree.c:2245)
      xfs_attr3_leaf_toosmall (fs/xfs/libxfs/xfs_attr_leaf.c:2275)
      xfs_da3_join (fs/xfs/libxfs/xfs_da_btree.c:1158)
      xfs_attr_node_remove_attr (fs/xfs/libxfs/xfs_attr.c:1552)

Bound the count by the attr geometry in xfs_attr_node_list_lookup() and
xfs_attr3_node_inactive(), and by args->geo in xfs_da3_path_shift(), as
xfs_da3_node_lookup_int() does.  The other readers of node entries
bound the count already (xchk_da_btree_block()), read only btree[0] of
a node whose count is not 0 (xchk_xattr_find_leftmost_leaf(),
xfs_da3_root_join()), use a sibling's count only to see whether it fits
(xfs_da3_node_toosmall()), or work on nodes that
xfs_da3_node_lookup_int() or xfs_da3_path_shift() put in the path.  A
directory node fits the verifier's bound already, since the directory
node_ents is the larger one.

The walkers have trusted the on-disk count since before git.  The
verifier had no bound on it at all until
commit f5ea110044fa ("xfs: add CRCs to dir2/da node blocks"),
which added the one above.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-attr-node-count.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6), with KASAN, the same config and image
before and after.  The three files are the same in xfs/for-next
(ab1a77ab136c), where this applies as is.  Filesystems made with
"mkfs.xfs -b size=1024 -n size=65536", the count of one attr node
raised to 121:

  before   listing with cursor hash 0xffffffff: KASAN in 4 of 4 runs;
           unlink: KASAN in 5 of 5; removexattr(2) as uid 65534 on a
           three-level attr tree: KASAN in 3 of 3
  after    no report in 5, 5 and 4 runs with kasan_multi_shot: listing
           fails with EUCLEAN, and the inactivation and the attr removal
           shut the filesystem down, as other attr fork corruption does
  control  the counts as built (6 and 99): both kernels list, unlink and
           remove as usual, no report

 fs/xfs/libxfs/xfs_da_btree.c |  9 +++++++++
 fs/xfs/xfs_attr_inactive.c   | 13 +++++++++++++
 fs/xfs/xfs_attr_list.c       |  7 +++++++
 3 files changed, 29 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_da_btree.c b/fs/xfs/libxfs/xfs_da_btree.c
index faf88488265c..b7da8130fafb 100644
--- a/fs/xfs/libxfs/xfs_da_btree.c
+++ b/fs/xfs/libxfs/xfs_da_btree.c
@@ -2241,6 +2241,15 @@ xfs_da3_path_shift(
 			blk->magic = XFS_DA_NODE_MAGIC;
 			xfs_da3_node_hdr_from_disk(dp->i_mount, &nodehdr,
 						   bp->b_addr);
+			/*
+			 * As in xfs_da3_node_lookup_int(), bound the count by
+			 * the geometry of the fork we are walking.
+			 */
+			if (nodehdr.count > args->geo->node_ents) {
+				xfs_buf_mark_corrupt(blk->bp);
+				xfs_da_mark_sick(args);
+				return -EFSCORRUPTED;
+			}
 			btree = nodehdr.btree;
 			blk->hashval = be32_to_cpu(btree[nodehdr.count - 1].hashval);
 			if (forward)
diff --git a/fs/xfs/xfs_attr_inactive.c b/fs/xfs/xfs_attr_inactive.c
index a5b69c0fbfd0..c060c4163f05 100644
--- a/fs/xfs/xfs_attr_inactive.c
+++ b/fs/xfs/xfs_attr_inactive.c
@@ -153,6 +153,19 @@ xfs_attr3_node_inactive(
 	}
 
 	xfs_da3_node_hdr_from_disk(mp, &ichdr, bp->b_addr);
+
+	/*
+	 * The node verifier only bounds the count by the larger of the
+	 * directory and attr geometries, and each entry removal below moves
+	 * count - 1 entries; make sure they all fit in this node.
+	 */
+	if (ichdr.count > mp->m_attr_geo->node_ents) {
+		xfs_buf_mark_corrupt(bp);
+		xfs_trans_brelse(*trans, bp);
+		xfs_dirattr_mark_sick(dp, XFS_ATTR_FORK);
+		return -EFSCORRUPTED;
+	}
+
 	parent_blkno = xfs_buf_daddr(bp);
 	if (!ichdr.count) {
 		xfs_trans_brelse(*trans, bp);
diff --git a/fs/xfs/xfs_attr_list.c b/fs/xfs/xfs_attr_list.c
index f751edb930b6..348a0c587ea1 100644
--- a/fs/xfs/xfs_attr_list.c
+++ b/fs/xfs/xfs_attr_list.c
@@ -258,6 +258,13 @@ xfs_attr_node_list_lookup(
 		if (nodehdr.level >= XFS_DA_NODE_MAXDEPTH)
 			goto out_corruptbuf;
 
+		/*
+		 * The node verifier only bounds the count by the larger of the
+		 * directory and attr geometries; don't walk off this node.
+		 */
+		if (nodehdr.count > mp->m_attr_geo->node_ents)
+			goto out_corruptbuf;
+
 		/* Check the level from the root node. */
 		if (cursor->blkno == 0)
 			expected_level = nodehdr.level - 1;
-- 
2.34.1

