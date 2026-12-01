Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.71.153.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099849;
	b=IlgxM0sLlRMgeHPaGhRGxYoOsCSeyE2Wg/naw5RX6Rajz3j5phRIRm8DwyRq4/g7F9mS
	 BYYp1TM1JNTw0rtTvYvOeRnRAfT5kRKZDQzK0+pqCB5H4MejlhLxxvyeZSxpPA+D1KB+U
	 mYkFq8zuIX4Ns7mnetR1u7kTDDkobflI3CfwmvgLh4hy4TM2VW+6GwvIYAPjtVydO0vrU
	 WzUlq+ulvqDhTOB+gn+xaCPtGtidc974F7a1n6QGGmb+yvCCFhY1ubgY2trKioL6eanVj
	 XG+AzazHJoH8eiaOLH6f3RCmioLXh4Q2XPtUV7LClidvP7d0MofZ2hZhTp7rX1xXtdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099849;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 IronPort-SDR:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 WDCIronportException:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=60koYsy7OfEoTRg0jJfnASiJ4VB64+d8UTf6zCOQssM=;
	b=m/vFmElaMSX0s3UUZMAGdg6iBz+vYM5qkVxw9G854lYgK1lIlezSyeho4F5Yf8HaMM3t
	 78vt+idFqa/anW4ai3uvZle9GgPg2/sXMbk97JlxJi7fpqr+P09MxcOHbLT2X2imXlGrK
	 IILQT1OrQugQAoiB01BDxHAXK5R/TNUL/iHZ87gNliQfa25psdza1XebVKv2D+jzuTxJe
	 sbB9xwvo2iY32l2dp8tikQQuIBfhJGeYuqNxiJlfSeMFf0BdeaYOkM6j5+kuhK7NbHUi2
	 9l6vuVftDfzgyDSg7YJhE+yytDr3oPURiUsgSDZzMwATpN0DVplQ5ehxQ1owUTY5chw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wdc.com;
	spf=pass smtp.mailfrom=wdc.com;
	dkim=pass header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ovSUNUiM;
	arc=none smtp.remote-ip=216.71.153.141
Received: from esa3.hgst.iphmx.com (esa3.hgst.iphmx.com [216.71.153.141])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990B4606A31A;
	Tue,  1 Dec 2026 04:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 990B4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wdc.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wdc.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wdc.com header.i=@wdc.com header.a=rsa-sha256 header.s=dkim.wdc.com header.b=ovSUNUiM
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=wdc.com; i=@wdc.com; q=dns/txt; s=dkim.wdc.com;
  t=1796099848; x=1827635848;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=yqoQHLkL65gFSq9psZ5o+YfyFZbF0af6WHypNRFcm0A=;
  b=ovSUNUiMuyvs3e5F1MhwIGD5cjfu9DRHyFUZvRz7F1MjVH8FiuqLAZVT
   +R4umliqx+8ytZcbtTg+Yg7YE8B08Vi5nfW6na1EG6UuHy+LI78ppuHU6
   7fTNPIkU8V4Xh2k06GwWq1qa8DtYPvW5/qu9afd1ZJCBf5ecfTVgtbBuY
   dGUWmphOhpPna2hVGmfjKSsp+Dfoc/Few+vkRq2kRiwwaSZI9lBAMoAzF
   nebq70kyGlC7q6W5RiPXrbhpEoWsjC/enNDj/k3S0xavkzWiJByeyG169
   VKpNyDkVctwOYoFMQQ1OnTTtjsKC80Mjj0gUWpNSZ7gzxFbZHOfWSeTxo
   w==;
X-CSE-ConnectionGUID: C4KgoMo8TP6W8k0gsZbbiA==
X-CSE-MsgGUID: QRm9j3f3S16Ze+HM61bouw==
X-IronPort-AV: E=Sophos;i="6.27,244,1786982400"; 
   d="scan'208";a="162168326"
Received: from uls-op-cesaip02.wdc.com (HELO uls-op-esad2-o.wdc.com) ([199.255.45.15])
  by ob1.hgst.iphmx.com with ESMTP; 01 Dec 2026 12:37:28 +0800
X-CSE-ConnectionGUID: w0qw3El6QXWPmThAtdfdag==
X-CSE-MsgGUID: d5cvX4yhTiSLGTZrup2K+A==
IronPort-SDR: 6b0e4f07_1MpPM9LP9CiDTrT9uU3fLl5xYqmiaw4g3NFJHWsRC0gBNKp
 k8hkU3EZfnrG7WKQFwimUB51BfLsm0bTAPb5aYQ==
Received: from uls-op-esai2-o.wdc.com ([10.248.3.38])
  by uls-op-esad2-o.wdc.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 30 Nov 2026 20:37:27 -0800
X-CSE-ConnectionGUID: OJQYuYhQSI6RFMR+pCeNmg==
X-CSE-MsgGUID: dFfels03QIGtbNLoC41UMw==
WDCIronportException: Internal
Received: from wdap-zlpaht3eun.ad.shared (HELO naota-xeon) ([10.224.105.143])
  by uls-op-esai2-o.wdc.com with ESMTP; 30 Nov 2026 20:37:25 -0800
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
Subject: [PATCH 1/2] fs_dp: let a policy pick a write stream
Date: Tue,  1 Dec 2026 13:37:06 +0900
Message-ID: <20261201043707.3869201-1-naohiro.aota@wdc.com>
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

An unmodified application cannot use write streams: a stream is
reserved through FS_IOC_WRITE_STREAM_ALLOC, which needs CAP_SYS_ADMIN,
and has to be set on each file with FS_IOC_WRITE_STREAM_SET.

Let a data placement policy assign them instead. file_open() picks a
stream by setting fs_dp_file_open_res.write_stream to a slot number.
Which stream a slot names is up to the filesystem, which binds a set of
streams along with the policy: streams belong to a filesystem, while one
policy can be bound to several filesystems.

As for the hint, write_stream holds the file's current stream on entry,
so that a policy that leaves it alone keeps it. A file can also be on a
stream that is not bound with the policy, set through
FS_IOC_WRITE_STREAM_SET; that is FS_DP_WRITE_STREAM_OTHER, which is not
a slot a policy can pick. A file on no stream has
FS_DP_WRITE_STREAM_NONE. A stream and a write lifetime hint are
exclusive, so a policy may set one or the other.

Signed-off-by: Naohiro Aota <naohiro.aota@wdc.com>
---
 fs/fs_dp.c            | 14 ++++++++++++--
 include/linux/fs_dp.h | 12 ++++++++++++
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/fs/fs_dp.c b/fs/fs_dp.c
index 5b0aba2c182a..41bf58884457 100644
--- a/fs/fs_dp.c
+++ b/fs/fs_dp.c
@@ -46,9 +46,18 @@ static int bpf_fs_dp_btf_struct_access(struct bpf_verifier_log *log,
 	if (t != res_type)
 		return -EACCES;
 
-	if (off != offsetof(struct fs_dp_file_open_res, i_write_hint) ||
-	    size != sizeof_field(struct fs_dp_file_open_res, i_write_hint))
+	switch (off) {
+	case offsetof(struct fs_dp_file_open_res, i_write_hint):
+		if (size != sizeof_field(struct fs_dp_file_open_res, i_write_hint))
+			return -EACCES;
+		break;
+	case offsetof(struct fs_dp_file_open_res, write_stream):
+		if (size != sizeof_field(struct fs_dp_file_open_res, write_stream))
+			return -EACCES;
+		break;
+	default:
 		return -EACCES;
+	}
 
 	return SCALAR_VALUE;
 }
@@ -61,6 +70,7 @@ static const struct bpf_verifier_ops bpf_fs_dp_verifier_ops = {
 
 static int bpf_fs_dp_init(struct btf *btf)
 {
+	BTF_TYPE_EMIT_ENUM(FS_DP_WRITE_STREAM_OTHER);
 	return 0;
 }
 
diff --git a/include/linux/fs_dp.h b/include/linux/fs_dp.h
index e3a65dedd940..9304365646c1 100644
--- a/include/linux/fs_dp.h
+++ b/include/linux/fs_dp.h
@@ -18,6 +18,13 @@ struct file_kattr;
 /* Result a data placement policy returns from its file_open() callback. */
 struct fs_dp_file_open_res {
 	enum rw_hint i_write_hint;
+	u16 write_stream;
+};
+
+/* write_stream values other than a slot */
+enum {
+	FS_DP_WRITE_STREAM_NONE = (u16)-1,	/* not on a write stream */
+	FS_DP_WRITE_STREAM_OTHER = (u16)-2,	/* on a stream not bound */
 };
 
 /*
@@ -31,6 +38,11 @@ struct fs_dp_file_open_res {
  * @parent_ino is the inode number of the parent directory.
  * @fa carries the file's attributes (project ID, xflags, ...) and may be NULL
  * if the filesystem does not provide them.
+ * @res holds the file's current placement on entry: its write lifetime hint,
+ * and as write_stream the slot of its write stream among those the filesystem
+ * bound along with the policy, FS_DP_WRITE_STREAM_OTHER if it is on another
+ * one, or FS_DP_WRITE_STREAM_NONE. A policy may set a hint or a bound stream,
+ * not both.
  */
 struct fs_dp_ops {
 	char name[FS_DP_OPS_NAME_MAX];
-- 
2.56.1

