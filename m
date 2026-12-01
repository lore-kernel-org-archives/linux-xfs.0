Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099726;
	b=FPT9yBfMWSbZ3nHzdj9zOKjtHc+DP031c6F+kt+v+fTO0RKhuaFP1hOw3ZfZE5ydo9wo
	 BSYDtzAFWQ+jlyyQFsSvpomcqHf1cf+HRdOO5aauaGUM3SpLAHB1xTPVHBlW5FJYafKuh
	 loRph7aD+/7LtDr2CSM5e5D+vJJE+3HqkzXTUHS0GFceD6Wfd6+ILy7c+5+te/D+eYsMN
	 hYEQlzsbyt5JHTXMyBXzET1iJTpIqASCbfVzb2TG9mc90PN/Np+c0RBeT2IbeKVjX+SwV
	 A5L20NsszriPs+nXyxlWBDI6Zx6410yrg1of5IJPjBWsiHVaW0Dc1E9qF4f5zEcRtcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099726;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5N8XZlsddkvjfezUVBdCVdXzbiappGlssDSrRuAQVOk=;
	b=WEFAFwk9DeVWD3PMkDfrK+9XZv+ex4B0fHn4mz84QZuA75jumQTgBHHQiJxnDxtq8ieU
	 wtSrI6iVzGyO2FIe4gH3vA+8qhEGJFuqq+297dziXqT7uXR1iniC9cSV/Dqw+v0eFXweS
	 ym3mhgSCIzdR7URhLS0ZDYxQB9DzYcAIfXzy1RVKW2vNy/+bgeoJNAapgUNLArEXQxQHA
	 SrzSb/D8eU5oGrQG7PpHLWb8twB1N7D6CsS31rIGCozr0Hz33/qRASBPXSemGpxTMKorT
	 fsXHRHIGF0LTOyreR+sYEVdBxh6zHOMm2i7QRGn8pREcjknR2WsDdKTGcPEQq2jaX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iRXXFYIc;
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797FA606A684;
	Tue,  1 Dec 2026 04:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797FA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=iRXXFYIc
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099725; x=1827635725;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aqWz13iNBXLaUJA3+1OAktUQwrN9gtMQz8of3vD/pbQ=;
  b=iRXXFYIc6Kn5RIoup+sdeQvqnCbfyleOyCnXwzO5CFFOB6PotjtnITkX
   n698S0PhnuFECoFvdzmpQr8vhAqG3ibH+ADgirw8sUUBEL/Itq6r+CyLf
   swuv37WMWo2X8l4l2IgWnyorJkfoJaQFYhhG1gbBTbQqJ/11SyH5OaQ4T
   Tslu3+CRXVzegTXZla8W/juDkjwSTppAGUuGIqSvUl+2svs032B9HqhjR
   A6vFPOPS2gejOPUwx0JU0wcw1/Pw42kCuc1Je9E8xcRcYmQlRC1VLf0tl
   86B17wyr/l5YVGZD1+yViFADsvdxQVh707Zk/pOvhvbNZVzSw6AFzwfh0
   Q==;
X-CSE-ConnectionGUID: vXjjMIqfQdS8TfdkRJ3CeA==
X-CSE-MsgGUID: hYVsOmqTT060ZtIuSIeQUg==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="157926340"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:35:25 +0800
X-CSE-ConnectionGUID: zThJbR3URU67bKR1YdO/4Q==
X-CSE-MsgGUID: 7BxD1zPiS6Khz5Cbu10NaA==
IronPort-SDR: 6b0e4e8d_yuWiNqKpuPWUkABcAlCouz4QwcIFSJ0gwJ8wAvyZhzDsXdt
 BdSE6qBeLkRdzRTaK/wbeJO7hliW68qQBs7VViQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:35:25 -0800
X-CSE-ConnectionGUID: nXf/G8HhTiO6Dokhtw617Q==
X-CSE-MsgGUID: q20kx/IiT7CHipalgsIcXw==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:35:23 -0800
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
Subject: [PATCH 4/6] xfs: add ioctls to select a BPF data placement policy
Date: Tue,  1 Dec 2026 13:34:50 +0900
Message-ID: <20261201043452.3866039-5-naohiro.aota@wdc.com>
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

Introduce XFS_IOC_SET_DP_OPS and XFS_IOC_GET_DP_OPS to select a BPF data
placement policy for a file system. XFS_IOC_SET_DP_OPS makes the file
system use the policy of that name, or stop using one if the name is empty.
XFS_IOC_GET_DP_OPS returns the name of the policy in use. Setting a policy
requires CAP_SYS_ADMIN.

struct xfs_dp_ops_name carries a flags field for future extension.
XFS_IOC_GET_DP_OPS is _IOWR so that it can read the flags in. The ioctls
must be issued on the root directory of the file system for now. This
leaves room for per-directory or per-project-ID policies later.

The file system holds a reference on the policy via fs_dp_ops_get(), so it
keeps working until the file system stops using it or is unmounted, even if
the struct_ops is unregistered in the meantime.

Signed-off-by: Naohiro Aota <naohiro.aota@wdc.com>
---
 fs/xfs/libxfs/xfs_fs.h | 14 ++++++++++
 fs/xfs/xfs_bpf.c       | 63 ++++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_bpf.h       | 10 +++++++
 fs/xfs/xfs_ioctl.c     |  6 ++++
 4 files changed, 93 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_fs.h b/fs/xfs/libxfs/xfs_fs.h
index 185f09f327c0..a6c05ce9bc6d 100644
--- a/fs/xfs/libxfs/xfs_fs.h
+++ b/fs/xfs/libxfs/xfs_fs.h
@@ -1191,6 +1191,18 @@ struct xfs_verify_media {
 
 #define XFS_VERIFY_MEDIA_FLAGS	(XFS_VERIFY_MEDIA_REPORT)
 
+#define XFS_DP_OPS_NAME_MAX	16
+
+/*
+ * Name of a BPF data placement policy, i.e. a registered struct fs_dp_ops
+ * struct_ops, for XFS_IOC_{SET,GET}_DP_OPS.
+ */
+struct xfs_dp_ops_name {
+	char	name[XFS_DP_OPS_NAME_MAX];	/* NUL-terminated */
+	__u32	flags;				/* XFS_DP_OPS_F_* */
+	__u32	pad[3];				/* zero */
+};
+
 /*
  * ioctl commands that are used by Linux filesystems
  */
@@ -1234,6 +1246,8 @@ struct xfs_verify_media {
 #define XFS_IOC_HEALTH_FD_ON_MONITORED_FS \
 				_IOW ('X', 69, struct xfs_health_file_on_monitored_fs)
 #define XFS_IOC_VERIFY_MEDIA	_IOWR('X', 70, struct xfs_verify_media)
+#define XFS_IOC_SET_DP_OPS	_IOW ('X', 71, struct xfs_dp_ops_name)
+#define XFS_IOC_GET_DP_OPS	_IOWR('X', 72, struct xfs_dp_ops_name)
 
 /*
  * ioctl commands that replace IRIX syssgi()'s
diff --git a/fs/xfs/xfs_bpf.c b/fs/xfs/xfs_bpf.c
index 0e7ef40d98d9..71f7e3a463e3 100644
--- a/fs/xfs/xfs_bpf.c
+++ b/fs/xfs/xfs_bpf.c
@@ -3,9 +3,12 @@
  * Copyright (C) 2025 Western Digital Corporation or its affiliates.
  */
 
+#include <linux/capability.h>
 #include <linux/fs.h>
 #include <linux/fileattr.h>
 #include <linux/fs_dp.h>
+#include <linux/string.h>
+#include <linux/uaccess.h>
 
 #include "xfs_platform.h"
 #include "xfs_shared.h"
@@ -72,6 +75,66 @@ xfs_bpf_file_open(
 	WRITE_ONCE(inode->i_write_hint, res.i_write_hint);
 }
 
+int
+xfs_ioc_set_dp_ops(
+	struct file		*filp,
+	void __user		*arg)
+{
+	struct xfs_mount	*mp = XFS_M(file_inode(filp)->i_sb);
+	struct xfs_dp_ops_name	dn;
+	struct fs_dp_ops	*ops = NULL;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+	if (copy_from_user(&dn, arg, sizeof(dn)))
+		return -EFAULT;
+	/* No flags defined yet; reject non-zero for forward compatibility. */
+	if (dn.flags ||
+	    memchr_inv(dn.pad, 0, sizeof(dn.pad)) ||
+	    !memchr(dn.name, 0, sizeof(dn.name)))
+		return -EINVAL;
+	/* Only for the whole file system, via its root directory. */
+	if (filp->f_path.dentry != mp->m_super->s_root)
+		return -EINVAL;
+
+	if (dn.name[0]) {
+		ops = fs_dp_ops_get(dn.name);
+		if (!ops)
+			return -ENOENT;
+	}
+	xfs_dp_ops_set(mp, ops);
+	return 0;
+}
+
+int
+xfs_ioc_get_dp_ops(
+	struct file		*filp,
+	void __user		*arg)
+{
+	struct xfs_mount	*mp = XFS_M(file_inode(filp)->i_sb);
+	struct xfs_dp_ops_name	dn;
+	struct fs_dp_ops	*ops;
+
+	if (copy_from_user(&dn, arg, sizeof(dn)))
+		return -EFAULT;
+	/* No flags defined yet; reject non-zero for forward compatibility. */
+	if (dn.flags || memchr_inv(dn.pad, 0, sizeof(dn.pad)))
+		return -EINVAL;
+	if (filp->f_path.dentry != mp->m_super->s_root)
+		return -EINVAL;
+
+	memset(dn.name, 0, sizeof(dn.name));
+	rcu_read_lock();
+	ops = rcu_dereference(mp->m_dp_ops);
+	if (ops)
+		strscpy(dn.name, ops->name);
+	rcu_read_unlock();
+
+	if (copy_to_user(arg, &dn, sizeof(dn)))
+		return -EFAULT;
+	return 0;
+}
+
 /* Stop using the data placement ops when unmounting. */
 void
 xfs_bpf_unmount(
diff --git a/fs/xfs/xfs_bpf.h b/fs/xfs/xfs_bpf.h
index 1dd7f179f75d..52a6ae8f4952 100644
--- a/fs/xfs/xfs_bpf.h
+++ b/fs/xfs/xfs_bpf.h
@@ -13,9 +13,19 @@ struct xfs_mount;
 void xfs_bpf_file_open(
 	struct inode *inode,
 	struct file *file);
+int xfs_ioc_set_dp_ops(struct file *filp, void __user *arg);
+int xfs_ioc_get_dp_ops(struct file *filp, void __user *arg);
 void xfs_bpf_unmount(struct xfs_mount *mp);
 #else
 static inline void xfs_bpf_file_open(struct inode *inode, struct file *file) { }
+static inline int xfs_ioc_set_dp_ops(struct file *filp, void __user *arg)
+{
+	return -EOPNOTSUPP;
+}
+static inline int xfs_ioc_get_dp_ops(struct file *filp, void __user *arg)
+{
+	return -EOPNOTSUPP;
+}
 static inline void xfs_bpf_unmount(struct xfs_mount *mp) { }
 #endif
 
diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36dadf95..40c6380e5129 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -46,6 +46,7 @@
 #include "xfs_verify_media.h"
 #include "xfs_zone_priv.h"
 #include "xfs_zone_alloc.h"
+#include "xfs_bpf.h"
 
 #include <linux/mount.h>
 #include <linux/fileattr.h>
@@ -1590,6 +1591,11 @@ xfs_file_ioctl(
 	case XFS_IOC_VERIFY_MEDIA:
 		return xfs_ioc_verify_media(filp, arg);
 
+	case XFS_IOC_SET_DP_OPS:
+		return xfs_ioc_set_dp_ops(filp, arg);
+	case XFS_IOC_GET_DP_OPS:
+		return xfs_ioc_get_dp_ops(filp, arg);
+
 	default:
 		return -ENOTTY;
 	}
-- 
2.56.1

