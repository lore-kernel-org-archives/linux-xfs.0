Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184281;
	b=V3tP25bpvILDW4PoyqBqecrsAf/T2E0z9qh/h/deG33s60XBTZarz7754RrKjSAiMpRe
	 Q2b4rAEidgvAzyjE2w5iZXw5aud8iVzMJOyybTm3zUB6BwG6qAzDxAk/wYgPau05IZAFI
	 Blt9yg9TZoUSt1CiK2tE2ChvD9wVJHLGWL2gwIKyKCIJz6RviJ6mnH6yDawv3iNlcAyCU
	 3nVszYe/SitblqNReHVmhubtEfXxosjbbwCkyZxiJ1ukz++XVIjAgOEpnfBh3J8/V587z
	 H4qn5IeKb9RKbArguYm86tMM/iEVcTiM88YnsHqbAd8EzrYDkQvd6YZveA8ATz31FvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184281;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LvIiLxBNlqsdGpsvupPWeTiC51cXpMCiwJz7SHrxCdI=;
	b=DU9gW1c00BJqaiJVwS96V7shm7hMgz4K7xhRcqL0gUBc2wGFL3wM77SgExdV5K5t+BFC
	 K+pymAOmDEe0SN6E6zxegDmAZxmweva/IGfS5UDAtGFFIZfqitBIGQOrE2meStw1dE8vZ
	 nurMUk1HHs2n3Kw42mx6obf5ErJ2CuSB4ue51M181TCto1V+jPDsrC8qvDx9UXtbj/vJ8
	 buNbhs/mMYNVIjiJJMIlP9vGTOi2/8IoVe1v67OEquh6rUl/hnm8/cxACbLeDzurB603Q
	 usuJUNFfTSLSF0LqTYnsOVsNUZtcxjzsRf9y8GdNDWfLbsez7m3VCljokhs1e1NZTXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAQkqKRq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C926E606A329;
	Sun, 13 Dec 2026 17:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAQkqKRq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8918A1F01571;
	Sun, 13 Dec 2026 17:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184281;
	bh=LvIiLxBNlqsdGpsvupPWeTiC51cXpMCiwJz7SHrxCdI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cAQkqKRqN4sabbt7QZU+ouOxqxCK2mHiXMxtt1+BV9qMmeaIehZ5lK0Ky2VMT5+GJ
	 N+Ei97wRG8L/WS63DLMpd1J8358a7umCUsw3c5DAx6FxSX6wqgkvOZkVFXZLPLVmtf
	 8dcyZjbaQ0QKJm3vhV++KQv8xJrJw7aoyiPxB6erx9+YgcF5Sf6lS6CLIsUSCNticl
	 U134x1fIqLTmB/o+3XvFXHLOY4GJID4gFEP9+HMfrVdtJOb8skAjlIaqS3JFCTfihI
	 BpeadhjRsGn4MwEKW8+4e6/vHGAnpzxA2tPf6pC1ysMls5DymXiGXjBLbYLkn0V9Kg
	 +GY4ahYUtwFtA==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:20 +0530
Subject: [PATCH v3 17/20] fstests: generic/744: use new helper
 _require_clone_mount()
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
Message-Id: <20261213-f_fsid-v3-17-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1958; i=asj@kernel.org;
 h=from:subject:message-id; bh=0kG1dVzENanKOA7hf+UNE5Dzn3MtDqY7HvLlzfKu/xo=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr05V8g5WdYm4H7QoVvM3cu4xAq2TZjwh9V07cPTP
 w5JOgbxdpSyMIhxMciKKbLM/Wgc/65nRqPV+Yk3YOawMoEMYeDiFICJML9l+O/b97F0sVmLVepx
 l5LtUt0vjaMfzKgWfmIa9eFMNKuuahUjw/b7bte4r3nvCGYs+DuNp55l37/NymvOJDNEnmpqmJM
 UywkA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Replace _require_duplicate_fsid() with the newly introduced
_require_clone_mount() helper to verify kernel support for mounting
cloned block devices with duplicate UUIDs.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc         | 14 --------------
 tests/generic/744 |  8 ++++----
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/common/rc b/common/rc
index 85dc8933dd54..93c61ebfa0cf 100644
--- a/common/rc
+++ b/common/rc
@@ -6304,20 +6304,6 @@ _random_file() {
 	echo "$basedir/$(ls -U $basedir | shuf -n 1)"
 }
 
-_require_duplicate_fsid()
-{
-	case "$FSTYP" in
-	"btrfs")
-		_require_fs_sysfs_feature_attr temp_fsid
-		;;
-	"ext4")
-		;;
-	*)
-		_notrun "$FSTYP does not support duplicate fsid"
-		;;
-	esac
-}
-
 # Can we find a program in the $PATH?
 _have_program() {
 	command -v "$1" &>/dev/null
diff --git a/tests/generic/744 b/tests/generic/744
index cda10e0f66ba..330d86ce826a 100755
--- a/tests/generic/744
+++ b/tests/generic/744
@@ -25,8 +25,7 @@ _cleanup()
 . ./common/filter
 . ./common/reflink
 
-# Modify as appropriate.
-_require_duplicate_fsid
+_require_clone_mount
 _require_test
 _require_block_device $TEST_DEV
 _require_test_reflink
@@ -66,11 +65,12 @@ loop_dev2=$(_create_loop_device "$loop_file2")
 clone_filesystem ${loop_dev1} ${loop_dev2}
 
 # Mounting original device
-_mount $loop_dev1 $mnt1
+_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev1 $mnt1
 $XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $mnt1/foo | _filter_xfs_io
 
 # Mounting cloned device
-_mount $loop_dev2 $mnt2 || _fail "mount of cloned device failed"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev2 $mnt2 \
+					|| _fail "mount of cloned device failed"
 
 # cp reflink across two different filesystems must fail
 _cp_reflink $mnt1/foo $mnt2/bar 2>&1 | _filter_test_dir

-- 
2.43.0

