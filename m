Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047842;
	b=2FljgkG839O9Sh6/5Ad8hseG+EFngQUnuhHZi5fsTwg25BIlPZjtJTImzg/BXs8cA5s6
	 rDxEgGE1eMKE8nqDb1npsq6xcI/TVcNdPcLrkuAW3bavZi5rcQZO2wtewEC9fQcRu0AVo
	 xnGJXuTkjy6D/4BdOm+HLinTiZCdYauA7JSdVxxRwztXduS6LzxIK1gXDLb2NKdWiNbxd
	 XPGGDP8gvWEXzZ159FyircG0FWfihiBvcAUkhy/tk8Bp5BC3GGlmbBIYv15HLdD9gLSef
	 39gHi5C12UjcIzMtcxOskSTI/yFMVM7ihvMqqwRRV4BS+qBNNQAbC8nthfuv1ErLafw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047842;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8fhN4hwWstM3M5JPIq+9MKHxG1lyCbqIyCG0RA/NalQ=;
	b=l1uF6BMaBLxBYbIYOZ8i52iaVSzzlov6jZYeSZglZG5JeZ4n3LtW7H86FZN6DC+fMjj0
	 ej6tVfPtvadqcF6F0ImMGe/N5KKsv1IQoJzTUpwJhBIoVZ3Y45eu1glAe9AfOmlM5SUpA
	 FyS4SCwLsvofFFi2BdYIfbvZcy63FAcbp3se2692lx3NDKigp97E4KOG7UZgz5UJAl34d
	 Sorr89s5CMEe+WmACbNu/vHJwcPZLPal2BfH3P+hR4mt5OkTZ13xWndtU518U2C0bylts
	 knfhgwWo2XJVSdcU5L6777weshxqYBSO2gW5emMkdxwGbY4WvPKi7iYyLxxkc0t5dvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B67606A320;
	Mon, 30 Nov 2026 14:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jdQsD4ZF6z20gJ;
	Mon, 30 Nov 2026 22:10:24 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.128])
	by mail.maildlp.com (Postfix) with ESMTP id 55DE140900;
	Mon, 30 Nov 2026 22:10:37 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.85.155])
	by APP4 (Coremail) with UTF8SMTPSA id gCh0CgAnZPPbgw1rqkqlGQ--.57952S4;
	Mon, 30 Nov 2026 22:10:37 +0800 (CST)
From: Zizhi Wo <wozizhi@huaweicloud.com>
To: cem@kernel.org,
	dgc@kernel.org,
	djwong@kernel.org,
	hch@lst.de,
	linux-xfs@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	yangerkun@huawei.com,
	chengzhihao1@huawei.com,
	wozizhi@huawei.com
Subject: [PATCH v3 0/2] xfs: remove duplicated lines
Date: Mon, 30 Nov 2026 22:00:56 +0800
Message-ID: <20261130140058.2600810-1-wozizhi@huaweicloud.com>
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
X-CM-TRANSID:gCh0CgAnZPPbgw1rqkqlGQ--.57952S4
X-Coremail-Antispam: 1UD129KBjvdXoWrKr45WFy5Zr1DKr47WF4UJwb_yoWfJwc_C3
	93tw1kG34UJF1xGFs5KF4ktF1DtrW5GrsFya4qyFWSgr17JFs7XrZ5JryavFyYka93J3Z8
	G3s8Z3Wqkr1ayjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbzkYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E6xAIw20E
	Y4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28CjxkF64kEwV
	A0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x02
	67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0E
	wIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E74
	80Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0
	I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04
	k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7Cj
	xVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07UAwIDUUUUU=
X-CM-SenderInfo: pzr2x6tkl6x35dzhxuhorxvhhfrp/

From: Zizhi Wo <wozizhi@huawei.com>

This series removes two duplicated lines that were added by mistake:

  - fs/xfs/libxfs/xfs_ondisk.h checks the size of struct xfs_attrlist
    twice.
  - fs/xfs/libxfs/xfs_rtgroup.h declares xfs_rtginode_irele() twice.

No functional changes.

Changes in v3:
  - Split the changes into two self-contained patches as suggested by Christoph.
  - Drop the Fixes: tags that were added in v2.

v2: 
https://lore.kernel.org/all/20261126135947.2820748-1-wozizhi@huaweicloud.com/

v1:
https://lore.kernel.org/all/20261126122229.2281679-1-wozizhi@huaweicloud.com/

Zizhi Wo (2):
  xfs: remove duplicated xfs_attrlist size check
  xfs: remove duplicated xfs_rtginode_irele declaration

 fs/xfs/libxfs/xfs_ondisk.h  | 1 -
 fs/xfs/libxfs/xfs_rtgroup.h | 2 --
 2 files changed, 3 deletions(-)

-- 
2.53.0

