Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032275;
	b=XwZIYFPJNVwz2vI1dFQwdp9Pl7unAzUxUmDslT0fOJV8z45VqDEKRugUNqSO3BvuIs0g
	 tEvGfvADqJMiewaVx68dJzXgtYcP6I4JgHSDwx0jogvSFRgT3t7R8Iow1GZafKDpVYhIt
	 DitdgApPFUercFi3vr1kq8WaX2cWKrimRue+InO4Brcoa1vxuopEZdSaSH1VL2A93Tr0m
	 2VvvJeRjwBhVGtaw7bkV+a9NdnZ2LGbiXI1akRCLtMtyxIbUqOjwrbU+KLHiTsrIHYZt8
	 vnG7J5mPIJu4rPtsY54JHjoaRqOaup/MTNw2/BYi10mEAouYuJ3BqmyaJilXpGzNLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BEnDNVMpGkWqKFUcOvEjwn5kMfVphSmGysv52yrwjDg=;
	b=Cmj+birLxZ3ky71weIGGXeoF9eFcmKHySV9nnQFg3I9NYDO3mLd21PRyAj/CgyBiVObm
	 UXGfn03Bvxz7Ep3wuWnTk14b7Urvpfb5fBJFVrAtNVB06YBNtAUCzRZOPN7WT+4+LdJW7
	 23joxkeCHUu6W99G0PbUbowp3nGYktaQzXn18qVB8e8XHEokuGeqFDEhBRQel5Syu85MN
	 5sW6qdhbjmKCjIkIzhI3gpXbMrPANovPRBmUoKXWb4lAE4XfTg7asMXWP1/37idDbcRws
	 VANGITcPAuxCwgBT5SG3B3hieuVbfR/IHzHs/xm+iqZT6nskwzLDEw+5nobQbl5++Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aF3CbX9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA24606A327;
	Fri, 11 Dec 2026 23:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aF3CbX9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40D6A1F01563;
	Fri, 11 Dec 2026 23:37:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032274;
	bh=BEnDNVMpGkWqKFUcOvEjwn5kMfVphSmGysv52yrwjDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aF3CbX9t5wCGdms83lCQ7fFl2OgTX4NuVdl8Udi3QPnaOPEyPrB2Hb/ZrgN6U7ijj
	 i/Cr8nmo6UCu9wjYuOXEL2bpChSM4V7XRHzZwRA7QYcn5444iFuc4h+V5oMQzI8Crr
	 ryWn1W/wEP41gQG5RZBU6ZmyTLV2JTahnIrNJ3dYxy0tYmme/yXIDorkWNLfBShCM+
	 xID5NAei0URBVEj3667xriK9FarvTniOlFpFdaTsl4K2O93NPR/MkAsk5/YmBaEQKE
	 q16d47phJOmg9z6qcjI7xb8QK+2zxQYA3nmKnUW/krym5NFT946OPmK7DQ6N3dkqnA
	 ZavEBUg24QB0Q==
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
	david@fromorbit.com
Subject: [PATCH v22 11/26] xfs: don't read-modify inode flags
Date: Sat, 12 Dec 2026 00:32:17 +0100
Message-ID: <20261211233232.76047-12-aalbersh@kernel.org>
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

The read-modify without lock and inode_set_flags() is racy. Other
threads can modify flags in between.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index e04b7d9d212d..8e387b748fdb 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1406,6 +1406,8 @@ xfs_diflags_to_iflags(
 	struct inode            *inode = VFS_I(ip);
 	unsigned int            xflags = xfs_ip2xflags(ip);
 	unsigned int            flags = 0;
+	unsigned int            mask =
+		S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME;
 
 	ASSERT(!(IS_DAX(inode) && init));
 
@@ -1417,15 +1419,17 @@ xfs_diflags_to_iflags(
 		flags |= S_SYNC;
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
-	if (init && xfs_inode_should_enable_dax(ip))
-		flags |= S_DAX;
+	if (init) {
+		mask |= S_DAX;
+		if (xfs_inode_should_enable_dax(ip))
+			flags |= S_DAX;
+	}
 
 	/*
 	 * S_DAX can only be set during inode initialization and is never set by
 	 * the VFS, so we cannot mask off S_DAX in i_flags.
 	 */
-	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
-	inode->i_flags |= flags;
+	inode_set_flags(inode, flags, mask);
 }
 
 /*
-- 
2.54.0

