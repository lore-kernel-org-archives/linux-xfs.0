Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433717;
	b=zU67jqPBO+PIxOeSxp4oBcqrPVeI/7kliKzRA3F3I9UvHG0HLUCwLoSWrIj2BJrXjl5h
	 nhTHgWNTaJT6khQpdgRI5zEEkSA9vs2axYipyuccphYSZamlwsijdBwXupNYraOIilUCn
	 OJCSrlI8/97JDKlx4qgIqbzOXw+jRYFQP/qRrmAvuxIXJoYkd0QPE8gZJjK3Hn54E5Q3i
	 SVOEI9yTEwfDDruyATuiGhTAaoLW6IwK6hlxIFzhZ5svJ4npE+gll1d93NSO86lqZVRD4
	 o89OPPbB2og4ywam/JF+fosjX3ycULtV94cfEOlICg0GycNSA6srVKxqPsDUZo7/1mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433717;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GT3JMP1NX7dIzOsMHBuIOJo8PypQQsaya+rI1znwl6Y=;
	b=q2nSrbe0wwRwyHUjzf1rbFTIkM/YOuJL+VarpRD5MdKTXlCVMEoQTvrmJUJgu7Ro+cv7
	 UmQjZ9OA+mFx0DcQMx0nsGfWlbm+KGSQOnTspKS+lFLhZoz7IKaPqQ1RCpQgDRh536NgK
	 JDZ1HeSuD1ARpA6LsGw4UUeXKS8uZwhBH2I5dpLze2sz+hB8WWOKN6x6C10764epMTa7V
	 4A3CEQTq3aVjR/eDvEli03PJjA7RDdjNEAi0uRCqZHjv/t/NEH7EX+LKuFZB3Ecs/qaXH
	 RcXUAkEb5zZaQjfcOWqAcsv0cChHJ1hJdoiXLUJxBhcNKEdSEFYLoFE+hkn2ArrYmRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13251606A32F;
	Sat,  5 Dec 2026 01:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13251606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jh9Yd73Bjz1rqd8;
	Sat,  5 Dec 2026 09:21:25 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 74445405FF;
	Sat,  5 Dec 2026 09:21:46 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgBHhPMoZxNrNOv1Gw--.45158S4;
	Sat, 05 Dec 2026 09:21:46 +0800 (CST)
From: Zizhi Wo <wozizhi@huaweicloud.com>
To: brauner@kernel.org,
	cem@kernel.org,
	dgc@kernel.org,
	jack@suse.com,
	djwong@kernel.org,
	hch@lst.de,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	yangerkun@huawei.com,
	chengzhihao1@huawei.com,
	houtao1@huawei.com,
	yi.zhang@huawei.com,
	wozizhi@huawei.com
Subject: [PATCH] iomap: cap DIO reads at the last block of the file
Date: Sat,  5 Dec 2026 09:11:50 +0800
Message-ID: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:gCh0CgBHhPMoZxNrNOv1Gw--.45158S4
X-Coremail-Antispam: 1UD129KBjvJXoWxGr4xZF45JFyxAr1UZF4UXFb_yoW5Gw1UpF
	n8tFyfKrnYqrW2qr1xZF4rAw1S9w1rZF17Xryrury5uF1UJF1agryrCFyYvayrKrn7Ar4Y
	qFs0g34xGr1UZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0E
	n4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	tVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU17KsUUUUUU==
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/

From: Zizhi Wo <wozizhi@huawei.com>

__iomap_dio_rw() only rejects reads that start at or past EOF. A read
that crosses EOF keeps its full length, so the bytes past i_size are
still processed, and a hole among them is zero-filled into the caller's
buffer with iov_iter_zero(). Those bytes are reverted after the loop and
never returned.

The extra work also costs performance for every iterator. For a
user-backed iterator it can also fail: if the pages past i_size are not
writable, the read returns -EFAULT instead of the bytes it did read.

Cap iomi.len at round_up(dio->i_size, i_blocksize(inode)) - iomi.pos.
iomap_length() bounds every extent operation by iomi.len, so nothing
past the last block is read or zero-filled.

i_size = 8K, block size = 4K, read at offset 4K with length 8K:

             0           4K           8K          12K
             |            |            |            |
  file:      [============|============]
  request:                [============|============]
  returned:               [============]
  old:                    [= 4K data ==|= 4K zero ==]   <- extra zero-fill
  new:                    [= 4K data ==]

Use i_blocksize() and not the device logical block size. With
IOMAP_DIO_FSBLOCK_ALIGNED, i_blocksize() is the unit iomap checks.
Without it the unit is the bdev logical block size, which is only
known inside iomap_begin and can differ between mappings (xfs rtdev,
btrfs multi-device). Rounding up to i_blocksize() is still correct:
those filesystems reject a block size smaller than the device logical
block size, and both are powers of two, so the rounded length is a
multiple of it.

Truncating the caller's iterator would give the same bound but is not
safe: btrfs and gfs2 reuse it after a partial read and i_size may grow
between attempts, so the part beyond i_size must stay in it. Capping
iomi.len leaves the iterator untouched.

Signed-off-by: Zizhi Wo <wozizhi@huawei.com>
---
 fs/iomap/direct-io.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index f00b0841fdd0..b1a6583b57fb 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -738,10 +738,20 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 
 	if (iov_iter_rw(iter) == READ) {
 		if (iomi.pos >= dio->i_size)
 			goto out_free_dio;
 
+		/*
+		 * Reading or zero-filling past the last block of the file is
+		 * pointless, and the zero-fill can fail with -EFAULT on an
+		 * otherwise valid short read. Cap this call at the end of
+		 * that block.
+		 */
+		iomi.len = min_t(u64, iomi.len,
+				 round_up(dio->i_size, i_blocksize(inode)) -
+				 iomi.pos);
+
 		if (user_backed_iter(iter))
 			dio->flags |= IOMAP_DIO_USER_BACKED;
 
 		ret = kiocb_write_and_wait(iocb, iomi.len);
 		if (ret)
-- 
2.52.0

