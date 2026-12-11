Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032268;
	b=zNviXay/R3BLw/jJbPvZ5nCX2GrZzhwtz5OtyYpxLpUF+tV4gcYpjL/LpLsQYEGDmSF3
	 gFc41u+uN0t6jNSQYzOXB72iQxdS42HJL56Y/NqkmVzACgMTmZXptPhq4S2oE2in8h57i
	 h8n2qlTh7P9d9IevwKHP4TzDtpl5L1ZwIdcqEWYeTsA2WGBg/+lY5CLKXWnbKeJWh/XYW
	 YSfF/JYdfQKsEL7ktN5agM4b1ec75tldlhzNLAbf8PfMojQSIvsrvmTr0c9rqmWSh5+mP
	 lSzInCqX4WXclucgfli0+r3hXYaMkzDAEFnQ+vziXHwrZt1MO7xAZ88WM1Ujy+QN1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n19FJYGKihcUE1j+YI5+2pMUyJG+kj+VA+8IezoUXX0=;
	b=lnUddM8uHibaySxX6TrnJ/bW7s8aQvBh3btgJAYQ9hLc4wH7+rkkYbtnU0jZXDH+OJWt
	 zPWSwFoGsXeR6sDWUL6g8ImHtZ1W+KRkcbMdSSUhSuxRepddwr12mztGCdjfNL9ZaCs8m
	 /RbDdsyL+q+sljeBZjh8TXFzBLr/KFlr4VpmUi8E5hrQ7g0pjoaQAclXefyj/QMaY26Eg
	 9/jrKKkWcH8s/xp6Nd3TtGu8JwtGMvNr15ul6So1wyAh8zIDvAgidoL/6kOSzqFyMOLIY
	 /vfbTHQzcQaUBbuu7nV70NQzr81jLn25uHZ9ID93PBj9AeTLJiqurjD2Dqvieo7pkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Opi7MRHc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F35606A327;
	Fri, 11 Dec 2026 23:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Opi7MRHc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3D41F0156B;
	Fri, 11 Dec 2026 23:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032268;
	bh=n19FJYGKihcUE1j+YI5+2pMUyJG+kj+VA+8IezoUXX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Opi7MRHckJgzrtdtueSNHlW2tnxJfkzd9PHt/Uicqw1iOjRUpQ1D+O4pDqsa6ncV5
	 qSawOkph7NOgt23QjICcsijBIPGtKEbBbY49k79Q6QiIbrp8M/vlImXQthjBzZEXCq
	 AccCdjYgw6KVS59Yku0BEMl3MBN8HlVjZQL2DRT7mpFg1vh6gWSHu+U+rj9iayxEfA
	 9gD+lJ8VqZvd8DJodlNqFfEStWXRSo+WZiGjzKdvx1BkBSDwbBKUHWHKslZ54wOwDX
	 nrLf/9aqxcqzlV1ezo5YKPEpWKdIRph+wCCuKkSZatOwsOKYKlu/SU5mfhYH+RRpkV
	 itmmERtuc/Aow==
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
Subject: [PATCH v22 09/26] iomap: zero uninitialized region marked uptodate
Date: Sat, 12 Dec 2026 00:32:15 +0100
Message-ID: <20261211233232.76047-10-aalbersh@kernel.org>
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

The hole after fsverity descriptor indicates end of the fsverity
metadata region. The hole could land in the same folio if filesystem
block size is smaller than the PAGE_SIZE. The folios containing
descriptor are not exposed to the userspace, only merkle tree could be
copied with FS_VERITY_METADATA_TYPE_MERKLE_TREE ioctl().

However, these folios could be read by ioctl() to provide user with
merkle tree and fsverity descriptor. Let's always zero this region in
case it is accidentally exposed. It doesn't make much sense to mark
uninitialized memory as uptodate anyway.

Fixes: 1d140731753a ("iomap: teach iomap to read files with fsverity")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/iomap/buffered-io.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 9fb75bb025e3..469f66bec1bd 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -606,6 +606,8 @@ static int iomap_read_folio_iter(struct iomap_iter *iter,
 			if (ctx->vi)
 				fsverity_fill_zerohash(folio, poff, plen,
 						       ctx->vi);
+			else
+				folio_zero_range(folio, poff, plen);
 			iomap_set_range_uptodate(folio, poff, plen);
 		} else if (iomap_block_needs_zeroing(iter, pos)) {
 			/* zero post-eof blocks as the page may be mapped */
-- 
2.54.0

