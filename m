Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184240;
	b=nQgGdMMorFJ0qqIRIfpvVQL0FA/yjxaEtqdNfc9CkTzMt5sT6laKvCJdLhg0uKYqgxoI
	 uTI6z2g1ySxIPntj8GOcB1w82HH+c8JNkIPA8l/gwinCdInXdqZSVxLceEDoIYru8Ldww
	 67KRl9YV5TooywPdcWOUMppFrIXzmEubvgisafEDgpmRAh7CGma2kJv0c7atqbOA9AjGE
	 1l7DHxcfEVXtgixGl3Le8A9uP6k08lVyiIJX5PA370DVYwGBRmsVYxznqS7qjCHwebfqP
	 4UUYRqrowBLadDCPZENwNHjzYpI3wbcvC5+6sJuXtb33DbIDX18TmWUDEJXu3qcVNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184240;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EmB7/5ClHqgjjhnzytUf3f/JpCClJc3FFQ+MlUR3/Ts=;
	b=US3AAVDod+cibsikyAFOqYsqpfLRfiGUlto9frUqPnQRx+ZuXqE6z4HF3pJtY7UAhYsw
	 j2ulnAlVX1QIwV9U7JHUgtMfdg9pUOFsGQjQxvoTvpNKqrmvuT5M2fyXcW/6wqViTEJKT
	 G/nRp7/KdIomf2Tiq+HJ8sVRptVJmb/HGrwjLjPYv6sIm2I7cKlQBCHdd87xq9e9F7FE2
	 GQu77Z6IzBssIeSwzzm7L6KREXewczJkQQiahikjCWD9fCUitF8CTiAptbWVqfjPWKqCs
	 cHPF/QbgtTlREHmveVNrPFvU28EOcSepAqLDSeKi4sj9RmFlsalxpUPa0bEdRFZpwDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaOG+IaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF43B606A32F;
	Sun, 13 Dec 2026 17:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaOG+IaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EDC61F0156C;
	Sun, 13 Dec 2026 17:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184240;
	bh=EmB7/5ClHqgjjhnzytUf3f/JpCClJc3FFQ+MlUR3/Ts=;
	h=From:Subject:Date:To:Cc;
	b=BaOG+IaVsTG0sY0ST8nqPNjYLjcZTZeG/fpixPiQ1r1jZJvTutmwUAKeAOks1hamQ
	 wz82gRJY1dhbr7nKxuhZ8R6XbUMJjON+WusJKa4FWap2njiXB7MPmkKOZNjBukVoDo
	 MywT+NT6OUGeFLcELifGGDX8Emi/aapG7j5esK4hiGD4uf8ZkP96oyh2y94Gy4Mt1V
	 zXzcnopRf7maknTSyeevTidGiKljKgRw8qzdv7p6TnsGIkvItnvX6kEGjjscsRBVv8
	 Y7CRtyfPBWduFifi/nivev/wj3brVo/ELac91HaF1S9O+oEdl0FkFxdHgJNuT00cGt
	 ik7MCb5QmXEdQ==
From: Anand Jain <asj@kernel.org>
Subject: [PATCH v3 00/20] fstests: tests for cloned filesystem validation
 and f_fsid
Date: Sun, 13 Dec 2026 23:20:03 +0530
Message-Id: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAMzaHmsC/2XMQQrCMBCF4auUWRvJpFrBlfeQImkz0w5KKhMJS
 sndjd26/B+Pb4VEKpTg3KyglCXJEmu0uwbG2ceJjITa4KzrEFtr+MZJgjkMneeTRY/soJ6fSiz
 vDbr2tWdJr0U/m5vdb/0jsjPWjIgc0B/J03C5k0Z67BedoC+lfAEGeb66nQAAAA==
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3336; i=asj@kernel.org;
 h=from:subject:message-id; bh=mKOeJ5dDwmfeym4K0m2kSsvjVnB7clgoDSs1iujuDI4=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj3dK53Q7mj34kK2w4s77jaawX+ePlAv4QtPZXtv9
 zLJRsWzo5SFQYyLQVZMkWXuR+P4dz0zGq3OT7wBM4eVCWQIAxenAExk7zSG/ymT3929lnhM/nuy
 7+YpU3+XT3HOMZDe9er3H95z19TUhOMZ/ukfuHhm3qXcE80WYkeXe6pOWKmV0PLGpW6BzTpjq8Z
 nt5kB
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

This series adds tests validating cloned filesystem behavior and f_fsid
handling across filesystems and VFS/notification/security interfaces.

Changes in v3:
- Patch 5 ("fstests: add _require_fanotify_fid"):
	- Rename _require_fanotify() to _require_fanotify_fid() and change the
	  _notrun message to "fanotify FID not supported".
	- Check fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY) in
	  src/feature.c and treat both ENOSYS and EINVAL (kernels < 5.1) as
	  unsupported.
- Patch 8 ("fstests: verify fanotify isolation on cloned filesystems"):
	- Use _require_fanotify_fid instead of _require_fanotify in generic/901.
- Patch 20 ("fstests: verify f_fsid for cloned filesystems"):
	- Use _unmount and clean up $TEST_DIR/$seq in _cleanup() in generic/908.
	- Fix swapped $mnt1/$mnt2 variables when reading fsid_mnt1/fsid_mnt2.
	- Fix btrfs f_fsid check after reverse-order remount and separate ext4
	  (UUID-only f_fsid) validation from xfs/f2fs.
- Add Reviewed-by tags from Zorro on patches 2, 4, 12, and 16.

v2: https://lore.kernel.org/fstests/20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org
v1: https://lore.kernel.org/fstests/awSPgGGZv7u6_SGM@zlang-mailbox/T/#t

Signed-off-by: Anand Jain <asj@kernel.org>
---
Anand Jain (20):
      fstests: introduce _require_clone_mount() helper
      fstests: introduce _create_cloned_loop_devs() helper
      fstests: add _clone_mount_options() helper
      fstests: add FSNOTIFYWAIT_PROG
      fstests: add _require_fanotify_fid
      fstests: add _require_unique_f_fsid() helper
      fstests: add SEMANAGE_PROG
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

 common/config         |   2 +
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
 17 files changed, 840 insertions(+), 62 deletions(-)
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261130-f_fsid-4b6af701a1f2

Best regards,
-- 
Anand Jain <asj@kernel.org>

