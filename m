Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157853;
	b=p8lxFnP4wRpIjduapPXg0Iyy5A6o1Z2a2rwhKxj1LfkOL7w9VZyr5wH3B6KOelwrDxt3
	 yuh7mrCL5r9QQiCkIFwfnj/DiufQu+xiwhUWHFQBnz8rZeyioPrJx711cXIA6iUGfCz4L
	 ZzWRwuBVQY0xV8YEU0SpixoSbVFfb5AtN9dZEyhNyvurW237t7ExGO0QLs+IZUPtjPwK1
	 YkeZU86/8yxYkhMXZ4G0zAUYHUI7iPEWcoCsDf6YE4tnY+WseliErCokGbdAnxK4tQ4to
	 cMFimcQCIrcsqGrn2ocDomhk9JOC6XSps07i5mWWIPRf4FdcOdRTifFMohPE5Mrrzfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lms4aHDMw7GFvssalWzp0jFyxo6l5hfktNfPCl5Xlsw=;
	b=KZOm73dv5Oo1hpiox3rDfQu4nnDtz2no/ydHa78E0mCyFFhtRpqXH5UOjd09Xz4/u+mT
	 PnRTqrj43QiyzhkADzO1qkFQEMoLJqInn0uOU54SbiXnBrV3lIq1jUQWD+rfd0AlTkWWD
	 En1K8dz/Bm9TH41JS3Lfz2ogiZIVloIk3fMC3CPmzcgVhUgt2kLQiihZkXeUeF4Jn3BUn
	 lE8bFUxd//0nE9goOgeITYHxvU5m9FXd9MI43pu2E9wFqOPev9gPC4YGce1aQXvB66A0c
	 6SoDD8gwFkf2UL8bGgRVXtbDCZvoMOKVKkBpPc7b8k4TEjAY/3iiAEgxN/mj2NZ5sZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gI3nneQ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3924606A336;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gI3nneQ9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157853;
	b=1YVIUZfHmLq2pXe++iP6phQ1kBLc2RrBwa+Xd1ekxGvI9BkoYIuhBVCfe83kb5xQh4vM
	 4boRBqc+Qy8qBwRIDzbyc37Lxy++vxWNbsQotQKgtPApp2Vx0Xd2bV7C+mKvDnrFA/ers
	 OksSLvNF1Eb0i+XL3RUL5jlw80EHJ6kmy8ANzPnneQ6Cph+Wnc1IkkAYy1gCG/WNxwNWL
	 tcBxLXaf7VYVajqYwNZmj7Qk31mOyWi5kvjbVq7GJVz/8QsUKoYaqnLDaVWtXp9Alq+0S
	 dUiZ5ZXEYBgK/cTWbyCvA3BtZSZWJqsEU7U+Z2ZXrdhMxC7RR8F61xs2QNT6mJXOysw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Lms4aHDMw7GFvssalWzp0jFyxo6l5hfktNfPCl5Xlsw=;
	b=YhGe30LUtn7NuzGK1GEL9ehNUYJJfAA8L8D4fUE3GSb80W7EKUeXCMxv8f4xmuzBF3Cb
	 IFx/ZoDZe7l4mGeSf5XPYBrL7ClwcLHyYrhRiIh9dAcqCWdaptrDhGDISJMpTqg0Y01FA
	 /jJx7/LkEi7b/4Os8Ba48k8rGkP6ChSQ0jbFkYpD4yagspK/eW6do+Nda58g2JVXTNDc+
	 Ln5ivHV9XgSl4GIPoyojxYeX6tvu5gdkcb2G+BivxF1Kw8dg2nGvtGphs8l8nqT/EE6J0
	 610OXn+QjQa+08YB6LBq8H0m7Z5Ns0X4YdEhbFvySbQW6m2CpUCEws16jRK7XThoqVg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DBA61F000E7;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157853;
	bh=Lms4aHDMw7GFvssalWzp0jFyxo6l5hfktNfPCl5Xlsw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gI3nneQ9AR6xu2ujklLZ9nJOqqoQBoq5Fqjs/lBd25Ml9Hx6T7EbMWwbsSoKtqZb+
	 wSJswPgCwnAShJTh3VypQ/nYQIRvHpR/z2FYCi4dvg2IbzlSkwmhYG+NGpPtehu0PO
	 k2YEw5WsawvRnFfRHUx4W0xBdr9MB/bFUH7NMY8oeORyEmrpylOtfAjywKKrhVkxfj
	 p4VTzfZXfi+dEV+izezXYCA5KPr3qLjVZnB+hTYHH9pRx1MgbhAw6ZJv2iu32QpE5J
	 gORfvIfVD7RX467G9Muw8r1aL5G7+DY0KaMz8/0/bN5gxTf2YUB2t+11uIKt43KEit
	 w19u2iFa4pWng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF0C357740;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:33 +0900
Subject: [PATCH 03/12] xfs: size the rt summary cache for the whole bitmap
 in growfs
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-3-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1848;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=5u1tZQ73GoshGvhBEMIyehfgsx+GJL5PL2g2Rx9h3R0=;
 b=042M9fP/eGb4ryaMfRUDYixojS9F7s8GGGIb+IdzSrZOK0NgjCeT/oTUdvyNY8w4NCcGf5ci0
 cr98U30jxDEA3vRfTfezqEMZjJEDE9WZn7qcQD/GWxcO1mZzMnFyXwm
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs sizes the rt summary cache of the last rtgroup for the bitmap
blocks in use. The allocator looks at every block of the bitmap, so it
reads and writes past the end of the cache. A new full rtgroup has no
cache until the next mount.

Allocate the cache for the whole bitmap, as mount does.

Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v6.13
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index b5e7d913d9..1a71c12aa8 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1157,7 +1157,8 @@ xfs_last_rt_bmblock_to_extend(
 }
 
 /*
- * Allocate space to the bitmap and summary files, as necessary.
+ * Allocate space to the bitmap and summary files and a new summary cache, as
+ * necessary.
  */
 static int
 xfs_growfs_rt_alloc_blocks(
@@ -1210,6 +1211,14 @@ xfs_growfs_rt_alloc_blocks(
 		goto out_free;
 	error = xfs_rtfile_initialize_blocks(rtg, XFS_RTGI_SUMMARY, orsumblocks,
 			nmp->m_rsumblocks, NULL);
+	if (error)
+		goto out_free;
+
+	/*
+	 * The allocator looks at all blocks of the bitmap, even if the rtgroup
+	 * only uses some of them.
+	 */
+	error = xfs_alloc_rsum_cache(rtg, nmp->m_sb.sb_rbmblocks);
 out_free:
 	kfree(nmp);
 	return error;
@@ -1247,12 +1256,6 @@ xfs_growfs_rtg(
 	if (error)
 		goto out_rele;
 
-	if (bmblocks != rtg_mount(rtg)->m_sb.sb_rbmblocks) {
-		error = xfs_alloc_rsum_cache(rtg, bmblocks);
-		if (error)
-			goto out_rele;
-	}
-
 	for (bmbno = xfs_last_rt_bmblock_to_extend(rtg); bmbno < bmblocks;
 			bmbno++) {
 		error = xfs_growfs_rt_bmblock(rtg, nrblocks, rextsize, bmbno);

-- 
2.43.0


