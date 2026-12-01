Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099729;
	b=ibtYx5n0p2CsxHM0lUo0VyxVakoPQxj4KI/zlV84FrvIAiX+6nXVaKY3Q6nC+MGjLpoH
	 r8bWj6KXpbUj9j+uJoIhD9QNRZyrSkjbCU/ayaRTAeCotbYpIzDylHi69rrnumHfqcixq
	 z9VtKH23n1xwGIpA8Pm5HB5sWUlP/vGdmv2P2tlEZafWihzRQatxvCcQpju8XKpm8vxlU
	 MidP1EM4WAVtUds1HOVzaxEUj5amJJKlgxSREr5dFhH4a2w8wTiFT3LEJq8b/RrEcnVJJ
	 m8KqKD3CglLAmmbuEE/R8pIAroN2ceM6pHbTq0wbYKlq65t53nggNlJANoBxMWo9WLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UPRWKzw9XPTfI2PuJ/OHchBpRLDmOmXMVUZ9OU8NU4M=;
	b=ifAi1mV5GW1h7Z2mqSV7A166ed8fXCpPIxCoeTUIFOvF+KvsCL3CjHM4ZajLno8/AT6q
	 RzCLXqIzXMGJJORFCXk4124GXgPdzaz/1ZbiqvuKuYLvWUZXLtJWRVgiZxwg3Iis1OoFQ
	 OsCCX/I+gXBnnxJw84qhpsCyUpDQZB5YeqPuFUUcmDXIJOvBhr/7MNGvedvLcrdS/9i2T
	 MS/rUou2QzyX5hCkJHUWq984Owxpdhj1JKUG2Y2XsNkiie0jhj5vWyituF4REza6VWmVD
	 ACny57eNttKHl3B0OxRSi+By1LV9/nx1YXqmSQoPea3RofAbv/WNGlk12n1YO4aGiBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b="QXx/RWCi";
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6E2606A329;
	Tue,  1 Dec 2026 04:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A6E2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=QXx/RWCi
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099728; x=1827635728;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=XwzkYGMX5qTc3H6KRceLWntKjwNptAYxe4RujGJJF1g=;
  b=QXx/RWCinVEtSOeI2muZeZo9s7hSX3gUGto6wlXmThbruN8hpv1aR2Ai
   kqPHh2gLbuRCfEqY2+q+26Ac9/9x+c8DVImwcy3iDrSlMJxXoDDWu2/wJ
   nwN5WnaLIvoAHLnkwM7TDHjnhkNLpFdCgkXiEtM1/LQdx5HmzdnVolt7f
   Z26UoRlwnBdMkqCjbO427k0XIPw44j6dqh7BRF3nzdjy1K0mQz3N0dlKv
   K4AhU7zcUhfiXqm1u8STaKiGxH0T/JMYBEIguRm6iVVVXjqdMMKvycY0W
   5yC6V66KvuoC+0WW3zCH3KLX5nphndTyQvt2+uhKfABEzJfpl4tUVrERz
   w==;
X-CSE-ConnectionGUID: ODPXtk3qTRSJr9rvg6/eZg==
X-CSE-MsgGUID: iyi1q8MpQgmGdcNfcfC75g==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="157926349"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:35:28 +0800
X-CSE-ConnectionGUID: 1EvBzNOzSYWePwFWXIlUJA==
X-CSE-MsgGUID: jRCRKohoRqeI219/xWSkmw==
IronPort-SDR: 6b0e4e90_OefJoA04dIA7VUoOTC+Htz8jFiEFsD32wLqQ6Dwdc7uJORS
 er6Iws2Xpib0llRw1zmxeYn25OCJy+GYDxwbaGA==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:35:28 -0800
X-CSE-ConnectionGUID: u5ZmDhx8TBCOdzKdRNcFmg==
X-CSE-MsgGUID: RuHcE7NSS0+36qUOTLRQcw==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:35:26 -0800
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
Subject: [PATCH 5/6] xfs: bind a BPF data placement policy to a project ID
Date: Tue,  1 Dec 2026 13:34:51 +0900
Message-ID: <20261201043452.3866039-6-naohiro.aota@wdc.com>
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

So far a data placement policy can only be bound to a whole mount. Allow
binding a policy to a project ID as well, so that files of different
projects can use different policies without the BPF program having to
filter on the project ID itself.

Keep per-project-ID policies in an xarray on the mount, indexed by project
ID. In xfs_file_open(), look up the file's project ID first and fall back
to the mount-wide policy if none is bound for it. Each bound policy holds a
reference, dropped when it is replaced or at unmount.

The ioctl to actually bind a per-project-ID policy comes in the next patch.

Signed-off-by: Naohiro Aota <naohiro.aota@wdc.com>
---
 fs/xfs/xfs_bpf.c   | 14 ++++++++++++--
 fs/xfs/xfs_mount.h |  3 ++-
 fs/xfs/xfs_super.c |  1 +
 3 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_bpf.c b/fs/xfs/xfs_bpf.c
index 71f7e3a463e3..ced985c219c6 100644
--- a/fs/xfs/xfs_bpf.c
+++ b/fs/xfs/xfs_bpf.c
@@ -55,7 +55,7 @@ xfs_bpf_file_open(
 
 	if (!(file->f_mode & FMODE_WRITE))
 		return;
-	if (!rcu_access_pointer(mp->m_dp_ops))
+	if (!rcu_access_pointer(mp->m_dp_ops) && xa_empty(&mp->m_dp_ops_by_projid))
 		return;
 
 	xfs_fileattr_get(file->f_path.dentry, &fa);
@@ -65,7 +65,10 @@ xfs_bpf_file_open(
 	dput(parent);
 
 	rcu_read_lock();
-	ops = rcu_dereference(mp->m_dp_ops);
+	/* A per-project-ID policy overrides the mount-wide one. */
+	ops = xa_load(&mp->m_dp_ops_by_projid, fa.fsx_projid);
+	if (!ops)
+		ops = rcu_dereference(mp->m_dp_ops);
 	if (ops)
 		ops->file_open(file, parent_ino, &fa, &res);
 	rcu_read_unlock();
@@ -140,5 +143,12 @@ void
 xfs_bpf_unmount(
 	struct xfs_mount	*mp)
 {
+	struct fs_dp_ops	*ops;
+	unsigned long		projid;
+
 	xfs_dp_ops_set(mp, NULL);
+
+	xa_for_each(&mp->m_dp_ops_by_projid, projid, ops)
+		fs_dp_ops_put(ops);
+	xa_destroy(&mp->m_dp_ops_by_projid);
 }
diff --git a/fs/xfs/xfs_mount.h b/fs/xfs/xfs_mount.h
index 055454c6a86a..ce07d92158c2 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -356,8 +356,9 @@ typedef struct xfs_mount {
 	/* Private data referring to a health monitor object. */
 	struct xfs_healthmon __rcu	*m_healthmon;
 
-	/* BPF data placement policy in use. */
+	/* BPF data placement policy in use, and per-project-ID overrides. */
 	struct fs_dp_ops __rcu	*m_dp_ops;
+	struct xarray		m_dp_ops_by_projid;
 
 	/* Index of uuid record in the uuid xarray. */
 	unsigned int		m_uuid_table_index;
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index ff7cb09532e7..f1c2e5b13a03 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -2300,6 +2300,7 @@ xfs_init_fs_context(
 	spin_lock_init(&mp->m_sb_lock);
 	for (i = 0; i < XG_TYPE_MAX; i++)
 		xa_init(&mp->m_groups[i].xa);
+	xa_init(&mp->m_dp_ops_by_projid);
 	mutex_init(&mp->m_growlock);
 	mutex_init(&mp->m_metafile_resv_lock);
 	INIT_WORK(&mp->m_flush_inodes_work, xfs_flush_inodes_worker);
-- 
2.56.1

