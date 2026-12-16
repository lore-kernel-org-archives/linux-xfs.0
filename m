Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418196;
	b=b+5ogS1rsr62h1etqAdmALkp8Fkty/e/TUIybsj2x2haWOWucFPSTj5MI2WnQE+Np3wX
	 XjhbQtcyjjdlV0lIXoEkkt+03mdZH5qwom+tbqx9dMt4Rne7h0JSQsBBRUoa6Cc0GRcYA
	 ttbejsH0xs0uQ6p15JEgM5f/BlO6WMXMyyvWEiBwO7DiTXGibp8U+NAzc5EU+WikW3oF/
	 0Q4zMsz/1nFdw49o4Lwy0gKCGLUNM9jtGyGrTiRmjqtgAnQenZySeC5ouH6GZtP8LC5+X
	 Gn2MoiSdNC/aeCCFJRrhsLN90x9pmuTp/DUn5jFhyW+eNrt9Ko7aF+1OTcnhEn0Trgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418196;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/8x62CE9yax/HLkOtPG2YoEEo5PhFY8zjvUk+VFEPP0=;
	b=fBm3nlTddEEEuN+KPVtPzEfRHgYas8JpUmGGE3FljjsXD2/kZEa6llsdZS8YApd0LlTC
	 NPwfFJuTsxS5P6rYwi+YEWWqDr4Ul65eKlVq0eWDGASkGpdkgIXyjBT5T538kw1sMRlxJ
	 cxdEDb8IwNpK9XsgefTss1Rzp2xv0xZc2Lt8ryr8eOStCNt/aHsxlDWXm46KvmNfKmmdq
	 gNs6NNV36zE05WXweiaQ3Jw1+Hq1S8Up2AbtAGl4E/DS7pjAhd/9mLa3PAFQSRRJeDGcS
	 AkivLzQKk+KnHUJDDXRoxVysQ8WhgD8LGxrsTRyDR7vD02bZBrpZWUqZMvWOLkY4BdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C145606A321;
	Wed, 16 Dec 2026 10:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C145606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jq9df4l06z1rqj1;
	Wed, 16 Dec 2026 18:49:10 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id B26DF40AC6;
	Wed, 16 Dec 2026 18:49:51 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgBnUZjHbCJr3LYtBQ--.8987S4;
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
Subject: [PATCH 0/3] iomap, ext4: avoid unnecessary writeback on punch hole
Date: Wed, 16 Dec 2026 18:39:08 +0800
Message-ID: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgBnUZjHbCJr3LYtBQ--.8987S4
X-Coremail-Antispam: 1UD129KBjvJXoWxGF1kKFW5Xw18Kr1fWF1rWFg_yoW5GFy5pF
	ZxKr45KryDuay7urn3Cw4Iqw1Yyr4xAFyUGayfJ343AF95u3W2gFyjg3W0vay3Grn3JryI
	qr40vrW8uFyYyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9014x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x0pRHUDLUUUUU=
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

From: Zhang Yi <yi.zhang@huawei.com>

Andreas Gruenbacher reported a concern that ext4's iomap writeback path
can race with a partial folio punch hole and corrupt data.

When the block size is smaller than the folio size, punching a hole
that partially covers an already dirty folio first invalidates the
partial folio and then removes the file system mapping and frees the
blocks. However, the folio may not have an iomap_folio_state (ifs)
attached, for example when it was dirtied by a buffered write that
covered the whole folio. In that case iomap_invalidate_folio() cannot
clear the dirty state of the sub-blocks in the partial folio, so
writeback can submit I/O for the blocks that are about to be freed. If
those blocks are freed and reallocated to another inode before the I/O
completes, the writeback silently corrupts the data of the other file.

This issue does not actually happen at the moment because of the
workaround I posted in '3c612a5720942 ("ext4: drain writeback before
removing extents on the iomap path")', which drains writeback before
punch hole frees the blocks.

However, after discussion, we think it is better to create the ifs on
demand in iomap_invalidate_folio() so that the ifs is guaranteed
to exist when a partial folio is invalidated. Then
truncate_pagecache_range() clears the ifs dirty bits under the folio
lock, which is mutually exclusive with writeback, so ext4 can then keep
its previous behavior (before the iomap conversion) and stop doing
unnecessary writeback of the data that is about to be punched during
punch hole.

One thing to note is that for a dirty folio without private data,
folio_needs_release() is false, so truncate_inode_partial_folio() does
not call ->invalidate_folio() at all. The ext4 mapping that uses the
iomap buffered path therefore needs AS_RELEASE_ALWAYS so that
iomap_invalidate_folio() is reached for such folios.

- Patch 1 makes iomap_invalidate_folio() materialize the ifs for a dirty
  folio before clearing the invalidated range.
- Patch 2 sets AS_RELEASE_ALWAYS on ext4 mappings that use the iomap
  buffered I/O path, and clears the flag again when the inode leaves
  that path.
- Patch 3 drops the punch hole writeback drain workaround from ext4.

Thanks,
Yi.

Zhang Yi (3):
  iomap: materialize ifs when partially invalidating a dirty folio
  ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
  ext4: drop the punch hole writeback drain on the iomap path

 fs/ext4/inode.c        | 22 ++++++++++++++--------
 fs/iomap/buffered-io.c |  7 +++++--
 2 files changed, 19 insertions(+), 10 deletions(-)

-- 
2.52.0

