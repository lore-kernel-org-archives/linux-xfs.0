Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875221;
	b=buWKZs07tzCHOPGbMmzmluhj1tjFpm+Q735Fb9M4X2W0CJxc4VC5W9bVhcT1keHHMG+J
	 10GvBxVfOJEgfwBg1NFxXUf12uTcJ84ceKZSY1eesL1Ydo1T8OmKD5hPpb3H5DIbypsAO
	 BGEHfHUPPkobGGwXWcywts7F//Izi3MslzYIM312R2OzkdvV6G8Bby4nfIaJLz3a/QN9N
	 ckOqr9RsBsYXbkQSX9Gn8hglAlxwc81wAjAJjYqRy9LPCJAUQ1XkRZzIH5lfRrMTmyLr/
	 FEFGyHA/x/PeGNnsoikcGw2g9SIDABcP4HFSYJmLIzcnAv5AAxujRLqDvjz9S9c7TwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	b=IIDoB+iw6MYoeou1JHcWozXfIf0HjkX7hO8OQLrN9O4fAjLUbG6f4CsHgoEVQW7Vl53u
	 kwfPO2A+z339vkQ4P2TmhxJlx32qz3+Jl2IZi9ruYxAeEI8BLHAB+3x7kV3pDHxcclaAN
	 Li8fzntIUYe1b1Ie6Xxbl4NiF2/VmZChDUvHo/6jTToQInOzVArLOIa7qfFAuaoGqKjs8
	 q9r0iFqbFmFwjw9F3bc7bJSm+xwLbdKg3s73GU32jvhJJnh2DHMN1d3vnBnS3DdEBJ0N6
	 f2vfaqTheEKt/1dpTncMJHh6w7xFYQEZ7JszCMxMvxbFQqC8JqYGCcaaGDWmYw7KXLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URORko30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDA8618E620;
	Mon, 21 Dec 2026 17:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URORko30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD4591F000DD;
	Mon, 21 Dec 2026 17:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875220;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=URORko308hpwvwoO2+d35M1tFoyNqm1hCF6Yb0tkOMdwE4YoOE3OHOTQ1w9FPygkg
	 pW3g9qu5bCdvrHC5aGfg4O2svmHFHajOZ+K4m+68Y8z39H2KLrc+wJQA66BaGhIs4x
	 w2A4MIs3MZvJpIPsENOv243NKfBt50GOMK22ueNhaYXirKwSJO3cIF9ZbiKkt+xHHj
	 OjS6fp7iOE4/FFAfRzEighmZdDY4M6QUsmSWeF5jG3KE0lwhlYkm4csIV4vaCdq2cO
	 GevW61FI8OeDjKOLA9BJTyOfFAihSz/j/VQ6Qf1TWWkvXUEkReBYNXBffs/+/CU91o
	 kUkuX/qRQ6YUg==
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
Subject: [PATCH v23 02/27] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Date: Mon, 21 Dec 2026 18:46:20 +0100
Message-ID: <20261221174645.47242-3-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

