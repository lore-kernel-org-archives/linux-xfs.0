Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157854;
	b=uFl7Q1nTiQPQMJvGtZ8mm1ASjtlL/Gg0xcNDXLaLmTXwQgwgoZj37UtbuK9HTZ1KHCNW
	 gjRbCa95bNyRVPDMpTMl2zafXLgEM/xsfTnhhFXXVSD3Moa5kbEE5/YvlcWY8g84evqXh
	 mos2g4L/RosiSbTNFISK0f25/jCdCr2OFf0NTADkGlaiV1VWAeSRVxmtwJw4D3oa9QuY+
	 Kn0zKmy0BdEG+t2LRViUz2sVurW7SCurDQx9S+xlvt5V0NpCFvrWPZ+AeIAsAfZuF2bJq
	 +wD3V2u//ZYPZtsWoBl2u6Y0AkHG6lQiN4gVm+f6I0CpX5b1KyhNHweTQQ7hwlaDPHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mmOwTkLbr4tCbJAv+TxR5taazqdx1Jm66tp/zalY0P4=;
	b=b4GlHJW+mZqZTfM1AX+LYMI8CwPY1ky7mpvviAZsxFkgDt2PEVVBWQ5rdfzgeqzKEa3O
	 ghlqltam4CUOboFsqUQcSCARewevMocdjGrhmMMTKW+ZNjAOUIsKVZDMd/i1l67DhVqKX
	 x4ShKfPYQ8dpbSTNkvlwRp5gbdxDfRzfs/S51U3C7ZPCb9EVTkAEaRkqr7xahQpgtHDMf
	 L8Tb18+M0kCccwZkAhHcfdr0eZ6gp0CfimXc/xyAbQIpByWVH7eZLKWVXQHSnRxiLpC7X
	 Jil/FSz+cSJlNGV+YOpSN9/JPWq+z5DcyxfEaJoWmoepbq/noxiIZkItF4uPGrRQKgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBH8EN3F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34A6606A324;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBH8EN3F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157854;
	b=Ws/azliuC4ZY/VzpdsMkqyM2vhLwAfT6AW5ESoZWi+nwJ+OOveVhOrpKoW8C8NxmRULh
	 zVDrUNTqCLGlwZuaCNzvhq9WWUN+M3ubsSJBF2ybAWLrMd2WJzW8kVTqgCCaXvsSb3khQ
	 YStPCAts81VsfqN6NEg3nV7L62etJRch/M6osyN+ojeHFi6OB6b9y20NZTKrmH85kx+WJ
	 0HPqDBffRjPdgIyNuOIMB56jbw27Nyfcr2JvrXYbeVLJZrFd9UFFqUSRaWlXqXcGeHcoO
	 jx09tTa5AFmp5PLn4x06lVtZhzxZ+ATBxTvDwosRsYrFsfs8RSyBv5i87lGg4IIPvvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157854;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mmOwTkLbr4tCbJAv+TxR5taazqdx1Jm66tp/zalY0P4=;
	b=B1xVqKqeXEYXhFhcirMe94dclDLL1KAMs/SrctZUc6Dh3Lv40CqZ/eW9/InNEzsKy3e8
	 q4hHIiGsB8F0WcRMHhXBTPmb2KU1mtkUB+tANoMX1XMUMNZHxWEPKoKfq3o9Q5oGLHJJV
	 y9W/PBQTkbbuPV6vZ3yHlAb3ZML5pmyN7CSdpWfnehxApEdo9y1wNNp7NIj+1QE5TUZd+
	 iGD1XixI+ykkCdA87D7UcACOn+jMESho2B0M9OSrViwJhpa7SDyHop7p7wk4E6szGuvgs
	 pRn4wljG5psZpk3Yj9X4hEf6qrw1Ks8l9xNagiS5kP7Ur6C6xZMV9/lAP1A+PeNV52g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A48A81F000DC;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157854;
	bh=mmOwTkLbr4tCbJAv+TxR5taazqdx1Jm66tp/zalY0P4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FBH8EN3FEmYHjCdVFC5XfAavTy8TWA5aE991X1QAZq4aP6O3TtljS56nrq/MAkO2y
	 w5n9InBJ1uBLssEjNZeIspb21WjchD90SltNDUbZ0CO9CXmWUv8u/9wRVU1zm1KomF
	 dPmL6d2MW0hdRyT4bzbEl892hEbt+sSFMnaeTqO7MnrDb7yjgL4pdxjcOzMHErYQZu
	 5BV67CGv+mfiy5M2epcaL3TvoiRzU8XxSgrUe8ApfFrI3dNpynfpn62ewplgjjDsYO
	 2unRfFIxgxuo4jTWYpl2o7WOxiWgkTOMqEde3bchSYFJLvG4rfMqOYJQYiRg5GAF9Q
	 7afosTEexntJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3166E57747;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:35 +0900
Subject: [PATCH 05/12] xfs: raise rtg_extents under the bitmap lock in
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-5-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=2585;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=niLweobfxq24DsrDunoSX+b1nFs3md3wnVMmiMTadsQ=;
 b=a4rgySnsFTbmOfD3O18qnKtbs+R0ScYGRVZZIItR8ICxtgEFPCFL3WGGAnx0fuEKyzGJh7pQB
 H0q+mxP0SYgACQNEfv7ne5wrEqJvObGVL8BBdfBb3gCtamYMtVRPedW
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs raises rtg_extents before it takes the bitmap lock. Without
rtgroups, an allocation or free can then look for free space beyond
sb_rbmblocks. It fails with -EFSCORRUPTED and can shut down the
filesystem. xfs/610 hits this in some runs.

Raise it under the lock. A later failure shuts down the filesystem, so
growfs doesn't have to reset rtg_extents.

Fixes: e3088ae2dcae ("xfs: move RT bitmap and summary information to the rtgroup")
Cc: <stable@vger.kernel.org> # v6.13
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 92f334cafd..8eb9466eee 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -982,19 +982,13 @@ xfs_growfs_rt_bmblock(
 	xfs_rtbxlen_t		freed_rtx;
 	int			error;
 
-	/*
-	 * Calculate new sb and mount fields for this round.  Also ensure the
-	 * rtg_extents value is uptodate as the rtbitmap code relies on it.
-	 */
+	/* Calculate new sb and mount fields for this round. */
 	nmp = nargs.mp = xfs_growfs_rt_alloc_fake_mount(mp,
 			xfs_growfs_rt_nrblocks(rtg, nrblocks, rextsize, bmbno),
 			rextsize);
 	if (!nmp)
 		return -ENOMEM;
 
-	xfs_rtgroup_calc_geometry(nmp, rtg, rtg_rgno(rtg),
-			nmp->m_sb.sb_rgcount, nmp->m_sb.sb_rextents);
-
 	/*
 	 * Recompute the growfsrt reservation from the new rsumsize, so that the
 	 * transaction below use the new, potentially larger value.
@@ -1010,6 +1004,14 @@ xfs_growfs_rt_bmblock(
 	xfs_rtgroup_trans_join(args.tp, args.rtg,
 			XFS_RTGLOCK_BITMAP | XFS_RTGLOCK_RMAP);
 
+	/*
+	 * The rtbitmap code relies on rtg_extents. Update it under the bitmap
+	 * lock, because the allocator must not see it before the new
+	 * sb_rbmblocks.
+	 */
+	xfs_rtgroup_calc_geometry(nmp, rtg, rtg_rgno(rtg),
+			nmp->m_sb.sb_rgcount, nmp->m_sb.sb_rextents);
+
 	/*
 	 * Update the bitmap inode's size ondisk and incore.  We need to update
 	 * the incore size so that inode inactivation won't punch what it thinks
@@ -1260,17 +1262,9 @@ xfs_growfs_rtg(
 			bmbno++) {
 		error = xfs_growfs_rt_bmblock(rtg, nrblocks, rextsize, bmbno);
 		if (error)
-			goto out_error;
+			break;
 	}
 
-	goto out_rele;
-
-out_error:
-	/*
-	 * Reset rtg_extents to the old value if adding more blocks failed.
-	 */
-	xfs_rtgroup_calc_geometry(mp, rtg, rtg_rgno(rtg), mp->m_sb.sb_rgcount,
-			mp->m_sb.sb_rextents);
 out_rele:
 	xfs_rtgroup_rele(rtg);
 	return error;

-- 
2.43.0


