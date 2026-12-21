Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875227;
	b=xRPpqTyFMsH0tFmJhJO3wkbhUh+UZXdfm3eL36mwRlYFv/ExXRAN34BDjoa7kZNd/82e
	 v8oH6JWJVxCCnhzrdiv22mW99nP593CVq3cSV1BqbHCBj1/f7NLdMVPAM+wvtsmV6aLpk
	 5k54fMg1ArW2+2Si23kk71xwVuidHk1dUs4FUF2iMjszvmDDgFWxd/Y8beccrO71dUi1/
	 ZUiLEhy34gJ+oFR/1pWORGNOdHUq7l3ID9K0iZA6kLECbw5DXWPK6xjSSDoazUMst3k09
	 8vdJYXOz//8p70B/Tssd/PvwZKtZCgCzpnWLDTy+YeUGytEPGJYh86wcQ0s4p7HHxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=;
	b=mGeXZKrKZzD603+8jf+7B9wkv6w3/jOodeO10pBxxl7Lv2jA0eWL56mYHHvnIB9YPQsD
	 M+PkQ/ghb6b6wYNoagiy/aN8u2fnKj5I73yIYxRQf+kQPN7ODXFh0JXzleVtXMzI6ZHoN
	 SwpzZr1JqGoZrgUERIz5ziLfYPbEa0nOsy7+h+9cB2T+y27MG9HRs98XhfH9vjpUBH555
	 r12XCIpZrw1JEuQlGnaOaPBYYWTp+xebFJEIU5E3tlhrsiKGcTLB5XICWQCovwMAlA6z5
	 oDJPxGLoiRFd7iMYC4CRJcDNXHCvdvPHXk5Ao7Gx/3X3DPXMYrPvtP0jUD9YOZSj2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lPcXRH/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235D56190754;
	Mon, 21 Dec 2026 17:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPcXRH/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FC4E1F000DC;
	Mon, 21 Dec 2026 17:47:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875227;
	bh=0lU6YofXcD86i0BlT5kt/jzqKKIy0emRASB1FSLjy+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lPcXRH/H5Snjwo5qHAUF4ckV2F+TizsyvrLIyBn46SOAF7l2ZjU6Pdy/Sulh+zJXc
	 qhYbLjLrRm2pk5Sa6/EF9rP66MEDamvzagDmx2gt5/TGXEn6wZ0GYCMh4PTyaBl3VB
	 2K2fzvnIWXxHuyOCMifA3yP00xZCFPFUPKbH5S/SJTHqBC8Vx4OAz2SIQ3ox6juvGR
	 bFk+GXmbThVHn9b4lJQ3Lc6E2X+mnRHTz3H0DbZTHJt5t26ycxS32rTm2iMv7LWv0N
	 rhYiAKZFGNlKxb4YbOJFe+E7bIUFNsaqmf2J32XkoAzC5VyFo8hPGO8gQtNub5o2fG
	 TzGdJ/9frQx4g==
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
Subject: [PATCH v23 04/27] iomap: use fsverity_is_building() to check for fsverity IO
Date: Mon, 21 Dec 2026 18:46:22 +0100
Message-ID: <20261221174645.47242-5-aalbersh@kernel.org>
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

