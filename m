Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184269;
	b=bE+9klrlyEcdmrcDdVEfkaPLk0xnkbU4JvOOTrTXOzs2lZgMUARsl9jh5gg2Nkq/Rvug
	 le+4MkB9+H3apDyD1DZI54T3W1UFylc3S33pzusRlqS4cbmsWWLWRwA2Zc0DHriWU79o+
	 NP2nVh5XpM3ZM3xb+ARfYImn9+E6VB4Ma9CmopzNGjaK14zBCO4BeDnEhspkjxDbRnZ6X
	 LFTbsIizJ93WoY9XqtRgJr5UymxpHGkw521KoIGUQ9qYt1NIwYQDSfp7ZhYwRPL9FgYtU
	 HPrK6b0x1td9p2JVm7d2S+ntEeBFJ+pTGQnltX4aF7jBAlscMu56ngP15B/BU+tmIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184269;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=76mqTm15BrbGxP+XqsMOnaEOdDmzwB+Hr0NCbqggA7g=;
	b=NErr5RU3InrfRi/1hNX3AY00AwEPJfxW5jXGmjA8XPtDETy76sPYX02hpDnHyUyng+fC
	 gKQG61IlY47X9W7t5t9yZ/IgyxFpG64Dwm5HQAe8YSXI9lXpOGCVT0s0dq4bQsXYydWxn
	 5CJtLZbWV149AfP+apThhj0J6blOELgutyt5OpkMeFliUwHvRWQyf0Exgb29qBu6lc0Cm
	 S7n5JEsf25KJDDQpRTYcNr4+C7cQ7aS8QyB6crK60aqC8vPQ99dK/nXVLahIfwXA3KHAO
	 IJlYpbKdWh4bwIwTyU7Ycwg8qPvFDeqezaziwSw+4cpFYOLGzJgTkkTMIeY2QbR1JMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYuKVaTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D73606A327;
	Sun, 13 Dec 2026 17:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYuKVaTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B371F00936;
	Sun, 13 Dec 2026 17:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184269;
	bh=76mqTm15BrbGxP+XqsMOnaEOdDmzwB+Hr0NCbqggA7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bYuKVaTwAfizW5xzWv5iJWtr4nZTtSLSut2Mdu0c5JD9ucB/eDxQ3683Qg/0JEvv9
	 mxC4K2Vj09XCRDJ5iOnmiVMmyXgNJvD/FDha/Lc2oqEet1o3v14rGEKF8Gvt+pdknn
	 tGWk4JlkLKx99PIcyBjzdQtCgQoN89+cDzknD5MNbzPTBT6P8dhHM4yeMJq/9dFsvN
	 O4n4umDo5ykz93ap17VB0tnv9UykWSSvT5tKfBSEL0F01Hk0cKl18zsVuwIpeSZABz
	 JIIARbq49aUizRI76ZGr4bAakOVUhWj5wUHoT24CmFAEcIYdb1Nff3hiE4jXgncQ4c
	 Uxkl96V5qaPLA==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:15 +0530
Subject: [PATCH v3 12/20] fstests: verify libblkid resolution of duplicate
 UUIDs
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-f_fsid-v3-12-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3126; i=asj@kernel.org;
 h=from:subject:message-id; bh=991uDF1zXdGr0Ns2WEyfFX6REFhTgMurZtv7H4mhs1w=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr0Sddv9btqUvIwsy9M3fEoe/7XQ2Tojq7tsmuN9h
 3K+josXO0pZGMS4GGTFFFnmfjSOf9czo9Hq/MQbMHNYmUCGMHBxCsBE+A8yMtznbbvgFlWzYflS
 31s6mw6dfnfYyelJUlZCbkTHskTvNYsZ/qn7spvwxp5atlY7i1XnXe1FTfc2vWyGQz7PrxxLu/b
 nARMA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Verify how findmnt, df (libblkid) resolve device paths when multiple
block devices share the same FSUUID.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/903     | 71 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/903.out |  6 +++++
 2 files changed, 77 insertions(+)

diff --git a/tests/generic/903 b/tests/generic/903
new file mode 100644
index 000000000000..915a0a07f476
--- /dev/null
+++ b/tests/generic/903
@@ -0,0 +1,71 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 903
+# Check if the mountinfo based findmnt would resolve to the common uuid
+# as per the blkid (libblkid based).
+
+. ./common/preamble
+. ./common/filter
+
+_begin_fstest auto quick mount tempfsid
+
+_require_test
+_require_loop
+
+_cleanup()
+{
+	cd /
+	rm -r -f $tmp.*
+	_unmount $mnt1 $mnt2 2>/dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+}
+
+# Normalize pool devices and mount points names
+filter_pool()
+{
+	sed -e "s|${devs[0]}|DEV1|g" -e "s|${mnt1}|MNT1|g" \
+	    -e "s|${devs[1]}|DEV2|g" -e "s|${mnt2}|MNT2|g" | _filter_spaces
+}
+
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Setup base loop device and its clone
+devs=()
+_create_cloned_loop_devs devs
+mnt1=$TEST_DIR/$seq/mnt1
+mnt2=$TEST_DIR/$seq/mnt2
+mkdir -p $mnt1
+mkdir -p $mnt2
+
+# Get the uuid from the source device
+fsuuid=$(blkid -s UUID -o value ${devs[0]})
+
+# Mount both identical UUID filesystems simultaneously
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+
+findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[0]}" | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[1]}" | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+
+# Btrfs assigned a random uuid for the clone fs before the fix.
+# Cycle mounts and reverse the initialization (source and clone fs) order.
+echo "**** mount cycle ****"
+_unmount $mnt1
+_unmount $mnt2
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+
+findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[0]}" | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[1]}" | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+
+_exit 0
diff --git a/tests/generic/903.out b/tests/generic/903.out
new file mode 100644
index 000000000000..7683506e1c94
--- /dev/null
+++ b/tests/generic/903.out
@@ -0,0 +1,6 @@
+QA output created by 903
+DEV1 MNT1 FSUUID
+DEV2 MNT2 FSUUID
+**** mount cycle ****
+DEV1 MNT1 FSUUID
+DEV2 MNT2 FSUUID

-- 
2.43.0

