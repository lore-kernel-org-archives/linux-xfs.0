Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469720;
	b=HZqUof30Imca/jlqVwmPaH9Zm8G2IQOuXmqH89t5XLWoRo68QH6jLotpGDpRZ1EJuU1x
	 0sEaaErpLyHPb5x49u8WEohup+++afmmattrIb318F2iM+6yTsY5/CQTtwmwfYGeJblw1
	 NHLlp2u+ICUYOoEY2xyNaaQo1mTgJNYAwpqJDmZVAfVv+UUBCywCqfBvD2hvcc0xhjET0
	 Z8lFKS5wG8YJrYYd3a+4YQiWaS6kWQhFH6yeaj+owX7QR5jMf2e21fEuKY8hoJKn4fsvC
	 m5dx2+Z2QY/+yPOQDzCjEIHKCG1TVJyn2i0M6ymucuXEyne8MKgjg9YM4nWFm6QHbDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469720;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XqRUkQcos9v72xH+0g9OMvet4Yl5l6sLKwLf5Pv4Kuc=;
	b=0Fi9EtA1QoNec6GQynWXKUceSXgBulU1iuavxXkjYJZiLzMN0G4uJvVWCCS9Ue2l8q6x
	 rJ9mA132vP9Vma9KiC6cB3QXCw27nl3bPzq6ZbeWjfKLefYPTbAXarQWz6696a//8+OuU
	 jHkZ13aljW92twBmzJeDY46jKElfLXi5+K/CC2TI5V06bFpJ+6vxGJYGPs6hKJQdUG/3y
	 tE/qXvxXMV3q94r8cFFWlKzENZBAFrR6RbRBeI8CCj5WnhK1vCfYtIk+F4fsilc/QrUen
	 sUMBEyRVI/2clZfr8T2PM7NneQPrO/qrWo7y4nNzSMFSWquQKKP/lZOMl7BN23SefeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXkqaHv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A63606A686;
	Mon, 28 Dec 2026 14:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXkqaHv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38DC01F000D9;
	Mon, 28 Dec 2026 14:55:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469720;
	bh=XqRUkQcos9v72xH+0g9OMvet4Yl5l6sLKwLf5Pv4Kuc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gXkqaHv8qPkUK3VDmR/TS7heJBz/uhSL/yLG8/T/j/z8PzUN93RqgZmbWdQJMni+k
	 Evd9YDgLfp5eFbzxN6EztBfFe4e66GKH1SzJ1Teq3eALct7/BbP7PHZ1g48kFRzN/s
	 jdvjGfT/O12j07jGGXoVhMff/EYNKTEfRzmKB4gmYJTkzIp4Ko7bMOr+s85JZjAD9G
	 hV6kM0Nm9YlI2v7BcqoneswUDeA4Ta4gGxVtVEb0ZNUrdJCEmsESBn/wa+QreP7/g7
	 F+Ro23K7FvGfKhVOXYpLC5Sv147ceOHK38fk1s+SKOYiKJgdd0vSnaZQmhfWs58sJ1
	 CU3f4G3+ZiCvw==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:51 +0800
Subject: [PATCH v4 15/19] fstests: test UUID consistency for clones with
 metadata_uuid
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
Message-Id: <20261228-f_fsid-v4-15-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3346; i=asj@kernel.org;
 h=from:subject:message-id; bh=t3qlmCY/Geb/i6FNE+JtqVwLIdPNqlTFeGd/ZX67FxA=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKiybPzfqmT2xffAi6ZroohWK21XCRJhjH5/7cy84J
 u3WAjWjjlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjARsz8M/9Natv07ujjudKjT
 5fse8dwGvbqCj/U6zwYqaHLHuN/zO8LwVzbn8sqNMxNZf2z7F2CtIpV9peRClu3u1nOGbIfXGXh
 IMQIA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Btrfs and xfs uses the metadata_uuid superblock feature to change the
on-disk UUID without rewriting every block header. This patch adds a
sanity check to ensure UUID consistency when a filesystem with
metadata_uuid enabled is cloned.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/906     | 74 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/906.out |  6 +++++
 2 files changed, 80 insertions(+)

diff --git a/tests/generic/906 b/tests/generic/906
new file mode 100644
index 000000000000..66cdc1f23168
--- /dev/null
+++ b/tests/generic/906
@@ -0,0 +1,74 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 906
+#
+# Verify that the cloned filesystem UUID remains consistent, even when the
+# `metadata_uuid` feature is enabled.
+#
+
+. ./common/preamble
+. ./common/filter
+
+_begin_fstest auto quick mount tempfsid
+
+_require_test
+_require_loop
+_require_metadata_uuid
+
+_cleanup()
+{
+	cd /
+	rm -r -f $tmp.*
+	_unmount $mnt1 $mnt2 2>/dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+}
+
+filter_pool()
+{
+	sed -e "s|${devs[0]}|DEV1|g" -e "s|${mnt1}|MNT1|g" \
+	    -e "s|${devs[1]}|DEV2|g" -e "s|${mnt2}|MNT2|g" | _filter_spaces
+}
+
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Create base loop device and its clone, applying the metadata_uuid tuning
+# callback to the base filesystem before the copy occurs.
+devs=()
+_create_cloned_loop_devs devs _change_metadata_uuid
+mnt1=$TEST_DIR/$seq/mnt1
+mnt2=$TEST_DIR/$seq/mnt2
+mkdir -p $mnt1
+mkdir -p $mnt2
+
+# Get the uuid from the source device
+fsuuid=$(blkid -s UUID -o value ${devs[0]})
+
+# Mount both clone and baseline
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+
+findmnt -o SOURCE,TARGET,UUID "${devs[0]}" | tail -n +2 | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+findmnt -o SOURCE,TARGET,UUID "${devs[1]}" | tail -n +2 | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+
+# Cycle mounts and reverse the initialization order to ensure UUID tracking
+# doesn't mismatch or flip when metadata_uuid optimization is active.
+echo "**** mount cycle ****"
+_unmount $mnt1
+_unmount $mnt2
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+
+findmnt -o SOURCE,TARGET,UUID "${devs[0]}" | tail -n +2 | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+findmnt -o SOURCE,TARGET,UUID "${devs[1]}" | tail -n +2 | \
+				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
+
+_exit 0
diff --git a/tests/generic/906.out b/tests/generic/906.out
new file mode 100644
index 000000000000..b484c86d8e7f
--- /dev/null
+++ b/tests/generic/906.out
@@ -0,0 +1,6 @@
+QA output created by 906
+DEV1 MNT1 FSUUID
+DEV2 MNT2 FSUUID
+**** mount cycle ****
+DEV1 MNT1 FSUUID
+DEV2 MNT2 FSUUID

-- 
2.43.0

