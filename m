Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514506;
	b=D2ah0GJhoOqAxSJMCaXAYnhClIN7gu9AYJGCN034aW8F+qVf5bQWiCxXJRCaIVgo/K3X
	 nnZHREOKvlbKKZYIlP4nJo44M+4sXLIIhKj7zGNC+mP3vi7Oc4UKRF+66JKMhcQ2bjXbx
	 8gtkQZus0GtOA0Sa2xtvpEOoTmUzqVzr6SR3cbfzoS7n+oPl+/7P8tY6tyH+VT2nagNLD
	 RZp9tf8GsOZHyqd2lz+QNYGXr5cFFL8zx21a8JNzP36VkExq5zbE7DWYNJEIKiDd0xcUc
	 BRRp8WTWuuAJBVyPpyAHLsCfkzb27xQYKgUmOlmEP4yaSV+JzwRi1dgAkOQwuEKoQxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514506;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v+lHBlnil5eZV3rx6+Se0rrk0rXy6L1wPwnMhcHlr5k=;
	b=5LmITaecJHebET5qu6MsW1VOFgeA3fAHLI/90PtgLcKjLyX6u0J+zoYIhvajRvaRaKNP
	 P0lWcBt65TDlQmnnNrmWpRLGOjtXDPYOSk4kKplXGeCCWO9m/nWYnWcRca+2ZBJYXNdlw
	 Epk5QQXqPMkOmMSzwYCTh3TbBNRlhBPJtA9omIqAoD757i5bQy87bUZ4UDkMV+CscebrX
	 p+MtIpWj7r+cOLmUS6UQpHxE0WAEc90Snte1IYYxvKqj9jiwzB3xgrZDt7gv0n9Tz+FUi
	 Mz/X8bIhxoUXHjbNNZPKPQ2ai7v/LtHQNV3VILDFaV5bxesag0zn4h8ImaCq+P+rZJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HieJZMdc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4C4606A339;
	Thu, 17 Dec 2026 13:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HieJZMdc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514506;
	b=IG6yzsuHt7uetZgOvFHVS6tqn4MuVy/5M4YZpQi21WuaontGQgDolJNvESgjhjjUMwGo
	 Gwx2MXkMTbfywBeUwEeJ/iUCuNcbV52yzd6J+dSKEiHuCCkPRpm3dDCXB0VM/vU0RqOqJ
	 arK6efhkrWYCaseA7AkzxAOmuzdTYsocsW6aj31y+phHR3RtOD0NR5XuCS6WonzbsrMxY
	 Ffojbxp12qzN/Q4tr2WZPb3f8lPgtMfd75jyc0nbX6c24EIyVIMjI3PrBoPt97QwFOWqC
	 j1Ky8H7J+rbwZ24SexEtzQtzE/Pt16OVSrBr6vcTaC2A+WaHAq4DSOPAyEOZJje6dNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v+lHBlnil5eZV3rx6+Se0rrk0rXy6L1wPwnMhcHlr5k=;
	b=QvcCd+RSQ1yXkGub6a4gDc23NCdpZT8Gr5UWJApaDBTjqAo2sKgt6ZO3r6Dm7Wtd1+Di
	 r/avII5BekEaBj1zdecPkhu9GLghxs3cuZRuzWEg/Luguabwq+rYYvp1Lj/pCAiPchh4B
	 CqTZLdJEq/U9Vj23nJQdnCsti+kV0HuGBU5D1jGcTTUeI8mgS+jLl6Wc4vXuNUOc6aOZT
	 T+Dn1SG+2Ig1/Ct/ggKNfeK6DHd0Xf/75oVeFPLVh8JdxdUc495lkFvZrEVWqjAw+Dn13
	 v1bC2bXApTSZIEXX0nrvZgfIVtkx4Sk6+OdsV0V6mfkRYwOB4/ZqALgOOQyE/VkFFMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C9EB91F01567;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514506;
	bh=v+lHBlnil5eZV3rx6+Se0rrk0rXy6L1wPwnMhcHlr5k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HieJZMdc9AAufZdcEsOKL7yxSDaUtd//N5cJ/bb5FthxenUMFvVMSfG92p4ycHUzf
	 PGFhf88jGZoofoxLEUXPuF9hCx0ajT/yTizi/7esXUjBzs+r5kVdcLUO+xnkBMA8Hh
	 0PGF+NL8fW36r/DhMVPjMiglRAncl6GOiQNqNI7tAwiQcaj4Rx4gfpejfa3SPbhMgt
	 41jKgW0bEhupXqkrMMjEhJdzQO2Pg11poDg77eYZbChoFRV0Jxuj/0yIUmm48XwD7P
	 Yzu/urCzWg1pDNRlmCgerVHVXefpzxEdLM5t7PCo2G81r0adEAuiaUoY3PB0VDVcZO
	 VgDjWr3Y5//Zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 54AFF54CD5;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:57 -0500
Subject: [PATCH v6 3/4] ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing from
 the initialized size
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
Message-Id: <20261217-b4-ext4-eintr-v6-3-f54730d2cbb5@northecho.dev>
References: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
In-Reply-To: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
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
 Christopher Lusk <clusk@northecho.dev>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=2043;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=niAWEg1e0gWIjK5P+wFWZILSJ4uo9h9NA/nBRmJjL4g=;
 b=1HvJPn5u2OH+DZgRyfK6guYBPaOIufipqQWefsK6dT14yJXQMJkaRKp1NrK6oZIJVgb1r0k7B
 3/t8j3CzQZLC/D3Fx2EjYNTNX+R8ysKIcAOdKkilM2UjdpSWSGAZuTK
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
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


