Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469717;
	b=XnLJ7VXJNpYNgR9wQBA/yvxI1+krP4mMcBiwllF2KULrKaJMl+x5KSOTpR0zQHHt7f1S
	 n+9m7cD3zt7oxdBoDp5g8qbXM5g18Em1RmwT/sbhFARZaZMa1AUxVPLOVwTdCllb1hLSh
	 Xq11qpxbtN9y7IC7JxXx/L+TS/vETXRCLEhHbRjrovXy55lNqEWsUUMsCjKfFFrEe/cZX
	 cwP2yMsDctesvnd4GkkfJaxzRRuxIYfxizaqkvVkXUYJlns3Ro+sL0+t93YpEqjAstEYF
	 zSFXQSw/wO18oIKYmU0UrqTz8HePYCvOZnQXe5BOui5A3elULcx8TMvFL+1fkjzVMbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469717;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fP/GPcVvfEsNJsSASkSarsrMMKB/ShWJvcaJr3wYyNQ=;
	b=s1J7IqtyQowyuwPn0JkGeO9dQohlovhroC57q2nFOL2IKKWaGrw14LKLjcRwRpSq8DWq
	 DcVkys4UmzNXiWogOIeruAG/IEoyLWWr4bL76cyS8zuRjEfhU8/PugcxB76+p997Ftbpf
	 JNXiZVsihzCpdRrJRYUXKtTFVhnaJYn5ba89fbFt/dHh64mnifBrlLEcsw+yHDf2H1RLv
	 RGJ/GvvoTW3gFub6L7gC2GYZVIRNLDptYUvG0Q5flCVO5rJSCTnvcC0RulUKJdv8vCz0B
	 kauVatSQyJ7Mk/WB2wni/uBpp9JgJ3/xmFnthDNuR2wc7UIIsbaXaRLmBtE3wfvdGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccI2cb5l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489C3606A690;
	Mon, 28 Dec 2026 14:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ccI2cb5l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8541B1F000DE;
	Mon, 28 Dec 2026 14:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469716;
	bh=fP/GPcVvfEsNJsSASkSarsrMMKB/ShWJvcaJr3wYyNQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ccI2cb5lL+P8HOxwjRIhqkkknwsMhLD77N5+hZ1+7xRFQC/vDix5u2C2gdLUdp+aH
	 XulA3aqZ+FRf9Rpg2hNGwI2aJhwl9kU75Owp5zHTuJalBA0agwX7i8XgU3DumlAdQD
	 fmc5Pk0G5Ju5AhapVlZOREUOmm8cFM/YHwM/iARvqQpDDA1UUzBLGWQBQ14eNxxWhE
	 ez1Sb9mKdhQgo8m5SwasrHJ+utM/6Rscsqq0Uo7/xtFJvwVY/s6nmm38yr2i8/dQ3p
	 adUCqKOmMC3F8L+p4ZQUW8Rc48AghgdBE7eZm8YT7jhI5dDNNtTIwCkX9Aa0e6FVV2
	 avGVwrzo4OUmQ==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:49 +0800
Subject: [PATCH v4 13/19] fstests: introduce _require_metadata_uuid()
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
Message-Id: <20261228-f_fsid-v4-13-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1231; i=asj@kernel.org;
 h=from:subject:message-id; bh=b1loG3t8rGlXpM/8Ppd3s0pygPcRyz1Hpwc+9KvJ+a0=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKiwiRH7FM7yautbyYv/zg3lHF3rWeStdj3z5+LazE
 gNn4vVZHaUsDGJcDLJiiixzPxrHv+uZ0Wh1fuINmDmsTCBDGLg4BWAiM/wZGfquzp+99H3qM7mE
 iP6/m5T8r4aJe5TuKa1RmsSVWzm3wY3hf1jcWymObYlTrcv6a7lm6PJM6Fx9aFeDc9zhh+k/Jju
 YcAIA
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
index e1ba510e5d28..d6ddd7464dab 100644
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

