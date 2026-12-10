Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921842;
	b=zXVAxqKYbs4GCRlK6PhSovSikLSCplPJugwlgurZwhcUa4l23ZH4GLFomq6Tr5mm9wms
	 d1w1xyUlb7GKbfIh+x2pncF2erhCntTTrUFDaqNR3Yn5WJVUYQ3h/j01H4QEYcfMAfQNx
	 yHfHj7cN9jcSj570RClhvmXVkpy1mY+PqpS49N0cFHUvuPxVFKRufR9wGhHaQ6+l9O3pA
	 JNTwU7eH9nwbngr65tpkjla++V1nt2OOy03uworD1o4Qh98POvOyRpZd4xLmH9PQF66Ul
	 HsFRJrlA+K/s/FF4C0x2KEZfxfl4a5AbMdEg5A2VYlun5YWMeRlefIeAayxLgD9AZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921842;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YhyOdSb0gY1uxzst8SiW1FQIZBIinj05Lb9kZhywzEw=;
	b=FHBCZa78IVJ29sIwOax9DT9h0B1EIx/DVxstEhW1gK3fIPPcJ91R0+oPnLFRTgR2Ocl+
	 2Gt9aEzHCK45OBipTBP802+EWNHB9Zsbn/bnVQm4IwhjiaT5a49XgGVnC3SRtX+jH+QD0
	 aRbnFFG4ANAFn3t9QrklU7N8Sq8mII+4Qi4RFdCJdCFUjtImtzy5FMreNjbWZGbIdRas8
	 78b06eSsuAcuczlldk7m65fCkbl8giDeeb8+8VxOR0O/Qy1UXOjE4anSJJcffMBDalacQ
	 PpElxNq/XaSrM1ka72IJ4JsEkopi1y7pwWLQhoih4My/oirVzra6VME71Owyy3Z+xXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=C0rG1zjS;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1025606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1025606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=C0rG1zjS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921841; x=1828457841;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=YhyOdSb0gY1uxzst8SiW1FQIZBIinj05Lb9kZhywzEw=;
  b=C0rG1zjS2k862sFb8H3B64UBVQRogSjADXqnSa2ndkKesfAa5OXxolQo
   IMmhvTXpE5zrNZipmnxAvjTEtGMyIiSLtDwFrUXq1RHhyCuk+/CPl7iL6
   lT2cYDYE9EDI853zX9D/OP3YC1HkP7nmjPdp/oNeEvgpU6Mtl3j4ohfbc
   PEHgk1UPjfHJ85R7n2bJWv5ZH++JQzQtlb55hiHZFgw3Dim83oL0E5s17
   QKlthHf5S1cLm+/yXPAGyxy7JgPvVoR7GNzVrgTky1ezAFUOoqpaaXWWP
   Uur2HxAm0rXsUj31oyI7eyswpUblfiMPwJ9RrdEFYZO48WjJr7FSoaBfh
   w==;
X-CSE-ConnectionGUID: XRWpO8TqRXa7A+FCuXsfwg==
X-CSE-MsgGUID: jYlwshm7RIKc+ZwPTUNfow==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36380972"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:57:21 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:19944]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id 033c9da4-d7ab-44f4-a3aa-ae8c00646dce; Thu, 10 Dec 2026 16:57:21 +0000 (UTC)
X-Farcaster-Flow-ID: 033c9da4-d7ab-44f4-a3aa-ae8c00646dce
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:57:21 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:57:20 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 05/11] xfs: test that a directory does not grow over a non-local attr fork
Date: Thu, 10 Dec 2026 16:57:04 +0000
Message-ID: <20261210165711.1324250-1-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210165121.1283263-1-trawets@amazon.com>
References: <20261210165121.1283263-1-trawets@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A shortform directory may only grow into the attr fork space while the
attr fork is in shortform itself or has no extents.  Test that a
directory whose attrs are in a leaf block still converts to block format
at its current data fork size, leaves the fork offset where it was, and
keeps the xattr intact.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/674     | 62 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/674.out |  4 +++
 2 files changed, 66 insertions(+)
 create mode 100755 tests/xfs/674
 create mode 100644 tests/xfs/674.out

diff --git a/tests/xfs/674 b/tests/xfs/674
new file mode 100755
index 00000000..137a2cf6
--- /dev/null
+++ b/tests/xfs/674
@@ -0,0 +1,62 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 674
+#
+# A shortform directory may grow into unused attr fork space only while the
+# attr fork is in shortform itself (or has no extents).  Check that a directory
+# whose attrs live in an attr leaf block still converts to block format at its
+# current data fork size, and that the fork offset does not move.
+#
+. ./common/preamble
+_begin_fstest auto quick dir attr
+
+. ./common/filter
+. ./common/attr
+
+_require_scratch
+_require_attrs user
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+_require_xfs_has_feature $SCRATCH_MNT crc
+
+isize=$(_xfs_get_inode_size $SCRATCH_MNT)
+litino=$(( isize - $(_xfs_get_inode_core_bytes $SCRATCH_MNT) ))
+
+dir=$SCRATCH_MNT/dir
+mkdir $dir
+# A value as large as the literal area cannot stay in shortform.
+$SETFATTR_PROG -n user.big -v "$(printf '%*s' $litino | tr ' ' x)" $dir
+ino=$(stat -c %i $dir)
+
+dir_field() {
+	_scratch_xfs_get_metadata_field "$1" "inode $ino"
+}
+
+_scratch_unmount
+forkoff=$(dir_field core.forkoff)
+aformat=$(dir_field core.aformat)
+_scratch_mount
+echo "isize $isize forkoff $forkoff aformat $aformat" >> $seqres.full
+echo "$aformat" | grep -q extents || _notrun "attr fork is not in extents format"
+
+# 6 bytes of header and 16 bytes per 8-character entry; one entry past the
+# data fork must convert the directory to block format.
+cur=$(( forkoff * 8 ))
+nr=$(( (cur - 6) / 16 + 1 ))
+for ((i = 1; i <= nr; i++)); do
+	touch $dir/$(printf "%08d" $i)
+done
+
+_scratch_unmount
+echo "past the data fork size: $(dir_field core.format | sed -e 's/^[0-9]* (\(.*\))$/\1/')"
+test "$(dir_field core.forkoff)" -eq "$forkoff" && echo "fork offset unchanged"
+_scratch_mount
+
+test "$($GETFATTR_PROG --absolute-names -n user.big --only-values $dir | wc -c)" -eq "$litino" && \
+	echo "xattr intact"
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/674.out b/tests/xfs/674.out
new file mode 100644
index 00000000..0e5afc44
--- /dev/null
+++ b/tests/xfs/674.out
@@ -0,0 +1,4 @@
+QA output created by 674
+past the data fork size: extents
+fork offset unchanged
+xattr intact
-- 
2.50.1

