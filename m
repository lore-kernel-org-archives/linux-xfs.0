Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157856;
	b=goyr4x/VIAY7/R2eMxe+QC4ZrSKbUC/CTxzTLAgwgGKx8tYrbwu9GeTCaHYAttIEwyQp
	 0t2++UmxS9bK5al+U08SQ7lWZ45J2f7i4a5OxKLro/8K62gEW9Q7yiDbvZW/c1AFnxRPm
	 sxQ5VpuJXFlYM9u5Mmb+4B78e0o+9otjWytsPF34BroQP29/ymfpRq2vKllAhZ3xAyTZB
	 j1tsgdPN9qemZ+Spbtm4zxvVcIaKa0TV3NY9MANe61cykLIXDRWxgXdRqh4pzeH5JHgGF
	 zOmq2VcY+Uk4R5PL5RSUxWFvgl+1A46cnB0MImPjqL3HwrTb6xUbPU/UtzB7PI+EPUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157856;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PpFi5ln1jFI10k+t0jxu89X3OD3fkMgzSZZlnpv/cSY=;
	b=voBDZsivx4Kn0F99i62uFIP02V+cqAL+E27uxp6VFjR96ZHbwc6oNKV1ymYW2p4rrAQA
	 l+wP/R5AU/5PglePe1uwSKeKwsd22R2tHhGPpHn+kqnuC46Fcbp+xJOLuGeslHgrAqIAi
	 npFDP2v1y19JlfBQs+4xplCc7skECjlUI6sA1p+kKAXPs5l4Pjb6uRqwMgDg45hDjiHgl
	 dc7/qzWXPE/9tuabO7XT54GsKt149Sz1wO/PbD9XRFdJZeOXvla8QA77d4qcRXjIpLw26
	 I2GB48XJ3PFiae6FAWzjI0wmmBxJwhHGy4tVPPGezCJIWuLkYMgqJPfRf80ETkZp8SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcFmHrwZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1553D606A69A;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcFmHrwZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157855;
	b=HeChMiWPJ9bGn0KyNBNXXmnosNz0RH0DETHz6dP8uRf+w0S4lCglKsTbfZEkG66KVHoL
	 KxfDqwQRM8rGIxjEalj5hLpFBv6tor6DR3P/X0y5/1g0ub0UTH0e5nGSDJMJn/yn6elGz
	 5P3uJexc1taG9EssyBVmnrn66ob8XZGaNpwPTW8Skz3hwE2KETaRgqEnejQg9c2TVohWW
	 fC6khrrhmk6O/52iUgGNKeYoAR4JSelq+SfO/zGiD5ynO2Pk5nkVG2JmPUnDp0WGZekhs
	 mNBjtxAkzsBsHKo2kCBSdAa6szKEZaiWeLUkfmOcBiqFFTbIK3Don8Q34ZeqnddAjgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157855;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PpFi5ln1jFI10k+t0jxu89X3OD3fkMgzSZZlnpv/cSY=;
	b=Ylcp4iguhyLVWWaYhxfEefwbYLXF/7pnClHujXYA8sm1Al0f9HzU7GuV5qwFFnRc9Gu7
	 3OFLdnbKOrIUjmVFP+QMGyghZ6GPQN69uc1bYcevroJPtE3yQ9BIwTm4CM+BgLjsGP/Hk
	 FJG27xearVIaDFEuzrzOBrhv+SIcPLqmI00pwn+JiZwu6MXRDMxhg1FXJ6P5ox8ZMX5aI
	 EIOcFT0KYYBLEPEcRY4Ke2I7vLaST/qk+a9KdGdM56DU2HI9KhRJsTIByzApLVOwKIDRZ
	 RbWjtCO0k3AHwtYjwTCsLwPYrUzLWcpE+PzBchi3npPTOixyZsXrPjV6aGxdN+hc3rw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E768B1F000DC;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157855;
	bh=PpFi5ln1jFI10k+t0jxu89X3OD3fkMgzSZZlnpv/cSY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WcFmHrwZXqYygzjoFgA/vjqhD23I4PQAQghJeGwKl8670b/dlaJdoiqctnpUBHbJ+
	 pH4CtrBkrpTSvs7ym435YZe15qjLNnvkCvL+O1J4bqbDnI3wvdPctJz9HDT7xRW7dq
	 z6aIywFFIGPl8JRtlxGA7my9xqc4jJLULG84fT+RvMGAQ7nrM5eDOZq9h0K0po4FTL
	 aCEXcGyF5wPcoakEZj3y8TcoeafNHzBefFF1NAzV2G6zHBrs3mrR74RZJgaHpuagex
	 MxAEHb1qR9ThwlOxg77ppTXQ5Dpv44JS2oNdNuIfrVsvH5E+I7By/8nMi0nd701vJG
	 VhKI8kju3veuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77FAA57757;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:40 +0900
Subject: [PATCH 10/12] xfs: check the new rtgroup count in 64 bits in
 growfs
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-10-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1227;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=uRJlKGPaV7YW9yiei8+9ak6xjollZCoUXANulzLRvAM=;
 b=P89uHtgP3KqYyzG10yRpuOEalnDLceWo7NfflCblXVCNkFwnmZ/MfvAHMvdm38327uQd/QDly
 y59v8oyq0zpA8+asI2dBlfeB0rgW/OqkZUPFjHMtSgyKjUNvviMPIBJ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs stores the new rtgroup count in 32 bits before it compares it
with XFS_MAX_RGNUMBER, so the check never fails. With 2^32 or more
rtgroups, growfs then shuts down the filesystem, or returns success
after it added only part of the space or none.

Compare the 64-bit count.

Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v6.13
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index b2a09da5b8..2bd7ab4004 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1338,11 +1338,13 @@ xfs_growfs_rt_prep_groups(
 	xfs_extlen_t		rextsize,
 	xfs_rgnumber_t		*new_rgcount)
 {
+	uint64_t		rgcount;
 	int			error;
 
-	*new_rgcount = howmany_64(rblocks, mp->m_sb.sb_rgextents * rextsize);
-	if (*new_rgcount > XFS_MAX_RGNUMBER)
+	rgcount = howmany_64(rblocks, mp->m_sb.sb_rgextents * rextsize);
+	if (rgcount > XFS_MAX_RGNUMBER)
 		return -EINVAL;
+	*new_rgcount = rgcount;
 
 	/* Make sure the /rtgroups dir has been created */
 	if (!mp->m_rtdirip) {

-- 
2.43.0


