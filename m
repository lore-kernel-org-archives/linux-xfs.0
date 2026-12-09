Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788376;
	b=qju7KbQyNhtt8Ej8S3K27RdIx3Ocwg7a766DfK+vkVj6PtAd7SrXlwrzs2Dhg5ZN9oLn
	 pMRNWrYHv+Rrnts87jlNxAA82CxMnvjW4SWMIxeKIbbItqLA7npiRL2PgGoMpRDrEYUj4
	 4aJGBlIR7+3YulKw8pKC0e24EjITcUad9sse2OatQofiWYdtm2fHRJGFHxEi/RZGVD0b3
	 hwaqEDKZx4mQrnqAY2KXoV+Fa5MT8p5yW36RVYddeQ3/K3UCBAKtQqDFce8KpBGY32YlC
	 m93mr6F3tpz96jFabYf4CafEVQiILEdkdp0UbdT5zC2lj4bC34GKZ6Ov8AX5KBNaVAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=b0LOGs3M81uWEotbozCIAruxp4eHkth5I+jz86LgWn0=;
	b=BZEuiwsHkPnXRwwj/CKNcAxNGZ6Gp8mfc9W5+esRQRGS10AVUXzpgUvoUwd6rApDRh9h
	 tWqt+07IqcS7MX/4mWF6m3wybF56Ru7dyRNLb0DfcSOWdiaWX12kj55qUKqVgxa86TQMN
	 tw4XG1zoR0JxbaSJ1B/FM/lJLCkV46/aq+NQQI6kJUgteNqV2C68w762+Dg4DT/G1Lin0
	 dwHZzPjaJPpzsSWvu/CBUadCVu333RTepTv4NvkuwoAAx/1Uj969C/ZV3nlWJmSj/onjE
	 hdYmWlxwuxTRmtwQW5hRqgp/t5k1S5RZ9IGKkcfeoOGMkwhRP+aEdU+rSNCEYzQ64IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RNtnF4AY;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6D0606A320
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6D0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=RNtnF4AY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796788376; x=1828324376;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=b0LOGs3M81uWEotbozCIAruxp4eHkth5I+jz86LgWn0=;
  b=RNtnF4AYTW7noDo4p4D/bD2HuZWys0VqaBtPhIFI4ilA9zUfHxS9xzLd
   J93cSRrI8MSqJ9qQfgXmkuC7BblALCMTyiI+JdgE9TzJiq29Qt71DRZ9k
   8++71nrnzVzH9O1zgbMtnXan1CSD81syRCGeunwQyp7JHz1D5ZbbDR4d7
   wkfx3BehAfp1vejzPvmrGq6Q+1s9ircIOCiqFqKJhvgw4RjSFkuhgzNYc
   +Ef3AnV+4YZ1kYO1vaNTnOJHG5L3OILHOZ2MvfpyEKH+6aB86ycABgiKh
   iScEB2lDkph1GP2szVxK6WFDelRAmvYjQTkp7xmpIgX4FFe+HqzDiR3tP
   w==;
X-CSE-ConnectionGUID: Ld9Nb2OfS6WDTd4k9+TWJw==
X-CSE-MsgGUID: kDjnPDNeRzGP1Vtu31xWRg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36374574"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:52:56 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:12180]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 82b210a2-bbe0-4292-9b86-495f18f88934; Wed, 9 Dec 2026 03:52:56 +0000 (UTC)
X-Farcaster-Flow-ID: 82b210a2-bbe0-4292-9b86-495f18f88934
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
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
Subject: [RFC PATCH 3/5] xfs: grow shortform directories into unused attr fork space
Date: Wed, 9 Dec 2026 03:52:39 +0000
Message-ID: <20261209035241.272946-4-trawets@amazon.com>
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

A shortform directory converts to block form as soon as it needs more than
the data fork has, which is 192 bytes on any inode with a create-time attr
fork, so a larger inode size gives directories nothing.  Before converting,
check whether the directory fits after moving the fork offset toward the
attr fork, and if it does, move it and stay in shortform.  Do the same when
the ".." or another entry is replaced by an inode number that needs the
8-byte format.

When the attrs later need the space, xfs_attr_shortform_bytesfit() moves
the fork offset back as far as the directory's actual size allows.  If the
directory has used the space, the attr fork goes to a leaf block, as any
attr that no longer fits in the inode does; an existing attr fork never
converts the directory to make room.  The move leaves a local attr fork
32 bytes of slack and an empty one only its minimum size, so an attr that
grows past that can leave the inode where it would have stayed inline
before.

The fork offset stays within the limits the inode verifiers, log recovery,
online and offline repair already accept, and kernels before 5.13 created
directories with this layout whenever the first attr was smaller than the
default attr fork, so there is no on-disk format change.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 fs/xfs/libxfs/xfs_dir2_sf.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_dir2_sf.c b/fs/xfs/libxfs/xfs_dir2_sf.c
index a8675a0d574e..377a936f9793 100644
--- a/fs/xfs/libxfs/xfs_dir2_sf.c
+++ b/fs/xfs/libxfs/xfs_dir2_sf.c
@@ -401,10 +401,11 @@ xfs_dir2_sf_addname(
 
 	new_isize = (int)dp->i_disk_size + incr_isize;
 	/*
-	 * Won't fit as shortform any more (due to size),
-	 * or the pick routine says it won't (due to offset values).
+	 * Won't fit as shortform any more (due to size, even after taking
+	 * unused attr fork space), or the pick routine says it won't (due to
+	 * offset values).
 	 */
-	if (new_isize > xfs_inode_data_fork_size(dp) ||
+	if (!xfs_inode_data_fork_fits(dp, new_isize) ||
 	    (pick =
 	     xfs_dir2_sf_addname_pick(args, objchange, &sfep, &offset)) == 0) {
 		/*
@@ -425,6 +426,12 @@ xfs_dir2_sf_addname(
 	 */
 	if (args->op_flags & XFS_DA_OP_JUSTCHECK)
 		return 0;
+	/*
+	 * Move the fork offset if the new size needs the space.  This does not
+	 * reallocate the fork, so the entry pointer from the pick routine is
+	 * still good.
+	 */
+	xfs_inode_grow_data_fork(args->trans, dp, new_isize);
 	/*
 	 * Do it the easy way - just add it at the end.
 	 */
@@ -1007,7 +1014,7 @@ xfs_dir2_sf_replace_needblock(
 	newsize = dp->i_df.if_bytes + (sfp->count + 1) * XFS_INO64_DIFF;
 
 	return inum > XFS_DIR2_MAX_SHORT_INUM &&
-	       sfp->i8count == 0 && newsize > xfs_inode_data_fork_size(dp);
+	       sfp->i8count == 0 && !xfs_inode_data_fork_fits(dp, newsize);
 }
 
 /*
@@ -1049,8 +1056,11 @@ xfs_dir2_sf_replace(
 			return xfs_dir2_block_replace(args);
 		}
 		/*
-		 * Still fits, convert to 8-byte now.
+		 * Still fits, possibly after moving the fork offset, so
+		 * convert to 8-byte now.
 		 */
+		xfs_inode_grow_data_fork(args->trans, dp, dp->i_df.if_bytes +
+				(sfp->count + 1) * XFS_INO64_DIFF);
 		xfs_dir2_sf_toino8(args);
 		i8elevated = 1;
 		sfp = dp->i_df.if_data;
-- 
2.50.1

