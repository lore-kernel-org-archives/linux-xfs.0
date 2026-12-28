Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469693;
	b=jdyL7/CKnJoBs2pQArUo0Rqp7zfPfIDX3aJ/VNqkvVj3tTuYL1OrqcStDS4HKHc24XBM
	 TlB1n5VXeMkxYiZapv4SjxudY2ppYncHVNlmNYaBpuEDIXi1xNpCePRgibQs3AaldGUWk
	 jdb+QLN69ijDpelr7VoWXm5gd6AtznNAPI9uyIc0wJRzDCU//ucgTaH1ix/27D1aSo3D1
	 NCzfX1poaTfLkSW96FqpfUQmZlfHVxgFjX6JsRe/c2IV2Ij3gjpqc/lHWlAxHk8NajwL7
	 6AdsDkWhxYX6y0faVOtqNg60ux56EAPZArDRptAkEDLR95CVHVDkEeRDTPZM/2+7lHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469693;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=abSubY5j70mnW6XoUqATVLMv21HMRecnGOXwi5NNzTY=;
	b=ipWheG0KBfEse+Ts8cHgkbO/byfVq2wJi2kQw5MpllAs9vWrwKArE7dmuFSP6tVvxDNV
	 yywqlFqBvKY6COZZENIWFsUHdOQjVkBSDW4gP98nByaPSzMbLncX2ysQvMX/rSRN+aFR2
	 z42kX/IuGlVhU6bb5iMx3aKSOFP02s5e79DorNsecFMGnPbXlm0XVSsAqeZNtLGjPG7T8
	 RfVd/qNb9+/eo9q+tD2m0i7FZR0oMuwMZ5rb7cVbPF3rXep6JhBOrRs+VW25ZIO01TQaR
	 bQxoCQtKdreYwfbQzpMDP50ypd+CQNqjGNibDQuREA/dwD4ruMr7SDdslt9mPdpZKMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdSo9I8d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B14B606A68E;
	Mon, 28 Dec 2026 14:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdSo9I8d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86B3F1F000E8;
	Mon, 28 Dec 2026 14:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469692;
	bh=abSubY5j70mnW6XoUqATVLMv21HMRecnGOXwi5NNzTY=;
	h=From:Subject:Date:To:Cc;
	b=DdSo9I8dsP+1Rp2rVs5aKU2ggI0wawJXvHrZGPy5IRsM5faUHD7npeD1KGlyQdf6w
	 SnUlLQEGphCETWAGZNaoRfsuscK4fMs2ioqZxxhXaZ06Ki6di5EjvSNGbZw9cxUUpB
	 pNOMTkgtI/R9aVZRSkdbyUNOEl0ubt+wmLTguKdOR9j9J96QTysl86WmRAN6UWrKnc
	 f6KVm6jBhzgTgVfz66KvCqp7n2eCc0gNz8DTdOUNcs2CVGbGqpDMgtWcpRL8Um5WLg
	 he47zDN1fhDNe+3xRtnk2cp/5PZFxHKc1dR1a14UbcXjmnU6Lxi6Kn6K24LTQgLE5E
	 5sSlgU4yrtlJw==
From: Anand Jain <asj@kernel.org>
Subject: [PATCH v4 00/19] fstests: tests for cloned filesystem validation
 and f_fsid
Date: Mon, 28 Dec 2026 22:54:36 +0800
Message-Id: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIACx4MmsC/2WMQQrCMBBFr1JmbSQzSau48h4ikrYzbVBaSSQop
 Xc37UIRl+/z35sgcvAc4VBMEDj56Mchg90U0PRu6Fj5NjOQpgrRaCUXib5Vtq6c7DQ6FIJ8vgc
 W/1xDp3Pm3sfHGF5rN9Gy/iUSKa0aRGnRley4Pl45DHzbjqGDpZHM1yM0H89kr6S9ENpaSvvrz
 fP8BowoqmfVAAAA
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3522; i=asj@kernel.org;
 h=from:subject:message-id; bh=Ul6pkwIdT1LRqgNF03uFddKce2u5EYjOvQP7w28j0ZQ=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKvQ2JNi8Y/s8T+mxxoMrD7JOxMwOaX9dwcaWwLTw6
 6opLFvTO0pZGMS4GGTFFFnmfjSOf9czo9Hq/MQbMHNYmUCGMHBxCsBEin4yMvx/XbxTsuHoi2KW
 HNOsj9NPvJkUKqhXbSqo+VRU5XB/xTWGv7I+LatP/jutcHmGKlP3042vfvsvksh+1fucV9IxNX9
 LMAMA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

This series adds tests validating cloned filesystem behavior and f_fsid
handling across filesystems and VFS/notification/security interfaces.

Changes in v4:
- Patch 5 ("fstests: add _require_fanotify_fid"):
	- Unify remaining "fanotify" naming, comments, and error message to
	  "fanotify FID" (rename check_fanotify_support() to
	  check_fanotify_fid_support() in src/feature.c, update comment and
	  _fail message in common/rc).
- Drop v3 patch 7 ("fstests: add SEMANAGE_PROG") since it is no longer used.
- Patch 7 (v3 patch 8, "fstests: verify fanotify isolation on cloned filesystems"):
	- Drop _require_command "$SEMANAGE_PROG" and stop modifying global
	  SELinux state; _notrun when SELinux is enforcing instead.
	- Launch fsnotifywait directly via stdbuf so $! tracks the real PID
	  instead of a subshell PID, and silence wait stderr in _cleanup().
	- Add wait_for_watcher() to poll for "Watches established." instead of
	  relying on sleep 2 and kill -0.
	- Remove $TEST_DIR/$seq in _cleanup(). 
	- Mark tests/generic/901 executable (0755).
- Patch 19 (v3 patch 20, "fstests: verify f_fsid for cloned filesystems"):
	- Add Reviewed-by from Zorro Lang.

v3: https://lore.kernel.org/r/20261213-f_fsid-v3-0-528f214bf54b@kernel.org
v2: https://lore.kernel.org/fstests/20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org
v1: https://lore.kernel.org/fstests/awSPgGGZv7u6_SGM@zlang-mailbox/T/#t

Signed-off-by: Anand Jain <asj@kernel.org>
---
Anand Jain (19):
      fstests: introduce _require_clone_mount() helper
      fstests: introduce _create_cloned_loop_devs() helper
      fstests: add _clone_mount_options() helper
      fstests: add FSNOTIFYWAIT_PROG
      fstests: add _require_fanotify_fid
      fstests: add _require_unique_f_fsid() helper
      fstests: verify fanotify isolation on cloned filesystems
      fstests: introduce helper _scratch_mkfs_uuid()
      fstests: add helpers to verify the expected f_fsid
      fstests: verify statfs f_fsid is derived from the filesystem UUID
      fstests: verify libblkid resolution of duplicate UUIDs
      fstests: verify exportfs file handles on cloned filesystems
      fstests: introduce _require_metadata_uuid() helper
      fstests: add _change_metadata_uuid helper
      fstests: test UUID consistency for clones with metadata_uuid
      fstests: generic/744: use new helper _require_clone_mount()
      fstests: generic/744: migrate to _create_cloned_loop_devs()
      fstests: _create_loop_device_like_bdev() remove unused variable
      fstests: verify f_fsid for cloned filesystems

 common/config         |   1 +
 common/rc             | 248 +++++++++++++++++++++++++++++++++++++++++++++++---
 src/Makefile          |   1 +
 src/feature.c         |  46 +++++++++-
 tests/generic/744     |  72 ++++++---------
 tests/generic/901     | 143 +++++++++++++++++++++++++++++
 tests/generic/901.out |   7 ++
 tests/generic/902     |  38 ++++++++
 tests/generic/902.out |   2 +
 tests/generic/903     |  71 +++++++++++++++
 tests/generic/903.out |   6 ++
 tests/generic/905     |  79 ++++++++++++++++
 tests/generic/905.out |   2 +
 tests/generic/906     |  74 +++++++++++++++
 tests/generic/906.out |   6 ++
 tests/generic/908     | 103 +++++++++++++++++++++
 tests/generic/908.out |   2 +
 17 files changed, 839 insertions(+), 62 deletions(-)
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261130-f_fsid-4b6af701a1f2

Best regards,
-- 
Anand Jain <asj@kernel.org>

