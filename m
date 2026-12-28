Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469713;
	b=YHCcx6t9+706kNfgk51Pqcf+ifcwUZwNdBGNN/ZSOQrXlsCJHJxcKy/UKPAI2Ramr4ua
	 NOjlbBd2t3IjxqUbScm0ZxrzkN/bqs/k54Ta7HdT8oRwc5UA2mIkeedyyClSfOFehxjaP
	 8bbt8hCcNvhcMTBsBOGmis1FQcplXvALZE1Jh3YjChAdHOaPMOPcF3POK2MYMaa+xUO+1
	 rE8HXNaQiM//pVNxYQDo5RIQ58fJXQz81wDRQi5KkgoPQFcu9LypWdw/S5K1DRPYyOBpH
	 Vf0Z5XYIs2pwMAAfJqCwNsMkNTjNLvvFm5ra4zYtKT0GPSdVQdTxRMZdaBV/BGm60NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469713;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=76mqTm15BrbGxP+XqsMOnaEOdDmzwB+Hr0NCbqggA7g=;
	b=g8jtKWv000iN/cJUT+xSgTyxC1Qsadl6v+0tTkiDE6ybliE7fHMCnU9OGSRlQgIAVg7I
	 d9A+9yiIik4Z8ApuWyPK6IQGLMVmI4bcNMnfQZCY6JCVaAbI6+w9fc0428dm+H0z9GDO2
	 pF6YyqQV9cFiSIl/h2Kw7t2njIeYsxYc9DJUKojSwU6CG9YLc3yNYl4luluVGgDuh/dHU
	 qUG57KUA82PHgndzmu0DIDKa6jvv0YMvLhU7qvbasaaSiahS/TULwq05X6MJnuInex3qc
	 Ma4Gsl9awz46xkitwE7uQ9pLhSQXhEewX4BnSGofhVC1rTXsJhqo1cuo0dked04QdqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELBlhyL+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55361606A686;
	Mon, 28 Dec 2026 14:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELBlhyL+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFF801F000DC;
	Mon, 28 Dec 2026 14:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469713;
	bh=76mqTm15BrbGxP+XqsMOnaEOdDmzwB+Hr0NCbqggA7g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ELBlhyL+TzKVdNr9bUYhxkPrV0Z0ewMVHJTpeps1PwVrJmliimAdIbkvzfnCUxLui
	 wV4PqsHe7SexGJq9LfxWud7z41TnE+mV4PppuFtIQLvBqNZyrMteCEfjhM8W3w8ao1
	 inv2MYq0p4c3eOnFTrQR4B44fUWJs8B29qZVRJpka/omuQddOlkzDEshzv5aMQ1EQ3
	 liRnIHU1+YjWaLhHlzMr8Uoty/CrLTatWS4REatDbzDI369q31QTCJ8RsKKGHkSqvg
	 +ecE7owFGFqorfHnjRLMRsw27pqBM6xgxWT/lWT9oPgW2L2kliuvVql8hSh4zcnz0S
	 ccPAIHPu2hAWQ==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:47 +0800
Subject: [PATCH v4 11/19] fstests: verify libblkid resolution of duplicate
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
Message-Id: <20261228-f_fsid-v4-11-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3126; i=asj@kernel.org;
 h=from:subject:message-id; bh=991uDF1zXdGr0Ns2WEyfFX6REFhTgMurZtv7H4mhs1w=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKsz7UoqZubpPnGSPTa6a3fd4joPXk2nPuR4mJy/o+
 jihr/d1RykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZjILx2Gf5ab8k7/yJp5mefu
 laCgc787ZbLMNoisnyhxrZ+j+a/8wXJGhrY7+WmFN4U+Plrv/vKIa0Qhu3GBffhcg4V5Tw8/sFz
 wlgMA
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

