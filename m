Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043518;
	b=Oblbzxm/fA72TZhW/DTBJjmoghw6qtIjxQea47Jjg3JGONF+h1n3+ut8xwEOKrOjGcWe
	 cKiUrSyJCmuRdco2TiRdsXvNKa71Vj0i0JI9Nj7Rm+EqXqAvltszdputRMvD9b+VMcWD2
	 bn1MgnrNUvOqi4CN0r0oNOaHzYa4BIlXtR4ToNo6ZCHwGPOxAV0U3RkiYAKkOquk2gBR7
	 DCqldg+i/WVSm9oaVZLJHSyMNyFFHImyJbFBpe0shr0d/z9IgpANCeqjFnyVdTBYkmeo+
	 pVe4a3C46RP7NeLUxa3uCckOheC46nPKSVQunEwKWXjfZqp5DSKiixUjoWm3xG1CzPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043518;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6VUYhWg6ViBeUt5AyWgVTXW/Sv21J/rjxUa8V17TRyo=;
	b=zoOBuupjkvWswTMSOLJ5Om+61bI8JLdjXlhKm1BDZUFMUfMzPn2buoXRiDxaqzqd/7b0
	 DjgI8ila9h7ZmNvQvwnyPviDJhnWyLjx9cs0eJdq+GuxmVOl26LdCFWpiZNgT9C5zwy5K
	 RIymYOQY1aRbIDv/M+rdtZC5DDJk9IpLsPAjaav1o9p/umfG115+cqI+2XZVx6AvhVRYe
	 PSRqaAbQE5j6K3dG0yL/NeXSE7/Al2b5kjHTyWboiyYu3lDQ5jBcYjhT9Ul1HDewkT0r8
	 QoW8Nf1IjLorJN9yi9i6TUWy7jmJuWg55hsePiJAuRcQkSIRS9hI4Q5tHErQFffEfTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4KFNjSA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46412606A687;
	Mon, 30 Nov 2026 12:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K4KFNjSA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043517;
	b=spurUlVJ8Az9qEBBjVpT6eiqdGS/mWA83ml4webPHStz2Bg+4fsGW1wMwChPiJiKOqk2
	 g15Hc4mpFb0dyJu2Ie/9HAWrU8QZtkYCN45wbRZUI+ttqp3NtG9sxOa2AObHwMQWAzhbQ
	 kYcNGIIyUYHiZhB8UfXSruz/KPtfPep6Dd3N0air5K+XnL0MvKLfxRmVX6Q+g+xTVgTXw
	 JZTHQ/OmXdwqGzDmLVY+Nnjr/YnT76z15aZB2l1FeErQG7vyuKVGaquR8mwW8xXZEY7TD
	 7tBoNOYPj1bsgnPMPpElHg6ldW69uP1hIXO6PpsCh+7mQAHC37+wYG2cmCFE1CukAhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043517;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6VUYhWg6ViBeUt5AyWgVTXW/Sv21J/rjxUa8V17TRyo=;
	b=KkTTlNehKqr5K+XcjuxiCYSOOa6YKLVxiHz9WUFm4VWQ2oqHDIuHcBf++UWNl44DWZOq
	 H4++3DhN7e3KX3SuzisFYV8c8PQCqOzyAUhTJrvPLR75Egf7tqwwqIJkgdBG5Zst5YaiB
	 94ppiejgdZAUbedC4WWyYrTLt2Cw5+hibhtpTRCRPRRiW/lQRZ72eI39TJteEmS6HHiNG
	 X96mTfck7+TpVhwmoos1HqYXLuqFSJQ+P8SLvjNRayfkw/rHbes1HmeW28RsHuHgLJ72s
	 Cxw2s2mn5J624vTNVY2XWc9WYXUxkhh1VBX2ga+3E4e3f6ANpnUbfMTjRafQsWGrSQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 402661F00919;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043517;
	bh=6VUYhWg6ViBeUt5AyWgVTXW/Sv21J/rjxUa8V17TRyo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K4KFNjSAyL9FnnlxgaQ1VxIO7YdDuySifeTOhcBnZV4sZ9rrLvTa0o39ytXTLGWR7
	 ovoUJXh3bo3m7jqJSb/qosPP2gHBkJRzjvAjR9VaRaB6410O4EjE6Cu8fkDGr3KIiB
	 w7LdncPmHSuT+ztbpvZmh8lZVB5RwSE+XPSPegVXG2hTaW1IygmLJuuQEomvI84ofD
	 RooWekjjjzuvsFqGgPttu6mwHXosrxoF9ir2iRTjbUcOMiGdxlPFfc5LJ9ZEpl47de
	 j/fuGw5K9ugNxkY3lEtW9QLZ4dZPDoWblhAnilXVPwlNcZEcv7DvDNMuQnEPNVO+zC
	 bRF/TqytPp4rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BAF564E858;
	Mon, 30 Nov 2026 12:58:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:24 +0100
Subject: [PATCH v3 01/11] iomap: punch out a run of clean blocks in one
 call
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-1-874d34a6f1fe@proton.me>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2270;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=z+t625oBzNmoK37OeXIqS/dGLd/ss59a6nfEOJp02Y0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeog+O5e2xzv/vntL/nHFba7qnWKPMstoVO0T9mNbta
 VZZpCvaUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlYbGZk2L3s+n2x+2umJTbI
 G+5mfqp7jmeZ2eKznPlsR7mFancf7GdkmDz78EKT75pb+wynlTsUpBerXra4t+V2xI971bHGTn1
 9LAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

iomap_write_delalloc_ifs_punch() calls ->punch() once for every clean
block of a dirty folio.  A file system that reserves delayed allocation
space in units larger than a block can release a unit only when one call
covers it whole.  ntfs reserves whole clusters and uses 512 byte blocks,
so with 1 KiB clusters a buffered write into a hole that fails after
zeroing the first cluster of a 4 KiB folio leaves the other three
clusters of that folio reserved, and writeback later allocates them.

Pass each run of contiguous clean blocks to ->punch() in one call.  XFS
and ext4 punch any range they are given, so for them this only means
fewer calls.

"ntfs: punch out the delalloc reservation of a failed buffered write"
later in this series needs this, so it goes to stable with it.

Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/iomap/buffered-io.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e..b6dd56f1bd 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1364,6 +1364,9 @@ static void iomap_write_delalloc_ifs_punch(struct inode *inode,
 	 * blocks within a folio which are marked uptodate
 	 * but not dirty. In that case it is necessary to punch
 	 * out such blocks to avoid leaking any delalloc blocks.
+	 * Pass each run of clean blocks in one call: a file system
+	 * that reserves space in units larger than a block can only
+	 * release a unit that it sees whole.
 	 */
 	ifs = folio->private;
 	if (!ifs)
@@ -1374,9 +1377,13 @@ static void iomap_write_delalloc_ifs_punch(struct inode *inode,
 	last_blk = offset_in_folio(folio, last_byte) >> blkbits;
 	while ((first_blk = ifs_next_clean_block(folio, first_blk, last_blk))
 		       <= last_blk) {
-		punch(inode, folio_pos(folio) + (first_blk << blkbits),
-				1 << blkbits, iomap);
-		first_blk++;
+		loff_t pos = folio_pos(folio) + (first_blk << blkbits);
+		unsigned int next_blk;
+
+		next_blk = ifs_next_dirty_block(folio, first_blk + 1, last_blk);
+		punch(inode, pos, (loff_t)(next_blk - first_blk) << blkbits,
+		      iomap);
+		first_blk = next_blk;
 	}
 }
 

-- 
2.56.1


