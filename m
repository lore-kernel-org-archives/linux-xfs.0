Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469710;
	b=ADcwRo2FXjv0Vrr/9agvfZXp8UlB8TKh6G2St3T6auTF2Y8IAMOFgK1A2B0JCweIovxP
	 CDxbYvIHQKg+UW/9IAHMOiEglCLB9LZi3eBLDMRpLDihHsgbvORlkOcG95wgC/Vvj4ogb
	 PUx0wrx+2VmRtd0V6yBdS1nGEbQVPBeyQSEx6SV/zgNTXs8qwXp2e3I2aHmeQUyJ8VH8X
	 PzAB0u8jDQexDOOP1ywo/a5+K3WwdRoSsLLSXMV9enhjoDF8XzBaL55FfctxUPtGQK+uG
	 z98IX7uD5QnsUB26DXTzrEeR7QWqUUSgLupioMOkTYdYrXylNmVKeTjzH+qpSa7XlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469710;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+380auO93kM3WM8KQS09M4LC1ov4SuDHE5skfi4q5GM=;
	b=OgvQMZxVG9JRnS6P687eYIVbvkAILVdTcNVqQhBeb9qJjDiIUNRi4wi41D1Wmd8xjRLV
	 n00rEdIEcYNoCUgF9YZxJ6vFCQbwElWz4fQ53mY+rxEadWCbaLfEsZ0Co4pN7Z3QW6Fz6
	 L3ugNzVsQnad2Gi3DOtewHxbzl9lPxInKSF63W4Jt7pAoC3ZUNgbNgTTyzHUkHHQfiHXP
	 AP10Rp6uV8Kmn3U0qijJWXDdcZYDH4N5nUJFW8k3hET2YbXCmaTTB0hf8k3qLVqec7nrO
	 QoysU5zAX3Mm59t+b7SKntIr0A11PvSRYcklKsQLE3sLdr94w5Ja7tZzKOS0h3flo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx47iZCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEF0606A31F;
	Mon, 28 Dec 2026 14:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx47iZCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28B5F1F000E4;
	Mon, 28 Dec 2026 14:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469709;
	bh=+380auO93kM3WM8KQS09M4LC1ov4SuDHE5skfi4q5GM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Hx47iZCEi/D/JTVDsrQvOPaaek/s2tDFJMTP2De2Bdcxkgmy6iT/G+05G9c6cGVeH
	 8LrQId58KGd90/gaJkoqKcxB/lawV2njbzJxZSxMlyQJUK+5YAPnG5hZ5mzgEWAi/k
	 LeDNLh1LBh5M2f5KieeGkabwZARXPuNfRHAAsauZuv1kbdUYdslnWGZ8UvmCOCLWTC
	 5Z1yLbAsTNngqJRrC45IijhhzXMRvd+uoOY9L8mjfZUl5w/hMO9rHuMzHw5yKs8ipC
	 ElBkihSbk0KWGfAW0r/UN2w8fZiy1tB6VxVVzI+hm8cE0kOX5aPAahGJJZqcFsnoXE
	 9UNW3ErytU5PA==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:45 +0800
Subject: [PATCH v4 09/19] fstests: add helpers to verify the expected
 f_fsid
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
Message-Id: <20261228-f_fsid-v4-9-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1540; i=asj@kernel.org;
 h=from:subject:message-id; bh=AlnviCilZag8rR4XlzPTmQIWiavWb1cYkIEoTNmsJU4=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKswmF/iw5BY+PsOQwaNjriDyXH/Vqx73PpFJznmqH
 1QlFbd3lLIwiHExyIopssz9aBz/rmdGo9X5iTdg5rAygQxh4OIUgIls0mP4nxSZJfOmMG/Sl63v
 NotyXQ46Z7Eq0PvTIi3ZB4lHI2r7WxkZOiuuBZZ9fxq/+u2HJ/wpUqesX2zp3ZTgoZuuzRmeprC
 EHQA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Add two helpers to common/rc:

_require_uuid_based_fsid() skips the test unless the filesystem derives
statfs f_fsid from the UUID alone (currently btrfs and ext4).

_scratch_expected_fsid() prints the f_fsid expected for a filesystem
created with the fixed test UUID.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/common/rc b/common/rc
index b0fb401a6afb..e1ba510e5d28 100644
--- a/common/rc
+++ b/common/rc
@@ -6134,6 +6134,37 @@ hexdump()
 	_fail "Use _hexdump(), please!"
 }
 
+# Require a filesystem whose statfs f_fsid is derived from the filesystem
+# UUID only, so that it is stable across devices and mounts.
+_require_uuid_based_fsid()
+{
+	case $FSTYP in
+	btrfs|ext4)
+		;;
+	*)
+		_notrun "Require a filesystem that derives f_fsid from the UUID only"
+		;;
+	esac
+}
+
+# Print the statfs f_fsid expected for a filesystem created with the test
+# UUID 12345678-1234-1234-1234-123456789abc.
+# Must be guarded by _require_uuid_based_fsid.
+_scratch_expected_fsid()
+{
+	case $FSTYP in
+	ext4)
+		echo "4c44000088884c44"
+		;;
+	btrfs)
+		echo "444c444c888d"
+		;;
+	*)
+		return 1
+		;;
+	esac
+}
+
 # Try to create a file with inode->i_blocks >= (length / blocksize).
 # There may be some small overhead, e.g. ext2 filesystem allocates a
 # substantial number of blocks to store block mappings. Those are accounted

-- 
2.43.0

