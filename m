Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469698;
	b=zrcyDnvcqpyzMBrP0sfTe2m0gw77M2caC5cXg554v5Qb5yOrHlg3uvRYHjp57eT1GON5
	 +w0QTVVWekqsrSN4NmVuUf5WtSYaihSpBa9waotqiNdhsBrJEfA1/JJBV2HXYBxp92OL2
	 H8k+7Wuq5lfPcSG5oHCQCEVhJK/b7eUDMt7Wd0MwOy1YF+WjYzgn2Ix7RVFswBVeKkoAv
	 n+Cq8uj8LjoCEXeu6Gpdi+8B1F3kqEHCZAlOkZnfYYmGqnxrlUX/3GRLryzmLpLSZxTxc
	 VgQm1fgJWCJihvgwljRcVtRzNmxWbSKfQtnZ8tTa6Ol2b+uIj2LKnJK9wav2vEEjj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469698;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
	b=XbpKvRUNUg/oXrqwxFBDMH0xxHB9RgCnSCvslC2TQm046joe8A894ENX3jG63xAwsHzG
	 O0Q0wug/ph0v2dqfpik4LYqvwnKHFmSp5kQhkIdOPpI+3WZH2zHxDtSRoa95rVzyx2HVX
	 KG2T145MgpDm0JjC5C1FqVVHYNCEbCZnTjdgdQB2aw6b+xOHRLdb3WNi8lPaHwRSualMw
	 ppt885uJpqMSvuDKizCBH+q6yD0VZ0nIooWgmrTKO64qWWS76iTQzvlOMYFbaxXEHjk3P
	 EPA4+2VAFj68+IYdG+5CEaOG4GNoP4xQOxaJp6Rk3YvkCJLdyKjqsWjNfTtHV3JHO2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij7h6KhY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FA1606A68D;
	Mon, 28 Dec 2026 14:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ij7h6KhY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133311F000DA;
	Mon, 28 Dec 2026 14:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469698;
	bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ij7h6KhYOn/bS3JgEGVYpjQrjCsffgnYknMnmUNSu1iiV495iR+NhPyvJkKepmes6
	 ifMFGTbO3XHuzQNFGu/7Zj2TrUfyvzMPWMyB0VoO5towGpKdwDhnewlOzw4wAY6KF4
	 8VjThnRnZGCA850afGZWlFKdkqbEXd1O8nXU/APZfppUiBMQWFvxghody9/deek/sq
	 Qx6gWnIPCzNIULn5GdzjoUbyjyK3xZ7049BteAUf61x/p9nJgaYuo0tt7JCS+BqtPr
	 SYmGxsngT5FeclTXRe67vZkXONPul5Z/1VXc0GqEKQNyo+Vk8Fwp7hHF8jA1v+ar9t
	 naZweyReCv6ig==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:39 +0800
Subject: [PATCH v4 03/19] fstests: add _clone_mount_options() helper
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
Message-Id: <20261228-f_fsid-v4-3-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=892; i=asj@kernel.org;
 h=from:subject:message-id; bh=5MC7frQHs8R3R43LpZn0jdLfALF/h6SuusvNmeeqUwk=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkx21fhPFKh6uML2vELzilUNs887mWsLirfEmD3Yn
 hXKv6Wgo5SFQYyLQVZMkWXuR+P4dz0zGq3OT7wBM4eVCWQIAxenAExk6i9Ghu6Okh/XZ0Z+Pt99
 3JgtZdXTFRZaluV7WTWu90XdXsr37jLDX/lNkbMKdqZLPgkuKueKkuRjX/Fefv3SPxbtl183mO6
 dyAIA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Adds _clone_mount_options() helper function to handle filesystem-specific
requirements for mounting cloned devices. Abstract the need for -o nouuid
on XFS.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/common/rc b/common/rc
index 02d9a3562c3d..83a371fd7f48 100644
--- a/common/rc
+++ b/common/rc
@@ -428,6 +428,19 @@ _scratch_mount_options()
 					$SCRATCH_DEV $SCRATCH_MNT
 }
 
+# Return filesystem-specific mount options required for mounting clone/snapshot
+# devices.
+_clone_mount_options()
+{
+	case "$FSTYP" in
+	xfs)
+		# Allow mounting a duplicate filesystem on the same host
+		echo "-o nouuid"
+		;;
+	*)
+	esac
+}
+
 _supports_filetype()
 {
 	local dir=$1

-- 
2.43.0

