Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032256;
	b=ztaGpd0sZ2cU3dXn1zh/pqNqqJxD/1By8aqgNsYRWSnNriPAIGjxEmKyKvT6flLH8oCd
	 SMQlIYnvmmCfFT4NI8RQss97VAr5LCcXQVPuiI4PIypfSa5KTEu6DfWwZdhrpjiB7HNMQ
	 Rg6Gr6HR3KkwOOl52/jIgvjvi/mwkxgVFjzIdiyVyRtWjlScVZ7Y6jwiiexRxrwGFeOxf
	 MUCjPzo83CWD4RGgEwVsTyI/+iBSQ8wkrUtmcxQYpbEWdJ7lrH1Jh2Li8+lYztNxhOFob
	 5P7/SYxdZFDuIcgkQyPbgYYPbJDzOkooCfGLbSN0+B1HWTJeMpkBVua2SMqhozQX5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=;
	b=0eTsIEiF34nNdu3QsVKSMCK/CD3XDFby1oJS+YWEuBSFGt9x9uqJWts9eua1JYDEnT9E
	 aa+2NplBmPxVYkfsZB8mQ+Tf7zkUXq4MIFHtIUxL8CruPVISxNKE3Y6cEvctiuo3lVppw
	 LmFEaoczS5NZAT9kkTH9QBaH+onfDxus6FE1IZtEov1L6WtG3glrGynz5hU3S/xGC6cs0
	 Td2gVW3aopYZUtHeEW6l2/vQgTqxp8sDYh/2UsFT5pxAJ5zoD2+9aslL+Jg9E6x+j6mh9
	 AujCQu9T4YklhHKOMEd49H/yo2XsvGOo7b+ExqSklFFbIxVdk6xh5Gqf/zNc61RsEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjgP4hGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0824606A682;
	Fri, 11 Dec 2026 23:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjgP4hGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E5D1F01562;
	Fri, 11 Dec 2026 23:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032255;
	bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EjgP4hGsLQ193d5tfeke+XgUbF0mwxr5KshBq7mmubUFrli0iu/aGinWCtI8Kr+37
	 DqXAINxKvlaeNfBZ7QRT0VDnZyhrgjDFpE9UvekMON0rYsG0JhjYyEjCskVtpvTRib
	 aiEDGIHODYJuF49ITCht7NUMquhRt5QxF+5M66Dbvq0XuRqWaBDjURV1xeJBHzS0R1
	 uWSmHsvJk3hZWEON7zSSI0l5EjJan4q4iG3kHCHmSEtlulEPO8g+GkrqkQk/lbwI9z
	 yH2ShOkvBATAHPhsKhl4iiwNsdIWcZHV2t8jrSamlHn1LZHAX7S++EvMrFDPXDkAJV
	 VAWNsCvXN/umA==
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
Subject: [PATCH v22 05/26] iomap: use fsverity_is_building() to check for fsverity IO
Date: Sat, 12 Dec 2026 00:32:11 +0100
Message-ID: <20261211233232.76047-6-aalbersh@kernel.org>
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

Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
that inode is undergoing fsverity metadata construction. Previously, it
was indicated by stale iomap flag on the IO, now we can check the inode
instead.

Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeback to handle fsverity")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/iomap/buffered-io.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9fb75bb025e3 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1951,16 +1951,13 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
  * i_size, adjust end_pos and zero all data beyond i_size. Don't skip fsverity
  * folios as those are beyond i_size.
  */
-static bool iomap_writeback_handle_eof(struct folio *folio,
-		struct iomap_writepage_ctx *wpc, u64 *end_pos)
+static bool iomap_writeback_handle_eof(struct folio *folio, struct inode *inode,
+		u64 *end_pos)
 {
-	struct inode *inode = wpc->inode;
 	u64 isize = i_size_read(inode);
 
-	if (wpc->iomap.flags & IOMAP_F_FSVERITY) {
-		WARN_ON_ONCE(folio_pos(folio) < isize);
+	if (fsverity_is_building(inode) && folio_pos(folio) >= isize)
 		return true;
-	}
 
 	if (*end_pos > isize) {
 		size_t poff = offset_in_folio(folio, isize);
@@ -2027,7 +2024,7 @@ int iomap_writeback_folio(struct iomap_writepage_ctx *wpc, struct folio *folio)
 
 	trace_iomap_writeback_folio(inode, pos, folio_size(folio));
 
-	if (!iomap_writeback_handle_eof(folio, wpc, &end_pos))
+	if (!iomap_writeback_handle_eof(folio, inode, &end_pos))
 		return 0;
 	WARN_ON_ONCE(end_pos <= pos);
 
-- 
2.54.0

