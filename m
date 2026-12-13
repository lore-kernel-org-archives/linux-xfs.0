Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184264;
	b=FN810LQAP4VFIVUcE72z54594v59lqAWIMk8fi7oTzQWRqcVnvP5AoFMnDZ/WK+I4//x
	 vut0w2Ikfbdoz4PwpzjdAa7ooJ+QUIpofc6UYjTTRIaVi5NkTh620lh/PqJJ96/DdYbYF
	 A/PMfOXrxSJlo5rjVe1HdvCHTAB2qJcliKzVbrEJmO+4nYeMejYq0iFN/21Q0tfIt/3u9
	 AN5IkUGtUt4MuUp6I+opoyrPmK/DTUdTPQP3NFTamrYqfSBPQKnWCJkSK3c4zmFDMmNuS
	 NaJdVS5ud+e7Sywg31BIp6GspKvpDfWob58CxVAV5gCtrZSh9b0dav/5OniwAsIPbZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184264;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U0Mc18Ksg94vwIwcyHe0KybBQBC6Ia+9doCdH8bIe+U=;
	b=ubRrCqGvJ+kg7eCXursA0K4gMXgYDm9Wp6eNJvvIPOKKBuB+RE5bdsMCwD4WQKpLvFci
	 9/mDY6lb2p61m5GDkdzgiDH7CetvctkOPPqnpKQTGQIJzd1rpyMF97K4GuT+hNacib+jx
	 Ac6LhU5R0wWn2l8ZuIAyu/PAXIeGE1ylnM/woBvn4/V15e6+mAOy3VHpdC3OL6JoS/pX5
	 uMNXfbk96P/iYozCdTzEISQxAhxSh9g9Z9/CwfX6We75O078vwmtvaQ/fDR8u4m7pAhsl
	 +lfEzIn0sqCANMf0Nry80qjHN/G3uflBmfLkccRz2eQOmpnWjPLfoXeMtM4mPlzOO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iC1LF1u8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85158606A31D;
	Sun, 13 Dec 2026 17:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iC1LF1u8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F981F0156F;
	Sun, 13 Dec 2026 17:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184264;
	bh=U0Mc18Ksg94vwIwcyHe0KybBQBC6Ia+9doCdH8bIe+U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iC1LF1u8fJn7B6EXpKeFmZwwkNeca/K4IBhs4T7Nnnv5xRA+iSMQTLgWlTK1ov93s
	 R5iq5wllvw0V/xam7mT+IyLif+7lZY/5yLlTgLzirK9oyLyAXgaC/ncBY5XlSRAcgA
	 FOrgXe9KQ+5CCtT0KBtAx6guhDArkJQD5GlCqvMnWhl9khNIWf6dz3h7voKsouePOU
	 2d2HDIMJcbUss8sgjiZ7z7TqIaeuAsjPKX8sLrTa08cQXHPqJ2kAm4CRQefxLE3BR/
	 Wiek64FOhCw0j6/dtcT5KMK7Mw1YY+w8pcbaz0I0pnljsE3idnSUg9dp3IJMxArSGi
	 sCHxRSbSevY+Q==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:13 +0530
Subject: [PATCH v3 10/20] fstests: add helpers to verify the expected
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
Message-Id: <20261213-f_fsid-v3-10-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1540; i=asj@kernel.org;
 h=from:subject:message-id; bh=w61Gwq7xB3EalVUM3AEZNg9cJHnt3TNuDnrIompmOA4=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr28Lapw5GCiZ/Cv3ctm9vanXJlx9BKb0YurLzI+d
 x5NO18V1FHKwiDGxSArpsgy96Nx/LueGY1W5yfegJnDygQyhIGLUwAmcmguw3/vdadMDJvuinZf
 OaE7JXLe3OU+crO/Ffw8eWj2q1/bD75yYmQ4u+tf7I3Pt7UVZt46/Ijvq+M+3YxHDZq7TIKE519
 MunadBQA=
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
index 77b9b1530767..1d085a9b4228 100644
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

