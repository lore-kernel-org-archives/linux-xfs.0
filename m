Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184262;
	b=nWqO5BqRDS1YCJB9ncflszR3pAgIV+nkW8V0C2rz0NbhannNzu9IbkTFuKLKbPHtPD4H
	 LT0g4050jShpVu6UzkKKW5ktvEYo/d6To6mHeSuveUn9Qw0OsGCWiQFoA/+/VXMZrsBp+
	 yg8UdQe5nodDDc2LWwF+/jW6mfTOPkarMIznHyFRyV6Ias85dspk+mkqhpfAN293u6ZPS
	 CbJVpjDzXtN2Ogv43AWheSXN8aAjNRsKzv2bJFx7+trvlcFkNkJ/92JorVZB+d18bn5bn
	 IXD9I4q13b+aybyyL/kqpBxJFYqpqDctxKSMi2JXHh5DcGAZgdwP4TQf9csnk8kjDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184262;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P0grroslUNV7R2tIugxwBLP7+YjTJRhC8vd/8zhKHMI=;
	b=g9nVm3rsk31tR0cOxZzaw2qbzwnFd5Blvkaud9c5TTlLypI3QCQHHf57HjMyOWWwGcJO
	 B0E6ZVFQ3ygqG81R9RBKTxGED/jQiUCo9Qc/CHWpsD7QbECw0xgOCkTGu4mOu3DfT/lKa
	 pQIIQrTUar5VolRDjR9iP+kaSbg15mOkIhzx8E9HYBMMmIobNrx40O/E/YCacOHxOnehT
	 TM6Vyj9G5EdU/JtZSZOxenPwoWqWt8XP0X7ygxc4/iw2sZm3aS6lmQF1ddUYtd1plZGb+
	 91CjBveHWpN/FsCo3rjFhlr+mtN0QPvjQyIidqMCOIOFir0bNEQrFS/CflP7J6SRK3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huzPjy4T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110B2606A327;
	Sun, 13 Dec 2026 17:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huzPjy4T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7C61F00936;
	Sun, 13 Dec 2026 17:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184261;
	bh=P0grroslUNV7R2tIugxwBLP7+YjTJRhC8vd/8zhKHMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=huzPjy4TK+7bQs6r7sIic6DrFKhG+QHsPSExNNfB5iz++xkVxioipvc62I/Jn3wi+
	 v9ijMgS9H2R4CCxwGuqVdHAv4cLcWtU38bJfyTtldPI0h7nKieawM4o2xvEcxVyLLg
	 dQOzuSYKGd7SetvjfeOPEC9pizDDfhciV5zZdvX/q5BnLeFofQrDWuazajcOvEVTxl
	 hqEwgvgu7ROt06mB94ui6QV4FGjlyTq7GLwcYtmD3s2B6wpbTTR+KWVOHFaXxhYt65
	 ///m7jm+4e8RKUsq0XRSf72/fGd0Ktk4g+vgjUwrHkEpRMHYER5EPjoX3q1Mm73HRF
	 DCsRTcGX0WW2g==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:12 +0530
Subject: [PATCH v3 09/20] fstests: introduce helper _scratch_mkfs_uuid()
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
Message-Id: <20261213-f_fsid-v3-9-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1367; i=asj@kernel.org;
 h=from:subject:message-id; bh=//fH6sp9lv6hK0qShG7PJe8nlIXgpOtmPjAQ5WTF+CM=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr087v6hOeDOxQivKB+WVRFy9su/iBz9Jz4r+sHLj
 8HPzM7N6ihlYRDjYpAVU2SZ+9E4/l3PjEar8xNvwMxhZQIZwsDFKQAT6TZj+M2WuUZv/TqV7xEt
 L89kTPNz5X3Esf6Oh3uXM+sUzpuub5QZ/tnO5eFPrhd8I/Azy/f/vE5mjw335s71vnSn2rrTwL2
 7iBsA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/common/rc b/common/rc
index e3c2cb72765c..77b9b1530767 100644
--- a/common/rc
+++ b/common/rc
@@ -1449,6 +1449,36 @@ _scratch_mkfs_sized()
 	_try_scratch_mkfs_sized "$@" || _notrun "_scratch_mkfs_sized failed with ($*)"
 }
 
+# mkfs filesystem with a known uuid
+# Input argument : none
+_scratch_mkfs_uuid()
+{
+	case $FSTYP in
+	f2fs|ext4)
+		if echo "$MKFS_OPTIONS" | grep -E -q "-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -U 12345678-1234-1234-1234-123456789abc"
+		;;
+	xfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -m uuid=12345678-1234-1234-1234-123456789abc"
+		;;
+	btrfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid|-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" --uuid 12345678-1234-1234-1234-123456789abc"
+		;;
+	*)
+		_notrun "can't mkfs $FSTYP with uuid"
+		;;
+	esac
+	_scratch_mkfs
+}
+
 # Emulate an N-data-disk stripe w/ various stripe units
 # _scratch_mkfs_geom <sunit bytes> <swidth multiplier> [optional blocksize]
 _scratch_mkfs_geom()

-- 
2.43.0

