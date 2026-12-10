Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921900;
	b=4rO4xtmyIvcN3EbRr0DPVSn75iihGb/2fAqu28mVP4889k7Sdj1BiVbQovMC23EsxiPm
	 rSvZcr0dtguiwmFKuYfdLtXdTCDKVgVYcfX+3UXRUCw2KViiuqbuH48t7RVtkfBIvCZJK
	 8JVU1SVzA/j1geOyItk8nKYPJsCnYIJO7/xEvKrawxv+jPzLM8y89iCNfI4osqRtVFrbR
	 /4zA4suQhCBXkc2ZR0pVPpsflrqzmww/alQbbtuDueWEUKifl/8PcPGwcAvl7h0bZWARn
	 5Yt0sNp8G51ZEbfHltEhxDXP2Gp+zQiZLU9A0FdwNZ9zNpCw62x9WWdClfT7eWfycCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921900;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=D6yzhjy0YpR1G3xRWXoamcEly+cppkembDJqzoFVlqI=;
	b=dfq6tJbmu9UlRh4uPDrTYBepMD0c+nFO+9HxMNc+TDIZpdF1fjYv0yfn/Sbmqd4zS2XV
	 H37sYYgEO7MRXCdKCqXkbb0yF+IjZiQWxq9Z4G5Y1klu/yC+hmV/d2yPY+0S/Wxcf7EqW
	 bCUhAM/4z+Kev5LdW+nrMPhuFjhJNnecMmbMpwPQKkCaJXiCvUq4mx226R1ohAWFsQLP/
	 zMfgDrBYxpZmzWJtzrGbQg5PHYS0aQ7sRuhBAuH+1GFyHnNwZP+YeuiZ0/FAAFL9KeM5A
	 EeuUGH4dpED7XAhY7vR27QJfRoAuliLys6AoZALTH9CiOahmuRxI2qsjjuqGy1PPfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hPy1fHdu;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A38C606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A38C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=hPy1fHdu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921900; x=1828457900;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=D6yzhjy0YpR1G3xRWXoamcEly+cppkembDJqzoFVlqI=;
  b=hPy1fHdutM77O+QWrE3jarI2xymtFcxY881KeDEKiUsjTQYCfbGLf9l6
   vEFfJVvGB2o6dzfy49WsIgTLuULeKGFrNnXw2wU32uf1Fy45n+4R24Kmu
   GXP9Fdkh9dGeyWKb/i7SeN5+QKzzDdEE8XvOmOKq8BS2jiB5xMYkicWvr
   ujqjf3UNIdLEI0jRj3Eb/cUmwE2M9i3Fl1O8rn6oFxa0PR2htkogSAeXk
   Q/jDysiLLxZceY+OCfTVffmYEgBBR6knxMHYukwAl3YnkmUXWTAJTZAu/
   X7hB8oA6RUWzPB7RKN/xLhEdCzJedV5v9CIZ2FBg8tqY5CCDlDlc2KmCo
   A==;
X-CSE-ConnectionGUID: ZcK8HJXQRq6ygZZOpMU/mQ==
X-CSE-MsgGUID: yenOP4/7TmGkFZOL14Ti/Q==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36400798"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:58:19 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:20529]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 0e789e9d-5ea4-45c7-963b-bd121e1f2e26; Thu, 10 Dec 2026 16:58:19 +0000 (UTC)
X-Farcaster-Flow-ID: 0e789e9d-5ea4-45c7-963b-bd121e1f2e26
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:58:19 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:58:19 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 08/11] xfs: test repair of grown shortform directories
Date: Thu, 10 Dec 2026 16:57:07 +0000
Message-ID: <20261210165711.1324250-4-trawets@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Force online repair to rebuild a shortform directory that has grown into
the attr fork space, its xattrs and its parent pointer, then zero an
entry's inode number offline and let xfs_repair fix it.  The directory
must stay in shortform with the entries it should have.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/684     | 110 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/684.out |   8 ++++
 2 files changed, 118 insertions(+)
 create mode 100755 tests/xfs/684
 create mode 100644 tests/xfs/684.out

diff --git a/tests/xfs/684 b/tests/xfs/684
new file mode 100755
index 00000000..ddb308c3
--- /dev/null
+++ b/tests/xfs/684
@@ -0,0 +1,110 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 684
+#
+# Repair and scrub of a shortform directory that has grown into the attr fork
+# space: force online repair to rebuild the directory, its xattrs and its
+# parent pointer, then corrupt one entry offline and let xfs_repair fix it.
+# The directory must stay in shortform with the entries it should have.
+#
+. ./common/preamble
+_begin_fstest auto quick dir attr online_repair repair
+
+. ./common/filter
+. ./common/attr
+. ./common/inject
+
+_require_scratch
+_require_xfs_io_error_injection "force_repair"
+_require_xfs_io_command "repair"
+_require_xfs_db_command "write"
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+_require_xfs_has_feature $SCRATCH_MNT crc
+_require_scratch_xfs_scrub
+
+isize=$(_xfs_get_inode_size $SCRATCH_MNT)
+litino=$(( isize - $(_xfs_get_inode_core_bytes $SCRATCH_MNT) ))
+
+ino_field() {
+	_scratch_xfs_get_metadata_field "$2" "inode $1" | \
+		sed -e 's/^[0-9]* (\(.*\))$/\1/'
+}
+
+dir=$SCRATCH_MNT/dir
+mkdir $dir
+if ! $GETFATTR_PROG -n security.selinux $dir >/dev/null 2>&1; then
+	$SETFATTR_PROG -n security.selinux \
+		-v "system_u:object_r:var_lib_t:s0" $dir 2>> $seqres.full
+fi
+ino=$(stat -c %i $dir)
+
+fmt() {
+	_scratch_unmount
+	ino_field $ino core.format
+	_scratch_mount
+}
+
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
+test $(( cap - cur )) -ge 32 || _notrun "no attr fork space for the directory to grow into"
+_require_xfs_scratch_dir_grows_into_attr_fork
+# 6 bytes of header and 16 bytes per entry with an 8-character name.
+nr=$(( (cap - 6) / 16 ))
+echo "isize $isize forkoff $forkoff attr $attr0 cap $cap nr $nr" >> $seqres.full
+
+for ((i = 1; i <= nr; i++)); do
+	if [ $((i % 4)) -eq 0 ]; then
+		mkdir $dir/$(printf "%08d" $i)
+	else
+		touch $dir/$(printf "%08d" $i)
+	fi
+done
+echo "grown: $(fmt)"
+
+repair() {
+	_scratch_inject_error force_repair
+	$XFS_IO_PROG -x -c "repair $1" $dir > $tmp.repair 2>&1
+	cat $tmp.repair >> $seqres.full
+	grep -q 'Operation not supported' $tmp.repair && \
+		_notrun "online $1 repair not supported"
+	_filter_scratch < $tmp.repair
+	echo "after $1 repair: $(fmt)"
+}
+
+repair directory
+repair xattr
+repair parent
+test "$(ls $dir | wc -l)" -eq "$nr" && echo "entries ok"
+
+# Zero the inode number of one entry; xfs_repair must drop the entry and move
+# the file it named to lost+found.
+_scratch_unmount
+victim=$(_scratch_xfs_get_metadata_field "u3.sfdir3.list[2].name" "inode $ino" | tr -d '"')
+echo "corrupting entry $victim" >> $seqres.full
+_scratch_xfs_db -x -c "inode $ino" -c "write -d u3.sfdir3.list[2].inumber.i4 0" \
+	>> $seqres.full 2>&1
+_scratch_xfs_repair -n >> $seqres.full 2>&1 && echo "xfs_repair -n missed the corruption"
+_scratch_xfs_repair >> $seqres.full 2>&1 || echo "xfs_repair failed"
+_scratch_xfs_repair -n >> $seqres.full 2>&1 || echo "xfs_repair left problems"
+echo "after xfs_repair: $(ino_field $ino core.format)"
+_scratch_mount
+test "$(ls $dir | wc -l)" -eq $((nr - 1)) && echo "entries ok"
+test -e "$dir/$victim" && echo "corrupted entry still present"
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/684.out b/tests/xfs/684.out
new file mode 100644
index 00000000..1100e3ee
--- /dev/null
+++ b/tests/xfs/684.out
@@ -0,0 +1,8 @@
+QA output created by 684
+grown: local
+after directory repair: local
+after xattr repair: local
+after parent repair: local
+entries ok
+after xfs_repair: local
+entries ok
-- 
2.50.1

