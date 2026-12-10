Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921862;
	b=tDLz3WJM/FRmkOq4waKIDli2+C5qpr/Ehwd+bEaH+Zy//CMII0b8B0g4aQpO9sI2Muz7
	 +5cYLLbmguFn3B0GEBqxE8zU6vbAdBgkQzCdSGARd4rOOH1pkJQc5/H8IorMQg+obz84M
	 356uvY1ZcnTd2EnGWHgSgdPRn5diyLG+DCaCwVzP5j4e5jZonPiQqnrwzwuJdLSLPzShg
	 CPrlJo2DYxrRMoEcjwfVRwqS/F6zpyUnuQY1271zBMKzzcx3UZbEN1GfuOyLtjiguEwBA
	 23z/vbIYF1/WXjjeHOUcXuGc/Ofnv1Xd+yS5MIGOTz4fetvjWo/2vVuMhl8Md9u62BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921862;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=s7TkxZ19k7G0oYHItkrcCmW2u58P9SLSbb5pDkj9GIM=;
	b=vnCJlOY9hzRviaxc4KfFZ+T13WMx9lQXupsBtaygnj2a1a4VPVWENsGipt8/+H1ItWxr
	 UBIXkC0oOKVY/GlYfLBz3DhLiDwtdr7w1xoymoPSVIneGs0VgYf//cW4DR6GL6z0l/BZj
	 oo1g4e+sTx5lJi0oxI7wDvfa15PwNbSyJpuIlwTvcYTsSPsZJm10/scCXVmY2RVnrGKCl
	 efRntOBfkAkUYVMRzztcjhV+3a8NzmBaycfiucRp3211SCrWdE1U9jErccW/NfTDHodbh
	 u7iB0S3IVu0nmGnZ2G6EapGw02iMg5HWSGdc2H3pTlD9O26tXodT1vX+2QggpOfo6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="S1Evuuk/";
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77449606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=S1Evuuk/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921862; x=1828457862;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=s7TkxZ19k7G0oYHItkrcCmW2u58P9SLSbb5pDkj9GIM=;
  b=S1Evuuk/gJMSqBd/vNpNw5X7rsTmq9vlpzM2p8J7ezTf7/UYtRgtNymt
   mGxcR4YDFvTTZUHGfweYmd5um8Mmg9a1SRldvWwdlZSDA/YLobWf+tt/J
   tjJHyqp62iyxOpgmPrjH73Lcxu/xTJ+5ccae5qGAMW2RbwAJN/9W6fz8W
   7HitgWpfo5z4BIbmDy8j/xjojHPQe80F01gWhctDhAs0gCRQfE6vvu5UM
   HQ1doMny5Lt+p6xxiEdOP9k37nsvZJXsUygxoxZ8kwvFW+lZ+rrVJC+94
   geoq+PYXbmX2qfBDAjWlOm+YfN8yt6NlB4RKJEH6yQV5v3Vg/zCK+yABX
   A==;
X-CSE-ConnectionGUID: Rh7RnrrqT1u7Xh/r8Hu9Iw==
X-CSE-MsgGUID: QLkYTojORpGPOtQJXVzl+A==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36405249"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:57:42 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:1116]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id b4c59f0e-5f21-45b2-b37b-77b813eb886b; Thu, 10 Dec 2026 16:57:41 +0000 (UTC)
X-Farcaster-Flow-ID: b4c59f0e-5f21-45b2-b37b-77b813eb886b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:57:41 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:57:41 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 06/11] xfs: test xattr growth on a directory that filled its grown data fork
Date: Thu, 10 Dec 2026 16:57:05 +0000
Message-ID: <20261210165711.1324250-2-trawets@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A shortform directory that has grown into the attr fork space leaves its
attrs some slack.  Test that an xattr that fits in the slack stays in
shortform, that one that does not moves the attrs to a leaf block without
converting the directory, that a default ACL can be added after that, and
that a directory that has not grown gives its unused space to the attrs.
Everything must read back after the attrs are removed and the filesystem
is cycled.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/682     | 148 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/682.out |  27 +++++++++
 2 files changed, 175 insertions(+)
 create mode 100755 tests/xfs/682
 create mode 100644 tests/xfs/682.out

diff --git a/tests/xfs/682 b/tests/xfs/682
new file mode 100755
index 00000000..b852ca89
--- /dev/null
+++ b/tests/xfs/682
@@ -0,0 +1,148 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 682
+#
+# A shortform directory that has grown into the attr fork space leaves some
+# slack for its attrs.  Check that an xattr which fits in that slack stays in
+# shortform, that one which does not moves the attrs to a leaf block without
+# touching the directory, and that a directory that has not grown gives its
+# unused space to the attrs as before.  Everything must read back after the
+# attrs are removed and the filesystem is cycled.
+#
+. ./common/preamble
+_begin_fstest auto quick dir attr acl
+
+. ./common/filter
+. ./common/attr
+
+_require_scratch
+_require_attrs user
+_require_acls
+_require_command "$(type -P setfacl)" setfacl
+_require_command "$(type -P getfacl)" getfacl
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+_require_xfs_has_feature $SCRATCH_MNT crc
+
+isize=$(_xfs_get_inode_size $SCRATCH_MNT)
+litino=$(( isize - $(_xfs_get_inode_core_bytes $SCRATCH_MNT) ))
+
+roundup8() {
+	echo $(( (($1 + 7) / 8) * 8 ))
+}
+
+# Shortform size with n entries of 8-character names, 4-byte inode numbers and
+# a file type byte: 6 bytes of header and 16 bytes per entry.
+sf_size() {
+	echo $(( 6 + 16 * $1 ))
+}
+
+ino_field() {
+	_scratch_xfs_get_metadata_field "$2" "inode $1" | \
+		sed -e 's/^[0-9]* (\(.*\))$/\1/'
+}
+
+# Print the data and attr fork formats of a directory.
+forks() {
+	local ino=$(stat -c %i $1)
+
+	_scratch_unmount
+	echo "dir $(ino_field $ino core.format) attr $(ino_field $ino core.aformat)"
+	_scratch_mount
+}
+
+mkdir_labelled() {
+	mkdir $1
+	if ! $GETFATTR_PROG -n security.selinux $1 >/dev/null 2>&1; then
+		$SETFATTR_PROG -n security.selinux \
+			-v "system_u:object_r:var_lib_t:s0" $1 2>> $seqres.full
+	fi
+}
+
+add_entries() {
+	local i
+
+	for ((i = 1; i <= $2; i++)); do
+		touch $1/$(printf "%08d" $i)
+	done
+}
+
+value() {
+	printf '%*s' $1 | tr ' ' v
+}
+
+full=$SCRATCH_MNT/full
+half=$SCRATCH_MNT/half
+mkdir_labelled $full
+mkdir_labelled $half
+
+ino=$(stat -c %i $full)
+_scratch_unmount
+forkoff=$(ino_field $ino core.forkoff)
+aformat=$(ino_field $ino core.aformat)
+attr0=0
+test "$aformat" = "local" && attr0=$(ino_field $ino a.sfattr.hdr.totsize)
+_scratch_mount
+echo "isize $isize litino $litino forkoff $forkoff aformat $aformat attr $attr0" >> $seqres.full
+test "$forkoff" -gt 0 || _notrun "directory has no attr fork at creation"
+test "$aformat" = "local" || _notrun "directory attr fork is not in shortform"
+
+cur=$(( forkoff * 8 ))
+reserve=$(( $(roundup8 $attr0) + 32 ))
+test "$reserve" -lt 40 && reserve=40
+cap=$(( litino - reserve ))
+test $(( cap - cur )) -ge 32 || _notrun "no attr fork space for the directory to grow into"
+_require_xfs_scratch_dir_grows_into_attr_fork
+n_cap=$(( (cap - 6) / 16 ))
+n_cur=$(( (cur - 6) / 16 ))
+
+# Room for attrs next to the full directory.  A shortform attr entry takes
+# 3 bytes plus the name ("a", one byte, in the user namespace) and the value.
+space=$(( litino - $(roundup8 $(sf_size $n_cap)) ))
+small=20
+big=$(( space - (attr0 + 4 + small) - 4 + 8 ))
+echo "cap $cap n_cap $n_cap n_cur $n_cur space $space small $small big $big" >> $seqres.full
+
+add_entries $full $n_cap
+add_entries $half $n_cur
+echo "full: $(forks $full)"
+
+$SETFATTR_PROG -n user.a -v "$(value $small)" $full
+echo "full, small xattr: $(forks $full)"
+$SETFATTR_PROG -n user.b -v "$(value $big)" $full
+echo "full, large xattr: $(forks $full)"
+setfacl -d -m u::rwx,g::rx,o::rx $full
+echo "full, default acl: $(forks $full)"
+
+$SETFATTR_PROG -n user.a -v "$(value $small)" $half
+$SETFATTR_PROG -n user.b -v "$(value $big)" $half
+echo "half, both xattrs: $(forks $half)"
+setfacl -d -m u::rwx,g::rx,o::rx $half
+echo "half, default acl: $(forks $half | sed -e 's/ attr .*//')"
+
+_scratch_cycle_mount
+for d in $full $half; do
+	_getfattr --absolute-names -d $d | _filter_scratch | md5sum >> $seqres.full
+	test "$($GETFATTR_PROG --absolute-names --only-values -n user.b $d | wc -c)" -eq "$big" || \
+		echo "$d: user.b has the wrong length"
+	getfacl -p -d $d | _filter_scratch
+done
+test "$(ls $full | wc -l)" -eq "$n_cap" && echo "full entries ok"
+test "$(ls $half | wc -l)" -eq "$n_cur" && echo "half entries ok"
+
+for d in $full $half; do
+	$SETFATTR_PROG -x user.b $d
+	$SETFATTR_PROG -x user.a $d
+	setfacl -k $d
+done
+echo "full, attrs removed: $(forks $full | sed -e 's/ attr .*//')"
+echo "half, attrs removed: $(forks $half | sed -e 's/ attr .*//')"
+_scratch_cycle_mount
+test "$(ls $full | wc -l)" -eq "$n_cap" && echo "full entries ok"
+test "$(ls $half | wc -l)" -eq "$n_cur" && echo "half entries ok"
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/682.out b/tests/xfs/682.out
new file mode 100644
index 00000000..d05c6b8c
--- /dev/null
+++ b/tests/xfs/682.out
@@ -0,0 +1,27 @@
+QA output created by 682
+full: dir local attr local
+full, small xattr: dir local attr local
+full, large xattr: dir local attr extents
+full, default acl: dir local attr extents
+half, both xattrs: dir local attr local
+half, default acl: dir local
+# file: SCRATCH_MNT/full
+# owner: root
+# group: root
+user::rwx
+group::r-x
+other::r-x
+
+# file: SCRATCH_MNT/half
+# owner: root
+# group: root
+user::rwx
+group::r-x
+other::r-x
+
+full entries ok
+half entries ok
+full, attrs removed: dir local
+half, attrs removed: dir local
+full entries ok
+half entries ok
-- 
2.50.1

