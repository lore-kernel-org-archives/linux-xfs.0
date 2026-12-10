Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921937;
	b=XBfBb8Huupzz8kgPD9b5+bK1gV0kX+7p3fH/pg0vVZrz2O8Yhyf1bjo6wEFpuJuMHqZ9
	 hHpXXNq+TgBv3KHvJp45UPotzVuhAjHCe0P9bB4zcKq6hlxir3yItlsJPGKwaCNaqb1cN
	 PiyVTk18OwPoikzdwgvBJ6Ublr3xuX87X37fY+vWimFeZnvTqyEPZX7Kt0f7zgOpg6oQs
	 eGoucrtA5GvwqXaEVe8C7P8TKLuDjyzP1niXuBMyWMwrW0Iux/6Wk/0ZjVNXVF+bdmnh6
	 YipFHrEEIUk4NgaMBSNkNi8ETW2Tq4w2Cs8wgns+VsrbFHCijOcro1hQvCvNfwoz4Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921937;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mn8qNh42/UxzrhVSx48x9vpUhwBeD+2+dFKdeFp2uvw=;
	b=ZLUi4DZWut6dXtqO0URU/vVBZFu7HGNIU6ZAQuUDfHWbGR36OxGTHMKG2/oR++BMrL4O
	 cCpAV3h/y+4QUVMoZqbtSnEGf/3+PrS58ZRZY9tkTIDXogoV4u1EvZbQyyu0jxwuWlDEy
	 yhfLEoeiMlcDdWXd5ESFzlQ5hGfbQ7fkTD2PAAPLmiEOp5ye6JYUN2ZNnEshwgNRejzld
	 rRVe00h11ZsheybWLoUa/+O7jqMa+uuoTEolS7c9dyiXUOuBFRLyodhF3Hkzt7mkh/kpJ
	 Lf7z/UhLtfWHKxEDBWffLg8QApfDunH0W5mahFRGfwORuh9KZhOJxcNsopeI1IiX85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Gpho2d6H;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C58606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Gpho2d6H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921937; x=1828457937;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=mn8qNh42/UxzrhVSx48x9vpUhwBeD+2+dFKdeFp2uvw=;
  b=Gpho2d6HjjbVM67xfXsRtPTjR/Qz8YLw3k3TBAadkfxWxuUrC2RdNQeN
   ALlF4ljV03bmAy9sFLGJHT1mggzyy1nUOyx8CYJDajy2zR9C1Oy5MHs56
   iOTERxqjr7oXFVEOgf3OSYdLJio7E+FzVzJmguSuImI6x1XgekdC5l9U6
   UdNSGGOi7OMDzJh3lp7eOaDl22bdqIycQa22utKpxVs6R9oxOGD1NoDm3
   9ItjC1N5D/pOAwTOpAs6IcD5l8fpPvgEO8TfxPZ2n8QQQmummRpKUUaJh
   vaYEeSO7cjUpK/GUW6cjOyjMIeHInOXMTMeLgwLM2EqZhiPJ8MMwOYVeM
   A==;
X-CSE-ConnectionGUID: OOsIQuXPTnCLFNPJrbix1Q==
X-CSE-MsgGUID: uIGZjRuUQxqruxRz5KPvfg==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36087387"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:58:57 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:5938]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.8.157:2525] with esmtp (Farcaster)
 id 9d18ffc0-a5df-4500-9fff-c7ee77162b10; Thu, 10 Dec 2026 16:58:56 +0000 (UTC)
X-Farcaster-Flow-ID: 9d18ffc0-a5df-4500-9fff-c7ee77162b10
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:58:56 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:58:56 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 10/11] xfs: fuzz a large shortform directory
Date: Thu, 10 Dec 2026 16:57:09 +0000
Message-ID: <20261210165711.1324250-6-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210165711.1324250-1-trawets@amazon.com>
References: <20261210165121.1283263-1-trawets@amazon.com>
 <20261210165711.1324250-1-trawets@amazon.com>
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

Fuzz the fork offset, the sizes, the header and the last entry of the
S_IFDIR.FMT_LOCAL_LARGE directory that _scratch_xfs_populate makes, and
check that xfs_repair fixes the damage.  Fuzzing every entry takes hours,
and the last entry is the one that ends at the grown data fork size.
Skip the test if the directory is not in shortform or has not grown past
the default data fork.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/686     | 51 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/686.out |  5 +++++
 2 files changed, 56 insertions(+)
 create mode 100755 tests/xfs/686
 create mode 100644 tests/xfs/686.out

diff --git a/tests/xfs/686 b/tests/xfs/686
new file mode 100755
index 00000000..cbea0401
--- /dev/null
+++ b/tests/xfs/686
@@ -0,0 +1,51 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 686
+#
+# Populate a XFS filesystem and fuzz every field of a shortform directory that
+# is larger than the default data fork.  Use xfs_repair to fix the corruption.
+#
+. ./common/preamble
+_begin_fstest dangerous_fuzzers repair fuzzers_repair
+
+_register_cleanup "_cleanup" BUS
+
+. ./common/filter
+. ./common/populate
+. ./common/fuzzy
+
+_require_scratch_xfs_fuzz_fields
+
+echo "Format and populate"
+_scratch_populate_cached nofill > $seqres.full 2>&1
+
+echo "Find large inline-format dir inode"
+_scratch_mount
+inum=$(stat -c '%i' $SCRATCH_MNT/S_IFDIR.FMT_LOCAL_LARGE 2>/dev/null)
+_scratch_unmount
+test -n "$inum" || _notrun "populate did not create a large inline-format dir"
+_scratch_xfs_db -c "inode $inum" -c "p core.format" | grep -q local || \
+	_notrun "large dir is not in inline format"
+forkoff=$(_scratch_xfs_get_metadata_field core.forkoff "inode $inum")
+size=$(_scratch_xfs_get_metadata_field core.size "inode $inum")
+test "$forkoff" -gt 0 -a "$size" -gt 192 || \
+	_notrun "large dir has not grown into the attr fork space"
+
+# Fuzzing every entry of a large directory takes hours; fuzz the fork
+# offset, the sizes, the header and the last entry, which ends at the
+# grown data fork size.
+last=$(( $(_scratch_xfs_get_metadata_field u3.sfdir3.hdr.count "inode $inum") - 1 ))
+e="u3.sfdir3.list[$last]"
+fields="core.forkoff,core.size,core.aformat,a.sfattr.hdr.totsize"
+fields="$fields,u3.sfdir3.hdr.count,u3.sfdir3.hdr.i8count,u3.sfdir3.hdr.parent.i4"
+fields="$fields,$e.namelen,$e.offset,$e.name,$e.inumber.i4,$e.filetype"
+export SCRATCH_XFS_LIST_METADATA_FIELDS="$fields"
+
+echo "Fuzz large inline-format dir inode"
+_scratch_xfs_fuzz_metadata '' 'offline' "inode ${inum}" >> $seqres.full
+echo "Done fuzzing large inline-format dir inode"
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/686.out b/tests/xfs/686.out
new file mode 100644
index 00000000..34d1ab4e
--- /dev/null
+++ b/tests/xfs/686.out
@@ -0,0 +1,5 @@
+QA output created by 686
+Format and populate
+Find large inline-format dir inode
+Fuzz large inline-format dir inode
+Done fuzzing large inline-format dir inode
-- 
2.50.1

