Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469711;
	b=npah9lwEypDRHN6tCtLefmfvo+jVatEUi+3R8AdfrMqbx2k9/t8haF8aJ32KREwhQc1+
	 Xiz0paXakkQbt3soILTUTuOOJpV8PAOMBkMhto6a3FDW/x8Z0xkXT3fdAwRyH/NR1yCZ5
	 7dr+v3pqb48ymxgsQ6Aif0qqDUfeUwktyULPRTR/JZF8fna5YVk71wGx2IHuv5lMh8SUg
	 /wSs+q9sy7UH4+qxBb8k7kcPM7h7DNxeoIFk0VbDMYlYRO+F2y96wDZNk3BIjKtuI57n+
	 F5wv5whdgOaTgSUKQ2wuwpBq0gfttbk0unU+MF2TIbPaoYeCnAyC0SeZ+GEpcXMHQ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469711;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=;
	b=V1wQtvGkoye6iL7AJlZXwqTjK1btrgifGyCf/XGJL2so+wP364qFNOQL5AcvLs2zw27G
	 Mw9qUzbOszJEsoJPvkRSu1E45qay/cc/0PHqyvnuEsbgTHYGw283wXrRWD1TJTwlcwb4U
	 PuEreYUizvzZLpjH8AsMdZEfiJP23EuRx/3DPZfHVXPNhDJ6tICvHByIId8Rs5KNLtwUF
	 +NAzMMaUkptqTFaUYKeM5UIT0+q7JotcZcZdIneY3YzU1Y25MtwT5Nd2CWTNIoyql0WaS
	 BDHz32gWl01Rk7KmNBaDYd4SAxb1aFLDBxnCUETAcj2OkZitEaCa4/HomXlMscyiv9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKufe061;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3D6606A699;
	Mon, 28 Dec 2026 14:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKufe061
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031381F000E7;
	Mon, 28 Dec 2026 14:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469711;
	bh=/LDhiLd38xsZJ7uJorV0dZuUslkQYaTgUOfYs6UMpl0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cKufe061VD9+BllLs73hTwZ1cGlvWQWe7F/4nRgM2kLuQSGMfZ05ISD65yyjxj6sw
	 gQmbUDTEDosKK8Tu5EYBHDpkXtAQHjMHI1gicL4BDdDLFVYBzT1xa+hm91ikSXVAR7
	 U8gqzqnRj4pqz1YNC5AjuakjD90apTfmQNpOlXBEk9c55NVrgVaCr++8WOJ4Z19+NH
	 J1rMzSbfqb4Wqq+JFqwUqOni6sPfn+/Fr6wAuKnW9/DZ+VUu1CwbaF7ezJ7YglCOX9
	 uYLwN2eetmYzq3mX5LVKREkbLYfCImER+5f4nT4+KesXZVgNGFmQOSpiL7Y5F9dtak
	 iJTOmRfEa+Yxg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:46 +0800
Subject: [PATCH v4 10/19] fstests: verify statfs f_fsid is derived from the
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
Message-Id: <20261228-f_fsid-v4-10-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2030; i=asj@kernel.org;
 h=from:subject:message-id; bh=Qq2ePhu+kSUlv9YFHldZTWLeCulqNpgOhbqa53l3F98=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKswPXHhzLXlL5+WMfRI8p6OW8rvl5V2aF+sgzBG9+
 ZNK1rn4jlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRuT4M/6x/rrjUW/pAmOX2
 g/amDw2yUS/q7xrP0fnkm5Yec+dPxxKG/6mORvnZS/I3C17o7b9qyMFus/nHoWy9he6FAhMNM5p
 WMgEA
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

