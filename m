Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663467;
	b=w/0s31ZYDT8Boiupd7iAkoBV4NtgQDtkREv10Yq3hMc1zVwVh0EoBEZtnPmybIUpFdgp
	 r6Mgh7tAdRtSkIY/CV8js8e/6wmqbOkkBPpnG3GG2FmR+7x0Aei/uEtnDjSEgId4yN7VU
	 uMnH/Avbm/2c/ppxMaS0UYf4Jfwmh6Cvsmp1t2G4LTPpZUtGmN0zRATJP0/cgXJt46kJN
	 zP/cg/hMA+lz5qAMRmwX/qCu9cO3jroS7cb4kXphKkPYEgRmS4WFEpuAlfzw/Z4StjVAF
	 5UtaFkxcCjlS5VcU8kaDmfUjBRYyDdv+ftjeFiqKSzFvCbdeJ90TLDJHmmC/DIfi/Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S7hzN1/P/YHSbbG8pQDQ9kwI4886OHkL9gaBtWgxyQg=;
	b=PSU/TqBB6pVMi+AEGnOnx1vkp0KrAWhh//BIz0OcosNL/wDDA1RnTeuaLr27t3D9IH35
	 cUe7ScBUMUhGJBRggtU204YMHmDQGmiI659+GaMH5PVyvrqpqw9Ox7Bu93abq2wLJZCH3
	 4tbywYB3jZyFGn40VwS1cwnAe/P4kxFblfKrj/NUmCM8AAzrgpcnoyNjPtM59gB1ykH0F
	 BpGioXTddiBSQzT/lTpi/aqcq2qGRMaK4CCmirhpKRt4z31hFCBUyDiBAiq5j6XWRk2Nk
	 rXKl3i17vMVyIOnvTwPY6MMDljaCYv7dpAdTyDIr3ZluuGkUFSibE82SuENvODQcsKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DTbf/6NI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23F1606A330;
	Mon,  7 Dec 2026 17:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DTbf/6NI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4831F00936;
	Mon,  7 Dec 2026 17:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663467;
	bh=S7hzN1/P/YHSbbG8pQDQ9kwI4886OHkL9gaBtWgxyQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DTbf/6NIyB5SYraFhDUh6elXkuX9N9RFA5hx1sKtAbGVLWdhTeVKQAKBkaAte68k9
	 BA9z+659I4rZzR4WwjIqTC0j0kpGQyXBisRej+70WLJzVZm4lwGawL3vvR5FwScYDv
	 h7/Ctsh8H3/AOdsQyV/ULS/QtRakyqeCNQ2Msrg+X3UTDm+7WtcBJZXkvDmo2bvqiY
	 hAhRinLNzhx37OEYP4m7II9FkWJqz7SBPPZKv8945hxAZCXznagi95vSKhNjsnHgxf
	 UeACBzA+Vco9qOlBao1ub8FnA7EKGggz0S+m1Aj/6v7xtNStvGUvHL7SUhtw3qMOp9
	 8X/xZrbdmZDMA==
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
Subject: [PATCH v21 04/23] iomap: use fsverity_is_building() to check for fsverity IO
Date: Mon,  7 Dec 2026 18:10:11 +0100
Message-ID: <20261207171031.147822-5-aalbersh@kernel.org>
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

Recently, inode gained new I_VERITY_BUILDING flag. This flag indicates
that inode is undergoing fsverity metadata construction. Previously, it
was indicated by stale iomap flag on the IO, now we can check the inode
instead.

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

