Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788377;
	b=At+cE0ugXnmAnuBMU/zIe6+WSkI8ag6jvTjSLe96k78QE/7h52qWpjkbZpU7/Luq2MCA
	 0DsFHOnh3IQaIK4EkDgL5hV9gm7GjSA+Qbs/bTeYQfPS7ct9E5YwG8ohMQlcsE6P0x/N6
	 H4q3wZN8wnwPgTEJlue3WZeuj5KxkZ6ut+91cWa9PTh/p9WFc4VAHsSvcKB8dufHzSydB
	 tYfaPW1+yZF5By8aEWTqPZFjveHxw/meN1JUAYsmsI8b0isc5P/XWdsChGK4FTCreckSh
	 PoCk9QAYw28koU4ivYDk1EmpNJaqjg+LsPZj9KmIV7VWXHIFRmupL/9/SsV0v9NpqDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=MgfyWXygDWiRx6tNa/Xv3eYTFAimeKgmphJ2JWpyeFo=;
	b=HWP2eKVWxDTC/Oh3sEIXXTaMPzXLKoQQHGtaMja7GG/lJ8LUzCJ/b5W1MHrxSGUIaPjN
	 NteMAY9Ra8MkALpswu3PlOKADgrTVQBlTKybsqRnNr1lHHJHpoe5Xp3Ecf2nOPjbXeUMD
	 IK7uLGPlUJpzwi2Dw1AvMiGx/Cyzd/dntiqJNT/c5vOVYwjIRevX1NfMXP2UEunfVEf5f
	 1xiQanAAlXLrD7Nua96F8IorqfMhGsNKhlAgZ9wVu/4D+1pXNWBi5nmjrtFINMOv7jm/h
	 l98PjhhExDZE8rmmT8vRV4ta71z9BlgcARS52Wad2O7viUc0M9wfv9uTB1G1b/N12iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ORPSaT2f;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F508606A334
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F508606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ORPSaT2f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796788377; x=1828324377;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=MgfyWXygDWiRx6tNa/Xv3eYTFAimeKgmphJ2JWpyeFo=;
  b=ORPSaT2fmXFjM3F4E1/EHIPjnuQL5AqOmZBo842yO+dH7gkSZNhNmFNh
   Vv0FY/hfkkkg5782RCh8HWODL1O/+l320UxXDj7ZZ1h+L4InItta/pWgR
   yFfS8D1uy1YygzfokeYft1vUgKR0g5SjFJvVt4igiy/sCmuqORFp65Nuc
   9NXVpEdecjMi+VdL8mhSazvyuBJLTmnuUNevNkT9MIhP+NKKPbYPZfLdP
   sx/Mg9JiFpFhMSVKV8rNISwd6NHUcSKFCiSyxJ/d0JFeNN3F4UU8QDjya
   AKJUTA9L5yd9vBO+YdUz6Ky3lc2UGk1KPVpGVvrduC3P/Hyz1QRHZB6E6
   Q==;
X-CSE-ConnectionGUID: BM9kkqe1Ti2iVBtwcWfEiQ==
X-CSE-MsgGUID: I2PN3UcmTEa0LeBuj9T5+g==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="35904306"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:52:56 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:19423]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id c177b264-b5a0-4fd3-a6d7-81b645090885; Wed, 9 Dec 2026 03:52:56 +0000 (UTC)
X-Farcaster-Flow-ID: c177b264-b5a0-4fd3-a6d7-81b645090885
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 03:52:56 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 03:52:55 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
CC: <cem@kernel.org>, <djwong@kernel.org>, <dgc@kernel.org>,
	<trawets@amazon.com>
Subject: [RFC PATCH 4/5] xfs: convert block directories back to shortform at the grown size
Date: Wed, 9 Dec 2026 03:52:40 +0000
Message-ID: <20261209035241.272946-5-trawets@amazon.com>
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

A directory that grew past the old data fork size and then shrank would
otherwise stay in block form until it fit the old size again.  Use the
same limit for the block to shortform conversion as for the shortform add
path, and move the fork offset when the shortform directory needs it.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 fs/xfs/libxfs/xfs_dir2_block.c |  4 ++--
 fs/xfs/libxfs/xfs_dir2_sf.c    | 14 +++++++++-----
 fs/xfs/libxfs/xfs_exchmaps.c   |  2 +-
 3 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_dir2_block.c b/fs/xfs/libxfs/xfs_dir2_block.c
index 6d70e6b429e7..99a14ee548ac 100644
--- a/fs/xfs/libxfs/xfs_dir2_block.c
+++ b/fs/xfs/libxfs/xfs_dir2_block.c
@@ -849,7 +849,7 @@ xfs_dir2_block_removename(
 	 * See if the size as a shortform is good enough.
 	 */
 	size = xfs_dir2_block_sfsize(dp, hdr, &sfh);
-	if (size > xfs_inode_data_fork_size(dp))
+	if (!xfs_inode_data_fork_fits(dp, size))
 		return 0;
 
 	/*
@@ -1063,7 +1063,7 @@ xfs_dir2_leaf_to_block(
 	 * Now see if the resulting block can be shrunken to shortform.
 	 */
 	size = xfs_dir2_block_sfsize(dp, hdr, &sfh);
-	if (size > xfs_inode_data_fork_size(dp))
+	if (!xfs_inode_data_fork_fits(dp, size))
 		return 0;
 
 	return xfs_dir2_block_to_sf(args, dbp, size, &sfh);
diff --git a/fs/xfs/libxfs/xfs_dir2_sf.c b/fs/xfs/libxfs/xfs_dir2_sf.c
index 377a936f9793..bda60b349d36 100644
--- a/fs/xfs/libxfs/xfs_dir2_sf.c
+++ b/fs/xfs/libxfs/xfs_dir2_sf.c
@@ -159,9 +159,9 @@ xfs_dir2_sf_put_ftype(
 
 /*
  * Given a block directory (dp/block), calculate its size as a shortform (sf)
- * directory and a header for the sf directory, if it will fit it the
- * space currently present in the inode.  If it won't fit, the output
- * size is too big (but not accurate).
+ * directory and a header for the sf directory, if it will fit in the data
+ * fork, after moving the fork offset if need be.  If it won't fit, the
+ * output size is too big (but not accurate).
  */
 int						/* size for sf form */
 xfs_dir2_block_sfsize(
@@ -183,10 +183,12 @@ xfs_dir2_block_sfsize(
 	xfs_ino_t		parent = 0;	/* parent inode number */
 	int			size=0;		/* total computed size */
 	int			has_ftype;
+	unsigned int		maxsize;	/* largest sf size that fits */
 	struct xfs_da_geometry	*geo;
 
 	mp = dp->i_mount;
 	geo = mp->m_dir_geo;
+	maxsize = xfs_inode_data_fork_maxsize(dp);
 
 	/*
 	 * if there is a filetype field, add the extra byte to the namelen
@@ -237,7 +239,7 @@ xfs_dir2_block_sfsize(
 		       (i8count ?			/* inumber */
 				count * XFS_INO64_SIZE :
 				count * XFS_INO32_SIZE);
-		if (size > xfs_inode_data_fork_size(dp))
+		if (size > maxsize)
 			return size;		/* size value is a failure */
 	}
 	/*
@@ -339,9 +341,11 @@ xfs_dir2_block_to_sf(
 	 * The buffer is now unconditionally gone, whether
 	 * xfs_dir2_shrink_inode worked or not.
 	 *
-	 * Convert the inode to local format and copy the data in.
+	 * Convert the inode to local format and copy the data in, moving the
+	 * fork offset first if the directory needs unused attr fork space.
 	 */
 	ASSERT(dp->i_df.if_bytes == 0);
+	xfs_inode_grow_data_fork(args->trans, dp, size);
 	xfs_init_local_fork(dp, XFS_DATA_FORK, sfp, size);
 	dp->i_df.if_format = XFS_DINODE_FMT_LOCAL;
 	dp->i_disk_size = size;
diff --git a/fs/xfs/libxfs/xfs_exchmaps.c b/fs/xfs/libxfs/xfs_exchmaps.c
index c183b533685f..0b1735d26add 100644
--- a/fs/xfs/libxfs/xfs_exchmaps.c
+++ b/fs/xfs/libxfs/xfs_exchmaps.c
@@ -473,7 +473,7 @@ xfs_exchmaps_dir_to_sf(
 		return error;
 
 	size = xfs_dir2_block_sfsize(xmi->xmi_ip2, bp->b_addr, &sfh);
-	if (size > xfs_inode_data_fork_size(xmi->xmi_ip2))
+	if (!xfs_inode_data_fork_fits(xmi->xmi_ip2, size))
 		return 0;
 
 	return xfs_dir2_block_to_sf(&args, bp, size, &sfh);
-- 
2.50.1

