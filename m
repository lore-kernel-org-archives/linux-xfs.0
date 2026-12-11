Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995639;
	b=g9iE6WMmZ7Xldz+B98I5Xt2SCGN0+ZcgOD3G2lb0FqDI0vwvmLhz2+6t8zo5k4WGbYPd
	 4BAmYqv9nhWUD9cYxXqYTXrhaeiGLKXQX7r4h7xXAnyGiRykFGEeksdNYILKZzPHlphGQ
	 vs2bnHXJ/URdnp5akeOG1w7CeR5OnO8vxe2p0yK8ienUemKBA2DHrZ01KqA9AN1SD0ezI
	 tlZgfDSXdNFeK6nR36eGyl41dUQCKMiAsq1axpwsdcmHSV0bfowNFkr4avj48s7z+vOF0
	 ZqnbgnNr0QC+ykcd5WCnu/ssjqyBAqM8WrxTLj0LSkIsxPWni3t3MywTXP5BFcK5UfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995639;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l/PsZUudxu93fYKkVjlRu2pNANJEb1h6N5Pdod7XIJ4=;
	b=vgCaiWrpbCZfo21C87Cjjv/J5d6AaEm8cIVwqMQo7XIkmr2mG+wI30c9ucLEwWRO+wqz
	 usOiIg0WB8S5H4eZx0+5FUrzjlxdK1f4YLzf6BCfHIdf7uSbfGIUdGkMUh9NWe6AM20ZD
	 o9VQyuH1chpJz6EizT+731GmAqnN5ERAZ6catVBTXxzngcgdFIuE65hj6O2ueoRYI0iQm
	 V8308iXfJuReHRyFUPqhvHF3iIqXMUmPsPdvmF716t6P22OQqfyca9Fm5I0LQeUsngra1
	 KN97kwdMuerbv2yOEwO1O0tTYvYnrOzDBr0cL3SGVC2P/X4GGj3m8/oEcc80o+7k63w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7nK7ITT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4E8606A682
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 13:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7nK7ITT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C706E1F00A04;
	Fri, 11 Dec 2026 13:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995639;
	bh=l/PsZUudxu93fYKkVjlRu2pNANJEb1h6N5Pdod7XIJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C7nK7ITT8adxF6h8Q61ygcTPNXO8hJXE5GMv6YBddn0OpXaj59ZX2TAFvuGr+eZSd
	 ST1yHtbGvuH4zaXhBs0XOdDxTg+MGHe9judGngCOpLvak+t/ZJJKOaex30qjXKGkn6
	 yCV2pHNigYHdiToW/FoS4hIBfNC934oUNwY5zAAVrXUi+fdF3Mq63oI+OkN8XYsq7o
	 znMBWrNxuw0EmJvoZIIUahyLuz48V576TcO6Z4pNV6EZDDf9Cm8PCXnoWNpJVk7C2P
	 yJaRZ82EKCHZkQ9mvBBpEhktf5yEI0ZSdxnsKi2ORPorovttAyaju+3qFr03X2sMzs
	 0pE2EWs+RanRA==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	hans.holmberg@wdc.com,
	dlemoal@kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 1/3] xfs: add a tracepoint to track records in a zoned GC victim
Date: Fri, 11 Dec 2026 14:25:11 +0100
Message-ID: <20261211132703.430929-2-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211132703.430929-1-cem@kernel.org>
References: <20261211132703.430929-1-cem@kernel.org>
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

From: Carlos Maiolino <cem@kernel.org>

During the zoned GC operation, it's useful to find out what records have
been found in the current GC's victim RTG so we know what should be
relocated before we can reset the zone.

Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_trace.h   | 1 +
 fs/xfs/xfs_zone_gc.c | 4 ++++
 2 files changed, 5 insertions(+)

diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 28d49f158b22..33c0c9452a09 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -3429,6 +3429,7 @@ DEFINE_RMAPBT_EVENT(xfs_rmap_lookup_le_range);
 DEFINE_RMAPBT_EVENT(xfs_rmap_lookup_le_range_result);
 DEFINE_RMAPBT_EVENT(xfs_rmap_find_right_neighbor_result);
 DEFINE_RMAPBT_EVENT(xfs_rmap_find_left_neighbor_result);
+DEFINE_RMAPBT_EVENT(xfs_rmap_zoned_gc_record);
 
 /* deferred bmbt updates */
 TRACE_DEFINE_ENUM(XFS_BMAP_MAP);
diff --git a/fs/xfs/xfs_zone_gc.c b/fs/xfs/xfs_zone_gc.c
index 00644d997963..e6d8ba701546 100644
--- a/fs/xfs/xfs_zone_gc.c
+++ b/fs/xfs/xfs_zone_gc.c
@@ -297,6 +297,10 @@ xfs_zone_gc_query_cb(
 	ASSERT(!xfs_is_sb_inum(cur->bc_mp, irec->rm_owner));
 	ASSERT(!(irec->rm_flags & (XFS_RMAP_ATTR_FORK | XFS_RMAP_BMBT_BLOCK)));
 
+	trace_xfs_rmap_zoned_gc_record(cur, irec->rm_startblock,
+				       irec->rm_blockcount, irec->rm_owner,
+				       irec->rm_offset, irec->rm_flags);
+
 	iter->recs[iter->rec_count] = *irec;
 	if (++iter->rec_count == XFS_ZONE_GC_RECS) {
 		iter->next_startblock =
-- 
2.56.1

