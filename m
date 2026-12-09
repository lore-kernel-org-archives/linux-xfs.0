Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788376;
	b=dRIgYKO7j1fVBhZ5ZWmdnNrvzKRDFLrbAByQAAwoRLd1hA9iAR8mLkjL8zIzkf4wIdZt
	 ZrvAwf9GYqh8PQyRkwwLD43C5v+9O8T793dCSyB9slygfPuWiWpn+xHQ+90OTnemn+qan
	 tIHh8H98h6P3nHWpV40Fwxs3XBPxQZkd5+9sythg1S42bO3g3u6YVQCkEvEHSIqR4O9fS
	 /HCLJvG0uc1xT1eCZWWEUHEdTqCPJ4t7xR/R2mXIp+DTZ6SjHWBzrRMRZzztVMAB4rXms
	 3vNP40xnd508/nLGChtpZ4nx+JBoRKhDsagrWtKWtjCJ2OqgQUWV3utwc8YVPAOsHZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788376;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=L1oJFTE4Ahb5QvgPrmMsmz/C5h1kvqOUD2LDn87EDb4=;
	b=LDYfEZwih6jRTiFlhCBRJGmUJfUCoTI0F+heHYuUb2buMpprgZVPxCbx1f3mQzIGOdXW
	 TTdq+w/BWqe2YecxNnjKX+UkqG3uVLm+pMmZaJW8dFm/6LKUwEG1ROY2hH8S2OxHCGbfg
	 X94ftDCOnIieFSsxazey7w83HQRplN5SFzDzmnPwRexdH8CBgvcXrseORUBeS+OzefHBq
	 QQQHTGqX7unXP1DAt7pQ+3ZKN4uJYMgLztHbPfhf5BmRXV+AxYPPnka8A4IBdC370fjtx
	 b6L+AS3JI9vuiuVh2KlQ/x4jUx8XKjy2ESCkGReQ4pJ1AEJeLy9E95T5fTE/UUXxXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UI0qHkct;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B27606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UI0qHkct
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796788376; x=1828324376;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=L1oJFTE4Ahb5QvgPrmMsmz/C5h1kvqOUD2LDn87EDb4=;
  b=UI0qHkctE/JKOeMz6Vlx0i9pOs7j88UFJFbf1TSmfQz917B7FWN4LI1U
   7rq0BdbyTM3g2OViP5kfm7rcJG2YwmVFfriY6klXCif9XwB7VMAYPiVLD
   3krLSTYXloKS5pEPmaxRgASyDr20rSB8MAxL++sBlAoylhUPhYbQxAu48
   imu6XQXOkUVyJAdgAnQJ/eP7kkOcqGhgVMa/lj7T+nSvmNHpPtn/UYyUt
   CMA9ouyTIlgUx/wlzcO87sarnUG2Df52X3ZAk44/bmOhUQ/T214PMsxv2
   H7HrxlvodDpole4kF3iKHPBQsxAod5W8HeygeCO0x2cIB2R5mWrzLDDOJ
   A==;
X-CSE-ConnectionGUID: KQLLxZMkQtKQ0zyUN1GEGw==
X-CSE-MsgGUID: 5F5oqlP9QRm4SDuMBS3C2w==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36176687"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:52:56 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:19502]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 9741dda0-7696-4808-962d-8b6d703f303c; Wed, 9 Dec 2026 03:52:55 +0000 (UTC)
X-Farcaster-Flow-ID: 9741dda0-7696-4808-962d-8b6d703f303c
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
Subject: [RFC PATCH 2/5] xfs: add helpers to grow the data fork into unused attr fork space
Date: Wed, 9 Dec 2026 03:52:38 +0000
Message-ID: <20261209035241.272946-3-trawets@amazon.com>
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

Since commit e6a688c33238 ("xfs: initialise attr fork on inode create"),
an inode that will get xattrs at create time gets its attr fork at the
default fork offset, which leaves the data fork 192 bytes at every inode
size from 512 bytes up.  With parent pointers that is every new linkable
inode.  The attr fork then holds a label and a parent pointer, typically
24 to 90 bytes, while the data fork has to leave the inode once it needs
more than 192 bytes, even in a 1024 or 2048 byte inode.

xfs_attr_shortform_bytesfit() moves the fork offset toward the data fork
when an attr needs room, but nothing moves it back when the data fork
does.  Add helpers that do that:

 - xfs_inode_data_fork_maxsize() returns the largest data fork size the
   inode can have while the attr fork keeps its current contents plus 32
   bytes of slack, and no less than the attr fork that
   xfs_inode_max_forkoff() leaves.  It only allows a move when the attr
   fork is in local format, or in extents format with no extents, and the
   data fork is in local or extents format, and only on V5 filesystems.
   Otherwise it returns the current data fork size.

 - xfs_inode_data_fork_fits() says whether a data fork of a given size
   fits, now or after moving the fork offset.

 - xfs_inode_grow_data_fork() moves the fork offset as far as
   xfs_inode_data_fork_maxsize() allows and logs the inode core and the
   attr fork, whose place in the inode changes.

The slack is what an attr fork keeps for growth once the data fork has
used all the space it was given: an attr that grows further takes back
whatever the data fork is not using, through the existing bytesfit logic,
and only goes to a leaf block if the data fork has really filled the
space.  32 bytes covers renaming a directory to a name up to 32 bytes
longer, which is a parent pointer replace, and a typical label change.

Nothing calls the helpers yet.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 fs/xfs/libxfs/xfs_inode_fork.c | 101 +++++++++++++++++++++++++++++++++
 fs/xfs/libxfs/xfs_inode_fork.h |   4 ++
 fs/xfs/xfs_trace.h             |  35 ++++++++++++
 3 files changed, 140 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_inode_fork.c b/fs/xfs/libxfs/xfs_inode_fork.c
index fae0e7061cec..842aef9bdaf8 100644
--- a/fs/xfs/libxfs/xfs_inode_fork.c
+++ b/fs/xfs/libxfs/xfs_inode_fork.c
@@ -788,3 +788,104 @@ xfs_inode_max_forkoff(
 	return XFS_B_TO_FORKOFFT(XFS_LITINO(mp) -
 			xfs_bmdr_space_calc(MINABTPTRS));
 }
+
+/*
+ * Bytes of slack that an attr fork keeps when the data fork grows into the
+ * literal area.  An attr that grows by more than its fork can hold takes the
+ * space back from whatever the data fork is not using (see
+ * xfs_attr_shortform_bytesfit()); this slack is what stays available when the
+ * data fork has used all of its space.  It covers renaming a directory to a
+ * name up to 32 bytes longer (a parent pointer replace) or a typical change of
+ * security label without moving the attrs out to a block.
+ */
+#define XFS_ATTR_FORK_SLACK	32
+
+/*
+ * Return the largest data fork size an inode can have without moving its
+ * attrs out of the inode.  This is the current data fork size unless the
+ * inode has an attr fork in local format, or in extents format with no
+ * extents, and the data fork is in local or extents format.  The attr fork
+ * then keeps its current contents plus XFS_ATTR_FORK_SLACK bytes, and never
+ * less than the attr fork that xfs_inode_max_forkoff() leaves.
+ *
+ * Only V5 filesystems move the fork offset for the data fork.
+ */
+unsigned int
+xfs_inode_data_fork_maxsize(
+	struct xfs_inode	*ip)
+{
+	struct xfs_mount	*mp = ip->i_mount;
+	unsigned int		cur = xfs_inode_data_fork_size(ip);
+	int			reserve;
+	int			avail;
+
+	if (!xfs_has_crc(mp) || !xfs_inode_has_attr_fork(ip))
+		return cur;
+
+	switch (ip->i_df.if_format) {
+	case XFS_DINODE_FMT_LOCAL:
+	case XFS_DINODE_FMT_EXTENTS:
+		break;
+	default:
+		return cur;
+	}
+
+	switch (ip->i_af.if_format) {
+	case XFS_DINODE_FMT_LOCAL:
+		reserve = round_up(ip->i_af.if_bytes, 8) + XFS_ATTR_FORK_SLACK;
+		break;
+	case XFS_DINODE_FMT_EXTENTS:
+		if (ip->i_af.if_nextents)
+			return cur;
+		reserve = 0;
+		break;
+	default:
+		return cur;
+	}
+
+	avail = XFS_FORKOFF_TO_B(xfs_inode_max_forkoff(mp));
+	avail = min_t(int, avail, (int)XFS_LITINO(mp) - reserve);
+	if (avail <= (int)cur)
+		return cur;
+	return avail;
+}
+
+/* Can the data fork hold @bytes, now or after moving the fork offset? */
+bool
+xfs_inode_data_fork_fits(
+	struct xfs_inode	*ip,
+	unsigned int		bytes)
+{
+	return bytes <= xfs_inode_data_fork_maxsize(ip);
+}
+
+/*
+ * Make the data fork big enough for @bytes by moving the fork offset as far
+ * toward the attr fork as xfs_inode_data_fork_maxsize() allows.  The caller
+ * must have checked xfs_inode_data_fork_fits() and must log the data fork in
+ * the same transaction.  The attr fork contents do not change, but their place
+ * in the inode does, so log them here.
+ */
+void
+xfs_inode_grow_data_fork(
+	struct xfs_trans	*tp,
+	struct xfs_inode	*ip,
+	unsigned int		bytes)
+{
+	unsigned int		maxsize = xfs_inode_data_fork_maxsize(ip);
+	unsigned int		old_forkoff = ip->i_forkoff;
+	int			logflags = XFS_ILOG_CORE;
+
+	xfs_assert_ilocked(ip, XFS_ILOCK_EXCL);
+	ASSERT(bytes <= maxsize);
+
+	if (bytes <= xfs_inode_data_fork_size(ip))
+		return;
+
+	ip->i_forkoff = XFS_B_TO_FORKOFFT(maxsize);
+	ASSERT(ip->i_af.if_bytes <= xfs_inode_attr_fork_size(ip));
+	if (ip->i_af.if_format == XFS_DINODE_FMT_LOCAL)
+		logflags |= XFS_ILOG_ADATA;
+	xfs_trans_log_inode(tp, ip, logflags);
+	trace_xfs_inode_grow_data_fork(ip, old_forkoff, bytes);
+}
diff --git a/fs/xfs/libxfs/xfs_inode_fork.h b/fs/xfs/libxfs/xfs_inode_fork.h
index 73ca6fb11257..ac948cf3614f 100644
--- a/fs/xfs/libxfs/xfs_inode_fork.h
+++ b/fs/xfs/libxfs/xfs_inode_fork.h
@@ -264,6 +264,10 @@ int xfs_iext_count_extend(struct xfs_trans *tp, struct xfs_inode *ip,
 		int whichfork, uint nr_to_add);
 bool xfs_ifork_is_realtime(struct xfs_inode *ip, int whichfork);
 unsigned int xfs_inode_max_forkoff(struct xfs_mount *mp);
+unsigned int xfs_inode_data_fork_maxsize(struct xfs_inode *ip);
+bool xfs_inode_data_fork_fits(struct xfs_inode *ip, unsigned int bytes);
+void xfs_inode_grow_data_fork(struct xfs_trans *tp, struct xfs_inode *ip,
+		unsigned int bytes);
 
 /* returns true if the fork has extents but they are not read in yet. */
 static inline bool xfs_need_iread_extents(const struct xfs_ifork *ifp)
diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 28d49f158b22..1d2968e236c5 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -4542,6 +4542,41 @@ TRACE_EVENT(xfs_iunlink_reload_next,
 		  __entry->next_agino)
 );
 
+DECLARE_EVENT_CLASS(xfs_inode_forkoff_class,
+	TP_PROTO(struct xfs_inode *ip, unsigned int old_forkoff,
+		 unsigned int bytes),
+	TP_ARGS(ip, old_forkoff, bytes),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(xfs_ino_t, ino)
+		__field(unsigned int, old_forkoff)
+		__field(unsigned int, new_forkoff)
+		__field(unsigned int, bytes)
+		__field(int, attr_bytes)
+	),
+	TP_fast_assign(
+		__entry->dev = ip->i_mount->m_super->s_dev;
+		__entry->ino = I_INO(ip);
+		__entry->old_forkoff = old_forkoff;
+		__entry->new_forkoff = ip->i_forkoff;
+		__entry->bytes = bytes;
+		__entry->attr_bytes = ip->i_af.if_bytes;
+	),
+	TP_printk("dev %d:%d ino 0x%llx forkoff %u -> %u data_bytes %u attr_bytes %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->ino,
+		  __entry->old_forkoff,
+		  __entry->new_forkoff,
+		  __entry->bytes,
+		  __entry->attr_bytes)
+);
+#define DEFINE_INODE_FORKOFF_EVENT(name) \
+DEFINE_EVENT(xfs_inode_forkoff_class, name, \
+	TP_PROTO(struct xfs_inode *ip, unsigned int old_forkoff, \
+		 unsigned int bytes), \
+	TP_ARGS(ip, old_forkoff, bytes))
+DEFINE_INODE_FORKOFF_EVENT(xfs_inode_grow_data_fork);
+
 TRACE_EVENT(xfs_inode_reload_unlinked_bucket,
 	TP_PROTO(struct xfs_inode *ip),
 	TP_ARGS(ip),
-- 
2.50.1

