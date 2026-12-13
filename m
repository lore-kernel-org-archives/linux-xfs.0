Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184274;
	b=bEYzvw1O6Jo7YFKsEDqytNs125MPnXtCc35I+4kYJIRt1mn/qG0Q2evMDT4G2Bhd62qy
	 w+2fcbVXZrfixM/PqUl7Ua0C9rDaUSi90RxhO0tLF5/e+YuHXx+kcBOtuCBENg+czD2ly
	 6SPz0CD9uq+HeuIztI8qsreUhafOkhtgZLlN1aSMkhNStPu0R/KH4ySB+ixI8iuQEbEvX
	 Tp73HRRQo/OSlmtPwAtSSDTgqWXFtK6NA1eXus36+Fq9uIz0c3PL5yI13b9ODdQsW8mp9
	 T4ZCONFf76KtbDYhHEA8IWxPkmgYKpu79JAHFf8jlAYsKGZznN5Gwg9hk8+qgp51B/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184274;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hb7cT4czxAvRAOykb4rj8n7xq+M0KlaFXJMgP8uTMD4=;
	b=b3cpLUDYvjCnBfyZM32+qn0bY3dRKIXgWTCLCU6DODcqF2qiityJLIMIIyzMlY6Y0eiP
	 eq/ddn+srBbOKgwzEeFAUgNeUwXCQioXkmxYNc+jDm4skErvfIoKwzCMtW0a+1ZvMtpIl
	 avgumqNhzpXd+UIEGOQCmXapF+mBnkzQ/SywwCoqfoAs+7Z+6CpqSws7AQkpQ+rwHPSgs
	 Ka0e075CvgI0sGWvsmU0JhTRkQmJbWPxNww5jZTGqaoY9ODFlNGf1JnmTIUcOnFJ3VTse
	 C+JT9oiE1yHNQajTCRGD4P7WfFJPf4TqrXyzw1HCO/MNF3u+gHtkGNytrSLqrApXVxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7UYcO7O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1B3606A329;
	Sun, 13 Dec 2026 17:51:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7UYcO7O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41CFF1F01562;
	Sun, 13 Dec 2026 17:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184274;
	bh=hb7cT4czxAvRAOykb4rj8n7xq+M0KlaFXJMgP8uTMD4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=J7UYcO7OPH8JACXrxlzEQOuRuu1FiQCSfIwSUFCC4NbrdnGaQwd1on+9N1+PUQ2X9
	 mqPTZzliZQeOCzWhGUkHY/OKbUFQH+Yf7+wCHVIgljXkvHK3F+PiodB9uBTND/1Unf
	 9BTC2lKDBlIH5tfczvSePIYYzcjnXCyT33Dy6Ypvy5G/pcV45qPMRKYcifLXDHW5/g
	 Pwf54f2kiiOcYBNIa9CSNuTxbohQxlyST6bQZpCyIQLXj/uOvBcHVFOqnuQcraprr+
	 FkkH80OvixByXyttrRmwCgYWY+TNkJpqfS8efi+uWdEort0+9wYGaPI+q31mINzNDd
	 6OwGXMIxM8wrA==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:17 +0530
Subject: [PATCH v3 14/20] fstests: introduce _require_metadata_uuid()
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
Message-Id: <20261213-f_fsid-v3-14-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1231; i=asj@kernel.org;
 h=from:subject:message-id; bh=1WypTXDeqqWvezqQKSfS7S2dW4h4WZ7Nc2dDsuWRv1I=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr2+/jn0x+3/E0yfPOatuiBW6zDl+eNF2Zvla732X
 GqZq3o/paOUhUGMi0FWTJFl7kfj+Hc9Mxqtzk+8ATOHlQlkCAMXpwBMZL01w0/G7CT9P/eyQu33
 fX29Z9fClUs3WG4s3264QNE4vmtfWONxhj/cX43+7rhw1Os+w+uy6DcfxF4EJExYcolfxeK1AZe
 Uyy8WAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Add _require_metadata_uuid() to common/rc to check for the required
userspace tools (xfs_admin and btrfstune) on XFS and Btrfs, and verify
kernel metadata_uuid feature support on Btrfs before testing filesystem
UUID changes.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/common/rc b/common/rc
index 1d085a9b4228..443d4bbfd281 100644
--- a/common/rc
+++ b/common/rc
@@ -6582,6 +6582,24 @@ _require_unique_f_fsid()
 	esac
 }
 
+_require_metadata_uuid()
+{
+	case $FSTYP in
+	xfs)
+		# The xfs_admin utility is required to modify the filesystem UUID.
+		# Kernel support for metadata_uuid has been present since 4.16, so
+		# it is assumed to be available.
+		_require_command "$XFS_ADMIN_PROG" "xfs_admin"
+		;;
+	btrfs)
+		_require_fs_sysfs_feature_attr metadata_uuid
+		_require_command "$BTRFS_TUNE_PROG" "btrfstune"
+		;;
+	*)
+		_notrun "Require filesystem with metadata_uuid feature"
+		;;
+	esac
+}
 
 # Computes a percentage of the available space in a filesystem and
 # returns that quantity in MB. The percentage must not contain a percent

-- 
2.43.0

