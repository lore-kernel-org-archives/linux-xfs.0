Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875239;
	b=nKpNh1mPXSJotZd+SMRKwsmGSQwHqHKvlLceDwT5UUYlcQFHsrhWc99Lt6EaxRRuWJLx
	 LAvev6BgMcxcObFhT6G6ZEsx8rWsvtSg93+8VoscbzCHRfb1ZKOQDLGz87aVJOBhMcDom
	 nUEuCCcqYNLQrS8xOKOa4M2HU0U87kiRJiiJ2qhNtVy+Iyx0DIkNPobiSb5VrU/tKRDMF
	 2MB2UwtMjpQCFi9kDJ7CmVd361Ltb0CHG2L9NL9JX5oWu8a0Qrw6wgu6yqjAThVOmbgU3
	 Qn0U8+fndv7a2rLG4qnbY2x29KRIZMUJxiuG/TPq5d8PVE/ViIW6figev+I0yXvvN9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=stOIXlkgJel2gcu5JlatnsG9KGhugg4wh78NjWkYWdw=;
	b=CXAdECzvkhQ+eJVLM6iiVbolQj5tAYt+s2pIn1RyEPr0yBS2yDguIFbv3kQzBaC6XS3O
	 CnbQvVR3u+nQMERtzfdcRRS9WdDFZ0VV0EXpPzH5vzSjwVyHSJ0AiIpSKSR2ob0D7Sks9
	 3Ltpw8JR8wBApy5rv8lDidtHVj1kIZTjcCmA2GWuuTB7+e16r18s73pPTD7cMvaJv3R/G
	 T8kjSr7oQonQG+QkpDFBVyYrkxOLXek0O/ga1iSQN5v0Zo+IWMkOHZAJGjHTy/fxPt5iY
	 EtRLpjkYHk14BALaKzVz/v7Lq1hkaw9K5IZIlcZ7HcNfaiDe+usWtMcGBNhWzhqQupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEVGNTFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B6F6074DA7;
	Mon, 21 Dec 2026 17:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEVGNTFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0D61F008B3;
	Mon, 21 Dec 2026 17:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875239;
	bh=stOIXlkgJel2gcu5JlatnsG9KGhugg4wh78NjWkYWdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dEVGNTFQuMBaSAM2ywR1bdU65zlsn+9aJEiYl6u8ow5BMGkEwLSaSBpW9GKkXh6qB
	 z/uXMq9lWFWY4yoZBRVCCMy6GDaXrgImJShTU28tkfLSblB5IqRlw7P8w6VtOcfxaI
	 I8y3o1g/AraRbqfAhpuuxph0OKVL3e543ffmAZqUGoVevIIVxCgJmLqBbxZV436eNb
	 IaB6SbtLoeUjcDqXp2eP5rbGVyigGOXv3/HeCIO9H/fwSF8pd91UdHQepwjf/OoLy9
	 E387vHhEWKORAMQMf867SEUIE8t8qrtG/VpAgjSdWILPOL9z5TG7sivmh04+A42cl8
	 mIOdTYsmqEymQ==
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
Subject: [PATCH v23 08/27] iomap: zero uninitialized region marked uptodate
Date: Mon, 21 Dec 2026 18:46:26 +0100
Message-ID: <20261221174645.47242-9-aalbersh@kernel.org>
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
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

