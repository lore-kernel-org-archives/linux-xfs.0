Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560904;
	b=IOZR6En4+Q9zW71gR3u1Zd9aL7PfOfH8sywIxq8Fr+yaPIDVy8mAnN61zQyWToU+lrEx
	 aL58Qtfkto2D66oSERENJ2tvl+uYQ8Mcu8RinETG32PHLsP2B6eCW6aDwXye1ercjKWN5
	 GXWu+dFMyUE8/c06EqD5LWramKreC1ZD8uTDtLkSBCrNDOuNZnUS6fRbjctx9TUwTXOvT
	 lhKbgQiFg2nI9HSkG83LqCoxm+8iFWLmxZUh2WCi6SsQZzIMomplcvQDEt4U6umDoZUpU
	 AfZORVtFv7I/0/nJjvQ3dC61OggcBKIbd4RDHzYz4xtK5A5cEve2bRjP+wU7ki0zekw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9/aBuvSjrtshc5FCqbJSo0gpIbnpurREC1PFDaXM0hw=;
	b=Z64lOYSt0+AltFPcLmsR1XAaAW+F6Lp1HMGk/9AgYpp/vLssLrEgFAH6fDdnxQKQBC9f
	 kMf5kbhbSUeldMOl0ePlJLDpu3j8nmi/P1zWI81U2MvxF4oDpajIJLBVZqoGS0/sV2IOT
	 kPNrZQkOlhZUkkGeHy6K0bJuEiqW/JPotBM68tBZFWV5EKxbwilyWw6tXl/DMfQVyI4k6
	 yS4JxKQ64g0dxcfd7C/wYD+yluTyj0VXzkgBMpHnEwnYRPf5PO4sUYT6caEyRakSAs3o8
	 UDAFaJyRmIrPdF+3YgsbeR3z4Oj/mD8wVwpOpTZQgRdZMe5n5j4SZQN0nyLHZqHyrCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=UPq2WkRE;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1574A606A321
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1574A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=UPq2WkRE
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-3282db206d3so1937165eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560903; x=1797165703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/aBuvSjrtshc5FCqbJSo0gpIbnpurREC1PFDaXM0hw=;
        b=UPq2WkREePSQNNRqLQvcb8LJXEQHkvQsS4utWOv9oX4Xq/aQdI+inEllEQ3kJAikHu
         2FTHFfVmKbWXXlu6iHk3IY2ETndSGDGopDF0Pln4IqwTTjLVkfJjjQaKrjFNmwZqMbzO
         xIayW936LCQDkdSEdP8L+2A4oWpFGsEc19a3Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560903; x=1797165703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/aBuvSjrtshc5FCqbJSo0gpIbnpurREC1PFDaXM0hw=;
        b=PF5CIFDIL7OWNvhhKLI+YnSRcZjWQ/T/hcJpErc/UI7xg6WCikNJfkkzJqfXySqonr
         qW4PB2CT6KIVH4AGAQQd3b9m/fUOr4VmOPgIHisxfASAHWxjE5JnBl+H3euzU0D51GrB
         IwG0UonHoUPOkBR8PXxIwNKKssiDcbfAMSqvUVAhAY9Wm54NJBBuDHe/K3ak3kpPjjF3
         iFGHZ2gJPilvnMavyPAH4oM3QAU8JvQlz61h/hH6mVQ+NyVBzIvg/vHurR6JYBurij1M
         L/vWskpsOZLt646PZALh4Co59Bq+6xxUHdYaSh5yNfwcXciNOdk7c4lCPrBJ7PjlQc89
         fDEQ==
X-Forwarded-Encrypted: i=1; AL+hErHqhw91es0RM6ObEKZFcRhNwDZVMHlhv9L76fyEnooQbSRAjNuq4lLhvl59vwuadZCDOWflaS/8BMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg49LCtMNtCcWCPw0P7D1hriwblgQ8jVdU1uTkOSrZlRMYi0aP
	cKNJ5b4EUWj7xzNUchxt6JWWUCtkjIQoNIOkzhOBFF8lgOmkC1FARgved4MruWvVnaA=
X-Gm-Gg: AZFdTZeqMjGgWrj++QzoqJUPUWglneacECE5WEYhzgJCqAt/bAstuqW7F0/Dsqc9eFw
	uS5UAlEKCrlij9FZZRY2dU7DQaxz6Rypw5ySh49g9iBjovgjXR3sI+aPIarPLfh9RZ0Sc0ASso1
	GGoY3CVXtkHbfgLRDW4qRqpqdwVD48I3Gc8OrOhwmNntF/xghiktnljp4H4SxX1lvpLkxg3j5OX
	1Hbvttfn5QS6eL/iyqzVkQAbYrYiyvJdhQrU1It5jg6kzBcfHBJ/40UfEEuaR7dtoLCm5IdLbSa
	qFj8b9Txbhdqe0ipSWeVApzZlsKgxuoC9aihwML59FBttO09vMthr6BLyyVjZuCXVwxIVpQ31FZ
	p6qBMwRHPiFhug88pqigg6JJ1PyZgw4zjqFgjap+jAafP7JQGHeMLv0mmA6kPBea71CEJt2gbQN
	o7JfBvC3nx9gxnxiy2toKKNOvMFd480VSB3NBXQ6avKTXb1rozcIOC0cSX4hnJYYasR/WoGIl9Q
	rjesMHZfzQd0h/v2s0J8kAswYvISFvznOBDzYL5R3BDAGTEYEfnZcRab5pyD60boVOmn2g3aWsG
	9DdBtOFpdJN62HIIojjx2zb7hoYNZFM9Qm22OFTFYqHW9NIIXsavR0SX5jOs2FDsZcjVAWhBfkt
	b6dQ0W6uT81WeBMwSeG6YjCcZZobIqv1dWYDWqpEy3Mx3C2tcI4R4HEMpzgxkCCmH
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-38752199bd4mr7085067eec.36.1796560903101;
        Sun, 06 Dec 2026 04:41:43 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm33550289eec.19.2026.12.06.04.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:41:42 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Ibrahim Hashimov <security@auditcode.ai>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check buffer log item regions against the dirty bitmap in recovery
Date: Sun,  6 Dec 2026 18:11:38 +0530
Message-Id: <20261206124138.1307637-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-buf-regions.20261206@iiitd.ac.in>
References: <xfs-log-buf-regions.20261206@iiitd.ac.in>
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

xlog_recover_do_reg_buffer() copies one logged region per run of set
bits in a buffer log item's dirty bitmap, and
xlog_recover_do_inode_buffer() reads each di_next_unlinked from the
region of the run that covers it.  Both find the region by counting
runs into item->ri_buf[], but ri_buf[] has as many entries as the
item's blf_size asked for when xlog_recover_add_to_trans() sized it,
the item may have been committed with fewer, and nothing ties either
number, or a region's length, to the bitmap.  Only ASSERTs check them.

Commit 813f8136a2ce ("xfs: bounds-check buffer log item's dirty
bitmap") bounded the bitmap by the buffer.  A buffer item with one
region and a bitmap of several runs still reads ri_buf[] past its end
when a crafted image is mounted:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_do_reg_buffer+0x235/0x580
  Read of size 8 at addr ffff8880216d70e8 by task x/9437
   xlog_recover_do_reg_buffer (fs/xfs/xfs_buf_item_recover.c:518)
   xlog_recover_buf_commit_pass2 (fs/xfs/xfs_buf_item_recover.c:1128)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   xlog_recover_commit_trans (fs/xfs/xfs_log_recover.c:2089)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 8 bytes to the right of
   allocated 32-byte region (kmalloc-32, xlog_recover_add_to_trans())

and then memcpy()s from the iov_base it read there.  In
xlog_recover_do_inode_buffer() a run longer than its region has
di_next_unlinked read past the region:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_do_inode_buffer+0x29a/0x4c0
  Read of size 4 at addr ffff88801cd77fe0 by task poc/9456
   xlog_recover_do_inode_buffer (fs/xfs/xfs_buf_item_recover.c:702)
   xlog_recover_buf_commit_pass2 (fs/xfs/xfs_buf_item_recover.c:1100)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
  The buggy address is located 96 bytes to the right of
   allocated 128-byte region (kmalloc-128, the logged region)

and a second run with no region left reads ri_buf[2] past its end, as
above.

Stop at a run that has no region left in both, and check that
di_next_unlinked lies inside the region it is read from.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-buf-regions.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image before and
after.  A dirty log with one field changed and the record CRC
recomputed:

  before   buffer items of one region given a bitmap of every other
           128-byte chunk: KASAN at :518 in 3 of 3 runs, then a general
           protection fault in the memcpy(); the unlinked-list inode
           buffer item's bitmap moved to chunks 3-4: KASAN at :702 in
           3 of 3; chunks 1 and 4: KASAN at :700 and a fault, 1 of 1
  after    no report; the mount fails with EUCLEAN and the messages
           added
  control  the same logs written back unchanged: both kernels recover
           and mount

 fs/xfs/xfs_buf_item_recover.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/fs/xfs/xfs_buf_item_recover.c b/fs/xfs/xfs_buf_item_recover.c
index 57929f115055..5b973aebbe44 100644
--- a/fs/xfs/xfs_buf_item_recover.c
+++ b/fs/xfs/xfs_buf_item_recover.c
@@ -486,6 +486,19 @@ xlog_recover_do_reg_buffer(
 		nbits = xfs_contig_bits(buf_f->blf_data_map,
 					buf_f->blf_map_size, bit);
 		ASSERT(nbits > 0);
+
+		/*
+		 * Each run of the bitmap is copied from the next logged region,
+		 * but the number of regions is the item's own blf_size, and
+		 * nothing ties it to the bitmap.  Do not index past the regions
+		 * the item has.
+		 */
+		if (XFS_IS_CORRUPT(mp, i >= item->ri_cnt)) {
+			xfs_alert(mp,
+				  "Too few regions (%d) for buffer log item bitmap at daddr 0x%llx.",
+				  item->ri_cnt - 1, xfs_buf_daddr(bp));
+			return -EFSCORRUPTED;
+		}
 		ASSERT(item->ri_buf[i].iov_base != NULL);
 		ASSERT(item->ri_buf[i].iov_len % XFS_BLF_CHUNK == 0);
 		/*
@@ -688,6 +701,22 @@ xlog_recover_do_inode_buffer(
 		if (next_unlinked_offset < reg_buf_offset)
 			continue;
 
+		/*
+		 * di_next_unlinked is read from the logged region of this run,
+		 * at its offset in the run.  Neither the number of regions nor
+		 * their lengths are tied to the bitmap, so make sure the field
+		 * lies inside a region the item has.
+		 */
+		if (XFS_IS_CORRUPT(mp, item_index >= item->ri_cnt ||
+				   next_unlinked_offset - reg_buf_offset +
+				   sizeof(xfs_agino_t) >
+				   item->ri_buf[item_index].iov_len)) {
+			xfs_alert(mp,
+				  "No logged region for inode buffer offset %d at daddr 0x%llx.",
+				  next_unlinked_offset, xfs_buf_daddr(bp));
+			return -EFSCORRUPTED;
+		}
+
 		ASSERT(item->ri_buf[item_index].iov_base != NULL);
 		ASSERT((item->ri_buf[item_index].iov_len % XFS_BLF_CHUNK) == 0);
 		ASSERT((reg_buf_offset + reg_buf_bytes) <= BBTOB(bp->b_length));
-- 
2.34.1

