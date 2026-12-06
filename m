Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796548871;
	b=e1TKNmuII1ZcxG5VFkDrALDPCMr4WQ5Vh6uAqK6d/GqrSr18q8z2do2iJEaHxZt1+pZ6
	 1oa7i3KxqEHUlV34/u3hNHXMmImDExeF/EpOQqNu00EBEUKlO/eP5QkZJ5WvGIzt/auff
	 0QHnp65yGOKrUItsOe7XnWnl8/tGp5Kc+A8U0GRbH1NAGtm1+T6ume8YJfvjl6k1DzFA8
	 yIwu2tz5EKmH1VqNpS3uAR+cNYDKzQvyaQbf+AkgJiMacY5lChDYVvX6iZWYkE5Jq6XGH
	 DTR3qkXwfBej6gaEP/GReUlpVtTPTHxgpN12fuM9mycCDiIW6lJ2KAGuDAgOZr5pMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796548871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1BOPSZ1F9ujg1UDr5IapN1sOaQS/Ujg4cwsmPcog7bM=;
	b=hYD5mo7zAeXuZRjSpSIXOorZaFtllfXiCuwoAfeeo9q3db7tYfbiVFDNmP9v7UjPWAjP
	 M7sggS69VUys0M+SV48Oamf5/Tpnm4UsfOgwDAg6KG24IZtszVa1CIBDICkzwsul6OiLM
	 0G0mCrXlUyhtf5pAID4u5aBxTFWjvjXI0uXRfnNZ1lkZGzjsuU+LFf+TeQuXj04MdO+B2
	 2dY51wFTzD6O2vKK9Va0CmBZvyl1f6JuOaPdxw/qyBuRzyHKB8crAHLFYgT347qLiH/O4
	 HMFgAkYnkL5fA9z21qWYboI4odaGHP9leJlWdsOT32ipBDc4H7Ey2Y9+26A30xDACPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="Vram/CV0";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07B0606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07B0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Vram/CV0
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so1747987eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 01:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796548870; x=1797153670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BOPSZ1F9ujg1UDr5IapN1sOaQS/Ujg4cwsmPcog7bM=;
        b=Vram/CV0RPmfupI7iRhl9WDcAojYr+RR3MPfVq6KLQIpgl6veALbO1rVNKdNhaxEzP
         f2IYRii4A36p3SLz0wgpqx1V0WzPGwuR/m2kcOG3O8qzlUBFOxoVxXAzBLQ2ZOQsKQRr
         n20zrrvPdSKeMdLc/TbHzDRZrQ0j/9tCs5YMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796548870; x=1797153670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BOPSZ1F9ujg1UDr5IapN1sOaQS/Ujg4cwsmPcog7bM=;
        b=Cu1OzB3MYmPkUVMyAruazfwdl/wAbi+BPAQnaAswy9YJ5sJvHYzXUnUX0DiH1hIvR/
         gM9xu1aj/aYR1K813f0keP54diq0IPZlF3Ej5xU+DVBKCA4qQtG7+mN/ARgprTyoonz6
         jnwcg6BUO+HLVnUh3vIWXOzthjGuimsf49tz5uHWMOep8khIA6PJ/0KjpzzZbbzlh+h+
         wWCZJVNKg5zUB/dVSUwh80pPwBJEAAp54DDEJNuN+i6pxuGvbnSgyXLyaml+MyKZYdSS
         jh9vhpjKl5qYMWGT2cfF/Jt8LPoftJpLoqsrgy9RXk2IFR+UjjQqpLXAEBdklkeRkKY5
         It1A==
X-Forwarded-Encrypted: i=1; AL+hErHKU9eiOBFzVuT3jpYJCb8L4J50B7tmyUIoI7zkxE5NlQK5h0XXP1Yw84a4oxIOl56iwq6ldmVjNcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGeNpayXXTPBvfF7d+I8JpufNy1UcB+xwNmtmgwwU6B+IQXmSN
	cqJosDTRR8/q6m2tDUUUsVnzlkth4VHNMqW6hzE/KBjytwa6VK2E3kHUMUPPYEojoHaMLmG/H9+
	/7HQpPvXhLg==
X-Gm-Gg: AZFdTZfZRcishCD+VZ54/mXN+2NeME2qyjARSTIJXS9F+GxG4APrIcKeZP6sNAeRNDN
	vUGOJbLTFB+UidabxDIdmzqVzc022FSxbJGUx6KhMlGiQwrh6PccdesXE4iY/yDu8lhLy9Vl+Oj
	ZIgONRSL2HUQBAqN4RQ7tgjVwRY8kHaWDUOrhN+k8I/xkPvqfJJflej74gIWSIIuUvcg9whYJyO
	tWkv2S1XPkGAI4MTEHFib8dvXmeFob6beA4I1E2jkR2uTw9+IB7j+VOiI1Dhq2piaw5EktJdqOE
	VDdrcpCXzlI4gVMVgMvqdFLNvc9a03esDo/rkpfz8ugCCuhcGIp53lAJvIiRE+5pGV2+8oQA5Fn
	8JIgFoLGFT3Jh/LTxR9A9fXV67J9nNTf43x19MpmBjW/VKmISZWyOz/egueLVDfNcfd9TbHIBPL
	TfNoSCi+qV8iyLUaFMyvFhVQHtsP96hDISUP5hJ4j3CW8usl/SBCab9yAvK6PKvf1JKfsIsIAAl
	HaPRIKkNTiZhb1elj3Dn+FhZ2qlroAObWApevksWtBQQweApvukW8DUQqA/fs91TbyQbLKfoaqH
	BPs9DcHUxissveSU122zDHDi6zFGPqD51hj6jaX45Lvyx0FuxI6FNDucyDD2LPgujmzVslz2i24
	Tu7xxr9FuwlW3zYVhlPQFhnxgRbQZNNOgFe9R4/1V3eIqg5LtwMBoT22y4h9sNM0rBdXg/zvKwY
	zcGl0DxncMymw=
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-38752199bd4mr6722252eec.36.1796548869877;
        Sun, 06 Dec 2026 01:21:09 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm32801914eec.0.2026.12.06.01.21.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:21:09 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	Hongling Zeng <zenghongling@kylinos.cn>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check that the names fit before joining two attr leaves
Date: Sun,  6 Dec 2026 14:51:04 +0530
Message-Id: <20261206092104.1075084-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-attr-leaf-join.20261206@iiitd.ac.in>
References: <xfs-attr-leaf-join.20261206@iiitd.ac.in>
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

When an attr leaf gets small, xfs_attr3_leaf_toosmall() decides whether
it can be joined with a sibling from the usedbytes in the two headers,
and xfs_attr3_leaf_unbalance() then moves the entries of one into the
other with xfs_attr3_leaf_moveents(): into a temporary leaf if the kept
leaf has holes, or else right below the kept leaf's firstused.
xfs_attr3_leaf_moveents() places each name by its real size:

	ichdr_d->firstused -= tmp;
	...
	entry_d->nameidx = cpu_to_be16(ichdr_d->firstused);
	...
	memmove(xfs_attr3_leaf_name(leaf_d, desti),
		xfs_attr3_leaf_name(leaf_s, start_s + i), tmp);

and only ASSERTs, compiled out without CONFIG_XFS_DEBUG or
CONFIG_XFS_WARN, check that firstused stays above the entry table.

The leaf verifier does not relate usedbytes to the names, so a leaf
that understates it gets joined with a sibling it does not fit with.
firstused, 32 bits in core, then wraps below zero, nameidx keeps its
low 16 bits, and the name is copied to the leaf + (firstused & 0xffff),
almost 64KiB past its start.  With 1KiB blocks and a leaf holding four
212-byte local attrs whose usedbytes says 212 instead of 848, removing
one of them joins the other three with a sibling that holds two more,
1060 bytes of names for a 1024-byte block, and the last name goes to
the temporary leaf + 65500:

  BUG: KASAN: slab-out-of-bounds in xfs_attr3_leaf_moveents.constprop.0
  Write of size 212 at addr ffff8880224777dc by task poc/9462
   __asan_memmove (mm/kasan/shadow.c:95)
   xfs_attr3_leaf_moveents (fs/xfs/libxfs/xfs_attr_leaf.c:2815)
   xfs_attr3_leaf_unbalance (fs/xfs/libxfs/xfs_attr_leaf.c:2532)
   xfs_da3_join (fs/xfs/libxfs/xfs_da_btree.c:1163)
   xfs_attr_node_remove_attr (fs/xfs/libxfs/xfs_attr.c:1552)
   xfs_attr_set_iter (fs/xfs/libxfs/xfs_attr.c:934)

KASAN sees the write only when that address happens to be poisoned;
otherwise the copy is done.

usedbytes is not the only way there.  A kept leaf without holes takes
the dropped names right below its firstused, which assumes that its
names are packed from the end of the block down to firstused, and
nothing checks that.  A sibling whose lowest name sits just above its
entry table, with firstused there too, holes 0 and usedbytes right, is
something neither the verifier nor xfs_repair -n objects to, and when
its neighbour is joined into it the dropped name goes past its buffer
in the same way.  So a usedbytes check in the verifier would not be
enough; only the join knows how much has to fit where.

Check, before moving anything, that the dropped names, and for the
temporary leaf the kept names as well, fit together with the merged
entry table below the kept leaf's firstused or in the block, sizing
them with xfs_attr_leaf_entsize() as xfs_attr3_leaf_moveents() does,
and report corruption if they do not.  A consistent pair always fits,
since xfs_attr3_leaf_toosmall() keeps a quarter of the block spare.

The join has trusted these header fields since before git.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-attr-leaf-join.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6), with KASAN, the same config and image
before and after.  The three files are the same in xfs/for-next
(ab1a77ab136c), where this applies as is.  1KiB blocks, the removal
done as uid 65534:

  before   usedbytes 212 for 848: KASAN write of 212 bytes at the
           temporary leaf + 65500 in 5 of 5 runs, titled
           slab-out-of-bounds, slab-use-after-free or use-after-free
           after whatever lay there; in one more run KASAN did not
           flag it and the copy was done; the fuzzer's own program:
           1 of 1.  The kept leaf with firstused lowered: KASAN write
           at that leaf + 65424, 1 of 1
  after    no report in 5 runs of our program and 1 of the fuzzer's:
           "Internal error need > room" from xfs_attr3_leaf_unbalance(),
           removexattr(2) fails with EUCLEAN and the filesystem shuts
           down, nothing moved; the lowered firstused: the same, 1 of 1
  control  usedbytes as built, three removals, the third joining the
           leaf with its sibling through the temporary leaf: no report
           on either kernel, 2 runs each, the merged leaf holds 3
           entries and 636 bytes

Overlapping names can still overflow the same way when a leaf is
compacted on setxattr; the report has the details and we will send that
separately.

 fs/xfs/libxfs/xfs_attr_leaf.c | 31 ++++++++++++++++++++++++++++++-
 fs/xfs/libxfs/xfs_attr_leaf.h |  6 +++---
 fs/xfs/libxfs/xfs_da_btree.c  |  5 ++++-
 3 files changed, 37 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_attr_leaf.c b/fs/xfs/libxfs/xfs_attr_leaf.c
index 82932b5c02fd..49a021d2ba65 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.c
+++ b/fs/xfs/libxfs/xfs_attr_leaf.c
@@ -2442,7 +2442,7 @@ xfs_attr3_leaf_remove(
 /*
  * Move all the attribute list entries from drop_leaf into save_leaf.
  */
-void
+int
 xfs_attr3_leaf_unbalance(
 	struct xfs_da_state	*state,
 	struct xfs_da_state_blk	*drop_blk,
@@ -2453,6 +2453,9 @@ xfs_attr3_leaf_unbalance(
 	struct xfs_attr3_icleaf_hdr drophdr;
 	struct xfs_attr3_icleaf_hdr savehdr;
 	struct xfs_attr_leaf_entry *entry;
+	unsigned int		need;
+	unsigned int		room;
+	int			i;
 
 	trace_xfs_attr_leaf_unbalance(state->args);
 
@@ -2460,6 +2463,31 @@ xfs_attr3_leaf_unbalance(
 	xfs_attr3_leaf_hdr_from_disk(state->args->geo, &savehdr, save_leaf);
 	entry = xfs_attr3_leaf_entryp(drop_leaf);
 
+	/*
+	 * xfs_attr3_leaf_toosmall() decided that both leaves fit in one from
+	 * the usedbytes in their headers, and a save leaf without holes takes
+	 * the dropped names right below its firstused.  Nothing checks either
+	 * against the names, and xfs_attr3_leaf_moveents() lowers firstused
+	 * by the real size of each name it moves without checking that it
+	 * stays above the entry table.  Check that the names fit before
+	 * moving any of them.
+	 */
+	need = xfs_attr_leaf_entries_end(savehdr.count + drophdr.count,
+					 save_leaf);
+	for (i = 0; i < drophdr.count; i++)
+		need += xfs_attr_leaf_entsize(drop_leaf, i);
+	if (savehdr.holes == 0) {
+		room = savehdr.firstused;
+	} else {
+		room = state->args->geo->blksize;
+		for (i = 0; i < savehdr.count; i++)
+			need += xfs_attr_leaf_entsize(save_leaf, i);
+	}
+	if (XFS_IS_CORRUPT(state->mp, need > room)) {
+		xfs_da_mark_sick(state->args);
+		return -EFSCORRUPTED;
+	}
+
 	/*
 	 * Save last hashval from dying block for later Btree fixup.
 	 */
@@ -2548,6 +2576,7 @@ xfs_attr3_leaf_unbalance(
 	 */
 	entry = xfs_attr3_leaf_entryp(save_leaf);
 	save_blk->hashval = be32_to_cpu(entry[savehdr.count - 1].hashval);
+	return 0;
 }
 
 /*========================================================================
diff --git a/fs/xfs/libxfs/xfs_attr_leaf.h b/fs/xfs/libxfs/xfs_attr_leaf.h
index 72639efe6ac3..0b39cd62799b 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.h
+++ b/fs/xfs/libxfs/xfs_attr_leaf.h
@@ -91,9 +91,9 @@ int	xfs_attr3_leaf_list_int(struct xfs_buf *bp,
 int	xfs_attr3_leaf_init(struct xfs_trans *tp, struct xfs_inode *dp,
 				xfs_dablk_t blkno);
 int	xfs_attr3_leaf_toosmall(struct xfs_da_state *state, int *retval);
-void	xfs_attr3_leaf_unbalance(struct xfs_da_state *state,
-				       struct xfs_da_state_blk *drop_blk,
-				       struct xfs_da_state_blk *save_blk);
+int	xfs_attr3_leaf_unbalance(struct xfs_da_state *state,
+				 struct xfs_da_state_blk *drop_blk,
+				 struct xfs_da_state_blk *save_blk);
 /*
  * Utility routines.
  */
diff --git a/fs/xfs/libxfs/xfs_da_btree.c b/fs/xfs/libxfs/xfs_da_btree.c
index faf88488265c..9009601cd087 100644
--- a/fs/xfs/libxfs/xfs_da_btree.c
+++ b/fs/xfs/libxfs/xfs_da_btree.c
@@ -1160,7 +1160,10 @@ xfs_da3_join(
 				return error;
 			if (action == 0)
 				return 0;
-			xfs_attr3_leaf_unbalance(state, drop_blk, save_blk);
+			error = xfs_attr3_leaf_unbalance(state, drop_blk,
+							 save_blk);
+			if (error)
+				return error;
 			break;
 		case XFS_DIR2_LEAFN_MAGIC:
 			error = xfs_dir2_leafn_toosmall(state, &action);
-- 
2.34.1

