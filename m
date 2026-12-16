Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418491;
	b=kiAdsTkeJ1vOCxe0RcIP8/ZOYfGy230pnCZhHOdjXnB8jcJtH+MP4IZAXbc4k0Q6aQKo
	 /IZYtQvqV7LpUjqndiaxhhfachXRuuEYmk4rqCZlgGYJ1eIha69JR2J3jtrTtlKAKYC73
	 PNJOPbESmxB7OEA7b6ZvmFzcfzQGTd3Y5NEBDcvCSURA8Wt4UlyDsrfjkIxnF0MTXqOyX
	 Yo6lXl0+fPfz6LlCWbD0Mvdg0P/AeUkAtGm+OtZl/QzxwcjpApWL/DY8gqQ2iseuP4QQt
	 kUfBuXoa0C9fLKJLN2Lpb8HTgA3TqR1D/UmTO/qPQcTW6D0/lsRoZ9C9HL4r7Lg2hyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
	b=Ew9ASlW9TmcyR+7viQ6ZdarOsYRSBqRZ8ebczOnq6De5KoWh6AgwiC1S0HAfNvf5GEfo
	 nhvmPzqUFAJj3mZGf38zTQVi3ibvhJw7lePodCaNDmgw8XcQHE1YaVj8v+aRdje9FTOv5
	 UFvARyq4FSC5lHWv7PjhrT8jGfH/buJlBF+izGkAuCZ9y6jYAPaZgJ5vI+Anr4jX7ublD
	 E7tYRh63/xQiWLw3NvUHONfNzZa/lwf6dAwy4EQik+S5hln97sUdetnfa+UqgkkmrmIXe
	 iVTLCe8be2128I0+uVeUpkk/1rTSH1BMJn26COjfpuZ+4txiDzjyRks3s1qM0Ul51RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bSi4zITi;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8124E606A69D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8124E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bSi4zITi
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so757983b3a.1
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418488; x=1798023288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
        b=bSi4zITi7NWkiQedWca12tNdeaDXRjn3Ttq52Z1OiwoUPXkIon4w2YlgPCZbmEtuLD
         Vj4R9ZxgIazHUW/3Te4iMpuYHI8BUMXXsYVd5VGgJlUX+O4oHC+f4D95UuvPRtPgcRAo
         SQAy8LYBHHslC7rP/xn11xeYFLUD6fcIlLnaw8NZzOcsTlGCe3ArD9j0upIJSHSBDrLa
         iI3guwPQXNVHM8TCMTpfOQfD1rRiEHgs2xQYzA0pB2eLrIVPWmCp//rOx2xUAk4euVsf
         cxS/HIZbsCdaxze/xOsYtzRUa/Rxr+GGtW0wmoZfhyhnY6ye3jLJZVRs2CXvlPnmp+CW
         7OCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418488; x=1798023288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I36iAQbdTu2EEgoHHNnoOGOMD6BHnhXupK6Cnxr14QI=;
        b=yIpCr68jm1qnAqjZ7L7yOqssf/esn1Zm5fDgyEBFNTvaQ4DlQx2+4/No2h5I8qOxuT
         srh5IakxTeB3eHmPAiqdKexzxX9PpkKt8GF0mcvmiCYYZ3ltuV4L7GdS1aKUcpAgRlMh
         9EYiJ+zhCA9K/1kT22Bq6OPAPHeJoRnxch3DIwzWOrcu01yOE1iCABXj58gFnDlFtbCf
         CznjEc3w9PDceoziEo4PKdL5xiugvTjwRBmfvYciAo2ggR5VYFv9AS1mWCOhSPAZ7sUc
         uxtgqlNfEO8pKL9Os4YAxs3DAc36RjBREfSvgCoelUxwZDpfu4V72nBAr7Bes/B0TKxr
         cLYw==
X-Forwarded-Encrypted: i=1; AL+hErEUmug9UKMbD3OBMGaXSjp4zbZahqZ62q9X/wJjchj1kT7EakEF4kOGlVMNljflkO6sG+0oxwpT94Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQeorViyBGxdSZtSwb9xaO43idV/01WRuH+g9ZTBL39xqiI8XY
	gewLpPB4FTGDL0+8Bmt13bEQYoKp0IIBhJ/Kiai9mXy/0T5MfWqYr3bMxc2I9GgbmlA=
X-Gm-Gg: AZFdTZc64/HmFp4EBSTqk2xVscF7gwkcRYSGnGPI0RWILW7B+rsmfr7Bwv3mTbwIsVm
	ScKNOWUQ6f4UE3Yex1lC9OyXWMirtkhXj+ZgM+NOMV4s3b3jnfVF4J+Qo/i6DSUqUF4xB9hKjqE
	HqtQQf2aGwm3QRokN4EUJggAvGoS0TO5Pd1UfvtO94WtZbf1QYPX3ZpviU15pcE7XE0oxckWa0J
	tRaoZmWZFFxPT4zbOzzKRiS7bXuF3rBrEZGv+TL0ZiHJ/+vpsB9xRcSrrkckEJqnW+/MXbNSD3i
	G0ZI9FxPLVHLxp67t2NjaCj3kbnPHpCl/Au/9wzNEdhr2ZLqDJV8Ou20jTR2y7/X5/nc1fncUpT
	TE7l74sbdY5XWvBXjSxEZk0tbm56TLVOv2G8qZljPHKPf/A54uJ7t7p2t5jP1NxtqB5tL1pcYWy
	mLwi3CgoH+kTWDM4PXmmPlIun6FAeAQ0j5nu/9jwyzSFDex+PjX0KQZNkbL7RBO7DWAJrk+hgUk
	yKJPpCPUjJxPevHU0OLpb4kxDadJz2cKXBMGtY3jdRT8F/sONicE3telrsC6/LvHlgcQm4Z43gs
	S4Xj5Xr+6mRah7ZXkWm+NHPEHWUsOjeO+wFNjje9XTZ12yfng+zzXWnFMFASxEg4V6QuMZHMRmJ
	VocmzBWJ94MLSwfM=
X-Received: by 2002:a05:6a00:4309:b0:8e2:75e1:47a0 with SMTP id d2e1a72fcca58-8f08d1eaddamr1388182b3a.40.1797418487805;
        Wed, 16 Dec 2026 02:54:47 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:54:47 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Cc: Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	David Howells <dhowells@redhat.com>
Subject: [PATCH 2/2] generic: test statx() project ID reporting
Date: Wed, 16 Dec 2026 03:52:37 -0700
Message-ID: <20261216105434.1376465-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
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

Check that statx() returns the project ID with STATX_PROJID and the
PROJINHERIT flag as STATX_ATTR_PROJINHERIT, that new files and
directories inherit them, that the full 32-bit range works, and that
the value matches FS_IOC_FSGETXATTR before and after a remount.

The test is skipped if the kernel or filesystem does not return
STATX_PROJID.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 tests/generic/812     | 104 ++++++++++++++++++++++++++++++++++++++++++
 tests/generic/812.out |   2 +
 2 files changed, 106 insertions(+)
 create mode 100755 tests/generic/812
 create mode 100644 tests/generic/812.out

diff --git a/tests/generic/812 b/tests/generic/812
new file mode 100755
index 0000000000..9eba8c8a9a
--- /dev/null
+++ b/tests/generic/812
@@ -0,0 +1,104 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Andreas Dilger.  All Rights Reserved.
+#
+# FS QA Test No. 812
+#
+# Check that statx() returns the project ID (STATX_PROJID) and the
+# project inherit flag (STATX_ATTR_PROJINHERIT), that new files inherit
+# them from the parent directory, and that the project ID is the same as
+# the one returned by FS_IOC_FSGETXATTR, including after a remount.
+#
+. ./common/preamble
+_begin_fstest auto quick quota
+
+. ./common/quota
+
+_require_scratch
+_require_statx
+_require_test_program "stat_test"
+_require_xfs_io_command "chproj"
+_require_xfs_io_command "lsproj"
+
+STATX_ALL=0xfff
+STATX_PROJID=0x40000
+statx_mask=$((STATX_ALL | STATX_PROJID))
+
+_scratch_mkfs >> $seqres.full 2>&1
+_scratch_enable_pquota
+_scratch_mount
+
+# The new root directory has the default project ID 0.  This fails if the
+# kernel or the filesystem does not return STATX_PROJID.
+$here/src/stat_test -m $statx_mask $SCRATCH_MNT stx_projid=0 \
+	>> $seqres.full 2>&1 ||
+	_notrun "statx() does not return STATX_PROJID on $FSTYP"
+
+# Check the statx() fields of a file, and that stx_projid matches the
+# project ID returned by FS_IOC_FSGETXATTR.
+check_projid()
+{
+	local file=$1
+	local projid=$2
+	local inherit=$3
+	local fsx
+
+	$here/src/stat_test -m $statx_mask $file stx_projid=$projid \
+		attr=${inherit}projinherit || echo "$file: stat_test failed"
+
+	# xfs_io would open the target of a symlink
+	[ -L $file ] && return
+
+	fsx=$($XFS_IO_PROG -r -c "lsproj" $file)
+	[ "$fsx" = "projid = $projid" ] ||
+		echo "$file: lsproj '$fsx' != statx projid $projid"
+}
+
+check_all()
+{
+	check_projid $SCRATCH_MNT 0 -
+	check_projid $SCRATCH_MNT/dir 42 +
+	check_projid $SCRATCH_MNT/dir/file 42 -
+	check_projid $SCRATCH_MNT/dir/subdir 42 +
+	check_projid $SCRATCH_MNT/dir/subdir/file 42 -
+	check_projid $SCRATCH_MNT/dir/symlink 42 -
+	check_projid $SCRATCH_MNT/dir/other 7 -
+	check_projid $SCRATCH_MNT/dir/big 4000000000 -
+	check_projid $SCRATCH_MNT/noinherit 42 -
+	check_projid $SCRATCH_MNT/noinherit/file 0 -
+}
+
+mkdir $SCRATCH_MNT/dir
+$XFS_IO_PROG -c "chproj 42" -c "chattr +P" $SCRATCH_MNT/dir
+
+# New files and directories inherit the project ID, and directories also
+# inherit the PROJINHERIT flag.
+touch $SCRATCH_MNT/dir/file
+mkdir $SCRATCH_MNT/dir/subdir
+touch $SCRATCH_MNT/dir/subdir/file
+ln -s file $SCRATCH_MNT/dir/symlink
+
+# The project ID of a file can be changed, and uses all 32 bits.
+touch $SCRATCH_MNT/dir/other $SCRATCH_MNT/dir/big
+$XFS_IO_PROG -c "chproj 7" $SCRATCH_MNT/dir/other
+$XFS_IO_PROG -c "chproj 4000000000" $SCRATCH_MNT/dir/big
+
+# Without PROJINHERIT, new files get the default project ID.
+mkdir $SCRATCH_MNT/noinherit
+$XFS_IO_PROG -c "chproj 42" $SCRATCH_MNT/noinherit
+touch $SCRATCH_MNT/noinherit/file
+
+echo "check before remount" >> $seqres.full
+check_all
+
+echo "check after remount" >> $seqres.full
+_scratch_cycle_mount
+check_all
+
+# Clearing PROJINHERIT is reported, and the project ID is kept.
+$XFS_IO_PROG -c "chattr -P" $SCRATCH_MNT/dir
+check_projid $SCRATCH_MNT/dir 42 -
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/generic/812.out b/tests/generic/812.out
new file mode 100644
index 0000000000..d8dbb15dc7
--- /dev/null
+++ b/tests/generic/812.out
@@ -0,0 +1,2 @@
+QA output created by 812
+Silence is golden
-- 
2.43.0

