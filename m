Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099723;
	b=3rLetupq4NJUlst6dwdbDCeIwX/WBxDh8awYxkZPZXKHTGBIhrF55Mi/QKXVc19UC0HP
	 b9kNO2C3fQjL6sRIuIcdw/GeQVSMfs0kx6Cn6SscnwC9jj2J1oKYTj4ZY651S423uub28
	 aeQTOkbVCCnqm377K3tS+Fi2xOiOO0qddPaQX79RkO0tEC5TNgFJWAKlQJ+ymavRABiXf
	 f7mW/zrG9guVNAqdSU2I1Ghx0lRRXM0boCSMtYy+Bj9GG+h+3EEjr2pgP8gqcbt052QNT
	 8/3GAaWoU99uq34k/BrCIpF2QgVTRdUWdsy1USOLwyY3m+D+wPsVmQ9f+PYuHsqi8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099723;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eXJULsYJ5OuTuWVzRQZ4jYb2YDDBnzC6M07SyXomtec=;
	b=g8phqDjiwC46VKEV0y1hc4AoQAeUp+Y/1TNRwShjZWPWBh+BVjIBJfUCp6At//d2fBFM
	 A2CTmH+6h4pceCzZy1fWk1RuRdD6l7qpPfO60QB2u2JoV+bCGGy7UhWILV9X9m5OrE8VC
	 VSqQCQfRaYL5mQDaEO+Onhdw2eeR2Dyhkq+WosE8d4iQiZHF66KvyU6RsgrvjhyjQmHRe
	 0RDxxi418W6a7zFEB41qrgi/gKrUgSQroU2k1UzzPZpHeTCEDv+IESSozWyRpz54XPl8w
	 wXKx82Hu43M5tAKYo4YimokqMwoNKmSE32xoxejwVh4gIwAjNkEscBk3D9i3E0sJP2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=jiHOq7LM;
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79305606A333;
	Tue,  1 Dec 2026 04:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79305606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=jiHOq7LM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099722; x=1827635722;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NfMbRnvXZxvE03y2EmYzijOpNPGdOqsExpORCIwLRWk=;
  b=jiHOq7LMeQFraamkzHoddyg4XQnaSR2aHIMys+gasolMruJOi7mmZO5E
   uq9wtQOyC88d2nJIY31to51a+vOFmHIICsqgrYhddMZEOujX2ALZG0Xd4
   16O9ged7GbkqsNBwG03pO1cLD1zMUoAbP1diAHSFqc8aDqZcZNTNfdwnl
   WkaqAvYaTsuNc6Cdx56qbJVUcUtKBvUMSqNM8ztfDsWJjo8Yf7DkVUU9l
   U2jefq6f9vQO8HtBmdZnO6/rTn8CX09P4KeRWyxDRFLlDbldD47pXpCEm
   XzL27k98pSE+QPmS8KrX6nicj9fWLIchMeh0dlDMw+sOfQAL97ArS7b6E
   g==;
X-CSE-ConnectionGUID: lO05rFEeQ2yYEbO0DooqyQ==
X-CSE-MsgGUID: pW0nsfH1Rx+BPQK/d/bY7g==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="157926339"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:35:22 +0800
X-CSE-ConnectionGUID: fM0dbyucRwabpnXbUi8P1A==
X-CSE-MsgGUID: qq07v4/7Q/KgJSxnrYzpmQ==
IronPort-SDR: 6b0e4e8a_DkDrdbV6AKFnrrdMDgDJUwG0QdUiJrcla2qdisb0oPn5Tn8
 X++dJNcCua6NrZgldyax2QqZVLD3/O+qt2pGphQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:35:22 -0800
X-CSE-ConnectionGUID: 1ZyUpJMdSGa5WNhaZDK47g==
X-CSE-MsgGUID: 09mBpECiQrS0NM05SiBk2A==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:35:20 -0800
From: Naohiro Aota <naohiro.aota@wdc.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	cem@kernel.org,
	hch@lst.de
Cc: ast@kernel.org,
	djwong@kernel.org,
	dgc@kernel.org,
	jack@suse.cz,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dlemoal@kernel.org,
	Hans Holmberg <hans.holmberg@wdc.com>,
	Anuj Gupta <anuj20.g@samsung.com>,
	Kanchan Joshi <joshi.k@samsung.com>,
	Naohiro Aota <naohiro.aota@wdc.com>
Subject: [PATCH 3/6] xfs: add BPF data placement hook at file open
Date: Tue,  1 Dec 2026 13:34:49 +0900
Message-ID: <20261201043452.3866039-4-naohiro.aota@wdc.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201043452.3866039-1-naohiro.aota@wdc.com>
References: <20261201043452.3866039-1-naohiro.aota@wdc.com>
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

On zoned XFS, we can set the write lifetime hint on files, so that XFS
separates file data into zones by hint. This helps garbage collection by
reducing the amount of data that needs to be moved.

However, we need to tweak each application to set the hint, which is often
cumbersome and hard to adapt to workload changes. Instead, let a BPF
program set the hint.

Attach an fs_dp_ops data placement policy to an xfs_mount, and call its
file_open() callback from xfs_file_open() when the file is opened for
writing. The mount holds a reference on the policy, so it keeps working
until the mount stops using it or is unmounted.

This is built when CONFIG_FS_DP_BPF is enabled.

Signed-off-by: Naohiro Aota <naohiro.aota@wdc.com>
---
 fs/xfs/Makefile    |  2 ++
 fs/xfs/xfs_bpf.c   | 81 ++++++++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_bpf.h   | 22 +++++++++++++
 fs/xfs/xfs_file.c  |  2 ++
 fs/xfs/xfs_mount.h |  4 +++
 fs/xfs/xfs_super.c |  2 ++
 6 files changed, 113 insertions(+)
 create mode 100644 fs/xfs/xfs_bpf.c
 create mode 100644 fs/xfs/xfs_bpf.h

diff --git a/fs/xfs/Makefile b/fs/xfs/Makefile
index 399a207f2d0e..ed3476d43640 100644
--- a/fs/xfs/Makefile
+++ b/fs/xfs/Makefile
@@ -161,6 +161,8 @@ xfs-$(CONFIG_XFS_LIVE_HOOKS)	+= xfs_hooks.o
 xfs-$(CONFIG_XFS_MEMORY_BUFS)	+= xfs_buf_mem.o
 xfs-$(CONFIG_XFS_BTREE_IN_MEM)	+= libxfs/xfs_btree_mem.o
 
+xfs-$(CONFIG_FS_DP_BPF)		+= xfs_bpf.o
+
 # online scrub/repair
 ifeq ($(CONFIG_XFS_ONLINE_SCRUB),y)
 
diff --git a/fs/xfs/xfs_bpf.c b/fs/xfs/xfs_bpf.c
new file mode 100644
index 000000000000..0e7ef40d98d9
--- /dev/null
+++ b/fs/xfs/xfs_bpf.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright (C) 2025 Western Digital Corporation or its affiliates.
+ */
+
+#include <linux/fs.h>
+#include <linux/fileattr.h>
+#include <linux/fs_dp.h>
+
+#include "xfs_platform.h"
+#include "xfs_shared.h"
+#include "xfs_format.h"
+#include "xfs_trans_resv.h"
+#include "xfs_mount.h"
+#include "xfs_ioctl.h"
+#include "xfs_bpf.h"
+
+/* Protect xfs_mount->m_dp_ops. */
+static DEFINE_MUTEX(xfs_dp_set_lock);
+
+/* Make @mp use @ops, whose reference it takes over, or no ops if NULL. */
+static void
+xfs_dp_ops_set(
+	struct xfs_mount	*mp,
+	struct fs_dp_ops	*ops)
+{
+	struct fs_dp_ops *old;
+
+	mutex_lock(&xfs_dp_set_lock);
+	old = rcu_replace_pointer(mp->m_dp_ops, ops, lockdep_is_held(&xfs_dp_set_lock));
+	mutex_unlock(&xfs_dp_set_lock);
+	if (old) {
+		/* Synchronize with xfs_bpf_file_open(). */
+		synchronize_rcu();
+		fs_dp_ops_put(old);
+	}
+}
+
+void
+xfs_bpf_file_open(
+	struct inode	*inode,
+	struct file	*file)
+{
+	struct xfs_mount	*mp = XFS_M(inode->i_sb);
+	struct fs_dp_file_open_res res = {
+		.i_write_hint	= READ_ONCE(inode->i_write_hint),
+	};
+	struct file_kattr	fa = {};
+	struct fs_dp_ops	*ops;
+	struct dentry		*parent;
+	unsigned long		parent_ino;
+
+	if (!(file->f_mode & FMODE_WRITE))
+		return;
+	if (!rcu_access_pointer(mp->m_dp_ops))
+		return;
+
+	xfs_fileattr_get(file->f_path.dentry, &fa);
+
+	parent = dget_parent(file->f_path.dentry);
+	parent_ino = d_inode(parent)->i_ino;
+	dput(parent);
+
+	rcu_read_lock();
+	ops = rcu_dereference(mp->m_dp_ops);
+	if (ops)
+		ops->file_open(file, parent_ino, &fa, &res);
+	rcu_read_unlock();
+
+	if (res.i_write_hint >= WRITE_LIFE_HINT_NR)
+		return;
+	WRITE_ONCE(inode->i_write_hint, res.i_write_hint);
+}
+
+/* Stop using the data placement ops when unmounting. */
+void
+xfs_bpf_unmount(
+	struct xfs_mount	*mp)
+{
+	xfs_dp_ops_set(mp, NULL);
+}
diff --git a/fs/xfs/xfs_bpf.h b/fs/xfs/xfs_bpf.h
new file mode 100644
index 000000000000..1dd7f179f75d
--- /dev/null
+++ b/fs/xfs/xfs_bpf.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2025 Western Digital Corporation or its affiliates.
+ */
+#ifndef __XFS_BPF_H__
+#define __XFS_BPF_H__
+
+#include <linux/fs.h>
+
+struct xfs_mount;
+
+#ifdef CONFIG_FS_DP_BPF
+void xfs_bpf_file_open(
+	struct inode *inode,
+	struct file *file);
+void xfs_bpf_unmount(struct xfs_mount *mp);
+#else
+static inline void xfs_bpf_file_open(struct inode *inode, struct file *file) { }
+static inline void xfs_bpf_unmount(struct xfs_mount *mp) { }
+#endif
+
+#endif /* __XFS_BPF_H__ */
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index ad1ce4f99ad8..189021973a4f 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -29,6 +29,7 @@
 #include "xfs_zone_alloc.h"
 #include "xfs_error.h"
 #include "xfs_errortag.h"
+#include "xfs_bpf.h"
 
 #include <linux/dax.h>
 #include <linux/falloc.h>
@@ -1796,6 +1797,7 @@ xfs_file_open(
 	file->f_mode |= FMODE_NOWAIT | FMODE_CAN_ODIRECT;
 	if (xfs_get_atomic_write_min(XFS_I(inode)) > 0)
 		file->f_mode |= FMODE_CAN_ATOMIC_WRITE;
+	xfs_bpf_file_open(inode, file);
 	return generic_file_open(inode, file);
 }
 
diff --git a/fs/xfs/xfs_mount.h b/fs/xfs/xfs_mount.h
index cbcfb89c67a4..055454c6a86a 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -14,6 +14,7 @@ struct xfs_quotainfo;
 struct xfs_da_geometry;
 struct xfs_perag;
 struct xfs_healthmon;
+struct fs_dp_ops;
 
 /* dynamic preallocation free space thresholds, 5% down to 1% */
 enum {
@@ -355,6 +356,9 @@ typedef struct xfs_mount {
 	/* Private data referring to a health monitor object. */
 	struct xfs_healthmon __rcu	*m_healthmon;
 
+	/* BPF data placement policy in use. */
+	struct fs_dp_ops __rcu	*m_dp_ops;
+
 	/* Index of uuid record in the uuid xarray. */
 	unsigned int		m_uuid_table_index;
 
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 2f6999b6947e..ff7cb09532e7 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -50,6 +50,7 @@
 #include "xfs_rtalloc.h"
 #include "xfs_zone_alloc.h"
 #include "xfs_healthmon.h"
+#include "xfs_bpf.h"
 #include "scrub/stats.h"
 #include "scrub/rcbag_btree.h"
 
@@ -1271,6 +1272,7 @@ xfs_fs_put_super(
 	struct xfs_mount	*mp = XFS_M(sb);
 
 	xfs_notice(mp, "Unmounting Filesystem %pU", &mp->m_sb.sb_uuid);
+	xfs_bpf_unmount(mp);
 	xfs_filestream_unmount(mp);
 	xfs_unmountfs(mp);
 
-- 
2.56.1

