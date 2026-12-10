Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921919;
	b=eHrWmwbguR53UNzpNWdyWLH5tTe+C43L+3hen0AqWAy3rOgvxifsGRgyLPalu0AayDZo
	 uhq9ZcrWrVrMN81xyq+OoWSjryVqHds+LnwjVwSUOZw4zGS6I9ooJHrrCsZxpv+eSZOBZ
	 jB6EYgm+C7wMtzDpWjYtcx2+R4PIdP0MIg/9wpIdjHC0cQiQmlBu1wlofGMhc1JloIPVi
	 xHDh6uK2yxzbQcOncGXLQ4j8bJSKTc3A0ivE2AEnbCej/Sw+An8qGo9jvaSftgKL8ijiQ
	 LBXPuoh3bEXAT9cjKsqCme244QnhEHwIiCVQjji14A0fHjKrZIsEiDct47Fp5SDnPTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921919;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=RVcfdUAagkUGVqBDtvvxsXeyC5PEiln4s6zy+2LSNPY=;
	b=oKR9C4Tu30IfEU+XySghsiP+Q/t1w7lp+f9vuka6MaNZZcmD/udKVUCX4TGt8vvNsaO0
	 zpbbRAq4QQyyYxVEadacAaIHvx+si0vA6523v7sprMtT5KQVS/CrdLrzgrzsjmfdR9PNh
	 n2pACrZCpHrrFRKPgGwTvgYHmMV5m1UcQU5+bWnfeAytLlCXUJsjVRm6lejL8O6k9b1M5
	 rS1dRvNrLMndPqdmNueZ+13XPO/WODq/viTYE8T+OLm+ioFxYGQKmCCQG33DgXU6qiYqI
	 Yt8/7rsG1piSM4D+vd+nBoaIWqp5fiKdaWqFAEPL16B0RDyX2ETARolno2Fvqw6UoRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qbGpqk80;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F458606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F458606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qbGpqk80
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921919; x=1828457919;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=RVcfdUAagkUGVqBDtvvxsXeyC5PEiln4s6zy+2LSNPY=;
  b=qbGpqk80HDB7kG8IM2WeX02UZGlUscZOCsE43MOELiLsFlgrkTZLExW4
   LC+OhPVAAMr+c4ydixef4qhlZT22mJmc2Pjy+N/zoaJFHHXkumvJ0keSd
   Hs6lV38z4w91ShEKeFqIGNjg5oZ1nSvGI8omVwMdmJqFalbfjAb1yFPZ7
   qgkgvyoTmmB1Ta7zLVQDknHbO6KXr5h54je3/Z+bFSBL4uRgzaGeXi12i
   yObY5JfKXvAjlBmO97N+AFzNNqxa2ornLYr8ZizII9oKwaLIuRptdYZuf
   O7r6JEbj7AJj6OAC8d0HtGNWUtIai7A1cPrf13jhbJWG0FSl4J0RGpuUI
   Q==;
X-CSE-ConnectionGUID: VuP+qWrmRQaPqXhDf6NGLg==
X-CSE-MsgGUID: PZRi/hKMRpmCPGTQHDHS6w==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36290466"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:58:38 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:15337]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 2a3068fc-11eb-451d-be36-d996c0420b56; Thu, 10 Dec 2026 16:58:38 +0000 (UTC)
X-Farcaster-Flow-ID: 2a3068fc-11eb-451d-be36-d996c0420b56
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:58:38 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:58:38 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 09/11] xfs: test crash recovery of directories growing into the attr fork
Date: Thu, 10 Dec 2026 16:57:08 +0000
Message-ID: <20261210165711.1324250-5-trawets@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Record, with dm-log-writes, a workload that takes three labelled
directories from empty past block format and back, with an xattr change
and a rename on the way, then replay the log to every FUA write and check
that the filesystem recovers and checks clean at each point.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/685     | 110 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/685.out |   2 +
 2 files changed, 112 insertions(+)
 create mode 100755 tests/xfs/685
 create mode 100644 tests/xfs/685.out

diff --git a/tests/xfs/685 b/tests/xfs/685
new file mode 100755
index 00000000..51cbd5d3
--- /dev/null
+++ b/tests/xfs/685
@@ -0,0 +1,110 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 685
+#
+# Crash recovery of shortform directories whose data fork grows into the attr
+# fork space.  Record a workload that takes several labelled directories from
+# empty past block format and back, with xattr changes and renames on the way,
+# then replay the log to every FUA write and check that the filesystem mounts,
+# recovers and checks clean at each point.
+#
+. ./common/preamble
+_begin_fstest auto metadata replay thin dir attr
+
+_cleanup()
+{
+	cd /
+	_log_writes_cleanup &> /dev/null
+	_dmthin_cleanup
+	rm -f $tmp.*
+}
+
+. ./common/filter
+. ./common/attr
+. ./common/dmthin
+. ./common/dmlogwrites
+
+_require_no_logdev
+_require_scratch_nocheck
+_require_log_writes
+_require_dm_target thin-pool
+_require_attrs user
+
+size=$(_small_fs_size_mb 200)
+devsize=$((1024 * 1024 * size / 512))
+csize=$((1024 * 64 / 512))
+lowspace=$((1024 * 1024 / 512))
+
+_test_unmount
+_dmthin_init $devsize $devsize $csize $lowspace
+_log_writes_init $DMTHIN_VOL_DEV
+_log_writes_mkfs >> $seqres.full 2>&1
+_log_writes_mark mkfs
+_log_writes_mount
+
+_xfs_has_feature $SCRATCH_MNT crc || _notrun "needs a V5 filesystem"
+isize=$(_xfs_get_inode_size $SCRATCH_MNT)
+litino=$(( isize - $(_xfs_get_inode_core_bytes $SCRATCH_MNT) ))
+# Enough 8-character entries to pass any data fork size the literal area
+# allows, so each directory goes to block format before it shrinks again.
+max=$(( litino / 16 + 2 ))
+echo "isize $isize litino $litino max $max" >> $seqres.full
+
+sync_dir() {
+	$XFS_IO_PROG -c fsync $1
+}
+
+for d in 1 2 3; do
+	dir=$SCRATCH_MNT/dir$d
+	mkdir $dir
+	if ! $GETFATTR_PROG -n security.selinux $dir >/dev/null 2>&1; then
+		$SETFATTR_PROG -n security.selinux \
+			-v "system_u:object_r:var_lib_t:s0" $dir 2>> $seqres.full
+	fi
+done
+
+for ((i = 1; i <= max; i++)); do
+	for d in 1 2 3; do
+		touch $SCRATCH_MNT/dir$d/$(printf "%08d" $i)
+	done
+	case $i in
+	$((max / 2)))
+		$SETFATTR_PROG -n user.a -v "$(printf '%24s' | tr ' ' a)" $SCRATCH_MNT/dir1
+		;;
+	$((max * 3 / 4)))
+		mv $SCRATCH_MNT/dir2 $SCRATCH_MNT/dir2-renamed-to-a-much-longer-name
+		sync_dir $SCRATCH_MNT/dir2-renamed-to-a-much-longer-name
+		mv $SCRATCH_MNT/dir2-renamed-to-a-much-longer-name $SCRATCH_MNT/dir2
+		;;
+	esac
+	test $((i % 3)) -eq 0 && sync_dir $SCRATCH_MNT/dir$(( (i / 3) % 3 + 1 ))
+done
+for ((i = max; i >= 1; i--)); do
+	for d in 1 2 3; do
+		rm $SCRATCH_MNT/dir$d/$(printf "%08d" $i)
+	done
+	test $i -eq $((max / 3)) && $SETFATTR_PROG -x user.a $SCRATCH_MNT/dir1
+	test $((i % 3)) -eq 0 && sync_dir $SCRATCH_MNT/dir$(( (i / 3) % 3 + 1 ))
+done
+_log_writes_unmount
+_log_writes_remove
+
+prev=$(_log_writes_mark_to_entry_number mkfs)
+[ -z "$prev" ] && _fail "failed to locate entry mark 'mkfs'"
+cur=$(_log_writes_find_next_fua $prev)
+[ -z "$cur" ] && _notrun "could not locate any FUA write"
+
+nr=0
+while [ -n "$cur" ]; do
+	_log_writes_replay_log_range $cur $DMTHIN_VOL_DEV >> $seqres.full
+	_dmthin_mount
+	_dmthin_check_fs
+	nr=$((nr + 1))
+	cur=$(_log_writes_find_next_fua $((cur + 1)))
+done
+echo "checked $nr replay points" >> $seqres.full
+
+echo "Silence is golden"
+_exit 0
diff --git a/tests/xfs/685.out b/tests/xfs/685.out
new file mode 100644
index 00000000..2f61641b
--- /dev/null
+++ b/tests/xfs/685.out
@@ -0,0 +1,2 @@
+QA output created by 685
+Silence is golden
-- 
2.50.1

