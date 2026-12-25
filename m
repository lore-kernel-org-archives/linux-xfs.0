Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798157853;
	b=XQNc4eVPOUztzDGYn/u1os7/eMUMO6pyLojfUnvWZ/S67/5OkXlzAJXijT40wSoh7lAq
	 UGjZfBdo7VJadZ42Ylj738LGJUnqjSXJFkcexi0I7oVX67BfXKtsk8gYFNAAgIvv+JB6N
	 UD1acYe0xVb1GVvrLVCzfV4olI1/N9vT1yTcrZS7j8IwFC8HtrPnhpCOikDc4aDNNJD0l
	 xjpR9DoewyblqU5ruZMPYvPzIZxuK3jcoEoZx9hzLM9Hf6au4ZH5l4ERLaWSTMEDwmT6z
	 pcTd/s1nlnV61taszKECS53kBDN+xL8hAtHnnArCkK74TwTQjc857dZPU6wiuRRtrcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V0Q8/Ocb+YCX8kmwmt1D/OQB52tKbB3DkSNHD57C2lM=;
	b=J1CMa8PnwtHzYo0ZOJiNrnA/2iZ42ERxxmkkw7CIo7l+tEvPEhqEd3LQ6E9MHg7F4jR/
	 RlT+EHvFUXUgDNvLEPr5UiYCC3oJdIeduatNVTglXsXnYEUHb+rP2DFlapJnaXjVqJ5jm
	 aTa/2bgJN2t5ZMNklgDS3dPr9IKKu57QnrPf1bofkN1QF8aJ1NyOurk7qbnKM4BzvpHt2
	 aXjgTUOLQKaq+7aSJy10GTeFOwtwpbqth53dzQXtKS8jtW850r7liaR3En25g8nn5tQAx
	 Yw43rdGjbKsRZhs1zl+vzsXFpj5R6ugXhap/tpDy0wFDOCDtMhhC/FjmaUFqE/uqrng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daWAMYAb;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7EC606A31A;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daWAMYAb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157853;
	b=hvYqaVUpsyYAQtzcyQdaASMjGjgAOnkr5a3wioRr3Fw5URca7mmIlO8+fJ6cbY2tpVAP
	 mkmnx0cS9TJjGdQYhaifklYUxnaQ+hWW6c++5zx04qKEUVe5ALPjRceHCvwL6IZ3nvSGx
	 9c5sZX191RAjthFwJ3157HNtHYpMWt+JJFwiAUUgM9nY2IpXgzQ2dffD/Y6kfi9v/6kCq
	 yCYWsbyLcZ7aokQlU8i4qsKoGuBZzQK3vdgo1bHRrUAZ1rtD+itV3Q+Bpsckq2zOhavNZ
	 tSkvw7TX6KUJK+v1SvG8JlAtAlM1V3kJtrDENB6bnKkmD637vhYax1v/9/hoPtADGLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V0Q8/Ocb+YCX8kmwmt1D/OQB52tKbB3DkSNHD57C2lM=;
	b=cfAjFzmyk8wgzNJ1SbeMtAx97L6Bm/gE0AC/g+Z2AP43Rb4J9Q/31Or7W7srrDa+legh
	 hhoMDBAtxJMQEXbZeegEv2QE3o9+hmimv9KXTjz/TCKuK2pze+5ey84wb9GAo3pRbwNVP
	 ZOsftPCWNEhbqiT+K1k9855bbWqjoD8kRd7avp5P6KJRQqIiKW43WALLLn7GiDJBO9bhd
	 v1FUXY70U1rLRUMKSaJf4w8bMZTyoPLPLJNJ5c8JvuH0d5OVM+iPpUhbFj1duUDek3VVd
	 IB5tMnq7YaE4BzoznpIz/X2OAAdzibrs5pX+9V87YC7/MNrREUKVSYCGhh3kxs4z8Qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3ADC1F000D9;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157853;
	bh=V0Q8/Ocb+YCX8kmwmt1D/OQB52tKbB3DkSNHD57C2lM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=daWAMYAbPzGhoi+yOYDXUbMaCVtB8XuqdyD1TrpeuxlbiLG8jhjUTTLEjJfOewFJy
	 h05h9s9qtaHjGmFwLnpV4tFTRhK1IA0Lc+M+fGPSO5Gd7dauZ+QUaz1TAXHfESk2ba
	 SwOJ+SCvgM2TMB+aXOnpGrPDC6qNxsjTQ2Nw68TbtdbTXSRr0Q9b/lhRm4SdAVFqye
	 080NCfI1vp8qiS6+6RrdK24lX8YuuKzqE8kBcV6n9ZCQQSkH3I6Ip9/GfxOJlvPPue
	 47a5UfU9Cg2pH5neS0/fveZjS9VWNxJhAxg+en+3Hl7QqD6i8ptSCNG7RGpgH5+vQV
	 D1Zl/6qZp8nOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F91D5773C;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:32 +0900
Subject: [PATCH 02/12] xfs: keep the new rt summary cache when growfs fails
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-2-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=2804;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=TwnjHhkXe3ywJOg5djMW5Te6xiuzKJAqFr0cxBiMSB0=;
 b=WT16fdcXEAtcdv2uctZr0BQO49SnQM9JRWCS7KYH2THJ6Kuww24jC4/pJhnK4oK6GuJ/TfGtS
 n1WwEW1fBE9CkV70PjpgE4neGk5TIzRNtYKz5ITskSMAUCnUqbGzhGF
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs leaks the old rt summary cache if it cannot allocate a new one.
If it fails later, it puts the old one back, although the superblock may
already have more bitmap blocks. KASAN then reports a slab-out-of-bounds
access in xfs_rtmodify_summary().

Keep the new cache and swap it under the bitmap lock, because the
allocator may use the old one. With rtgroups the new cache can be too
short, which the next patch fixes.

Fixes: 65eed012d1f2 ("xfs: reallocate realtime summary cache on growfs")
Fixes: 3cb30d516229 ("xfs: make the RT rsum_cache mandatory")
Cc: <stable@vger.kernel.org> # v5.0
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 2f2eb6ea6f..b5e7d913d9 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -676,14 +676,28 @@ xfs_alloc_rsum_cache(
 	struct xfs_rtgroup	*rtg,
 	xfs_extlen_t		rbmblocks)
 {
+	uint8_t			*rsum_cache;
+
 	/*
 	 * The rsum cache is initialized to the maximum value, which is
 	 * trivially an upper bound on the maximum level with any free extents.
 	 */
-	rtg->rtg_rsum_cache = kvmalloc(rbmblocks, GFP_KERNEL);
-	if (!rtg->rtg_rsum_cache)
+	rsum_cache = kvmalloc(rbmblocks, GFP_KERNEL);
+	if (!rsum_cache)
 		return -ENOMEM;
-	memset(rtg->rtg_rsum_cache, -1, rbmblocks);
+	memset(rsum_cache, -1, rbmblocks);
+
+	/* Without an old cache, nobody else uses the rtgroup yet. */
+	if (!rtg->rtg_rsum_cache) {
+		rtg->rtg_rsum_cache = rsum_cache;
+		return 0;
+	}
+
+	/* Take the lock so that nobody uses the old cache when it is freed. */
+	xfs_rtgroup_lock(rtg, XFS_RTGLOCK_BITMAP);
+	swap(rtg->rtg_rsum_cache, rsum_cache);
+	xfs_rtgroup_unlock(rtg, XFS_RTGLOCK_BITMAP);
+	kvfree(rsum_cache);
 	return 0;
 }
 
@@ -1208,7 +1222,6 @@ xfs_growfs_rtg(
 	xfs_rfsblock_t		nrblocks,
 	xfs_agblock_t		rextsize)
 {
-	uint8_t			*old_rsum_cache = NULL;
 	xfs_extlen_t		bmblocks;
 	xfs_fileoff_t		bmbno;
 	struct xfs_rtgroup	*rtg;
@@ -1235,7 +1248,6 @@ xfs_growfs_rtg(
 		goto out_rele;
 
 	if (bmblocks != rtg_mount(rtg)->m_sb.sb_rbmblocks) {
-		old_rsum_cache = rtg->rtg_rsum_cache;
 		error = xfs_alloc_rsum_cache(rtg, bmblocks);
 		if (error)
 			goto out_rele;
@@ -1248,7 +1260,6 @@ xfs_growfs_rtg(
 			goto out_error;
 	}
 
-	kvfree(old_rsum_cache);
 	goto out_rele;
 
 out_error:
@@ -1257,10 +1268,6 @@ xfs_growfs_rtg(
 	 */
 	xfs_rtgroup_calc_geometry(mp, rtg, rtg_rgno(rtg), mp->m_sb.sb_rgcount,
 			mp->m_sb.sb_rextents);
-	if (old_rsum_cache) {
-		kvfree(rtg->rtg_rsum_cache);
-		rtg->rtg_rsum_cache = old_rsum_cache;
-	}
 out_rele:
 	xfs_rtgroup_rele(rtg);
 	return error;

-- 
2.43.0


