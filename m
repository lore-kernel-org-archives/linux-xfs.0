Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418202;
	b=wSvvfHhYps9hUtRUZ1uZq1ee44hsBwxnsfQ30bWU6DmNQdd0SGe6yiHyPxvmHyhbONJp
	 dGOEJ3RuOe4HBhKAYXAbG1woFDq/Zq+mHnc0o9AVjhGIFwlsPCqfmMD7QptFm0TMUdfdD
	 gc1jffQx188KIbGMPz1zdufV0m6ewlbCsZYSTD/XaJXi8t13wkvR1Xy+aKt/YQTbBayYD
	 Zk27TtkaJu8tMSv7nwf+I9FEGs/lvHuwpmf6V7ZsYGLHn2usO2Tg8owNBlN77Eld8vsKh
	 IAEJS8Vt6zKKzE1IhEpnWql9UUunvBGx0zmOPjKu8YWJumLLqnR46RsfV06g9YfcnXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418202;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=42kbr2GVwDiqc/oJGiMJBest7Pb4IBJFGZjBmRGwLnE=;
	b=2qOnZMCqQK310XFSIQkQilcLvQBM2pRfuW+DgWMDpIYAFzCk5m/BNrlK/2/BIaDTK/YI
	 /WOyNQL4w2Y/UaQ2r4+LrHMWhkzOIz+Mic71ZuTiEqLnkOTgMACkwb+MiUuE5vQ+wOyQA
	 CiObo2a6cqZdBS9ZS2L1uEOJnxP+9PtNYWPMUt0iENMgcyNOslJFiqz8CCdklnX4IUv9r
	 MRTFkLcq8b1LWgyIlm7FFJaQBt0btLs2mQKhPToh9voA1o7Hb0sSt11hPii834YtNmk3z
	 +NSY6BJjX73TP7wgiA6XmSLyeRVNzGBTCdnXrzKm4cq3MjhV2Tg+pfMSdwlR1+5g2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB02606A324;
	Wed, 16 Dec 2026 10:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB02606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jq9df55Mmz20RF;
	Wed, 16 Dec 2026 18:49:10 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 13CE040561;
	Wed, 16 Dec 2026 18:49:52 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjHbCJr3LYtBQ--.8987S7;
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
Subject: [PATCH 3/3] ext4: drop the punch hole writeback drain on the iomap path
Date: Wed, 16 Dec 2026 18:39:11 +0800
Message-ID: <20261216103911.3301249-4-yi.zhang@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgBnUZjHbCJr3LYtBQ--.8987S7
X-Coremail-Antispam: 1UD129KBjvJXoW7ArykJrW8JFW7ZryUZw45Awb_yoW8uFykp3
	sxK348GrWUuFyUCrs7CFW7Xr18Kw4UGFWUWFW3Gw13uF95Cw13KFWUK3W0va13Jr4fArW0
	vF48Cry7WF15AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmY14x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_JrWl82xGYIkIc2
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
	Ja73UjIFyTuYvjTRM6wCDUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

From: Zhang Yi <yi.zhang@huawei.com>

The drain was needed because a partial invalidation of a dirty folio
without an ifs could not clear the dirty bits of the punched blocks, so
writeback could still submit I/O for blocks that were about to be freed.

This is fixed by the two preceding changes. ext4 now sets
AS_RELEASE_ALWAYS in ext4_enable_buffered_iomap(), so
folio_needs_release() is true even for a dirty folio without an ifs and
truncate_inode_partial_folio() calls folio_invalidate(), which reaches
iomap_invalidate_folio(). It materializes the ifs and clears the dirty
bits of the invalidated range. This happens under the folio lock, which
also serializes with iomap_writeback_folio(), and
truncate_inode_partial_folio() has already waited for any earlier
writeback before invalidating the folio, so writeback can no longer pick
up the punched blocks. There is no in-flight I/O left to drain.

Drop the unconditional filemap_write_and_wait_range() added as a
workaround in commit 3c612a5720942 ("ext4: drain writeback before
removing extents on the iomap path").

Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
---
 fs/ext4/inode.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 0a4793c7f71b9..24bffa6534995 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -5397,14 +5397,7 @@ int ext4_punch_hole(struct file *file, loff_t offset, loff_t length)
 	ret = ext4_zero_partial_blocks(inode, offset, length, &partial_zeroed);
 	if (ret)
 		return ret;
-	/*
-	 * On the iomap path, partial invalidate of a folio without an ifs
-	 * leaves sub-block dirty bits uncleared.  Drain writeback before
-	 * removing extents so that any bio in flight on a partial folio
-	 * completes against blocks still owned by this inode.
-	 */
-	if (ext4_inode_buffered_iomap(inode) ||
-	    (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed)) {
+	if (((file->f_flags & O_SYNC) || IS_SYNC(inode)) && partial_zeroed) {
 		ret = filemap_write_and_wait_range(inode->i_mapping, offset,
 						   end - 1);
 		if (ret)
-- 
2.52.0

