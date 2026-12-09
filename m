Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825587;
	b=4oLGgDVU4EcLiSUz/Tz4L8LM6daa1RYYtSv0+4g1M2JC4VyTLTBezKFIr8HAPN8SMxup
	 AHFpIJCalQeAPSQxDW/N8QDqqjBuWqe5YCjWZ4K+So1b98EfRYSXr4GG8pB6WKkgb2Nsm
	 iK5LZfOHqk7ZKTlPQX1id6v9mkJX6BSP9NC7vzXazhzy/XZ0v/t1XVq87DTIno1V2uMBj
	 QsnmCQH9fONUiWiSBwRMhQDvpFZm7JAsyoN4VCU48otI5zLR1TZss+VGn8qg+le7804UB
	 bq6K/cyj6VhN8fx/hKday8L2iiXy2iUkoXcpQMMSZmGJxQOCv1jiHBlgucb0XtGz7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6sM9LMWdEeo67AeknFL8ScHyqzAJIa7hxJNbYnO62SE=;
	b=tpRXF4pxQOOW6//5p06W3gwkGhhdbGubWcVXtLxObcTwQ1YTAYzzyi+22SrbRWl/SGuM
	 U9FY3u5JlhRfzUOwyTlgaxdtyEAjstGmT53uyj4XYHcgkloLR0CbowcHZf3H6pbF0m8CI
	 1PduVPj52rCU7P6vCvSRLJVWTq/PbZiC5G9qLVboFi4VUX01hEW6JK3CIgTQyjHwOCxkz
	 5sfYgZ4qzeCR+zfj3tu19tg3jVpV9+NDXMjYpPEEWsK3zzHdMuPPbh4tdTgbSzNKVIb4q
	 TbeFELuTi4wAB81S4xWauk8YFOcADDbKUB6LAPQnNpwv+UW0DZl6RwCGzhGNnNAp8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzM5RzJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1865C606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kzM5RzJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C4231F00A07;
	Wed,  9 Dec 2026 14:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825586;
	bh=6sM9LMWdEeo67AeknFL8ScHyqzAJIa7hxJNbYnO62SE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kzM5RzJCCef7moFu5aFc4txj3jcY/8XFfV76HSzlYaYIIz7NEEWDSTjixndJRK2vW
	 xr/HlpFl1mXmJJKa7J886q1Sjm2pSVvizE9XpnkUSw0iLHZWEthq5Mo6ruBntk2ELh
	 Ao13X4/dJlqHwZn56sTQMZvx90i0MDKb+vXdY1k4U3uiQrkWN6R7NBY7MRyj6uxM4i
	 gpYgr+g7hFS8x3TxGbpfMA+52e5696eeHxV9uzHz9W3ZEMnsAFnXa6KI5vTsX4GbFA
	 VUnk1QmAU8qIt1RwDd1mmPFkO74LvvB0F8WlzN0ZBGpV2A9kIQnZAVak/xwV52ps9b
	 29Ccic2enBO0A==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	linux-xfs@vger.kernel.org
Subject: [PATCH 1/3] xfs: add a tracepoint to track records in a zoned GC victim
Date: Wed,  9 Dec 2026 15:08:58 +0100
Message-ID: <20261209141256.327679-2-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209141256.327679-1-cem@kernel.org>
References: <20261209141256.327679-1-cem@kernel.org>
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

