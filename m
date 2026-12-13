Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184267;
	b=i4OHM9SuVyBxruUV48ccybt1gz+pmRruRNrxRBqBf61NakjAG0aPEyt0ev+eOwTHyq8e
	 CDDopcY9DhgvaSpreNibHJ5o5dHY2tAUGAmvMcgqfDGZfYvgpH3wLQLzJOgGhvbhCACXE
	 nWbk3TeLadDpldN8alvjRMbfdaN6OEVSAB4X9K9kkvqyyxVRFCd/90L7SvapTxoQttvNu
	 5a6Edkni3DvLII0jb7OQe5zL7uUSSOpzfA2gJayAhKk4fHz3ThPMkjyZAREkmktpjPYQw
	 ajby6IGUaRlMp05B+3yvBj9j4/tAkDoQN85TbDZXRzo+KHjRMEIbckQuuDUoAJJSedw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184267;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=;
	b=tCmSl6bx2g6ND9qR9O4/U8zTm2Iw8c2Sv8yUO91R6gxypR8cuiWqpuVseKg5pzSC3w8b
	 HJdxghlbydzz71uqJCiaAaznUJPJASZ0eXYMd92iWXQQ/hs3BtQFpt/k0nVVIcJvqeoJs
	 4SwF11zcpxkzqLJBGpuNW8ZjO4sUb5f3APZyVEP0gbKqFaI3rSHA0BuK1dtg4A4BG+C0x
	 e+U3QMgNPZnBpfis5h9omqX4XH17Zrxx3iwYTHetrsjQQ7HhkH22GwHnHTz9B72NpgvWt
	 yZ/SG/k7VoJ8l6s6tRGBIdKAcuU/pQs7AYD4Zh+LtAJDjtfnUFh+JceZQ6SiTvDxfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFcpmMup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7A8606A329;
	Sun, 13 Dec 2026 17:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kFcpmMup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1CA1F01570;
	Sun, 13 Dec 2026 17:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184266;
	bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kFcpmMupjLmtqaRBVQTKiGbXjMzwJm2x50yzsvRqiaiZ9YFK5ZFyHVfejWMp4QjOw
	 RXQNkQHQcXSzv8plF1eECAesY6CFLS3qALKCDW6umikWJ+xgvfSsrMAGAVp6W0pogF
	 ECJihuQSfiqH2hNangoY0jKh1q8+NW44TytajBMjbYLodCDoeWosH9LTq/7h7ga8/f
	 I/eJ5n1hM2uINsKs+k7TtxK5HgDSKPZfPTMc4DHnXbh653Fzc6Q9rCKlsDsE5yCkB1
	 77Wz3Adc6j6zI64/JoDUrRs4BDgKVOjzLos1fE7HGxynEtqlgXPpeclzlV22wqllos
	 M8VJJnlG14n4A==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:14 +0530
Subject: [PATCH v3 11/20] fstests: verify statfs f_fsid is derived from the
 filesystem UUID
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
Message-Id: <20261213-f_fsid-v3-11-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2030; i=asj@kernel.org;
 h=from:subject:message-id; bh=Qq2ePhu+kSUlv9YFHldZTWLeCulqNpgOhbqa53l3F98=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr1cH2L96rCHdcLdBUdCPY+2lG/2YbU5Uxf39Plj0
 0svSxdWd5SyMIhxMciKKbLM/Wgc/65nRqPV+Yk3YOawMoEMYeDiFICJTLvN8L/SRLX5jOxB67Xe
 33W9pVnDZkyXV+/c1eiZGbG6cs9GvyKG/wE9O9/4Su3RjAicqn1tQv4ZEyPhskOn/RSf3lSTDcr
 i5wAA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

On btrfs and ext4, statfs f_fsid is computed from the filesystem UUID,
so a filesystem created with a known UUID must always report the same
f_fsid. Userspace relies on this, for example fanotify and file handle
users that identify a filesystem across mounts.

Guards against f_fsid changing across kernel versions, which would break
userspace that relies on it.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/902     | 38 ++++++++++++++++++++++++++++++++++++++
 tests/generic/902.out |  2 ++
 2 files changed, 40 insertions(+)

diff --git a/tests/generic/902 b/tests/generic/902
new file mode 100644
index 000000000000..44dd685a887b
--- /dev/null
+++ b/tests/generic/902
@@ -0,0 +1,38 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 902
+#
+# Verify that statfs f_fsid is derived from the filesystem UUID.
+# Create a filesystem with a fixed UUID, mount it, and check that f_fsid
+# matches the expected value. Applies only to filesystems that derive
+# f_fsid from the UUID (btrfs, ext4).
+
+. ./common/preamble
+
+_begin_fstest auto quick
+
+_require_scratch
+_require_uuid_based_fsid
+
+_fixed_by_fs_commit btrfs 72de4807ba84 \
+	"btrfs: derive f_fsid with dev_t only when temp_fsid is active"
+
+_scratch_mkfs_uuid >> $seqres.full 2>&1 || _fail "mkfs failed"
+
+_scratch_mount
+
+blkid $SCRATCH_DEV >> $seqres.full
+f_fsid=$(stat -f -c "%i" $SCRATCH_MNT)
+expected=$(_scratch_expected_fsid)
+
+echo "f_fsid=$f_fsid expected=$expected" >> $seqres.full
+
+[[ $f_fsid == "$expected" ]] || _fail "f_fsid mismatch"
+
+_scratch_unmount
+
+echo "Silence is golden"
+
+_exit 0
diff --git a/tests/generic/902.out b/tests/generic/902.out
new file mode 100644
index 000000000000..e20395365cb5
--- /dev/null
+++ b/tests/generic/902.out
@@ -0,0 +1,2 @@
+QA output created by 902
+Silence is golden

-- 
2.43.0

