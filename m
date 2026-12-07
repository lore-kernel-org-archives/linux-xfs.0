Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663461;
	b=heWOvksJruXI/KwWrl8OiSz0xklwc3XY8PR9vgURsT2/OXc01OJvzbxem3dYDK7co+LV
	 M6GKO19Zq2IlOtWIv1ybDfBa0HpKGYpSCLu4sQ2Ck9+kGOnBD2v/RC6dBAVBHoXrCAGRi
	 BYEWA3tS4g2p2hvzu4WMYZvoYuLD5SloiO9OEFxKJB7QLH/+62mKmxPN+N5XEp/U98nIp
	 re8ABmMRNss7b3I37EmT4nUSt0hp2kYeZfuvULR27OFHiM59STbQDaoCJEGo8QY35XQQm
	 /WISb/g2shEMTogFupvd+h5SJFvPnEqgCM+zBLdsJI7kKcsf22Jj7KSc6faUYKllp7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	b=umredHkNrK7xyvJtvetg3HW7/D2gwCvVtjcSU7fIm22I7Ntfi5U7xSA7b2WK14H9HMeg
	 lMIrxZ/szHf7IceelK8Zyni/oCibz+8yirULmaJwJxnJJVbZ50KRJ2zxSbFwIuJPH2SNv
	 sqFU44AGd9sEj454zryh+btXkM7voO2eqHqGnzwbTFgWKP+c/k+KiQuJ2ZozNVqoyKp16
	 X301GO0JigMxRnNET5AHUADXQLOTYsUWy1plmDTjUam6OOxiP7XytcaiGtLuy3lzEAJbQ
	 BWRtPyLhMXvdmyxpuqHZ2mse9LPfdwRCzQuHz1oTaFfBmpTfofX7Uscq6hyJY2dkRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odJWqKB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD6F606A31D;
	Mon,  7 Dec 2026 17:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odJWqKB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74DE61F00A14;
	Mon,  7 Dec 2026 17:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663461;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=odJWqKB6DydYS30yQMNNzxio0UMfZLjOSbSziU6kL1MXCUXyPJkqEWrfSF4400nF+
	 ga830UUdwNPniYDb731NoTm4m6B2TBwpLAyzX6L3DG2KuXsoFboe7XSi7qxQqPDGlT
	 ND1aY3vq1oyCI7zQl7z5be58pJB57XcPOiFRjMApj5v228dIfsKSGHxWPEN5DHn3HE
	 e2pWzwvn7FG1cxMzfQ2ac6sCr4ZYv7+xxWdi/bokNeIpfpQ6hO4fyrvZ1tBOq/7YQ1
	 M8Kne+htkrg1LDL9+4Ggdv4QnVCGvzcWl0GygNPcz3IV0bLi3xDsWCr6dCb89d2kep
	 6IEmkEMFt8+0g==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com,
	Boris Burkov <boris@bur.io>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH v21 02/23] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Date: Mon,  7 Dec 2026 18:10:09 +0100
Message-ID: <20261207171031.147822-3-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The common use of FS_IOC_GETFLAGS/SETFLAGS is get-modify-set loop.
Filesystems could return verity status with GETFLAGS, attempting to then
pass FS_VERITY_FL to SETFLAGS is not allowed.

The ext4 and f2fs already treat FS_VERITY_FL in the set path as no-op,
however, BTRFS returns -EOPNOTSUPP. So, the modification of other flags
doesn't work on BTRFS for fsverity inodes.

Make FS_VERITY_FL be silently ignored if it's attempted to be set on a
file that didn't have it before. This fixes get-modify-set loop for
BTRFS and anyone else, the ext4 and f2fs masking becomes no-op. The
file_get/setattr() path is fine here as this flag is cleared right
before fileattr_set_prepare(). The future fsverity support in XFS would
also need it.

Cc: Boris Burkov <boris@bur.io>
Cc: David Sterba <dsterba@suse.com>
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/file_attr.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..f4f5ae465f1c 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -199,6 +199,16 @@ static int fileattr_set_prepare(struct inode *inode,
 	if (err)
 		return err;
 
+	/*
+	 * FS_VERITY_FL is settable only via FS_IOC_ENABLE_VERITY; never through
+	 * fileattr
+	 *
+	 * Treat it as a no-op so the FS_IOC_GETFLAGS/SETFLAGS round-trip
+	 * doesn't break for other flags
+	 */
+	fa->flags &= ~FS_VERITY_FL;
+	fa->fsx_xflags &= ~FS_XFLAG_VERITY;
+
 	/*
 	 * Project Quota ID state is only allowed to change from within the init
 	 * namespace. Enforce that restriction only if we are trying to change
-- 
2.54.0

