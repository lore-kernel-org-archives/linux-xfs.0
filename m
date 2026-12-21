Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841235;
	b=aVfv1DMOPvx2LC3BgBCcv9xlinuKSEOXLRzhCnTcWl4NoQ+0ZtOUu1dLAl2WQGk5QgN0
	 eEBT8ms2PgBPWQB/qRIgxccAmRdrNXuSB26LhN9fLMwO407jCD6G4GdkuBiGIgj/SwubT
	 jkLAeV3CnwdZCouU26tWqT8AGEwVJ9xHRF3uKfCKvaAiqErtnwfnI8PHkood1vhoY9XrS
	 1v6HPm6pzZNbEvdRb5AIEIgnEXiYbuCKy1/5hOszFchbkrRvQhewYrzJjkkNDVSSP72lQ
	 1/1ewOKGhrlrkpL2PR9WdLfvsH4+k4/D/naNU3x++G8aCreY4DqYqO4boF/pAgLHdOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841235;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=qc9cgKg5mml3Qn/a+//6AloViWZhhtUGPCNrlOVDVBVUqCLHqZ67a5WzdeRD9R/JY8Pt
	 R8YPFVyQMguh+P2NNZFbSXyhBOI6SbAl9vVrcGP4EyHk1Kn9stirRI/7TAezpuLLIrIXo
	 FG3roiw5bzCeR+f0I9EQfMplP+FBEH3QeJj7zLMB6g2ukmipztVnafIRfw9/Wnv/SnDcg
	 AINALW0pF1o8qAcE8KowdFy3nOXAqeipDDWvmheUI1OQDFHWOqvbOvPeEnIMjBlmbFTG7
	 eUI7Xi2Bi0HMoh3U6HuHVDOt2iOzz4cfgBU+P/ctaIoXUt/IMiiMXTUF42h9LAbrmYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFG8v7PP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1083F606A6B7;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFG8v7PP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841234;
	b=1UOBxCJ4Z94BrBLBdw5dcbr4ovGu149SHGzZXPWqF3zhoyXYyT1Gz6DBWwldIEaopJ/P
	 xnONg4kkOZ0vDfsCLEvJ6o2ZR/gErplv52m9HSnS0dfR169bOg836pyhWwZPL09rhsHXn
	 GiBoQ8Hs/e/sO32IbrzrIELgT0Fb9+vfN4Kw54PFiHpUi9CwoSCwJYEsBHGvMZPuDIzvs
	 UUQ8cHnSl9WnS54c7TEEqk9n77fsrVmN8729vB8fnPfsV83RGm+tJCE37jM6Mwtoe/PjM
	 7fYnbnUXF90fNYlsA2bUEA4o0PKCfKauB8n1BlOR8GrPAH+gH8YoQvbbPUwzaXN2c6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841234;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=DPTsDFMLfM7FcqjcWJ2J2oGmpGSFLxipXbAYGr29pt8RtSPbNSqRtQPQV7F1LqvPri+G
	 5/0NaLmMtjP47aVNcn+/K6HXIZuJY7XH/rp1tfFYxmwAqgp49JGp7MG8ClxwryE/HEQ5g
	 xSUdFH/W1k/zj8YBy2taDcvoCQKo6rvso9hP5ZvPQHwoOwrI8JwZBPtmEHyzY0A08iDES
	 CtLx1xs/HnqulgAP7igV/Owz329+81TMcLHdzCp99W152wFIhlFWziPvgkyOkoifwbIgI
	 68t5PRlnKC69H8P7iYICAKs0soi5uN1AWfPLHfiF12aI3OzYmngpg95EnN6IQjfcnxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F36881F008B3;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841234;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hFG8v7PPx9+RURXgktKWyE7Kfd6hEwKHfhgNN+NB2Gya8BCF0a1j4g5e9n8doSWpp
	 3PqvOBwCcKT3UcnDee8M0CiXdl452ZqR5UTx5tdy4Fe9C5zXSDddEkgi6bK3SbBlAO
	 7b4fqzEsJW5qg/nOeIrULeCPcWEMBKzK+zmAxJA9wDSe55NNHKvsMll4iNBhEButPR
	 nWcPmHBuSeUWKU5RUwO2TR3SDOLoPPEN8FBhCZwvDPs/a0ziU3WwaBKTRmxE2JgwgM
	 j0wdZi8xIQilIW76JJuT1EqFWOiz5qBvTV17wiWfM9KBPAXNA26rYUZVWr68lPUEFc
	 qOoS04D+7xl1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80079560BC;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:30 +0100
Subject: [PATCH v12 04/21] ntfs: do not consume delalloc reservations when
 filling holes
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-4-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sEQn3wD7l9pMCsGbZNqTch1PDpF8A9/GMefRhygiTbI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh967tvFv9XDo8WCfOTXp4RF9h6NqRh+P+wnwfLP5n
 fAxYEd5RykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZinsjIcPX+83cPH298/zvq
 38YAA5djOSE3XaPXyLesDrLbnL9ugQfD/0w3q03pK9Z9sA9/dvaO9h7uXed9Dpy3W1J8PU9l7c2
 0WDYA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_map_cluster() always calls ntfs_cluster_alloc() with
is_dealloc set, which makes the allocator skip the dirty_clusters check
and subtract the allocated clusters from vol->dirty_clusters. That
is right for writeback converting an LCN_DELALLOC run, whose clusters
were reserved by the buffered write, but ntfs_attr_map_cluster() also
fills plain holes for fallocate(), direct I/O and page_mkwrite(), which
never reserved anything. Those allocations release reservations that
belong to dirty data of other files, and can use clusters that
are promised to that data, so writeback of the delayed data can later
run out of space although every earlier check succeeded.

Reproducer: write 1 MiB to file A without syncing (statfs() free space
drops by 256 clusters), then fallocate() 1 MiB on file B: free space
does not drop at all.

Only treat the allocation as consuming a reservation when the run being
filled is a delalloc run. Filling a hole now fails with ENOSPC when
the remaining free clusters are all reserved for delayed data,
so a write fault into a hole of an mmap()ed file gets SIGBUS in that
case, as on other filesystems with delayed allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 61614689d90..7897d20bb4a 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5620,8 +5620,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	}
 
+	/*
+	 * Only a delayed-allocation run holds a reservation in
+	 * vol->dirty_clusters for the allocator to consume.  Holes filled by
+	 * fallocate(), direct I/O or page_mkwrite() have none and must leave
+	 * the reservations of other writers alone.
+	 */
 	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+			false, true, lcn == LCN_DELALLOC);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

-- 
2.56.1


