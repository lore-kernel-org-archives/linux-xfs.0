Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157854;
	b=adcEovkazHvaiLB7eEl+Zo96WjNj+zlRcDS6rnSlRG0qARtPAS6nsoOL82gfSrgsa4hp
	 pZwQoZz0BaQ2IcGjTnO+qvgFIRbmnyroHM4K22GimKCMtyhJQ/fAe8/EGVcjc+DVWFJ1v
	 /0sPCLmjSuDXGbaVq01EcLFRV98E00w3TY5PjO2jxA8n7mHpAjhMSVhDqPpNOJCDNLTsf
	 fP3LKPRrGBJ5+evVZmNwUPSEHye52UdDdh43ci1kfIiIbizWuILPpCU5q5vHzZ5hp25pr
	 J0Neuk6MZ7eNqB22C7Mhlt3g4YH+paUHjw2MsmfNpuESSjBrLt4l94CzYDGZxDkyV7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h/X4n5ojfOwV/dUvx08tmGgaUN6G01O72x5/5LgwCfM=;
	b=4I6n8kx30kUK4mBq9vJBKMMxdPKUZtntpSQCTc537baAnWsgIFnHSaFt/zSIbIuqVkap
	 ZUkrP9Acgf+oVCbqAYkomhS9jDamAFp5ZHGOnP2vicE5En+B2Z9F1XJnIerwPKg0f61cP
	 fidpjquZv1mLshIk1MDg98q437VHLwb6jmZVTBIAbkj8jX3SSp/P8ASbQvXPnNXmu5/z7
	 8UHdzTWMrk2l0tHCr+ou2KKXFJJs5UL1SOBP4fVaBjeGzOgs6xmyER2Vqng9wWYVwSVxC
	 fAYHOgW6vOgFACAGc1eFCpNG2VAX/3gFHSVcs17cT23cTXJzLSwB+4UjvGEEjukle8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dKm/DDHu";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7F9606A33E;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKm/DDHu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157854;
	b=oRx2AKkTSd1yNXeNd+s0f80fnzPe+dej086pDSquMYm6fzI1+xEkdxwp/SOsCaAZ/JVm
	 ruBXkEhsstwgxyVhxxZjqvRtyXZ7IPnlnq4FGSv8x5NsuF4l58aPpCB/VPhmYv2N7ZRJq
	 GRudihKS5QAC2Q8EuECdV0clBaszLQJ62v3dbt2a5R55nRUr0RBBfFbqeOn9LTMcFwFk1
	 GuL00QKWruB2d4LMjhicdeY31SPla68J0B9ObIpVQxsJJnSyqrom7GAOiqFCG9dE8j0rD
	 wdOnT2qtZncZd8qTPStcaUzbOk4MbDGXf+x60Oa/r6NbXA7w+e/Zkmd7iw+dFk2DmOg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h/X4n5ojfOwV/dUvx08tmGgaUN6G01O72x5/5LgwCfM=;
	b=bMgCG3qEDgQTmb6m1M0GcUxIFYWX/vZQ3bDTzu955Lk+LYLMMxy34XaEBS1f435mVHlW
	 fR2DbPM7OqDZFAOqQ+LzYx20eHET8PRoN2huWCd6Y8EPQPU/I1w0yJoo7fe+CEB+0xm0c
	 OUlKZlXwAv1xw4ipeZ6w1SCDCU5MernassEa1Y5Z1OI/ncjpylgYM613+jhh45XUAR+6D
	 gSZsZPcz9aJAQvqYXjyI3Z4mWIgpeEThpxgPy/sTwCD5ghSYMiwZBBbpdUGYNxKmo0LQh
	 krc9OkvLhVUBcPd9cbn/adVp4t70T0ssRQVeVys886Dvg4i4lbos81LKnFujpKXz/Bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A6371F000DB;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157853;
	bh=h/X4n5ojfOwV/dUvx08tmGgaUN6G01O72x5/5LgwCfM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dKm/DDHuTDCqgwpCiH2d1DQXkib7HOn7RujbdM2PUbes585U9BKDKn8MahSwDllw5
	 zs3I1FtIoglGNiGw23M28nHjSvGh1Nl4DTaWGB91hZPjnuX3N3a3HpysmKPquXnNf4
	 Y4hv2YtnGFRbB9CxYvwklIBwZC1CYhphG1Isls0vD/8PcDUiYv3Z4DZMzjieZn21U7
	 9cy/HDyP/bbgOzKgVyG+DWBr2Nyhd8BfY7q7hj7p33c/BpSSPcKz5dvQ2LxaJ2b+VJ
	 qAyMOEyXR2nsWKd3Ev86EkKREo+FkW+CDrZ/+KKtS8B572gxgoc3PXKNwXctnEXuG1
	 6jF4TJkZ5oxgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA8D757743;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:34 +0900
Subject: [PATCH 04/12] xfs: grow the realtime section by whole rt extents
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-4-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1330;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=zpanY24dAr0bAGqQ+scej6U9RmbfkTCBmxRM98pGq8M=;
 b=E1vnSltOP3zdX9WeGo5XsatiNahxrhtZtBZWr2ED/zXoNU8QW3i+Nd0dt7aMF50xhFtGLlhEX
 wExKI4PQFyNAXOgEdHJxVtMvsuztdquEkTaDpGtpfGP0eg1AaQ9XXmt
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

If growfs adds less than one rt extent and the last extent is free, it
frees zero extents and the filesystem shuts down. At the end of an
rtgroup, it sets up a group that the superblock does not count, and
sb_frextents exceeds sb_rextents.

Round the new size, and thus sb_rblocks, down to whole extents. Return
success if nothing is left to add.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v2.6.12
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 1a71c12aa8..92f334cafd 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1477,6 +1477,12 @@ xfs_growfs_rt(
 	    mp->m_sb.sb_rgextents > XFS_MAX_RGBLOCKS / in->extsize)
 		goto out_unlock;
 
+	/* Only grow by whole rt extents. There may be nothing left to do. */
+	error = 0;
+	in->newblocks = rounddown_64(in->newblocks, in->extsize);
+	if (in->newblocks <= mp->m_sb.sb_rblocks)
+		goto out_unlock;
+
 	/* Make sure the new fs size won't cause problems with the log. */
 	error = xfs_growfs_check_rtgeom(mp, mp->m_sb.sb_dblocks, in->newblocks,
 			in->extsize);

-- 
2.43.0


