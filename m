Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184245;
	b=O/LKHJB9vrG1/rahJsNTkM2miYHfaRFy5veUDuIMsviDuKhYTAyl9S8yg3w6UXlDlmk3
	 r8UoyfuoAV0lHwzMYXfC7b5msuqgMMyB1/8V9iuGULIqx7A5F2NqhNVuNtooY6s3s0VwY
	 fTl+ED6+FuKagpjhprDizZEO7He4gNOKXeq1NXay1zHKm58e3kJynEUBm7RHYAzfHlmYG
	 PYwvBaOiV1Tw5ZqRN3VoeXFXkHQTAthyywqN2VcNHLBs+cm9M8c5AL9hu/ILrA+cVU82I
	 3L/IUTJjsF+XK77KZB6ki84vZ3a5GZKSJNksqrUiZJULUprQvTBteGObVApBmuEQ6AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184245;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l+kCEyRLW54b7yjz9OUW7WCfkWrh+vB8ROpbCjevgWk=;
	b=yERBtVoJUZQ+VNY9CWjdx2SoBLH7N4po6XxZEj4dXTqqENbvqr8kDKtCGOj8fpaVBSR5
	 h+AnacV2lxdEBCk7YXd7p+WxEN4gCGI9PJM7RReNMDze+bcGDmctzeacX2S83LaIv5tXg
	 CGZP9MihsQmV/UfIpPcymawPmqb+ZsjK3QnrgvFD5GWT/1wDKdtDo4APNverb5/XQcAp6
	 BIQWxy4LLUTvcHgbrUFg/uWbuGR58PiJRDFLz5zNOhQlGQ8XdhLyITf1n4uzltBIGeEdM
	 BjdeS9Wh1HoaZWlx6yK4FGT9e0QNRl1uJa9PB2JIgWqFjxVuBkUgaJRnfzxFGwAyEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrC2q1Oc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C0E606A336;
	Sun, 13 Dec 2026 17:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrC2q1Oc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BA521F01562;
	Sun, 13 Dec 2026 17:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184245;
	bh=l+kCEyRLW54b7yjz9OUW7WCfkWrh+vB8ROpbCjevgWk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UrC2q1OczA7H3EpL2AA0x/rJSNwS/d9PxIx7V2KQcV6GUCeV1aaNR+ScpbElox0FL
	 vsyDBAC0Ap3/wNucqUtdxTXssbZZgWAEVIedojBw9DlHg/UaEzfU6PRLLGlVmRypHq
	 ppSof7oHwqUxTLHejXvSnLCTaGRUnfHStbAU+IOnuSJl0kd2CVrDUfkpUUWLd/G1yg
	 oX+MsSMKUT6y+J34pO4RvlG8vYNKek61tWzZu1JwPfclU4PDBmulYoOxZXmrfeOtyO
	 Vs6vCIj2lMxssmlNn5udClekPU3osOMiJsFlsy2VqYSkundWvsuJ//EzQJIadrZemC
	 Hnh8oGp6gQDkg==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:05 +0530
Subject: [PATCH v3 02/20] fstests: introduce _create_cloned_loop_devs()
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
Message-Id: <20261213-f_fsid-v3-2-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3011; i=asj@kernel.org;
 h=from:subject:message-id; bh=GLB7IF9D58dELsLoeIL5L3Iq1+qrnCtPOjcFYFAr0uo=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj0ryM9sDdVp3lc85fhXU9ZTW50VFtz3MVwS7/hCh
 v9/cHloRykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZiIvRojw4JQ+bqoLI9LFd0n
 HF7s3/tR+XDf1M/HXP+9dmea9lx3VSsjw4MMUSfVqPwF/Kd6In+zB3K9y9l0/520SsyjyQu3/A7
 ZwwcA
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

