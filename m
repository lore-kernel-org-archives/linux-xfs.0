Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099732;
	b=2UIev+eGbmkcdAk0cq6eaYeejBHZQ+/7o00W/Ncu6NgZ8UNyF9Ci9MStFMYP8TwoLRwg
	 5vHg9/dU5AcRvNv/y2JmSuhRlykQR7+ZeeqfYznM6eY0hOd/bluUOvCL2QSYdfJeLL2hF
	 0Sggg8V7Q0I0oH657ce26KYkPhvAUrZA2MEPqT/mhRSlYQryOukREr3E75wDQdgONfHUr
	 oVMFhZYEPAQlmIjRQIemePJcjGAN1dVI8kEYbRjKfxJ67q1LvvIOQEUrylW/CobNbCL2u
	 mzmsybkC07f4Dd17CbtvGTlLJjcccY4/FecYMArWOKkIWk8PffWkxuboKPPjOXvX0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099732;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9cuq9cVySp7ggJ4YXuG91LJSFmt+hOzkJ9PANJn1K74=;
	b=bZyifeh0pl8u7KiCeTFYE6G95GAfZDj1Be++NVtHcC0wnYo4L5oK0qCWxodwCYEz9q+g
	 JKSTj6jhQDbgsV87wvqItxNRIgpEnKoIvycAKi20iPZcLkZnd7ry/lgLBKq1JzdaPtAHu
	 ZrfPzLF8J8VSR1FEz0gdv2fBJ7vHeGViFegFY091bIARUGFFYYwfutV9estVGSfngZon3
	 9oH8ppFYWCWSjlxacgYeE7t6IgekQ48/qAT4gY0cqKNXytbRM4d/h5ZF5JKdzbjQpJgTI
	 3bCqhAZ+UChijq6UOJ7H+CdS6dS1gxGdfNHIjoiEoEccgwpr4ilg86oyXZiwx22SzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=VeKh3kUS;
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A125606A33A;
	Tue,  1 Dec 2026 04:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A125606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=VeKh3kUS
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099731; x=1827635731;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KPytiqZw348vjTstKwWyLIuCynJVUET1Nn7QECLDEN4=;
  b=VeKh3kUSn8DlL09U71Kr9cSxB00xSiKxj6t9uuWEI3xfYQgvtHYvuRjH
   8xxH46zxJUmtCZt8xt5yi6a9QsAQ+9jF8WDRVgcRn4k3sJMgUpATf/pOE
   im+Pw1C7NpZz4V0YadQ2zu7a4pPxmzloEHwZlxwfwGg5YiybmkPAgRqQX
   9RaIvt6upKiM/TM13nTV13B681qHy6Jv9rwZuXBetyS7klBwbTz/0fbVN
   FDSo/4VHnAy/ItubLO+hM1/yhbUmf7uvD95PWmHmiaUuv1Ily9yB3aiSS
   kY+Ol5/8bxN53rmKQlu32Gn31qzXoH//hgiVQsHWojky7E5pLNrVGPhDB
   g==;
X-CSE-ConnectionGUID: ZE31IrXlTKGytSmrBakQbQ==
X-CSE-MsgGUID: JggQQ8t9Q/6uBRQiZd9k5Q==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="157926354"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:35:31 +0800
X-CSE-ConnectionGUID: p7lVelNXTMWvaa9XhtO7ig==
X-CSE-MsgGUID: 2kkZdUqiQtSy2hjdTRjjrw==
IronPort-SDR: 6b0e4e93_ccKroIzd/H5jeBM4O4FUeaIgp6gM3Y2bFg5pr7zwpgn/e6U
 Y0UO+3x0auX5nqwE52D0aCmAiXVYboSFobs20AA==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:35:31 -0800
X-CSE-ConnectionGUID: Sme91EERR/CAQOq3Z52a+A==
X-CSE-MsgGUID: hXHbMVZlQMW/i22pDjk4Nw==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:35:29 -0800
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
Subject: [PATCH 6/6] xfs: let XFS_IOC_{SET,GET}_DP_OPS act on a project ID
Date: Tue,  1 Dec 2026 13:34:52 +0900
Message-ID: <20261201043452.3866039-7-naohiro.aota@wdc.com>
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

Define XFS_DP_OPS_F_PROJID in the flags field of struct xfs_dp_ops_name.
When set, XFS_IOC_SET_DP_OPS binds the named policy to the project ID of
the file the ioctl is issued on instead of the whole file system (an empty
name unbinds it), and XFS_IOC_GET_DP_OPS returns the policy bound to that
project ID. Per-project-ID bindings override the mount-wide one.

Without the flag the behaviour is unchanged: the policy is bound to / read
from the whole file system and the ioctl must be issued on its root
directory.

Signed-off-by: Naohiro Aota <naohiro.aota@wdc.com>
---
 fs/xfs/libxfs/xfs_fs.h |  3 +++
 fs/xfs/xfs_bpf.c       | 59 ++++++++++++++++++++++++++++++++++++------
 2 files changed, 54 insertions(+), 8 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_fs.h b/fs/xfs/libxfs/xfs_fs.h
index a6c05ce9bc6d..868704a17e10 100644
--- a/fs/xfs/libxfs/xfs_fs.h
+++ b/fs/xfs/libxfs/xfs_fs.h
@@ -1193,6 +1193,9 @@ struct xfs_verify_media {
 
 #define XFS_DP_OPS_NAME_MAX	16
 
+/* Bind to the project ID of the ioctl'd file, not the whole file system. */
+#define XFS_DP_OPS_F_PROJID	(1u << 0)
+
 /*
  * Name of a BPF data placement policy, i.e. a registered struct fs_dp_ops
  * struct_ops, for XFS_IOC_{SET,GET}_DP_OPS.
diff --git a/fs/xfs/xfs_bpf.c b/fs/xfs/xfs_bpf.c
index ced985c219c6..e730161337dc 100644
--- a/fs/xfs/xfs_bpf.c
+++ b/fs/xfs/xfs_bpf.c
@@ -15,6 +15,7 @@
 #include "xfs_format.h"
 #include "xfs_trans_resv.h"
 #include "xfs_mount.h"
+#include "xfs_inode.h"
 #include "xfs_ioctl.h"
 #include "xfs_bpf.h"
 
@@ -39,6 +40,35 @@ xfs_dp_ops_set(
 	}
 }
 
+/* Make @mp use @ops for files of @projid, taking over its reference. */
+static int
+xfs_dp_ops_set_projid(
+	struct xfs_mount	*mp,
+	prid_t			projid,
+	struct fs_dp_ops	*ops)
+{
+	struct fs_dp_ops	*old;
+
+	mutex_lock(&xfs_dp_set_lock);
+	if (ops)
+		old = xa_store(&mp->m_dp_ops_by_projid, projid, ops, GFP_KERNEL);
+	else
+		old = xa_erase(&mp->m_dp_ops_by_projid, projid);
+	mutex_unlock(&xfs_dp_set_lock);
+
+	if (xa_is_err(old)) {
+		if (ops)
+			fs_dp_ops_put(ops);
+		return xa_err(old);
+	}
+	if (old) {
+		/* Synchronize with xfs_bpf_file_open(). */
+		synchronize_rcu();
+		fs_dp_ops_put(old);
+	}
+	return 0;
+}
+
 void
 xfs_bpf_file_open(
 	struct inode	*inode,
@@ -91,13 +121,17 @@ xfs_ioc_set_dp_ops(
 		return -EPERM;
 	if (copy_from_user(&dn, arg, sizeof(dn)))
 		return -EFAULT;
-	/* No flags defined yet; reject non-zero for forward compatibility. */
-	if (dn.flags ||
+	if ((dn.flags & ~XFS_DP_OPS_F_PROJID) ||
 	    memchr_inv(dn.pad, 0, sizeof(dn.pad)) ||
 	    !memchr(dn.name, 0, sizeof(dn.name)))
 		return -EINVAL;
-	/* Only for the whole file system, via its root directory. */
-	if (filp->f_path.dentry != mp->m_super->s_root)
+	/*
+	 * Binding to the whole file system is only allowed via its root
+	 * directory. A per-project-ID binding uses the file's own project ID,
+	 * so any file of the file system will do.
+	 */
+	if (!(dn.flags & XFS_DP_OPS_F_PROJID) &&
+	    filp->f_path.dentry != mp->m_super->s_root)
 		return -EINVAL;
 
 	if (dn.name[0]) {
@@ -105,6 +139,9 @@ xfs_ioc_set_dp_ops(
 		if (!ops)
 			return -ENOENT;
 	}
+	if (dn.flags & XFS_DP_OPS_F_PROJID)
+		return xfs_dp_ops_set_projid(mp,
+				XFS_I(file_inode(filp))->i_projid, ops);
 	xfs_dp_ops_set(mp, ops);
 	return 0;
 }
@@ -120,15 +157,21 @@ xfs_ioc_get_dp_ops(
 
 	if (copy_from_user(&dn, arg, sizeof(dn)))
 		return -EFAULT;
-	/* No flags defined yet; reject non-zero for forward compatibility. */
-	if (dn.flags || memchr_inv(dn.pad, 0, sizeof(dn.pad)))
+	if ((dn.flags & ~XFS_DP_OPS_F_PROJID) ||
+	    memchr_inv(dn.pad, 0, sizeof(dn.pad)))
 		return -EINVAL;
-	if (filp->f_path.dentry != mp->m_super->s_root)
+	/* The whole file system, via its root directory, unless F_PROJID. */
+	if (!(dn.flags & XFS_DP_OPS_F_PROJID) &&
+	    filp->f_path.dentry != mp->m_super->s_root)
 		return -EINVAL;
 
 	memset(dn.name, 0, sizeof(dn.name));
 	rcu_read_lock();
-	ops = rcu_dereference(mp->m_dp_ops);
+	if (dn.flags & XFS_DP_OPS_F_PROJID)
+		ops = xa_load(&mp->m_dp_ops_by_projid,
+			      XFS_I(file_inode(filp))->i_projid);
+	else
+		ops = rcu_dereference(mp->m_dp_ops);
 	if (ops)
 		strscpy(dn.name, ops->name);
 	rcu_read_unlock();
-- 
2.56.1

