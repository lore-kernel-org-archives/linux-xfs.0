Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083894;
	b=GMU6hGVZ/QkGjb+iS/K0fcfB+0aoXAG35t47bywHJ++mzPdRSjjgZceysA9FV4JeW7D9
	 9uywF/Y/EYQJGYm9XdS7iRQnG47RID3mvtM75F5XEEkJfOxU0/RGrVtTkjQgZAfqaNE5C
	 Jtiyx/CkcU7hHoW2ub7zSj8vPKpeoAnW1oAaHoqjU3aFXWjsYTz2ua38jCS/JzAeqFFwf
	 fqWo57pFHQvwQmPoK2oDn7IAikh7gjm5XwbyoIhKAJpT6RQjK3jCujZU04NWnbGyoFOPv
	 EsHjLs6Akxgjx3HMUqQCVleDcwc9XWo4O+2+Ve2Yv3tHgM97wENmcg2MjEzPhd3zH8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o6rD1g3RLLU2mQjaPse12+YRXei65cKu2YmSom1ylQM=;
	b=I2q7YlHSIpUTtRCrz9jp9BRIEZja7BGkTi2vxSDlYTMGt4pzsdnBeTZ2iTEb/7NUnWur
	 sxgV0Mts9SDwLPAxXJQX+5uoxbxm+IsL4lFRaCwdxmk/Ppu7l8DjC4h2SJubJiUZAAt6w
	 i3athFc8uRTXufwnpO4lRKUftSY4QloBQTF7j8TYGnr7g9qiJuAV6ubeqpNrnpB3NZoD1
	 ZjM4IdEThgG9Lzbi5NRLwrvkfl/rmCGReGtB5d4ffEt9DQV9uX5ydT2vpZcT5D+dVL999
	 YKsymbQih+YAlzZ0hBIdw1bxFRvHiSSzj7Sny7ozKIY6MjnLpX4YPsV+jOa7EEq4adQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6G7a+50;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8C5606A33E;
	Sat, 12 Dec 2026 13:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6G7a+50
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083894;
	b=gxpALqKaptEhqKG19F9K9TwW1H6gzadTMRbfgXxfafHr3ALAysB537z1LQBPN0yjbfIh
	 Lhvzi4LNBxXplHD46zSDBP4AfFUbfSqy+//mb3kgfAVfHNry8yFGo34kI3P8Ve37MXs+a
	 tcYKrUuTBpfOJ7VHu8+Iy9wofLOCV3CUiGmRJpBTa/B2oua2VFvql5BtNN+Yn+kD2m1V1
	 sAYbzwlxiz3p/2ocJSaySXcQmJAcdoRcydf12EXu9QkPsXKIizMKjVnzN2cKu83qKUblr
	 Og+w+0S2C3sIdfiw25Izs76vZ+BTgIPHcgo6/woqYRX1DUtMJHEC++c3sDcYeI3u26Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o6rD1g3RLLU2mQjaPse12+YRXei65cKu2YmSom1ylQM=;
	b=ADMjpMc2PTL8jGRUisSJE4IDR3jkzOmIYZuFl9x9N4HNYn0MhdXhr1IJlr45VNnCvA+N
	 H7wXR957tSapzQ/s3jKi7vHLrhvE08BNckGfBxjH5xk2sZud1cqO9DwRY9vMLUwIWtGsu
	 WjfPyIfv8zEcRYxIGbsKqVsKVkV02NWKaqwHrKpveY9q31o7mirerTuTrpE0nIpg3jQum
	 3iI3bnveMCbhCepsRIsWxAsjqmBqd6KUjX+eQ3SA+seSzfOBSUGX2VdL1FRhPSCw1Fdwa
	 P07cYKT9QLup97YdHg7IYOtVbsExF1DeZMPt7C5xJVjpPsFukfFgY86q5O31IZMatfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 95A4A1F01564;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083894;
	bh=o6rD1g3RLLU2mQjaPse12+YRXei65cKu2YmSom1ylQM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J6G7a+50x3SMo42bbECL8uXsjgz3/lM2rhiyWVtbyDWJCPLfsmEgMeR7cscLh/x0C
	 ILzqQ7qnpHbuLeQaLIV/pF73fwPIj466RoVGKdNl1see1RJux/0T2mV7H7hyM/9y9Z
	 3O6NRok8KFFTjdIkLrfX55bHsKvV3nKWHxqZQY4ZM06Mjcp5aHvap60SxKJTZK+9+4
	 tDwsDdLQmBC23azPls2IQMcQWySsl0I21Ives/+nnuaH4v0aWvH5Y+jE9tm/FM/Vog
	 l/tpo5jZSxBxZD4rqLkARXfrqL8bvHEabLGncdjlW1jCKIJEdAvUNaGlKqS27NSiTq
	 b2qMLNVIzB9xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 22D8F52EE8;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 08:58:04 -0500
Subject: [PATCH RFC v4 2/3] ntfs3, ntfs: extend the initialized size with
 iomap_zero_range_killable()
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
Message-Id: <20261212-b4-ext4-eintr-v4-2-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Sashiko <sashiko-bot@kernel.org>, Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=2023;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=FzELzQKBDZsOY5b5AQRY9NfJmo0lI19eTh6BvNlNgNQ=;
 b=B9rErLeS8SPhiG4wCP4Glyej2jpRCytEQ1O4VEb26rTYBxG0vNBa2XlGkowFvNuuZUw7XmSIQ
 8XwW0enWhbCD4sg/5CV7VpVl+DEK28qnwN+sfVAlPVCrV6UhWPxpLRH
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

ntfs3's ntfs_extend_initialized_size() and ntfs's
__ntfs_extend_initialized_size() zero from the initialized size up to
a write or mmap past it. Where the blocks are allocated, iomap zeroes
all of them, and the range is as large as the user makes it; from mmap
this runs under mmap_write_lock.

Use the killable variant so that this zeroing still stops for a fatal
signal after the next patch. No functional change on its own.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev?part=1
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/ntfs/inode.c | 8 ++++----
 fs/ntfs3/file.c | 5 +++--
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index b799e6668a69..9a66b22882c7 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2594,10 +2594,10 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
-			err = iomap_zero_range(vi, old_init_size,
-					       offset - old_init_size,
-					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+			err = iomap_zero_range_killable(vi, old_init_size,
+					offset - old_init_size,
+					NULL, ntfs_seek_iomap_next,
+					&ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6c84a3e1c7fe..9866c2e1b055 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -318,8 +318,9 @@ static int ntfs_extend_initialized_size(struct file *file,
 		return 0;
 	}
 
-	err = iomap_zero_range(inode, valid, new_valid - valid, NULL,
-			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL);
+	err = iomap_zero_range_killable(inode, valid, new_valid - valid, NULL,
+					ntfs_iomap_next, &ntfs_iomap_folio_ops,
+					NULL);
 	if (err) {
 		ni->i_valid = valid;
 		ntfs_inode_warn(inode,

-- 
2.56.1


