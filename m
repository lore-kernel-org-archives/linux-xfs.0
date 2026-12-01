Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.154.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099720;
	b=SxpsX/n1PTQGMVERPA7u4TJFOBcrdyur3albJe4J8IY3dGpyBsvQjTbMi4qYY7TvzBwd
	 8Ivqqjshd2qkp9wNCnZz9T4cYhB1M2PVMBo8ShA2YlaUYXrWZJILbdDohy4v3caab6dvZ
	 TIt/k6kMUKi4lXNqmxYkAvx64krGxk52DOxfrJ1lXJfKRCqA3YmAjiq/DMPOSjVi5/SGF
	 JPNmHCiXHMYCDbi6uYyGizaT06kaiFlv1cgqmG6F7Qv+QmqHSJtMSQZx54hWDeGdtVz/I
	 a0ttGmeKjbW8tX0Vl0kXM3GRFxIbV4AaIhR42k8ICrepyTcupO3ULuZobfi7o1KEa1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099720;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BVeCIfAp4ZAVWRSH0GSL7nVAnlp0XtdKrG563ZEIklo=;
	b=rRR/bR430ocMdkX/beeo3I9g925lElFMhTU5yJI16wNxisfWWcSV9+oUn+ciZF+PBKOK
	 HIwPnq91qOkcGm+Z7PoJtleb0qyEVWfH3iw0tLh8/tt8ifBtmUeC7as71AhCgR0IzTOcG
	 LVJsaRVCMKCOLt8lV32KjQfNO8kcvgN+CQciOK7T4BRFVe1Z1F+jdj/4BYPxYKT0b65EE
	 j9cYvkk17xnl8XgCH85WZYq+ZiNbKWQWCOo1uirht40O9ALnL0TmOAIneGvLO2YwbhK+O
	 lErIHfAXNALKiMa9aRkTf+cfAqAVcRQEl3nrY/rM6qyVFxsTz1nsfln0lGzLpzAuz1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=HOhLUUrw;
	arc=none smtp.remote-ip=216.71.154.42
Received: from esa4.hgst.iphmx.com (esa4.hgst.iphmx.com [216.71.154.42])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81386606A32A;
	Tue,  1 Dec 2026 04:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81386606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=HOhLUUrw
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099719; x=1827635719;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HUTreLZYcH7EVVsvIPIndUcuUuuHpWdx63FcqMo25/Y=;
  b=HOhLUUrwWcyex5wTaMdwGtkH/Nhxm7vZZkvObsjcEoYogB3KJCyvg2z6
   hF+RspFjwbXen0Sfaw7fzfscq3ukZ8xfpps/01fV8br6WtQblrVwv0uvE
   /H08PgJRdZZa/Xf8HhmMbTGHkPSO+s3S2lYVtOb8Om6mRKc628rpLd2rS
   mvlxCTTdWvEV4UheuDQG806frKnLdYwk/cLUko9PT1F+OJyQoqL79xlIz
   JMDPBT6VAzq3WdSarZoTFOL1tX2HP+Mg9PYBgrQqEWsuUcXMxPHlVAHPT
   y32RFn1SV3hEAqgJ+4QDwzWyFY+84Eswt1mn+iWYAH1dLNqUERb79wk0X
   w==;
X-CSE-ConnectionGUID: Vs8qYi3bQGu6GacREsq7zA==
X-CSE-MsgGUID: 58U1jdbAQ1mGMUmlugjVZg==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="157926327"
Received: from h199-255-45-15.hgst.com (HELO uls-op-esad3-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:35:19 +0800
X-CSE-ConnectionGUID: RDqxMDDoQy2J7Nv5Q4RTzA==
X-CSE-MsgGUID: aiXiswysQnioq3joZkKzKg==
IronPort-SDR: 6b0e4e87_9Lc3cZkDMHfvSz++Y0RHEkDNdZjK5yXf2Ra+k/9wZ5F7dd0
 zlq1w+NsFUW6pHW6wmNj4DL5RKDCZ/1LTwYTwbg==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad3-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:35:19 -0800
X-CSE-ConnectionGUID: X34qlY9BT8i2qZIVN93vYA==
X-CSE-MsgGUID: MMGVf1D5TdKavqzRrX/2FQ==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:35:17 -0800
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
Subject: [PATCH 2/6] bpf: allow fs_dp struct_ops programs to call FS kfuncs
Date: Tue,  1 Dec 2026 13:34:48 +0900
Message-ID: <20261201043452.3866039-3-naohiro.aota@wdc.com>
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

A data placement policy BPF program may want more than the name of the file
being opened, e.g. its full path from bpf_path_d_path(). However, the FS
kfuncs are registered for struct_ops programs only with
CONFIG_BINFMT_MISC_BPF, and bpf_fs_kfuncs_filter() only lets binfmt_misc
programs call them.

Register the kfunc set for struct_ops programs with CONFIG_FS_DP_BPF as
well, and allow fs_dp_ops programs in the filter.

As with binfmt_misc, the kfuncs are available only when CONFIG_BPF_LSM is
enabled, since fs/bpf_fs_kfuncs.c is built only with it. Most of them are
not tied to BPF LSM, so this should eventually be fixed by building the
file without CONFIG_BPF_LSM and keeping only the LSM-specific parts under
it. That is left for a separate change.

Signed-off-by: Naohiro Aota <naohiro.aota@wdc.com>
---
 fs/bpf_fs_kfuncs.c    | 6 ++++--
 fs/fs_dp.c            | 6 ++++++
 include/linux/fs_dp.h | 6 ++++++
 3 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98a4de6..fdb5b5f796fe 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -8,6 +8,7 @@
 #include <linux/btf_ids.h>
 #include <linux/dcache.h>
 #include <linux/fs.h>
+#include <linux/fs_dp.h>
 #include <linux/fsnotify.h>
 #include <linux/file.h>
 #include <linux/kernfs.h>
@@ -546,7 +547,7 @@ static int bpf_fs_kfuncs_filter(const struct bpf_prog *prog, u32 kfunc_id)
 	/* ->st_ops is unset during the cfg pass; enforced once it is set. */
 	if (!prog->aux->st_ops)
 		return 0;
-	if (bpf_prog_is_binfmt_misc_ops(prog) &&
+	if ((bpf_prog_is_binfmt_misc_ops(prog) || bpf_prog_is_fs_dp_ops(prog)) &&
 	    !btf_id_set_contains(&bpf_fs_kfunc_lsm_only_ids, kfunc_id))
 		return 0;
 	return -EACCES;
@@ -589,7 +590,8 @@ static int __init bpf_fs_kfuncs_init(void)
 	int ret;
 
 	ret = register_btf_kfunc_id_set(BPF_PROG_TYPE_LSM, &bpf_fs_kfunc_set);
-	if (ret || !IS_ENABLED(CONFIG_BINFMT_MISC_BPF))
+	if (ret ||
+	    (!IS_ENABLED(CONFIG_BINFMT_MISC_BPF) && !IS_ENABLED(CONFIG_FS_DP_BPF)))
 		return ret;
 	return register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,
 					 &bpf_fs_kfunc_set);
diff --git a/fs/fs_dp.c b/fs/fs_dp.c
index 1c370f6ffa42..5b0aba2c182a 100644
--- a/fs/fs_dp.c
+++ b/fs/fs_dp.c
@@ -191,6 +191,12 @@ static struct bpf_struct_ops bpf_fs_dp_ops = {
 	.owner = THIS_MODULE,
 };
 
+bool bpf_prog_is_fs_dp_ops(const struct bpf_prog *prog)
+{
+	return prog->type == BPF_PROG_TYPE_STRUCT_OPS &&
+	       prog->aux->st_ops == &bpf_fs_dp_ops;
+}
+
 static int __init fs_dp_init(void)
 {
 	int ret;
diff --git a/include/linux/fs_dp.h b/include/linux/fs_dp.h
index ec918c316751..e3a65dedd940 100644
--- a/include/linux/fs_dp.h
+++ b/include/linux/fs_dp.h
@@ -11,6 +11,7 @@
 
 #define FS_DP_OPS_NAME_MAX	16
 
+struct bpf_prog;
 struct file;
 struct file_kattr;
 
@@ -41,12 +42,17 @@ struct fs_dp_ops {
 #ifdef CONFIG_FS_DP_BPF
 struct fs_dp_ops *fs_dp_ops_get(const char *name);
 void fs_dp_ops_put(struct fs_dp_ops *ops);
+bool bpf_prog_is_fs_dp_ops(const struct bpf_prog *prog);
 #else
 static inline struct fs_dp_ops *fs_dp_ops_get(const char *name)
 {
 	return NULL;
 }
 static inline void fs_dp_ops_put(struct fs_dp_ops *ops) { }
+static inline bool bpf_prog_is_fs_dp_ops(const struct bpf_prog *prog)
+{
+	return false;
+}
 #endif
 
 #endif /* _LINUX_FS_DP_H */
-- 
2.56.1

