Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788461;
	b=2gmxeYBddqrFdyE/er8QME8YSdplpjru702JWMUZ0wxvLYQQRH9SmchTSz1ubEYebY1M
	 DKrv4JQ8z72KNDF50SBws/8TA8ZVnHuJyaetDWNVQs0o4nJsHl6Vd0JY8pCWJrXW9RptF
	 BQy2iTE9TfzrB6h3C/9RXPP3Rz0/yr4ZTrF8xnAQ7hrgMXyYmbo/UKp1vsTkyYS7R4J7L
	 IoA7m0qJKbCpQ+InDsqcCDe0MzLoElBQomjciBMKk7UGsH7KnP1HRoMOBaCCFqBgFX2W7
	 LQceH4qNEP/ok9bjCXELtd8rtQQB7h7xD0ks79ZBAH8UKAcQe0yut6pI6Lp/djXmr5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ZmkLVN69ir64wlsrgq2hkeRxf5vwxxThS7rHyDnTErs=;
	b=qGDmGAmRDX2i2KmjnDUywJni4XsD8T8pSQxYmWbMLz/4OQXSsHRbc0QF10M25GvaiWsP
	 IdgKCh5Mnf2TQRwXUs3grIzgWZCIoZawceDyEJAHD6+mZI57dC6ctduQ+jhYsNWL0vg2j
	 W2xcx1vweB0q9eAhO74bLnnSVqoMadSM8Tub2XScaADah2zK664eDv/7XhFbBJgqxCFT6
	 55lP5r/0JKaUgPfAOifqhUvPvlKC94B2iuc3GUWv3DnM5MiSj3e+I2KrXROnrqM2Bx/mz
	 gT/xmbN23dopMxJX34/lrccBHypWS2YfGM8bKa9dcdVvCTWMZ0eznGhCZdHWgvylWlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=j5T76noL;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838D7606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=j5T76noL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796788461; x=1828324461;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ZmkLVN69ir64wlsrgq2hkeRxf5vwxxThS7rHyDnTErs=;
  b=j5T76noLyQZ+DTA6nRbG/9PeQSBBQwutq2/g6ZrXEsQoKDf+41f5SE+i
   rVM67Uj704XM8r+NBzro9ved8s3iKE3pN7afzie4V2DEoRfPcZLzeUtRI
   HIpq1M3ZivIwDzhogwMPgLRgcuaFhKbb0fBGyAEowxII63aHuSPc9qYz4
   R0mUfihMUp6xtxByJWeNF6Dftnoa+OD+6J6Cx8/eme+h7MwE6/vNaGC7B
   kX/A1N8Xq9+t5sbQtaIX4lEfzDHTOfomFxdOekRq2B6AmoZPZ9HwaHSOK
   Y5DgPoDFB+G4sW3ZibvFvtZYskt6i/lOXNOrujg4s1/dfzmWremCusBtO
   w==;
X-CSE-ConnectionGUID: MMZodAtzQSqMyfUjsy51VQ==
X-CSE-MsgGUID: OOK3W3BARbilt3GxXYnjDg==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36176770"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:54:21 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:6872]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id c5a7f79c-aeb6-4c40-a273-46b70491ea6e; Wed, 9 Dec 2026 03:54:20 +0000 (UTC)
X-Farcaster-Flow-ID: c5a7f79c-aeb6-4c40-a273-46b70491ea6e
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 03:54:20 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 03:54:20 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
CC: <cem@kernel.org>, <djwong@kernel.org>, <dgc@kernel.org>,
	<trawets@amazon.com>
Subject: [RFC PATCH 5/5] xfs: return attr fork space when a directory leaves shortform
Date: Wed, 9 Dec 2026 03:54:10 +0000
Message-ID: <20261209035410.310037-1-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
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

A shortform directory that grew into the attr fork space keeps the moved
fork offset when it converts to block form.  Nothing needs it there: the
data fork now holds extents.  It also costs the attrs: with an extents
data fork xfs_attr_shortform_bytesfit() can only take back what the
extents do not use, and once the data fork is a btree it cannot move the
fork offset at all, so a directory that grew large enough for that keeps
an attr fork of its contents plus 32 bytes, and every larger attr goes to
a leaf block.

When xfs_dir2_sf_to_block() has emptied the data fork, move the fork
offset back to the default if it is past it, under the same conditions
xfs_inode_data_fork_maxsize() allows a move, and log the attr fork, whose
place in the inode changes.  The directory then has the layout of any
directory created with an attr fork, and the block to shortform
conversion grows the data fork again if the directory shrinks.

This also moves the fork offset of a directory whose first attr was
added after it was created, where xfs_attr_shortform_bytesfit() put the
fork offset past the default: filesystems without parent pointers or a
security label, and those made before 5.13.  The inode cannot tell that
case from a grown one.  Such a directory's data fork then holds as many
extents before it needs a btree as that of a directory created with an
attr fork, 12 instead of up to 18 at isize 512.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 fs/xfs/libxfs/xfs_dir2_block.c |  1 +
 fs/xfs/libxfs/xfs_inode_fork.c | 45 ++++++++++++++++++++++++++++++++++
 fs/xfs/libxfs/xfs_inode_fork.h |  1 +
 fs/xfs/xfs_trace.h             |  1 +
 4 files changed, 48 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_dir2_block.c b/fs/xfs/libxfs/xfs_dir2_block.c
index 99a14ee548ac..312c07d36353 100644
--- a/fs/xfs/libxfs/xfs_dir2_block.c
+++ b/fs/xfs/libxfs/xfs_dir2_block.c
@@ -1121,6 +1121,7 @@ xfs_dir2_sf_to_block(
 
 	xfs_idata_realloc(dp, -ifp->if_bytes, XFS_DATA_FORK);
 	xfs_bmap_local_to_extents_empty(tp, dp, XFS_DATA_FORK);
+	xfs_inode_shrink_data_fork(tp, dp);
 	dp->i_disk_size = 0;
 
 	/*
diff --git a/fs/xfs/libxfs/xfs_inode_fork.c b/fs/xfs/libxfs/xfs_inode_fork.c
index 842aef9bdaf8..7b00156ae98b 100644
--- a/fs/xfs/libxfs/xfs_inode_fork.c
+++ b/fs/xfs/libxfs/xfs_inode_fork.c
@@ -889,3 +889,48 @@ xfs_inode_grow_data_fork(
 	xfs_trans_log_inode(tp, ip, logflags);
 	trace_xfs_inode_grow_data_fork(ip, old_forkoff, bytes);
 }
+
+/*
+ * The data fork has left local format and is empty: move the fork offset back
+ * to the default if it is past it, which gives the attr fork back the space
+ * that xfs_inode_grow_data_fork() took.  This also moves a fork offset that
+ * xfs_attr_shortform_bytesfit() set past the default for a first attr added
+ * after the directory was created; the two cannot be told apart, and either
+ * way the directory gets the layout of one created with an attr fork.  A data
+ * fork in extents or btree format does not need the room, and with a btree
+ * data fork the attrs could never take it back.
+ */
+void
+xfs_inode_shrink_data_fork(
+	struct xfs_trans	*tp,
+	struct xfs_inode	*ip)
+{
+	unsigned int		old_forkoff = ip->i_forkoff;
+	int			logflags = XFS_ILOG_CORE;
+
+	xfs_assert_ilocked(ip, XFS_ILOCK_EXCL);
+	ASSERT(ip->i_df.if_format == XFS_DINODE_FMT_EXTENTS);
+	ASSERT(ip->i_df.if_nextents == 0);
+
+	if (!xfs_has_crc(ip->i_mount) || !xfs_inode_has_attr_fork(ip))
+		return;
+
+	switch (ip->i_af.if_format) {
+	case XFS_DINODE_FMT_LOCAL:
+		logflags |= XFS_ILOG_ADATA;
+		break;
+	case XFS_DINODE_FMT_EXTENTS:
+		if (ip->i_af.if_nextents)
+			return;
+		break;
+	default:
+		return;
+	}
+
+	if (ip->i_forkoff <= xfs_inode_default_forkoff(ip))
+		return;
+
+	ip->i_forkoff = xfs_inode_default_forkoff(ip);
+	xfs_trans_log_inode(tp, ip, logflags);
+	trace_xfs_inode_shrink_data_fork(ip, old_forkoff, 0);
+}
diff --git a/fs/xfs/libxfs/xfs_inode_fork.h b/fs/xfs/libxfs/xfs_inode_fork.h
index ac948cf3614f..92bf66f9a3c9 100644
--- a/fs/xfs/libxfs/xfs_inode_fork.h
+++ b/fs/xfs/libxfs/xfs_inode_fork.h
@@ -268,6 +268,7 @@ unsigned int xfs_inode_data_fork_maxsize(struct xfs_inode *ip);
 bool xfs_inode_data_fork_fits(struct xfs_inode *ip, unsigned int bytes);
 void xfs_inode_grow_data_fork(struct xfs_trans *tp, struct xfs_inode *ip,
 		unsigned int bytes);
+void xfs_inode_shrink_data_fork(struct xfs_trans *tp, struct xfs_inode *ip);
 
 /* returns true if the fork has extents but they are not read in yet. */
 static inline bool xfs_need_iread_extents(const struct xfs_ifork *ifp)
diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 1d2968e236c5..977be7be09c4 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -4576,6 +4576,7 @@ DEFINE_EVENT(xfs_inode_forkoff_class, name, \
 		 unsigned int bytes), \
 	TP_ARGS(ip, old_forkoff, bytes))
 DEFINE_INODE_FORKOFF_EVENT(xfs_inode_grow_data_fork);
+DEFINE_INODE_FORKOFF_EVENT(xfs_inode_shrink_data_fork);
 
 TRACE_EVENT(xfs_inode_reload_unlinked_bucket,
 	TP_PROTO(struct xfs_inode *ip),
-- 
2.50.1

