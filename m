Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418201;
	b=M9O+XEj0fSahoZXH6sitCUc38t/TiSDDRWBAU7eMXQrCovOJ82vGBOUCU7ESWNw1nPhy
	 +6iYL3jeJd4yrt2R20YFeQhsWTJTcPKtmYSXib2EWvseOSlOyJB0kSJsUYLhFnRNC8OB/
	 SlNpxalRtsrKY2rYMKOQ+gxNFQqdSmyhoj72dz4DKmg5ieuI6rV2nyONKpEATY62A5xT8
	 59efUnXj6w65w3n0DB00oxTEfO6ODLvQ/cBwMe1SFbjTI0xYKyO2Tvv8f7FcyOLXBlq3N
	 BbJpMCuuqVLzx4abX+h3iBlVn51ojif9JZcGrjj5WeEJrDsbRQ3qpK82k8SNRmeGxew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418201;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=vmsaK6PQWNxHt6m/1aczjx+f6XkgvD5EyaNVImTp3F8=;
	b=cq6xWIPRDtA2KzNt5KIEYNlj8Kbvp3KfWOZ1IdSZunEf/W3LeGmPfRE/0rK7KgB7Q6uX
	 qLJTt77rpG0MpfsmujHu0kdrxykI66IIT9fUgpam0Y+HfkpKBYUgt6nSyGzqDgrBZQXJA
	 BUhXjWiLbQ64qxGdKCHjEO3gM+3YVzyHu5NVB3GIo6CtpLASKyHui5c0yZIFYHUGG6yuX
	 ZZA4iiU7y5nH0eBv5y0FNfTThsbrrVv5i6TQjlMYlpi6inAFj0VzaqBVjWw9TWxS6a3xk
	 4Q6VquOzXikTVCXTcTig9lAvhrZJZeNJtc/3twCpcztrI+Ly30VQyDPN9lNG1V+h5LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFA2606A32C;
	Wed, 16 Dec 2026 10:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EFA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jq9df47LYz20S5;
	Wed, 16 Dec 2026 18:49:10 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id E5D2B4056B;
	Wed, 16 Dec 2026 18:49:51 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjHbCJr3LYtBQ--.8987S6;
	Wed, 16 Dec 2026 18:49:51 +0800 (CST)
From: Zhang Yi <yi.zhang@huaweicloud.com>
To: linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	agruenba@redhat.com,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	hch@infradead.org,
	brauner@kernel.org,
	yi.zhang@huawei.com,
	yi.zhang@huaweicloud.com,
	yizhang089@gmail.com,
	chengzhihao1@huawei.com,
	yangerkun@huawei.com,
	yukuai@fnnas.com
Subject: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
Date: Wed, 16 Dec 2026 18:39:10 +0800
Message-ID: <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgBnUZjHbCJr3LYtBQ--.8987S6
X-Coremail-Antispam: 1UD129KBjvJXoWxZr1fJr4DGry5XFW3ArW8WFg_yoW5XFy8pF
	98Kw45GrWDX3s09r1xXw1xXr1YyayxJ3y5Ca4fG3ZxCrW5G34a9F4UK3WjyFsxJrZ3Xa4I
	qF4j9F4UW3W5C3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmY14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjTRNiSHDUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

From: Zhang Yi <yi.zhang@huawei.com>

iomap can now materialize the ifs when partially invalidating a dirty
folio, but a folio without private data is skipped by
truncate_inode_partial_folio() before ->invalidate_folio() is called.

Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
so that iomap_invalidate_folio() is invoked and can clear the invalidated
range. Clear the flag in ext4_disable_buffered_iomap() when the inode
leaves the iomap path.

Note that the flag is mapping-wide, so folio_needs_release() now returns
true for every folio of the mapping and filemap_release_folio() no
longer short-circuits to true for a folio without an ifs. Instead, it
reaches iomap_release_folio(), which returns false while the folio is
dirty and calls ifs_free() otherwise. One side effect is that a dirty
folio without an ifs can therefore no longer be split, though this is
also consistent with the traditional buffer_head path, so it should not
be much of a problem. Most of the other paths that could be affected
already test for dirty folios themselves, so there is no practical
impact there. Clean folios are unaffected since ifs_free() is safe with
or without an ifs.

Co-developed-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
---
 fs/ext4/inode.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..0a4793c7f71b9 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -6260,6 +6260,16 @@ void ext4_enable_buffered_iomap(struct inode *inode)
 
 	ext4_set_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
 
+	/*
+	 * Let partial invalidation of a dirty folio without an ifs reach
+	 * iomap_invalidate_folio(), which can create the ifs and clear the
+	 * dirty bits of the invalidated range, and avoid the race between
+	 * partial punch and writeback, which could otherwise write to freed
+	 * and reused blocks and corrupt data.  DAX doesn't use that path.
+	 */
+	if (!IS_DAX(inode))
+		mapping_set_release_always(inode->i_mapping);
+
 	/*
 	 * Install the iomap end_io handler on the shared conversion
 	 * work.  This is safe at inode initialization and during the
@@ -6274,6 +6284,9 @@ static void ext4_disable_buffered_iomap(struct inode *inode)
 {
 	ext4_clear_inode_state(inode, EXT4_STATE_BUFFERED_IOMAP);
 
+	/* AS_RELEASE_ALWAYS is only needed while the iomap path is used. */
+	mapping_clear_release_always(inode->i_mapping);
+
 	/*
 	 * Reinstall the buffer_head end_io handler on the shared
 	 * conversion work.  This is safe during the buffered I/O path
-- 
2.52.0

