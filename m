Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469696;
	b=mTnF7mGB6xIyfi1Q8++m/eHuyozQpnym4GJlV5+HkVtQqF0LRd4D5aARehAHB4iRis5L
	 r1ArO4o1ooV6ol8W37m2nzMRfER4DsSHezbJ+8XK6l2GxUT33ORVjV5YqBPlYIQCxYpb9
	 oCKf2RRBvZQqPdpe5dDv+FLwON03zkDnvQZzbNLMNTVLYj3PBm2RA6U0EzBSHYhRDbWdh
	 IvwGmst3h5INsnx6FfEUYh07r+956fqJdxPqXXQxtetv7myMm7YctKhyOyNEGIKw2OTNg
	 Q8vVmh1RlBnXQZD7UdZDpEz/BBiXze7uqPVhDaHAWrTE1EptnO8myTbgOKz6eMir5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469696;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l+kCEyRLW54b7yjz9OUW7WCfkWrh+vB8ROpbCjevgWk=;
	b=JfeUUfGoAPlS5hTcaokzzMh+O1XjYVxPkQI8jVL1j0ehgx4/L2JrivWFMfU00fTLui4A
	 t4c6QjG3uir9dgyQjBE343FccW92+FYN+qYnasxGDIMLpUirdeBpb2JaB0mDKYup3v3DZ
	 WLxr1XZY+rTa01yQZEzi1xcLTvaqmx99WgwYf4zcqaxcHT2R2dtek9z1smWFXcg+oYY1z
	 mxF73sGJkgUiZV7CgAaAv+soDLu2GOnXrmC7lvpaEddRpA/6rl09GRighmBihwMvLPe9H
	 yZYog9hQGlqOTFV0oEKyITc7xbi2Z2d3fhujOFiY0Ni0b/DQu3gbytdGYQctnF2qRfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiqwcAzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8064606A684;
	Mon, 28 Dec 2026 14:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiqwcAzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD071F000DA;
	Mon, 28 Dec 2026 14:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469696;
	bh=l+kCEyRLW54b7yjz9OUW7WCfkWrh+vB8ROpbCjevgWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YiqwcAzTP2RfYrELtaLdoQn+KlBfNauA10ydl5RW+rVcHid7f9qS0oIoLu+jNXJJ4
	 u2rVBSQYVaXOF1SNMhMuPgwLnF9iFtUYSJn4lPlabBdFvgKEYY7FRAT1B8CelvXU2g
	 CGBkCYsMg8Cm6CP7OdEQPx5DZ1faHW+od6AbwhTgQupBomilc0El0+9P6BvGs+eXlZ
	 U4BziQdVF4x2AqP1sxQOTF4DuRAu4ntc0B9Zy9ATsxlDC/bKMtEbJHt+kpsOXCkLVN
	 aCpK/5LhMmuZEUwIVyrBh5SVMNhdibg8CuXAc31di8H377JblriMvhKLHJz7e6JR7M
	 KgVGgaTr7thAw==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:38 +0800
Subject: [PATCH v4 02/19] fstests: introduce _create_cloned_loop_devs()
 helper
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
Message-Id: <20261228-f_fsid-v4-2-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3011; i=asj@kernel.org;
 h=from:subject:message-id; bh=GLB7IF9D58dELsLoeIL5L3Iq1+qrnCtPOjcFYFAr0uo=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkxu7O3YxBhy4TDPufbVWz+oSx+ds8Z9ruxutlu/W
 SOvfCwX6yhlYRDjYpAVU2SZ+9E4/l3PjEar8xNvwMxhZQIZwsDFKQATsTnB8N+NrcZe9Ctnwr03
 9zyXz7p0jd1/+7ITWVsviYUq5DM9Zsph+Gcb27zP5+GsN1bsnq3zgp+1XCvKmjdn4b0XC6s1Y4U
 ZSpkB
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Introduce _create_cloned_loop_devs() and _destroy_cloned_loop_devs to mkfs an
image file and clone it to another image file, and attach a loop device to
them. And its destroy part.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 66 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/common/rc b/common/rc
index e6d2acf84dc6..02d9a3562c3d 100644
--- a/common/rc
+++ b/common/rc
@@ -1534,6 +1534,72 @@ _scratch_resvblks()
 	esac
 }
 
+# Create a small loop image, run an optional tuning function ($2) on it,
+# clone it, and attach both to loop devices, returned in ($1).
+# Args:
+#   $1: Nameref to return the array of allocated loop devices [base, clone].
+#   $2: Optional callback function to tune the base filesystem before cloning.
+_create_cloned_loop_devs()
+{
+	local -n _ret=$1
+	local pre_clone_tune_func="$2"
+	local img_file="$TEST_DIR/${seq}/orig.img"
+	local img_file_clone="$TEST_DIR/${seq}/clone.img"
+	local size=$(_small_fs_size_mb 128) # Smallest possible
+	local temp_dev
+	local loop_devs=()
+
+	# All current callers mount the original and the clone simultaneously.
+	_require_clone_mount
+
+	# Since we copy the block device image, we keep its size small.
+	_require_fs_space $TEST_DIR $((size * 1024 * 2))
+
+	_create_file_sized $((size * 1024 * 1024)) $img_file ||
+				_fail "Failed: Create $img_file $size"
+
+	temp_dev="$(_create_loop_device_like_bdev $img_file ${TEST_DEV})"
+	_mkfs_dev "${temp_dev}"
+
+	# Only execute if the function argument is not empty
+	if [ -n "$pre_clone_tune_func" ]; then
+		$pre_clone_tune_func "${temp_dev}"
+	fi
+
+	# We are about to copy the loop device's backing file
+	# Flush loop device's buffer cache
+	blockdev --flushbufs "${temp_dev}"
+	# Sync system's dirty pages including backing file's
+	sync
+	_destroy_loop_device "${temp_dev}"
+
+	cp $img_file $img_file_clone || _fail "Failed to copy cloned image"
+
+	loop_devs=("$(_create_loop_device_like_bdev $img_file ${TEST_DEV})")
+	loop_devs+=("$(_create_loop_device_like_bdev $img_file_clone ${TEST_DEV})")
+
+	# Help debug
+	losetup --list "${loop_devs[0]}" >> $seqres.full
+	losetup --list "${loop_devs[1]}" >> $seqres.full
+
+	_ret=("${loop_devs[@]}")
+}
+
+# Teardown loop devices and delete their underlying backing image files.
+# Accepts a list of loop device paths (e.g., /dev/loop0 /dev/loop1).
+_destroy_cloned_loop_devs()
+{
+	for d in "$@"; do
+		# Retrieve the path of the backing file
+		local f=$(losetup --noheadings --output BACK-FILE $d)
+
+		# Detach the loop device from the backing file
+		_destroy_loop_device "$d"
+
+		# Clean up the backing disk image file
+		[ -n "$f" ] && rm -f "$f"
+	done
+}
 
 # Repair scratch filesystem.  Returns 0 if the FS is good to go (either no
 # errors found or errors were fixed) and nonzero otherwise; also spits out

-- 
2.43.0

