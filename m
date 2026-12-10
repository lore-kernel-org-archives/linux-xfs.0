Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921956;
	b=qpH44nThfhSxdkbggI+u74XncYmXzrlKeriPI+/EAd+JcIrXoAk4Gcc+C4oYm4LnfeNE
	 sKGf4YjjoKpTN4ANhxpLIF08JN3IMPV3t14bmZ7iXKetN7F0wWVt4FEjQLLt++3uNj+nk
	 /e0jk/8FhOBhHnQ1IpsgfbTGx7rWg6SU19mRwFzNsPuI4admOPGWJcXS7P4gl3YkXpxhg
	 1bxRI83gunlPJo/4liO0f35xcOJ5yQK4BnwjnBOuw1T30H71GvHPlGKebfvqw9q65K0vT
	 Nqhot/JFu+wyOzF6pyKWU2/xFBmLm3Yn1rytedlansgQQs9GMalJhkR1rKOX9RzXTDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921956;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=anqN+nB6H6yyo7Cjg4kVrzwY6Wt2wfZjj3xQc4XZJRs=;
	b=DfspG0x6GH/BqELGma6+iqeGWzox3m8HLXwPwrBQaZKtPq2227NGQpG+rlnq4QH09K/O
	 FtSJ9Bt9b5U7QiTnSmaUhh5bZLtRlsGM7eQFAXXYh+l5KR6USrBjDKh6JY+HhG0iTQIaD
	 pKGxqSS3OEGLED4QksGaM/cXVBF+1mS+fsajjV9v5h2jeRTgwR/4VfIOMM7GOiqsxcecT
	 TQn5YtHd+7XRS7Pqe99LIEmBm+i/vMDk4SoaraMp1RVgrfe7b8c/4ijXfXD/kHard3PEN
	 G2eZCWiBBvFkFCpqX9QVNs03LGwPyatZVdoarqufHa8CEZrdsu/jyzLlzqDtcDni08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="Q8qhJFZ/";
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1091606A335
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 16:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1091606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Q8qhJFZ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796921955; x=1828457955;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=anqN+nB6H6yyo7Cjg4kVrzwY6Wt2wfZjj3xQc4XZJRs=;
  b=Q8qhJFZ/O2DZfJSo9MAgzUc+itPyTIAktvtcHNClJZHKp84SavYkG6FJ
   eVYFNhbipCOJwLTOXMv9SUFcvvM8FOeW+Dcnn+thA70WeUCvosQwNZSfL
   cAbIB322jRvx1kNlpyUBUr9bHA+m2EIgr/QhWBgI4GhJ58gSiMmZHOEIF
   VHSECxuD5wrVPSPfsSS0Hxiv3Z7IXLLhVRBzeKNB8YHGYpM9fsCjY4zF0
   EfVuza34rgtyXvwvrBrCIgeofNfvbVHI3TNkU9Gu1Ay9GtN1aYxRQ+4Cn
   CnNraz6jMfNNjnSGtpoKAGUrD5rcpbVIymMFYLh0hcMEugoI6syjFYK4U
   A==;
X-CSE-ConnectionGUID: 3k8jTi6rSQGOofjaMEp3/A==
X-CSE-MsgGUID: ZgDIb2R/TnmvuiiEcW2CCg==
X-IronPort-AV: E=Sophos;i="6.29,90,1794873600"; 
   d="scan'208";a="36405512"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:59:15 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:21975]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id 74c8c4cd-d422-42cd-969c-e1f1f85aa371; Thu, 10 Dec 2026 16:59:15 +0000 (UTC)
X-Farcaster-Flow-ID: 74c8c4cd-d422-42cd-969c-e1f1f85aa371
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 10 Dec 2026 16:59:15 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 10 Dec 2026
 16:59:14 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
Subject: [RFC PATCH fstests 11/11] xfs: test grown shortform directories with 8-byte inode numbers
Date: Thu, 10 Dec 2026 16:57:10 +0000
Message-ID: <20261210165711.1324250-7-trawets@amazon.com>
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

The tests of shortform directory growth into the attr fork size their
entries for 4-byte inode numbers and skip filesystems large enough to
have 8-byte ones.  Cover the 8-byte format separately: make a sparse
16 TiB filesystem image whose high allocation groups hold inodes past
2^32, and check that a directory of 8-byte entries grows to the limit,
converts to block format past it and comes back.  Then, in a grown
directory of 4-byte entries, link and rename in an inode with an 8-byte
number, which converts the whole directory to the 8-byte format, and
check that it stays in shortform exactly when the converted directory
fits.

Signed-off-by: Stewart Smith <trawets@amazon.com>
---
 tests/xfs/687     | 166 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/687.out |   7 ++
 2 files changed, 173 insertions(+)
 create mode 100755 tests/xfs/687
 create mode 100644 tests/xfs/687.out

diff --git a/tests/xfs/687 b/tests/xfs/687
new file mode 100755
index 00000000..2c6b7579
--- /dev/null
+++ b/tests/xfs/687
@@ -0,0 +1,166 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test No. 687
+#
+# Shortform directories with 8-byte inode numbers growing into the attr fork
+# space.  Make a large sparse filesystem image so that inodes in its high
+# allocation groups need more than 32 bits, then check that a directory of
+# 8-byte entries grows, converts to block format past the grown limit and
+# comes back, and that adding or replacing an entry with an 8-byte inode
+# number in a grown directory of 4-byte entries keeps it in shortform when
+# the converted directory fits.
+#
+. ./common/preamble
+_begin_fstest auto quick dir attr
+
+_cleanup()
+{
+	cd /
+	_unmount $mnt > /dev/null 2>&1
+	[ -n "$loopdev" ] && _destroy_loop_device $loopdev
+	rm -rf $tmp.* $img $mnt
+}
+
+. ./common/filter
+. ./common/attr
+
+_require_test
+_require_scratch
+_require_loop
+_require_attrs
+
+# Probe on the scratch filesystem whether the kernel grows directories.
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_mount
+_require_xfs_has_feature $SCRATCH_MNT crc
+_require_xfs_scratch_dir_grows_into_attr_fork
+_scratch_unmount
+
+img=$TEST_DIR/$seq.img
+mnt=$TEST_DIR/$seq.mnt
+rm -rf $img $mnt
+mkdir -p $mnt
+
+# Seventeen allocation groups of just under 1 TiB give inode numbers above
+# 2^32 in the high groups at every inode size.  The image stays sparse.
+$MKFS_XFS_PROG -f $MKFS_OPTIONS -K -d file,name=$img,size=16t,agcount=17 \
+	-l size=64m >> $seqres.full 2>&1 || _notrun "cannot make a 16 TiB image"
+loopdev=$(_create_loop_device $img)
+_mount $loopdev $mnt || _fail "cannot mount the image"
+_xfs_has_feature $mnt crc || _notrun "needs a V5 filesystem"
+
+isize=$(_xfs_get_inode_size $mnt)
+litino=$(( isize - $(_xfs_get_inode_core_bytes $mnt) ))
+
+field() {
+	$XFS_DB_PROG -r -c "inode $1" -c "print $2" $loopdev | \
+		sed -e 's/^[^=]* = //' -e 's/^[0-9]* (\(.*\))$/\1/'
+}
+
+cycle() {
+	_unmount $mnt
+	"$@"
+	_mount $loopdev $mnt
+}
+
+fmt() {
+	local ino=$(stat -c %i $1)
+	local f
+
+	cycle eval 'f=$(field $ino core.format)'
+	echo $f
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
+# New directories rotate over the allocation groups; keep one with an inode
+# number above 2^32 and one below.
+high=
+low=
+for ((i = 0; i < 64; i++)); do
+	mkdir_labelled $mnt/d$i
+	ino=$(stat -c %i $mnt/d$i)
+	if [ $ino -gt $(( (1 << 32) - 1 )) ]; then
+		[ -z "$high" ] && high=$mnt/d$i
+	else
+		[ -z "$low" ] && [ $i -gt 0 ] && low=$mnt/d$i
+	fi
+	[ -n "$high" ] && [ -n "$low" ] && break
+done
+[ -n "$high" ] || _notrun "no directory got an inode number above 2^32"
+[ -n "$low" ] || _notrun "no directory got an inode number below 2^32"
+echo "high $high $(stat -c %i $high) low $low $(stat -c %i $low)" >> $seqres.full
+
+# Read the data fork size and attr fork contents the directories start with.
+ino=$(stat -c %i $high)
+cycle eval 'forkoff=$(field $ino core.forkoff); aformat=$(field $ino core.aformat); attr0=$(field $ino a.sfattr.hdr.totsize)'
+echo "isize $isize litino $litino forkoff $forkoff aformat $aformat attr $attr0" >> $seqres.full
+test "$forkoff" -gt 0 || _notrun "directory has no attr fork at creation"
+test "$aformat" = "local" || _notrun "directory attr fork is not in shortform"
+
+cur=$(( forkoff * 8 ))
+reserve=$(( ((attr0 + 7) / 8) * 8 + 32 ))
+test "$reserve" -lt 40 && reserve=40
+cap=$(( litino - reserve ))
+echo "default data fork $cur grown limit $cap" >> $seqres.full
+
+# With 8-byte inode numbers a shortform directory has a 10-byte header and
+# 20 bytes per entry with an 8-character name; with 4-byte ones, 6 and 16.
+n8_cur=$(( (cur - 10) / 20 ))
+n8_cap=$(( (cap - 10) / 20 ))
+test $n8_cap -gt $n8_cur || _notrun "no attr fork space for the directory to grow into"
+
+# Growth with 8-byte entries.  New files go in their parent's group.
+add() {
+	local dir=$1 from=$2 to=$3 i
+
+	for ((i = from; i <= to; i++)); do
+		touch $dir/$(printf "%08d" $i)
+	done
+}
+add $high 1 $n8_cap
+for f in $high/*; do
+	test $(stat -c %i $f) -gt $(( (1 << 32) - 1 )) || \
+		_notrun "a file in the high directory got a 4-byte inode number"
+done
+echo "8-byte entries at the grown limit: $(fmt $high)"
+add $high $((n8_cap + 1)) $((n8_cap + 1))
+echo "8-byte entries past the grown limit: $(fmt $high)"
+rm $high/$(printf "%08d" $((n8_cap + 1)))
+echo "8-byte entries back at the grown limit: $(fmt $high)"
+
+# A grown directory of 4-byte entries gets one entry with an 8-byte inode
+# number, through a new name and through a rename over an existing name.
+# The whole directory converts to 8-byte entries; it stays in shortform if
+# that fits in the grown limit.
+n4=$(( cur / 16 + 1 ))
+expect=local
+test $(( 10 + 20 * (n4 + 1) )) -le $cap || expect=extents
+echo "n4 $n4 expect $expect" >> $seqres.full
+
+add $low 1 $n4
+ln $high/$(printf "%08d" 1) $low/link8
+f=$(fmt $low)
+test "$f" = "$expect" && echo "link to an 8-byte inode number: as expected" || \
+	echo "link to an 8-byte inode number: $f, expected $expect"
+rm $low/link8
+echo "link removed: $(fmt $low)"
+
+mv $high/$(printf "%08d" 2) $low/$(printf "%08d" 1)
+f=$(fmt $low)
+test "$f" = "$expect" && echo "rename of an 8-byte inode number: as expected" || \
+	echo "rename of an 8-byte inode number: $f, expected $expect"
+
+_unmount $mnt
+_check_xfs_filesystem $loopdev none none
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/687.out b/tests/xfs/687.out
new file mode 100644
index 00000000..977b5c67
--- /dev/null
+++ b/tests/xfs/687.out
@@ -0,0 +1,7 @@
+QA output created by 687
+8-byte entries at the grown limit: local
+8-byte entries past the grown limit: extents
+8-byte entries back at the grown limit: local
+link to an 8-byte inode number: as expected
+link removed: local
+rename of an 8-byte inode number: as expected
-- 
2.50.1

