Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469722;
	b=YDW5DwWuOcgKnCC3z3r+snLAI9nyKiPZCIHrQVaZusUlyh9iqP46w8WkfLjRDia1zvp2
	 XdOidwI9Blk9V2AZQwtg3NpO1N8Cyw5TmVSRqlnJYEMyoS09dCbbt9YEISOQ2dUMzgCyr
	 x94eP2JXQB+CPvraowcpfiqehQSV8AcUTBaMX313s7geiGnP5Y441Ny0mt/2lx6zWlbQF
	 SfSM4KQ+zE/wR68NFwr4S3pQjVin4Tw6k3S58bLrGEYB+kya4ILN8+mRBUe5Aa9jrQqc/
	 hyzmSYt0ht6hQMHDjD1K/boJJzXs++TZ927uRfFn67u8IZzF0LawlH3sfM0dpW6MIhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469722;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9PopkKPjUWpd9hWU72TEvI96rwqyd80AxcwB/4YImdU=;
	b=eLq5gyDL76JFDBnmhSdeLtzYASq5X+i9znuebt7o3HvtMnrwkFaNLaxfdfRCjJ7aOprp
	 uotYhxBaauNVZu+enMysRUvSf3Dz2p3GW619D3Ch/eOnpA0OLmLNPC3cDIMN3N1iHPMf2
	 EK1oTSuS/xl3ENrykdX4gp1Um8Kfetwlsql7rYfpXB72/vh/+O1h/mRd5pw3iAaiAy4Y/
	 RyMtl+5CSMaUIvI1xJM6WPd/ND/LHYMAfHQGG7ZzCOvKSmFQd45oelLstspVAz72lb1Vs
	 UuTPKP/079F69aCQF3X2Tzv3TGwnbyW6nFsJjFRSSBX9cQvW8/hz7VuUg4u0+E+mluA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdkE5B6u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B01B606A682;
	Mon, 28 Dec 2026 14:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RdkE5B6u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DB71F000E7;
	Mon, 28 Dec 2026 14:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469722;
	bh=9PopkKPjUWpd9hWU72TEvI96rwqyd80AxcwB/4YImdU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RdkE5B6uQGd+1iq0tHz7k/r0zvloU7wGFwNi32is2ceBL8GUnMnjUpjQuOCwuF71C
	 eO4JqDMm+d6n3OkdvBwKYsisOqmaMpask0EGbrUzHrNgGHu8C+8bdpfub2Q5q68LVq
	 /Rv6tK37VCzomedwIq5MJuTIkJctGJ8eCNQpN4tB9JPNtWRCTVWmpvgbscFQtDsCu/
	 40XRwQucn9ZBoFRSldGpYeDOFbK/PZeU7rBeWmriNk1QJqVS9pKhcbO05VxDTlJsJJ
	 /OTiXGGoKrEiTIp9MUzl0ksjJFWMHgOXba21pbeQU4cTkQkd7oOqx1enwzYnyvv6fJ
	 oOLT/rjH46HWg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:52 +0800
Subject: [PATCH v4 16/19] fstests: generic/744: use new helper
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
Message-Id: <20261228-f_fsid-v4-16-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1958; i=asj@kernel.org;
 h=from:subject:message-id; bh=1hS69vqdorL7z/nkcGaOlY9yejWTbDgeofmbrqjww0s=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKix5bsqWr/+mxqx0UnWjopWay0r7HZ9/OkVIR7pPy
 NyRvHlVRykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZjItKMM/8u4N1/LWuKp+mPG
 keyF++8Wv7po/dTN869GreXM6m9iGkoM/32Of6zqfKZdqeT4S6mP8eWf/pywY4d9ji6d3i5cOzH
 7IScA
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
index 1b69312ad969..1c243e322228 100644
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

