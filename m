Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300347;
	b=JC0oJXi0IpVM32G1LeO0jcPKoXqfRYLQv+TUlTfoaEsuDD8iC5DmmBfAkvQKyYhdjqqm
	 YaLEx3kKv6RhP6XK74HcLO2h5p6nm5KnQxYbjLGH+IWj/wUMYG7NLoXd9HrVAukhtGLZ9
	 cUxHVmtZDiE2SxTz9mD9mgoEablueBKCZedz6atBUhFxqef0kwX4brRj+nOoNzPhzaptV
	 gxRx9ZRoiF/h7jKkGnVrOpxlrGpqx07P0dnvimDD6Tz70C+ZmOyXkB/Dns5TD4o8Yjd8H
	 cAvb9+7o0KrSqzGXSsiTZE5pFZTs3Y7tmwN9RunEdSO1cyiiAu3mQ5iVwyK7qGKaC8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300347;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sRVjD/bDGhP6GL0DrHTBmZUHktajGvmCHpH2ecwWjSY=;
	b=0+fesX8lVHKu+beb6VawY3280qegGhJXqTJP89Vy8dwdOHT+a9ER0GQiQf5ffi8FRz+j
	 aWqg2JshWhnx0Ie23mxwl8mZHQ43FgRo5epoO3hkJTWedMc+1l/90FW5Rk9DgoiqvwO0b
	 rRa1VBh+wpSGOQhm/VdxDdbdSDyHJdHhZY8xCZF1Jxa+n33UZT0cZXQYld2HXt0EVCqDa
	 D2dm2/6psiWOGOd2C/YiTvEdHEUCWbSAVgIKOMZMtQnS9GQfOj9/k/B19erxsg5+tVEF9
	 tErqEkwh8aCVGfa1iW8VmpbBbwBAr5tPjtRYiqbvs+/1z5OGq1pxKZh+GqsWq0LV2FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMSy4pAh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88C6606A69E;
	Tue, 15 Dec 2026 02:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hMSy4pAh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300346;
	b=JtvtUx+DKKuNGcAmdTJqhBMUkeFDOXnK6rfYRzDJ7MQsgR6RmS7HNFLhUbmtXsUnKQMq
	 zZd3fdvUx2ZZfEyoriveKZEBjPW81DRWwaTA9i+64oEkI7ZM8mFMRx7m2KJr7ilX7XqHg
	 3xryMZti7l3RoVqKna04fukEPrjR25IZ2zk1sL+63RQ7ESzYf9Q7Nrg1QHdGT3L0V7S8H
	 LK9vTl8SQ1Fur/JJidl3MuxT9/DDSkEpW/b+95xY/Nr3f4F+Dq3s2tzYsUldhKH66PkoI
	 8ZvqraPM3wdh6sKkHYpkuKifDcJ9fvjuHX/HxqF2cOMbY59rOjhWO0SmvJbEIYw79Lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sRVjD/bDGhP6GL0DrHTBmZUHktajGvmCHpH2ecwWjSY=;
	b=m2aakwhauwUBoCbou1dDwMRbgiIWrmszS7AxR/yan81Dty6nohk4HFdxPocOZPhdG//i
	 t1058n60Dlp+IoYulzOzkbFNwalQJxIVJI5pRA+gZb4/zeOoJ7YBFU3gVrQOKt8nIAORU
	 2LeDp1Bfk1cyFtbZhTjgen/whpkCFd3xdTWEPeAwrCIeqYg3W3oiHxYdMxmPpcXrUsa6I
	 d0HqjmMRSsMy5lC7vWQgRXOFMuPYTJFInxCuA4inanpsBOqkwHwZKG+2gwNHXbbjAEGVg
	 0cBJTGi5IS6SMXHGBK04ZB3x4t1094BuzrnALhC0BkrIly6po8fDlvsPrszyZjjejTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 662EB1F01567;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300346;
	bh=sRVjD/bDGhP6GL0DrHTBmZUHktajGvmCHpH2ecwWjSY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hMSy4pAh3IWc9EvKMH/Urwd1/wgKGnW/fNLJaWPq16JmHO9qIPkRbMreVfgwUeirV
	 igUHiBDaztRKbgcBcSIkSAXYhn7tlF1rJXONlZHyDqVPLKD+kTOSoxb/eGtXU4ycRq
	 OSYi2s0a25fK51QpYp46M/eGjR7ZLsG/Jjq6ZmQ6tOVtmTZ+04EoFdYZtfPsWs1cfX
	 zs5RGRM/iS8uIImsCa2vqZDstAT6/zBt+KtJFalAm0b9jDT28NtStY5Kqs7EWDqOel
	 F3IYExxOq5bhr73n4sBEy2BaknbgJTlnwihiIpi3oLIAfP0c7m/SRK1LXg7pPPKAeF
	 T3fmdKnSwK7rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E55BA53F08;
	Tue, 15 Dec 2026 02:05:44 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 14 Dec 2026 21:05:43 -0500
Subject: [PATCH RFC v5 3/4] ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing
 from the initialized size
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
Message-Id: <20261214-b4-ext4-eintr-v5-3-8472d845919d@northecho.dev>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
In-Reply-To: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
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
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=1998;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=ZN1Kv/drCw1izsID5ErP3/cQZ5OvG/XD0+ISDKUJvf4=;
 b=zcNDKnFX1B6oMr3PWWmAgAZ5Uynl3uOWlGBEVjnODjkx6KrvwCD0k9rt04faK1oXU9AzADIH0
 JoHvVGmiFXkCMfVjxArqgqFmU08jewW85IwJgNFI+MjNrJJVKeuKpHS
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
a write or mmap past it. ntfs3's ntfs_fallocate() can zero from the
initialized size up to the head of a hole punch. Where the blocks are
allocated, iomap zeroes all of them, and the range is as large as the
user makes it; from mmap this runs under mmap_write_lock.

Pass IOMAP_KILLABLE so that this zeroing still stops for a fatal
signal after the next patch.

Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/ntfs/inode.c | 3 ++-
 fs/ntfs3/file.c | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 6a12ea170280..26c6d90da6ff 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2597,7 +2597,8 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL, 0);
+					       &ntfs_iomap_folio_ops, NULL,
+					       IOMAP_KILLABLE);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 91c7ebd40378..050cc652a0bc 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -320,7 +320,7 @@ static int ntfs_extend_initialized_size(struct file *file,
 
 	err = iomap_zero_range(inode, valid, new_valid - valid, NULL,
 			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL,
-			       0);
+			       IOMAP_KILLABLE);
 	if (err) {
 		ni->i_valid = valid;
 		ntfs_inode_warn(inode,
@@ -560,7 +560,8 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 		if (tmp > from) {
 			err = iomap_zero_range(inode, from, tmp - from, NULL,
 					       ntfs_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL, 0);
+					       &ntfs_iomap_folio_ops, NULL,
+					       IOMAP_KILLABLE);
 			if (err)
 				goto out;
 		}

-- 
2.56.1


