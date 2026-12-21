Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841250;
	b=j9TNp18t8q4kWiuJNAKH3LGjjwPdgyMuoqega5q67UBPy9ZucGi1UaJzymGAwSmXXfYA
	 ErBTZcxscYiqjAZXP133qeKlWJf/BK+3pKl3JEIPeYo+7IsuRi4ZswWS1kqwK9NqFJ3Lv
	 tPP5778b5+/ZtUAMXiu/da4K9ZlgvlTRvtfL6soIrywrnZe6X2/RSluWLFWrHqRoeJj9h
	 Bo2v5FYxo5FDcP+m4dcjE0zCEHIQc5EODpUu+rxN5gPRT51IlEfSEemQ6evnpgsp3G7mQ
	 4WAVmIba0Xs0xDjOtYcK8BV46PpgiwtwB1+61Ht5FLP1P4JzDSag++HOpb/88qqkuow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841250;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMHewRp7QEEM95ScfBEBPKWOs4t/QnpoNZUYkA/0IGs=;
	b=jM9KPzJWfxyAAxmIL63viu5x2saqxynRVJfMPRvY2/OiNZfYLT+Ca6APsstPDuPOikDR
	 jSuPdnbzqSgvAHnErxSH6IJ1AgYVnT0ryngJSxoST5RSH1eKdbJQ7bPFLPogmyFEocqW7
	 1zM0aLtv8mi5j/AbCL6Jlvod4EjHKccMC/rCuFP9TSzRbKNyVl8Nfkq/1TTRgFIPZzG7i
	 fLiFjQ/Qhuk8t+8ZstNjn9bvOsKLuh3HOt8so8UA29rVlwk0W/E8yDYMN4tLb3MZXULSz
	 kyH45QcvD+M03AkzbCFsiveo3slqjRlORnvpkdbh9RYwnbW4GcgSXjk24VXXZZ/OfOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARIEdAJs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E708606D0F3;
	Mon, 21 Dec 2026 08:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARIEdAJs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841249;
	b=hPstqkw3+61m4O8XVSh8UmIrwYPX8REXkqvdBXEWpPkbcsYW9TH0bg7HhHGWaWsPdiIA
	 KVbuFNMqe1BT1IlOgG5RRUhJQhSv6X4Gkrwq/+cFMOh53wKSjYMC6daHNVuzb0YCzvq2N
	 pq48E4JSgC3B+fLCQYijAwkWPW94lUPLbEma3Dc7hBdqVKEdiKXE6v50EUg9jMJ+lsvy4
	 2u0569t4FULCQ6F3oXvfxxyR/xiO3td1kYD/OF7iU0+Rp9EpeSJHMPtGzjP1PD9acONTa
	 Y5GqvMlO0xtHScmIR1PP71QCVxYPnxeUDh5YIRfaPGtgiuUMfcHNKoAJnY7ENHcsfVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841249;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iMHewRp7QEEM95ScfBEBPKWOs4t/QnpoNZUYkA/0IGs=;
	b=oL4r7E8aJIlXpowRNY2qF/Afw/BBOhlEBrSkt4qk7DjCDEbDfoBYNZrZffUnX8YQtKk7
	 c8/e6Az8Mn8WWpgDrOu6UstesGJjlMjJwk0+Fm9PGrnndHwIBIueiuC2ApcnVle8cFuzr
	 LmjPFFCP77FwEAw7SeDuNGMvGtltLVKDLWybbSSh0QBzaTGmdDm0AhO2D4Q7iZzNUO1Ls
	 TnsuG02TulKsvDewoFFRywfOgYcVXy6LQ4Myf9d1oQpW6ZJubwlJoFPJBGUGIx+i0FzXA
	 diPNzlG5iLiiolUyHLhvq6peIMCDUIvA3bJdGsrYoon1DxsecZUaFFs5xljakThULeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FCDD1F008B4;
	Mon, 21 Dec 2026 08:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841249;
	bh=iMHewRp7QEEM95ScfBEBPKWOs4t/QnpoNZUYkA/0IGs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ARIEdAJsL1JM8I+yealSfAf3U+5fwbMosM66Sr9w/d+ODwPtTyRQpK1JYu8K695PZ
	 kdY3tlrkFLdChms0FWhzj5qJia3yjHgdueAO4y9fKvOVrELF8BOUlxO7Zmyg3LpH/a
	 Hb1vR+72IsrstANrs1o3phEe5NoCcWvvylTeR+i2/97vRo2Zf/V8BAccaqRdlTVSUL
	 dIsQ2R4iiahnyRIZfBzTtqUNLy0hT8gyOJS5IrwmAf8hRSXat7Oy635R3Bh5wf/oxz
	 1DOXcWyjmWCykVaQnDpCeLKfllO2cNnrQCYzLac3AfDgcCBJ6VptI1QqMdKDArachr
	 zpRUOYPgfXLBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D896560FA;
	Mon, 21 Dec 2026 08:20:36 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:47 +0100
Subject: [PATCH v12 21/21] ntfs: zero the clusters fallocate() adds before
 the runlist shows them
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-21-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3307;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=1hJEurv6qtM6SYbpL+PixrDd2N6BI+CL2i9h1dnt0DU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh34NTVGfNKb/ezpJcdr3Obr3OReWLROZPWPSIrmTi
 ZunqJ2x7ShlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBE2PoZGX62dfTG/zHsdTGW
 +KCa9djrl6d1Id/D8zJ/PBMSdhe0H2ZkmHol9tvriuQbu68apandmV134kbSK3uj+t0RVn6pVQ6
 H2QA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_fallocate() fills the holes below initialized_size with
ntfs_attr_map_cluster(). That puts the new clusters into the runlist,
and ntfs_attr_fallocate() zeroes them on disk only afterwards. When
ntfs_dio_zero_range() fails, fallocate() returns the error, but
the clusters stay mapped, so reads of the former hole return what
the clusters held before, data of deleted files.

Pass zero_new to ntfs_attr_map_cluster(), as write faults do. It zeroes
the clusters before it merges them into the runlist, and frees them when
the zeroing fails, so the range stays a hole. The zeroing now runs under
mrec_lock and the runlist lock, so fill a large hole in steps of at most
16 MiB, the limit writeback uses for one mapping.

Reproducer: fill the free space with a file of a marker pattern and
delete that file, punch a hole of 896 KiB into a 1 MiB file, and make
the device fail writes (dm-flakey) while fallocate() fills the hole.
fallocate() fails with EIO, and then all 917504 bytes of the hole read
as the marker with 4 KiB and 64 KiB clusters, and 506368 of them with
512-byte clusters. With this patch the range reads as zeroes.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin@kylinos.cn>
Closes: https://lore.kernel.org/all/ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6dd61a70eaf..16f708bba79 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6308,6 +6308,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
 	s64 lcn, alloc_cnt;
 	s64 rl_lcn, rl_length, rl_vcn;
+	s64 zero_max = max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
 	int err = 0;
 	struct runlist_element *rl;
 	bool balloc;
@@ -6386,7 +6387,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 
 	/*
 	 * we have to allocate clusters for holes and delayed within initialized_size,
-	 * and zero out the clusters only for the holes.
+	 * and zero out the clusters only for the holes.  They are zeroed
+	 * before the runlist shows them, with the runlist locked, so a large
+	 * hole is filled in steps.
 	 */
 	vcn = vcn_start;
 	while (vcn < vcn_uninit) {
@@ -6418,22 +6421,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false,
-							    false);
+							    min(try_alloc_cnt, zero_max),
+							    &balloc, false, false, true);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
 					goto out;
 
-				if (balloc) {
-					err = ntfs_dio_zero_range(VFS_I(ni),
-								  lcn << vol->cluster_size_bits,
-								  alloc_cnt <<
-								  vol->cluster_size_bits);
-					if (err)
-						goto out;
-				}
-
 				if (fatal_signal_pending(current))
 					goto signal_out;
 

-- 
2.56.1


