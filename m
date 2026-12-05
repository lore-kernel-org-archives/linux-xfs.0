Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433718;
	b=b0O4uh00WTVT860QG35CMia4bDEDsMdwPz27xjG1Z0ghWriyM2dcRpsp0qXIskdK6QoZ
	 CFazwcqqTHaRD7JMWFAOYxBY03YT8GAFc+JKiC3uN1keje4O4oe5HqUlwW04H6ijeZXJG
	 4mk9+2cKSGerZnK+FAhAqqujpaOPBG9lf8efreimgsq44CXKKIEMggR8eoyTal94oePPN
	 1suLjQ/tGNMSaZNuUrB9Nc2ar+BVvqLaVJ1USD2/41eAxb4/ScbwNcmmhMLCn3Z7XGz7n
	 mr6gfMMjZcNFoF+KoD8c0T/JpC6pIVaDVEdMBeITvxZC90ktkCTbYQAlqR3NaO5COBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433718;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GT3JMP1NX7dIzOsMHBuIOJo8PypQQsaya+rI1znwl6Y=;
	b=a5qm3yRuMgU3TtuYtKXVNonmD9KnuodV0FHbqCtJL2Ow+kR9aj9USkT4XfzhYCTSdntK
	 r9vdzRfwiLfnuteIpPxsAv8oOsa0qdlZVGXEWUh3HsL0D4ntGDJfDzQar561sD71z/Odo
	 i7YsZYHZEn328+e7ZMR+hMFIFoED3Zj52d8PY8H525OE1uIfX2DuajmKtYha0KP+T+Ous
	 5JBlkKSZDMfbfwW7+MoAhuiHvp4nkeHYmEdtNTlrmhG8+B46Hce24zYyU+4i6HgtPUv5B
	 gOpSG208MkR8lEP/TIBeDtbmHPrmIgxoNlYuobKHXW+/GILTWm45ZRxcZOXuKPiXzvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15B9606A32D;
	Sat,  5 Dec 2026 01:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jh9Yf0d3Zz1rqmH;
	Sat,  5 Dec 2026 09:21:26 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 8BDB34056D;
	Sat,  5 Dec 2026 09:21:46 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgBHhPMoZxNrNOv1Gw--.45158S5;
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
Date: Sat,  5 Dec 2026 09:11:51 +0800
Message-ID: <20261205011151.3117141-2-wozizhi@huaweicloud.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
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
X-CM-TRANSID:gCh0CgBHhPMoZxNrNOv1Gw--.45158S5
X-Coremail-Antispam: 1UD129KBjvJXoWxGr4xZF45JFyxAr1UZF4UXFb_yoW5Gw1UpF
	n8tFyfKrnYqrW2qr1xZF4rAw1S9w1rZF17Xryrury5uF1UJF1agryrCFyYvayrKrn7Ar4Y
	qFs0g34xGr1UZw7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUGw
	A2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	W8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMc
	Ij6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_
	Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI
	0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
	67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MI
	IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
	14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU3cTm
	DUUUU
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

