Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032249;
	b=e7sNZWJ9f2WnmaOZHcUT8v9PdIROpYONHkw+YAA0rGpGZB71h+Mr6/PEWsYQC+B7mwc2
	 QaGXe8PA22OYxMs814VFBdhkvUaqV5v1WZk0vEJ3D5By38ZLWPvWOHUivRyIUVLbbfNxD
	 20FRCAhILV38dUO2lzgwIG9weq0Kxb+nRX5SK99/McZcKz6yvXrqxBYpqWio8gEYqtFBc
	 NDeQSy3L/+1ix054CT4xrkrHtqbmrUilsFXQYUaboJQYiXBg+dg/OIA5mognTn+5+L2VX
	 5L3ldT1/6PBACir/+kpBM37Vlxh9d1X4p098ZVq8UBGiTAfiCGNyBxtE/q8LrzKISGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	b=eWeAYWuv4F1kxXRFwZMHkd2O70WF03EqSC5vtZpwDlFH+6M16xIEV2u9mA8FnhkGXRxK
	 9d4RzjpHBY52sdvib4mmhxceaX7METwCKEJ1M1oJx172wm6r8/u0EdWESnU3LvG9+YSZB
	 qOnyuS+8Mp3trtTqrpxpzALNkAa+Pz0hKSFSm3uQqR8zHrUfYJMWqKIB/wDxd5NrJPZEl
	 So1gLZUARukaQuvogJ96zmrRuIXC1hy1FJAQo4/MdSY/6FC6ozvb1B8rI7fs9OVsqcbCY
	 5C14YAb6XGgL99LdglsLGJ9af4nClA2RNcaNExtFbDiVecbCFx6RFauDNPwEoVVK1UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk25VYkW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6930606A327;
	Fri, 11 Dec 2026 23:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mk25VYkW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 582081F01567;
	Fri, 11 Dec 2026 23:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032249;
	bh=oX+yGMbJxHaWM70JTfQSXsmusVS86fF1ffOwNLzWNnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mk25VYkWyuSWsqOMnkUHz/21ms123rANeEVx1QcdB9fag3p28Av4+FCP88Kiscgw9
	 Yan5pNYyWhXTnlHxGG+u9AArqm/ttbNPpsRcyDpaN2ustqj3+SliPLPyrMRvXsZCpX
	 HPe4IXF+bM8EDk5mIxfsyjnOmj+ijKovdgrbhtKgxVLFAHvJaPqcMv7/NkwcGr0Oa6
	 wSHyZkh1Q53ty2MBgQk5HWepb4tHsPEoy5U+SYvO8/mtWlFgeksqPZDu8xqxmP2izX
	 IugIaIeZYRDb+OiASog7EJ+uf78jP/3Xzew6LM7CwLTZMACuy6MWuSplzFzNSzlMKE
	 493GrJ4R64B1A==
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
Subject: [PATCH v22 03/26] fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
Date: Sat, 12 Dec 2026 00:32:09 +0100
Message-ID: <20261211233232.76047-4-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

