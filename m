Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921881;
	b=TM7pOhKUY4uSspqzSuYTQ9Y2GDtrt2qqXEkJXmLCLNO5LTdK0C6oi+1mSyVuRi9zX8Ll
	 9raPlNKriBRqxDIMtpEzExE6CF6YZBo+EwPMhYzU2/GSJ13MPqK7Jsif4BtrwdlLIRDOa
	 22XWk+3jYszibsvFxNOYTJDEUFSgwTR96Slr1puGr1EXBUxhQ7ymVFeH+wjYkDEnvB3Ek
	 Un7druh8ynx5f3sy02sRxbM8bgj8oy22bE/xRMewrn4PN78w2miO7wEwquTtPHHBt5Jcc
	 hupNLXHYC5CrJgnumN+HVp0U46+z3+onsvjxMRrBhKjQL23M/dZQ/S6lu8tMxA+1F/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921881;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KZq8xqcmgs4u2Cowz6ltdA6gw4sT4506z7ZruBIT+qs=;
	b=HlvtzfhSTVqcjLz1imSs0mdUC2sNAQiLlBp1wyXiypI1Xkfx6C3uaktWyx+4X9snO4X1
	 IfpwAWvpLc9wuARb8noJxqhXavKauAbC0YQvr7tQ/KQGDfoinFLNNqRWVSg0EizYPjtZk
	 fbgi1wvJRDOabfdiBqKLTfPkTuvTfU6emQ6uu2sXJVrdOE3RUui57n2TgXL8Dj6eKyub3
	 gKF+dUQKin4pKtFSiXoSzNF6kGYcdvSC5q/Ssk+d6wzLgY8YToYzSjRygjS47RP8reW5+
	 eEIsIx4UwRNAAMk0b/D7Q07WBxTSQ4h59kd9dA/o/Jw1IJIlpRtK3d79ZuSot3EQbBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=OEn8rwzX;
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DDD606A327
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DDD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=OEn8rwzX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921881; x=1828457881;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=KZq8xqcmgs4u2Cowz6ltdA6gw4sT4506z7ZruBIT+qs=;
  b=OEn8rwzXxsIC2+foiUL7Kf+bmsZ463rNonn+QoCTT1vWtOw86Ze5NeAt
   TQlV4YrNey9SePHAQ6Zrjekmo02I9uHxPaX/HD88gWG0yvQRb+GIFW7pR
   gqe+yguWNixIdpHQolEk9Pz63dYJy5B9M4YNsZKknmFlaqk/ILC8AN0Pg
   9uNFP9qFBT5ARDw5r81WiAAZelPnm4MB7NwDEDzyYBxOEXiNqvcDnHMqZ
   qczjnjX4R7mndq9nNlMSPCHcCbcpOx2ZvGFEpKP4a9loHdEvx1xlq7ZDC
   kvG5Hsz/k+IG4uvef9TeQvNPmVBIkGpHeHOlDxfypoo8kYivU9E9IYLJf
   Q==;
X-CSE-ConnectionGUID: 8vMVWjoWSc+SUabjk0gcHg==
X-CSE-MsgGUID: F22+/csZSL63D7SdcHzMCQ==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36628085"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:58:01 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:4328]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 6c0aaa72-fe91-4be5-9964-d9c968e61219; Thu, 10 Dec 2026 16:58:00 +0000 (UTC)
X-Farcaster-Flow-ID: 6c0aaa72-fe91-4be5-9964-d9c968e61219
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:58:00 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:58:00 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 07/11] xfs: test rename and link churn on grown shortform directories
Date: Thu, 10 Dec 2026 16:57:06 +0000
Message-ID: <20261210165711.1324250-3-trawets@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Exercise the directory paths that change entry sizes in place on
shortform directories that have grown into the attr fork space: renames
to longer names that push a directory to block format and back,
subdirectories moving between two grown directories (".." updates), a
grown directory renamed to a long name (with parent pointers its own
attrs grow), and hard links added and removed.  The entries must survive
and xfs_repair -n must find nothing.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/683     | 150 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/683.out |  14 +++++
 2 files changed, 164 insertions(+)
 create mode 100755 tests/xfs/683
 create mode 100644 tests/xfs/683.out

diff --git a/tests/xfs/683 b/tests/xfs/683
new file mode 100755
index 00000000..16f97318
--- /dev/null
+++ b/tests/xfs/683
@@ -0,0 +1,150 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 683
+#
+# Rename and hard link churn on shortform directories that have grown into the
+# attr fork space: entries renamed to longer names push a directory to block
+# format and back, subdirectories move between two grown directories (".."
+# updates), a grown directory is renamed to a long name (with parent pointers
+# its own attrs grow), and hard links come and go.  The directories must keep
+# their entries and the filesystem must check clean.
+#
+. ./common/preamble
+_begin_fstest auto quick dir attr rename
+
+. ./common/filter
+. ./common/attr
+
+_require_scratch
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+_require_xfs_has_feature $SCRATCH_MNT crc
+
+isize=$(_xfs_get_inode_size $SCRATCH_MNT)
+litino=$(( isize - $(_xfs_get_inode_core_bytes $SCRATCH_MNT) ))
+
+ino_field() {
+	_scratch_xfs_get_metadata_field "$2" "inode $1" | \
+		sed -e 's/^[0-9]* (\(.*\))$/\1/'
+}
+
+fmt() {
+	local ino=$(stat -c %i $1)
+
+	_scratch_unmount
+	ino_field $ino core.format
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
+name() {
+	printf "%08d" $1
+}
+
+longname() {
+	printf "%08d-%031d" $1 0
+}
+
+d1=$SCRATCH_MNT/d1
+d2=$SCRATCH_MNT/d2
+mkdir_labelled $d1
+mkdir_labelled $d2
+
+ino=$(stat -c %i $d1)
+_scratch_unmount
+forkoff=$(ino_field $ino core.forkoff)
+aformat=$(ino_field $ino core.aformat)
+attr0=0
+test "$aformat" = "local" && attr0=$(ino_field $ino a.sfattr.hdr.totsize)
+_scratch_mount
+test "$forkoff" -gt 0 || _notrun "directory has no attr fork at creation"
+test "$aformat" = "local" || _notrun "directory attr fork is not in shortform"
+
+cur=$(( forkoff * 8 ))
+reserve=$(( ((attr0 + 7) / 8) * 8 + 32 ))
+test "$reserve" -lt 40 && reserve=40
+cap=$(( litino - reserve ))
+test $(( cap - cur )) -ge 48 || _notrun "no attr fork space for the directories to grow into"
+_require_xfs_scratch_dir_grows_into_attr_fork
+# 6 bytes of header and 16 bytes per entry with an 8-character name.
+n_cap=$(( (cap - 6) / 16 ))
+n_cur=$(( (cur - 6) / 16 ))
+echo "isize $isize forkoff $forkoff attr $attr0 cap $cap n_cap $n_cap n_cur $n_cur" >> $seqres.full
+
+# d1 is full to the grown limit and its first four entries are directories.
+# d2 has two entries fewer than d1, which is still past the default size, so
+# it has grown too and has room for two more.
+for ((i = 1; i <= n_cap; i++)); do
+	if [ $i -le 4 ]; then
+		mkdir $d1/$(name $i)
+	else
+		touch $d1/$(name $i)
+	fi
+done
+for ((i = 1; i <= n_cap - 2; i++)); do
+	touch $d2/$(name $((1000 + i)))
+done
+listing() {
+	(cd $SCRATCH_MNT && find d1 d2 | sort | md5sum)
+}
+before=$(listing)
+echo "d1 grown: $(fmt $d1)"
+echo "d2 grown: $(fmt $d2)"
+
+# A name 32 bytes longer does not fit in d1's data fork.
+mv $d1/$(name 5) $d1/$(longname 5)
+mv $d1/$(name 6) $d1/$(longname 6)
+echo "d1 with long names: $(fmt $d1)"
+mv $d1/$(longname 5) $d1/$(name 5)
+mv $d1/$(longname 6) $d1/$(name 6)
+echo "d1 with short names: $(fmt $d1)"
+
+# Move two subdirectories to d2 and back; each move rewrites "..".
+mv $d1/$(name 1) $d1/$(name 2) $d2/
+echo "d1 after moving out: $(fmt $d1)"
+echo "d2 after moving in: $(fmt $d2)"
+mv $d2/$(name 1) $d2/$(name 2) $d1/
+echo "d1 after moving back: $(fmt $d1)"
+echo "d2 after moving back: $(fmt $d2)"
+
+# Rename d1 itself to a long name and back.  With parent pointers this grows
+# and shrinks d1's own attrs past the slack it was left.
+mv $d1 $SCRATCH_MNT/$(longname 1)
+echo "d1 renamed long: $(fmt $SCRATCH_MNT/$(longname 1))"
+mv $SCRATCH_MNT/$(longname 1) $d1
+echo "d1 renamed back: $(fmt $d1)"
+
+# Hard links from d2 to files in d1, with names long enough to push d2 to
+# block format, then removed again.
+for i in 7 8 9 10; do
+	ln $d1/$(name $i) $d2/$(longname $i)
+done
+echo "d2 with links: $(fmt $d2)"
+for i in 7 8 9 10; do
+	rm $d2/$(longname $i)
+done
+echo "d2 links removed: $(fmt $d2)"
+
+_scratch_cycle_mount
+test "$(listing)" = "$before" && echo "entries unchanged"
+for i in 1 2 3 4; do
+	test "$(stat -c %i $d1/$(name $i)/..)" = "$(stat -c %i $d1)" || \
+		echo "$(name $i)/.. does not point at d1"
+done
+
+_scratch_unmount
+_scratch_xfs_repair -n >> $seqres.full 2>&1 || echo "xfs_repair -n found problems"
+_scratch_mount
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/683.out b/tests/xfs/683.out
new file mode 100644
index 00000000..a15e46ce
--- /dev/null
+++ b/tests/xfs/683.out
@@ -0,0 +1,14 @@
+QA output created by 683
+d1 grown: local
+d2 grown: local
+d1 with long names: extents
+d1 with short names: local
+d1 after moving out: local
+d2 after moving in: local
+d1 after moving back: local
+d2 after moving back: local
+d1 renamed long: local
+d1 renamed back: local
+d2 with links: extents
+d2 links removed: local
+entries unchanged
-- 
2.50.1

