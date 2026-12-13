Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184279;
	b=f6AnRSTvlYxHFhnvG6JYLaCaxNZBHrs3yAOxpic4RxWn9ODrE2EMLa8oA0ibzu5KwQ9w
	 lXVNdUKICLd34BvLNVoxdJLVaEq05V6aWsihcUWJ89MOI0qH6yEWTYo/+jJDVZM7GO++i
	 C1FZCoaJjl3ThjwdvEqRNmbjmXkoIin0vAfrmLTzmE8WhrKB0dKyQg44a1vqa9tTcT8cS
	 pIUNsvZ3q9sCU4DhrOqO0l4zVmWNenYtgM+speDtnX8jaB//75XMSk+9SmARtta7AKmZu
	 iCrI3A4CS/NUMNiIydgcQiTkwll2BkVdvEiFqTQpUS8uuL4KZnT+qqKrd6xUVfAKb3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184279;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XqRUkQcos9v72xH+0g9OMvet4Yl5l6sLKwLf5Pv4Kuc=;
	b=PCkRmQaIdvtcZq5KgASXnQK6BMQ45HZCKGSjUNr2K7XcTnD1rGDHVDGhpfBHnKT0/lPm
	 BQNZqKJNhoyjwvy7pH909G7UHGSbnfOtfEmOVIPmQEv6/gY2ptsb4voEugDlCw+GWfJYy
	 x3zLNMQ1DNGE0jwoDTcqjXKRU3obcBp7+y7HtJi76bufa4jSIhU8pD9oIeSgYCrEY1HuA
	 Y6VpVyFk5EpbqyIiC6sr+wGw+ju7vnRa5PTeKWWVyAzS8q3jDm6uMFKQtPNOuG8sdrvO/
	 Wbjye5+b0PnfXAf7PTL7bIE/nPqd6lB8o70/ounTGpespHe9KcvpH9yCMEjYGKYnEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYmaPV1t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4CB606A330;
	Sun, 13 Dec 2026 17:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYmaPV1t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE161F01577;
	Sun, 13 Dec 2026 17:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184279;
	bh=XqRUkQcos9v72xH+0g9OMvet4Yl5l6sLKwLf5Pv4Kuc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JYmaPV1t2KG8D75J8QCYObNyRLVDu1JvlFJGb1lAcI12X+si+gSDiqrr+wP0DVBiu
	 qXfpYbL2SZ0/6+a8sy8iCFkdLhdWMLCLzftxBvFa+mKITbT6K9+3jI4UpjFf8B0+jE
	 wqdxrs5IxLydo9uDrbIQjd3wUriOsYeOrfMqmqNlh+D+j+Zz7Jk6qldmuEJXl6kuU8
	 KL5G6lhiIhV75VL5aF/2Sh8xwbM/z+sCYPUBm1ZK3vLiJ4jaj9kHlNX8zEgSih6yym
	 yXEqB1WmRjPuyaX4RpYtFmm58Gq/XhigILydD4QV2Kn2p1JIID+g1m83TDxO7jjANV
	 /IY9OitlWvtZw==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:19 +0530
Subject: [PATCH v3 16/20] fstests: test UUID consistency for clones with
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
Message-Id: <20261213-f_fsid-v3-16-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3346; i=asj@kernel.org;
 h=from:subject:message-id; bh=t3qlmCY/Geb/i6FNE+JtqVwLIdPNqlTFeGd/ZX67FxA=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr3eKfw0/nANm1uw3LJtf8VO9qh+bCzp9Hrlkhxxu
 ezpIgXljlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRi0cZ/ulM791t6/uxqHfW
 wSPRPJxKB4TtNJ8d+Xde2GFlf9KicEGGvwKHeCaJya5+VqN7/1rt52Cbec9Wc+ac2ra+SPN49MN
 V5gwA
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

