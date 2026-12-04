Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360997;
	b=qHX9/9ZVYSiRv7SgrzE5LYOmG4xM60QomvVLXJPHyuC2NUEJtWWD8bb8Cyb93R7t1YKj
	 4pP8D1tolddFcBGfzMzU/M/FQYhhvFzZgTUSUITcQFBH2OVhKfM2CDcTP959s5giHBzLI
	 UL1D8wU0sjmfznGkrO0TD5zRwD1zw0vY0dYIAsX4PfwKiW02Bc3zv8N4GMI9dPKtvib1s
	 b6/sdQHlZ9/eSS4hOWav74tM0wIBX0cISqJ+nObBilq7yk6ADdt2K+wkNPE2d9w9TmWLG
	 nx9suPEAa0jYTHfwWqYKXUe76I3ny71M7IGcYHsq3TNMwECayM4xfT6Rs0jtx3g7yBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360997;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLbEZ4S9FBp6g/dzMp5lOIWCFoFL9yrycghOyVjeh68=;
	b=pR3GynrAiq50Ea3e2kCsQa3RYjPZjJ2mLqYkTLe8sy2ZMnUa33d91fe4iQEV5dmQn0PT
	 a7FASqdbWHNgVwN1McFqF4GB/USOED/TzPP6RQXJEsUQYYrQjRo4hIFunFarcyb9M0RkD
	 gd/FGDlewEz9XMyK0JS8AKFh6Ch3aniBskWNDuVZ2F3EUo1qlKMHx6AWzk1CdHWPMTqXU
	 FAPvtlyXP/6RJTHdUkQuEUkqWHpZbJOpe10TRz8Miqal130RmlMZ+dA6OJEOKGX41QJpo
	 fpj4OMyQ8Nism9ZwEvGj3Ppabbxvy1L7W0i60+ZlRO7B7F7reb4aOkviy5FgewZ+4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=EsDdpYDs;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qw4W5AZb;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEF5606A322
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 05:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=EsDdpYDs;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=qw4W5AZb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360994;
	bh=Ij8kLThQ6mHABt4Qjnv4tsDbt/VBCRt2olnrcMOh3OE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=EsDdpYDsXs51UxaA42i9ID3a4MVzK3u0bfCnkHrjWwxfeK71gqZDJtQncHEuVgoix
	 NsqPXNDWdRegHDeY0QlH9x4pOR0hOC4oCLLsj0mN6Xv73jIwlu0EZTVSUdHGjT02aK
	 /1ErrOOO0rGaoG0J0d+BPeCBQ6MAuh7jfRoanTEcuCY9M/hikm0PJOk8RE/MR+2xdQ
	 ko0Is5GcFrIcSnzj/oBj9hNNrT/CfqbRh/J1f+DrES/3Hj1J6fxxp+oTTgjDblY3w0
	 0viET7WKnLP4vdkdFoA88HX/hjNNbuQMjV/KxzIFKytWP9lNwk8nM5Y3FetU+qJdfj
	 CGVU96SSk4RkQ==
Received: from kr1-hmac-real-3 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id nxpCTfRMS5uDXrlKC7M71Q
  for <linux-xfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:09:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360994; bh=Ij8kLThQ6mHABt4Qjnv4tsDbt/VBCRt2olnrcMOh3OE=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=qw4W5AZbhYPrmo1uz9mpwAeBHE++4AjHMsGqQn+LPJ6LpU7YdTjjUL7ZnIaJTXYOG
	 1FKRQy4S/AyxtRfQxVDHjMdJbVZi9bvL3KWCcErtQOliIBGW9goZwIQ1anU6ZZKqGY
	 +ZmJ2VCgNkq4hJZefBXqrGRtxESDkvdDxg+jFMIrWsfLh4MgPT81v3433avwGZUPoQ
	 UR4cws3WyFw7qpW9mEVRId2UurfyguCI15KIyTVyTlfzwBleIa3i8WvXkT8DYOKs8U
	 LYt1SZxMXD6FgJV0yQm3EUBOb4YAxmnwLIjLFEY3p5UCgfzIfmSBr0iWjyZjlOcioK
	 0yRaaiLMcfCnQ==
X-Session-ID: I3TSZzRKSgWC-weY-ul--g
X-Works-Send-Opt: wlKXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA+YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Y9nZKqMlFqJZ+HmdaxE/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id I3TSZzRKSgWC-weY-ul--g
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:09:54 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Christoph Hellwig <hch@infradead.org>
Subject: [PATCH] xfs: test a hole in a remote xattr value
Date: Fri,  4 Dec 2026 14:09:53 +0900
Message-ID: <179633873703.536110.13271681085581155391@skku.edu>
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

Extend a remote xattr value length beyond its mapped blocks with xfs_db
and read the value. The kernel must report metadata corruption instead of
treating the hole as a disk address.

Validated in KVM: the test triggers the warning without the fix and passes
with it.

Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
https://lore.kernel.org/all/179559978502.2875040.12926533524466805036@gmail.com/

This test was written with an LLM-guided test generator's reproducer as
its base.

 tests/xfs/674     | 55 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/674.out |  2 ++
 2 files changed, 57 insertions(+)
 create mode 100755 tests/xfs/674
 create mode 100644 tests/xfs/674.out

diff --git a/tests/xfs/674 b/tests/xfs/674
new file mode 100755
index 00000000..4962d9ca
--- /dev/null
+++ b/tests/xfs/674
@@ -0,0 +1,55 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Kyuwon Cho.  All Rights Reserved.
+#
+# FS QA Test No. 674
+#
+# Make sure that reading a remote xattr whose recorded value is longer than
+# its mapped extent reports corruption without trying to read a hole as a
+# disk address.
+#
+. ./common/preamble
+_begin_fstest auto quick attr
+
+. ./common/filter
+. ./common/attr
+
+_fixed_by_kernel_commit a1c699766280 \
+	"xfs: reject a hole in a remote xattr value"
+
+_require_scratch_nocheck
+_require_scratch_xfs_crc
+_require_attrs
+_require_xfs_db_command "write"
+_require_xfs_db_write_array
+
+export SELINUX_MOUNT_OPTIONS=""
+_xfs_force_no_pptrs
+_scratch_mkfs_xfs >> $seqres.full
+_scratch_mount
+
+valuefile=$SCRATCH_MNT/value
+testfile=$SCRATCH_MNT/file
+$XFS_IO_PROG -f -c 'pwrite -S 0x41 0 16160' $valuefile >> $seqres.full
+touch $testfile
+$ATTR_PROG -s big $testfile < $valuefile > /dev/null
+inum=$(stat -c %i $testfile)
+_scratch_unmount
+
+valuelen=$(_scratch_xfs_get_metadata_field "nvlist[0].valuelen" \
+	"inode $inum" "ablock 0")
+test "$valuelen" = 16160 || \
+	_fail "expected a 16160-byte remote xattr, found $valuelen"
+
+# Extend the recorded value length past the four remote blocks.  xfs_db
+# updates the metadata CRC after changing the leaf entry.
+_scratch_xfs_db -x -c "inode $inum" -c 'ablock 0' \
+	-c 'write -d nvlist[0].valuelen 65536' >> $seqres.full
+
+_scratch_mount
+$GETFATTR_PROG -n user.big --only-values $testfile > /dev/null 2>&1
+test $? -ne 0 || echo "corrupt remote xattr was readable"
+_scratch_unmount
+
+echo Silence is golden
+_exit 0
diff --git a/tests/xfs/674.out b/tests/xfs/674.out
new file mode 100644
index 00000000..183d311b
--- /dev/null
+++ b/tests/xfs/674.out
@@ -0,0 +1,2 @@
+QA output created by 674
+Silence is golden
-- 
2.43.0

