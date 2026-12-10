Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921663;
	b=ytsAkoqms3rvVHc+61595etnE9MYhR/XplSnQn76CvTQq4jXeHTMMzOd0urbHEpSbyVt
	 mbG5/NQaofyyqeEY7oUm5m6UTc8ACfzgY487EUZMjQ3FhVGYj/84HT7GcfCWqwCcgkmeF
	 B/EpvjZlq8ujSwvHzR5CkVhhTfh+2lwtXhLBtOomx5IJIrHZejSX1NU1ab9G2IJwMqFPq
	 KaPz6k9w7UtluoO5FkiPL4r32BPILB0mJQAYUBBJ3eGADTsfJgUVKBWeVSN6WZHNAfTag
	 W9NP0iKcy/f/UNAz2V3AtEtMkhlW6+4Z0jgFDpoQguQ1eGOdHV9I10YzzCORNGYRVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921663;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=jggstBaD0NdJ/ej7+z7y6bb0e3TkFPW+QeyyZDzoB+s=;
	b=xCs9gb7D4jaZKDeMiJO1XXuPpSV1ARgkF9bmzz6NqpHymiJux8dMudKyO277bHOUcVn+
	 0tDERCtbiQ3b8YlEVJh6W+uBNz+elz370HIaXpxEz1ri3a4OygWSHqhzPw+OIhJT26/JB
	 droUD4RAjLsWu1qaTd/AZK7Q4PfKm58NVmIqRdS5lOdF2486h2BthmE18YbkQjxdlOeeG
	 MrSkI9gzPrmzOHqSBKTL21A16dPkFgI78Ij+Q1RZm8oZlRmYUIbM3RpTllq4RNwVE+iKo
	 8QzPtzCyjMLuksSFVzGUWWq79vVry5BhGgabyPY+6vdTbkwpX2+S8OR3K5L1V0ab4jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KgDAhgpu;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB989606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB989606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=KgDAhgpu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921662; x=1828457662;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=jggstBaD0NdJ/ej7+z7y6bb0e3TkFPW+QeyyZDzoB+s=;
  b=KgDAhgpuvVuaRp+ejZoE7mvw1yC2Tb2Hi+J+4jDMG1pcVmmQq3rV9lxH
   rXSXn645v9ISwQDcDmAyBiN2lO4AomKNqCiZKKo51JKGtV8YByWhB2gxG
   c9g+brANfVxGMonCydAQNf8i9LI1b2OTM8QEOC4o41VVIQKMxbdr6xuqF
   ZJ1RUtZ8p9Ll/16CbxBQEycCrpV2acwDvxexOymVyGEgWpimQEnn1h0jS
   rd4Owu2TrHIbPzy/qKT3NwJ0az5HcMcvv3ckfyOIt/9gwa6oHXqdJxjJZ
   fo8F3EpyHBagRiU53P5oGdgE3P+YMUSlwWAv9+kR8IH4V4/V56/hMqhJN
   w==;
X-CSE-ConnectionGUID: xjkLDC6DRqSOm3WEti5HsA==
X-CSE-MsgGUID: LjZ7rF3ZTdSQmChV+yutQg==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36380531"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:54:22 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:19567]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id f9fc3984-9ca1-4217-af41-d942838289df; Thu, 10 Dec 2026 16:54:22 +0000 (UTC)
X-Farcaster-Flow-ID: f9fc3984-9ca1-4217-af41-d942838289df
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:54:21 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:54:21 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 04/11] xfs: test shortform directory growth into unused attr fork space
Date: Thu, 10 Dec 2026 16:51:14 +0000
Message-ID: <20261210165121.1283263-5-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261210165121.1283263-1-trawets@amazon.com>
References: <20261209035241.272946-1-trawets@amazon.com>
 <20261210165121.1283263-1-trawets@amazon.com>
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

A directory that gets an attr fork when it is created (parent pointers,
a security label) used to keep the default 192-byte data fork, so it
went to block format as soon as it needed more, whatever the inode size.
Test that a shortform directory now grows into the attr fork space its
attrs do not use, converts to block format only past that, with the fork
offset back at the default, and comes back to shortform as it shrinks.
The limits are computed from the inode geometry and the directory's attr
fork.

Add _require_xfs_scratch_dir_grows_into_attr_fork, which skips the test
on kernels that keep the default data fork size, and on filesystems large
enough to have 8-byte inode numbers, since the tests size shortform
entries for 4-byte ones.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 common/xfs        |  36 ++++++++++++++
 tests/xfs/673     | 122 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/673.out |  11 +++++
 3 files changed, 169 insertions(+)
 create mode 100755 tests/xfs/673
 create mode 100644 tests/xfs/673.out

diff --git a/common/xfs b/common/xfs
index d569566f..75c7175f 100644
--- a/common/xfs
+++ b/common/xfs
@@ -2029,6 +2029,42 @@ _xfs_force_no_pptrs()
 	MKFS_OPTIONS="$MKFS_OPTIONS -n parent=0"
 }
 
+# Skip the test unless the kernel lets a shortform directory grow into attr
+# fork space that its attrs do not use.  Call with the scratch filesystem
+# mounted, after checking that a directory created there gets an attr fork
+# with at least 32 bytes to spare past the default data fork size.  Tests
+# using this size shortform entries for 4-byte inode numbers, so also skip
+# filesystems large enough to have 8-byte inode numbers.
+_require_xfs_scratch_dir_grows_into_attr_fork()
+{
+	local dir="$SCRATCH_MNT/fp"
+	local ino fmt i agcount inobits
+
+	_require_attrs
+	mkdir "$dir"
+	if ! $GETFATTR_PROG -n security.selinux "$dir" >/dev/null 2>&1; then
+		$SETFATTR_PROG -n security.selinux \
+			-v "system_u:object_r:var_lib_t:s0" "$dir" 2>/dev/null
+	fi
+	# 13 entries with 8-character names take 214 bytes in shortform, more
+	# than the 192-byte default data fork.
+	for ((i = 0; i < 13; i++)); do
+		touch "$dir/$(printf "%08d" $i)"
+	done
+	ino=$(stat -c %i "$dir")
+	_scratch_unmount
+	fmt=$(_scratch_xfs_get_metadata_field core.format "inode $ino")
+	agcount=$(_scratch_xfs_get_sb_field agcount)
+	inobits=$(( $(_scratch_xfs_get_sb_field agblklog) + \
+		    $(_scratch_xfs_get_sb_field inopblog) ))
+	_scratch_mount
+	test $(( agcount << inobits )) -le $(( 1 << 32 )) || \
+		_notrun "filesystem can have 8-byte inode numbers"
+	rm -rf "$dir"
+	[[ "$fmt" == *local* ]] || \
+		_notrun "kernel does not grow shortform directories into attr fork space"
+}
+
 # this test requires the xfs parent pointers feature
 #
 _require_xfs_parent()
diff --git a/tests/xfs/673 b/tests/xfs/673
new file mode 100755
index 00000000..54177d7a
--- /dev/null
+++ b/tests/xfs/673
@@ -0,0 +1,122 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 673
+#
+# A directory that gets an attr fork when it is created (parent pointers, a
+# security label) used to get only the default data fork size, so it went to
+# block format as soon as it needed more, whatever the inode size.  Check that
+# a shortform directory now grows into the attr fork space the attrs do not
+# use, converts to block format only past that, gives the attr fork its space
+# back when it does, and comes back to shortform when it shrinks.  The
+# expected limits are computed from the inode geometry and the directory's
+# attr fork, never hardcoded.
+#
+. ./common/preamble
+_begin_fstest auto quick dir attr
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
+dir=$SCRATCH_MNT/dir
+mkdir $dir
+# Without SELinux, add a label so the attrs look like an SELinux system's.
+if ! $GETFATTR_PROG -n security.selinux $dir >/dev/null 2>&1; then
+	$SETFATTR_PROG -n security.selinux \
+		-v "system_u:object_r:var_lib_t:s0" $dir 2>> $seqres.full
+fi
+label_before=$($GETFATTR_PROG --absolute-names -n security.selinux \
+		--only-values $dir 2>/dev/null | md5sum)
+ino=$(stat -c %i $dir)
+
+# Shortform size with n entries of 8-character names, 4-byte inode numbers and
+# a file type byte: 6 bytes of header and 16 bytes per entry.
+sf_size() {
+	echo $(( 6 + 16 * $1 ))
+}
+
+dir_field() {
+	_scratch_xfs_get_metadata_field "$1" "inode $ino"
+}
+
+dir_format() {
+	_scratch_unmount
+	dir_field core.format | sed -e 's/^[0-9]* (\(.*\))$/\1/'
+	_scratch_mount
+}
+
+nr=0
+set_entries() {
+	local want=$1
+
+	while [ $nr -lt $want ]; do
+		nr=$((nr + 1))
+		touch $dir/$(printf "%08d" $nr)
+	done
+	while [ $nr -gt $want ]; do
+		rm -f $dir/$(printf "%08d" $nr)
+		nr=$((nr - 1))
+	done
+}
+
+# Read the data fork size and the attr fork contents the directory starts
+# with.  Adding entries does not change the directory's own attrs.
+_scratch_unmount
+forkoff=$(dir_field core.forkoff)
+aformat=$(dir_field core.aformat)
+attr_bytes=0
+if echo "$aformat" | grep -q local; then
+	attr_bytes=$(dir_field a.sfattr.hdr.totsize)
+fi
+_scratch_mount
+echo "isize $isize litino $litino forkoff $forkoff aformat $aformat attr_bytes $attr_bytes" >> $seqres.full
+
+test "$forkoff" -gt 0 || _notrun "directory has no attr fork at creation"
+cur=$(( forkoff * 8 ))
+reserve=$(( ((attr_bytes + 7) / 8) * 8 + 32 ))
+test "$reserve" -lt 40 && reserve=40
+cap=$(( litino - reserve ))
+test "$cap" -gt "$cur" || cap=$cur
+echo "default data fork $cur grown limit $cap" >> $seqres.full
+test $(( cap - cur )) -ge 32 || _notrun "no attr fork space for the directory to grow into"
+_require_xfs_scratch_dir_grows_into_attr_fork
+
+n_cur=$(( (cur - 6) / 16 ))
+n_cap=$(( (cap - 6) / 16 ))
+
+set_entries $n_cur
+echo "at the default size: $(dir_format)"
+set_entries $((n_cur + 1))
+echo "past the default size: $(dir_format)"
+set_entries $n_cap
+echo "at the grown limit: $(dir_format)"
+set_entries $((n_cap + 1))
+echo "past the grown limit: $(dir_format)"
+_scratch_unmount
+test "$(dir_field core.forkoff)" -eq "$forkoff" && echo "fork offset back at the default"
+_scratch_mount
+set_entries $n_cap
+echo "shrunk to the grown limit: $(dir_format)"
+set_entries $n_cur
+echo "shrunk to the default size: $(dir_format)"
+set_entries $((n_cap - 1))
+echo "grown again: $(dir_format)"
+
+_scratch_cycle_mount
+test "$(ls $dir | wc -l)" -eq "$nr" && echo "entries ok"
+label_after=$($GETFATTR_PROG --absolute-names -n security.selinux \
+		--only-values $dir 2>/dev/null | md5sum)
+test "$label_before" = "$label_after" && echo "label unchanged"
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/673.out b/tests/xfs/673.out
new file mode 100644
index 00000000..c8bd7d9b
--- /dev/null
+++ b/tests/xfs/673.out
@@ -0,0 +1,11 @@
+QA output created by 673
+at the default size: local
+past the default size: local
+at the grown limit: local
+past the grown limit: extents
+fork offset back at the default
+shrunk to the grown limit: local
+shrunk to the default size: local
+grown again: local
+entries ok
+label unchanged
-- 
2.50.1

