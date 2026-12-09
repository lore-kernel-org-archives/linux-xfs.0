Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788381;
	b=4PjfnaaEtd5OX6VFgh9bTY258+Wo7Vsxq1a1Thlr5mC1jJtAAnqFnGVPmx34Vf3rBYf+
	 Vs9CY5ibVAUfZYgl7hkdzMIcwc+eldVAS6/QroKyV47b11hSd6Ay2qlMvlHBI6UD05yEX
	 LsWFsx4jMf1cR4hIxP7eSwIddMwNqwlCKc2eNyWKDwh0/NGLiOrAYUMYMRqirZPgfNeF8
	 OmxSRAKtcYAB5pYNOVbPIzhhx9HlxuGx44CUs9VwkrzRn7uykl6hWuUn1WU+dibarE3Ii
	 YK3wFpjXUrJjFjgittpXTrFCmkiCmKF1B657B2NoFeEd9q7BP06oXjMygOCQuuKGOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=5jFzuSGL1RH4/cn2DLQiF3m0tOLwrDl2TYsUMLt7o2I=;
	b=bUg9aCKE/5dzyyYLYRv/3GLRZ8zYhG2Ifka31lsDe4O6nb4+o4rA7wgS/WyLu+P7Vdk8
	 NuWGj0NPtaT5mwlxiQ6S9gqBhXRzWhcIY7oudzdz8bjoQhf0vVeXTIAqJXh2NS+tBuYDh
	 ECZ+uS1SNXTbWUjRHxClsaL34gYfLQA6GmN/oxwN5Olcxh/EbsaEMIJog/QfxjyHLpjKE
	 JJq4mVz5smg1TWuEKFYTFOgp7UXr22ZVLYzwnapWQjfPRoxJj6DuPN6taE2lWRzP2jKnp
	 I9md6OiEJU1FILHjne7CjI9AWgg/hvnzv7aLLNn/zSQPzBQurQcUSSpnyObu0R1rrpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=i96DH3Aj;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0B6606A320
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0B6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=i96DH3Aj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796788381; x=1828324381;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=5jFzuSGL1RH4/cn2DLQiF3m0tOLwrDl2TYsUMLt7o2I=;
  b=i96DH3AjuctaU10iYVXn+DyH+WBjbLz0rixE2nkkylyxmRkJjgvlJc8q
   21z4j+25RwQ6bYrUPXx8NLJFoTSBwCPq2oY37I5DBNNtKNfTT6Z8IpgM2
   9ry1IIeup90apdlsbUC8ZUfsrLy7eE6nsLUBz1rEOG8gC0afYE25sste3
   Uhqrh1aFvh53QmxT+ZUpz75uPJPMxa3OWNPTBwrHOBOrJnU7Lr7lRrKTs
   pMN/T+82EXMkkOigjcv6h7dnd0m9a5+cdFGULKhaqjcqRNp3bNf/N48lK
   RZ5jlKyixwmT4rOY+mORvT9z93Z4tkiPM0xmcLn2+UV0bjjOSTW8rkgJk
   Q==;
X-CSE-ConnectionGUID: O5G82GquSJ+Ak7qIxCrxZA==
X-CSE-MsgGUID: wxZtajZ8RWSSO3xoHjRmvw==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36368699"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:52:56 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:19502]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 791036b6-2959-43b1-b2dd-edbd498f7571; Wed, 9 Dec 2026 03:52:55 +0000 (UTC)
X-Farcaster-Flow-ID: 791036b6-2959-43b1-b2dd-edbd498f7571
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 03:52:55 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 03:52:55 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
CC: <cem@kernel.org>, <djwong@kernel.org>, <dgc@kernel.org>,
	<trawets@amazon.com>
Subject: [RFC PATCH 1/5] xfs: factor out the largest attr fork offset
Date: Wed, 9 Dec 2026 03:52:37 +0000
Message-ID: <20261209035241.272946-2-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209035241.272946-1-trawets@amazon.com>
References: <20261209035241.272946-1-trawets@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

xfs_attr_shortform_bytesfit() never puts the fork offset higher than the
point that leaves the attr fork room for a two-record bmbt root.  Move that
limit into a helper so that code moving the fork offset for the data fork
can use the same limit, and use it for the default attr fork offset of
256-byte inodes, which open-codes the same value.

No functional change.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 fs/xfs/libxfs/xfs_attr_leaf.c  |  3 +--
 fs/xfs/libxfs/xfs_bmap.c       |  2 +-
 fs/xfs/libxfs/xfs_inode_fork.c | 14 ++++++++++++++
 fs/xfs/libxfs/xfs_inode_fork.h |  1 +
 4 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_attr_leaf.c b/fs/xfs/libxfs/xfs_attr_leaf.c
index 82932b5c02fd..fe4546806be1 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.c
+++ b/fs/xfs/libxfs/xfs_attr_leaf.c
@@ -796,8 +796,7 @@ xfs_attr_shortform_bytesfit(
 			max_t(int64_t, dsize, xfs_bmdr_space_calc(MINDBTPTRS)));
 
 	/* attr fork btree root can have at least this many key/ptr pairs */
-	maxforkoff = XFS_B_TO_FORKOFFT(
-			XFS_LITINO(mp) - xfs_bmdr_space_calc(MINABTPTRS));
+	maxforkoff = xfs_inode_max_forkoff(mp);
 
 	if (offset >= maxforkoff)
 		return maxforkoff;
diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index f2627ec2dd24..06e99481823b 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -103,7 +103,7 @@ xfs_bmap_compute_attr_offset(
 	struct xfs_mount	*mp)
 {
 	if (mp->m_sb.sb_inodesize == 256)
-		return XFS_LITINO(mp) - xfs_bmdr_space_calc(MINABTPTRS);
+		return XFS_FORKOFF_TO_B(xfs_inode_max_forkoff(mp));
 	return xfs_bmdr_space_calc(6 * MINABTPTRS);
 }
 
diff --git a/fs/xfs/libxfs/xfs_inode_fork.c b/fs/xfs/libxfs/xfs_inode_fork.c
index 486fe7ab8b61..fae0e7061cec 100644
--- a/fs/xfs/libxfs/xfs_inode_fork.c
+++ b/fs/xfs/libxfs/xfs_inode_fork.c
@@ -774,3 +774,17 @@ xfs_ifork_is_realtime(
 {
 	return XFS_IS_REALTIME_INODE(ip) && whichfork != XFS_ATTR_FORK;
 }
+
+/*
+ * Return the largest fork offset that the attr fork sizing code chooses.  This
+ * leaves the attr fork room for a bmbt root with MINABTPTRS records, so the
+ * attr fork can always leave local format without moving the fork offset.
+ * Online repair and inodes on disk may have a larger one.
+ */
+unsigned int
+xfs_inode_max_forkoff(
+	struct xfs_mount	*mp)
+{
+	return XFS_B_TO_FORKOFFT(XFS_LITINO(mp) -
+			xfs_bmdr_space_calc(MINABTPTRS));
+}
diff --git a/fs/xfs/libxfs/xfs_inode_fork.h b/fs/xfs/libxfs/xfs_inode_fork.h
index 69ed0919d60b..73ca6fb11257 100644
--- a/fs/xfs/libxfs/xfs_inode_fork.h
+++ b/fs/xfs/libxfs/xfs_inode_fork.h
@@ -263,6 +263,7 @@ int xfs_ifork_verify_local_attr(struct xfs_inode *ip);
 int xfs_iext_count_extend(struct xfs_trans *tp, struct xfs_inode *ip,
 		int whichfork, uint nr_to_add);
 bool xfs_ifork_is_realtime(struct xfs_inode *ip, int whichfork);
+unsigned int xfs_inode_max_forkoff(struct xfs_mount *mp);
 
 /* returns true if the fork has extents but they are not read in yet. */
 static inline bool xfs_need_iread_extents(const struct xfs_ifork *ifp)
-- 
2.50.1

