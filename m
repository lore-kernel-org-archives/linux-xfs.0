Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111425;
	b=B6AhC1IWow09G3/3vgnifHTfZKkPuv1fAm+FFV15yYhesvS61iA2C1WznvWz6DxVv7bI
	 QeSwwR+58QXjgPN5smvCNbs9aGa9NZ9nohyOZkurwiSKE/uMaa9/j7ZT7Ry6p3dCppfxG
	 5hLPn/0gGJdN9rsC94b/OwXKsP0rWHMS/L/YL0rhN8Dn7uGk480M15fvJZ7tCnkhb+4v3
	 kKE5rNh9mkMZE+SwuApThvxN0HDq03Tvfiq4wmsitnj6Gdo9kP4x8Wd+lVSoZj0K26Wgd
	 nCAcfwvgETxePC8eQYkup5wk0Xn0neP2LN+OrERVySsUU9iJxacCJ8DUqpt+/v8MNfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0Uzdhf6+aD2eRcAmpK9Hs2hZy7Zj23Wr4mKRrofncd4=;
	b=capaKMnVGIMounvwKILp5jRQnEgj6XdbxcoqWaVAaJ8nBhcGvbsh1b+lidQU3VxkQ7Mj
	 zQe9ZQ3iWFyq4+ImC7M+WAYmBCxJqzGOSXoSYEbwGJ/KSpD4qJNKnrors0WodVXRfoBIg
	 H4xIm0AoByarPHMJkZqcOj+1fpnPBbWT//7we2lEnzannl35taG4DWKlmCIIYBB8W2zox
	 SmkVt+64s9cl1GXu/Im3tHkIt+lh2jHICxHrpkrQ60WKVJTheFdzulbfTXre6CWfn99Jl
	 +6De8HUY/Vad490p0k47bh/GWlnAFT5DVMiWtVM6+BC9uNQQODx4qmfLjXD17ViVn3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zk22eLV0;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEBD606A320;
	Tue,  1 Dec 2026 07:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEBD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Zk22eLV0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0U
	zdhf6+aD2eRcAmpK9Hs2hZy7Zj23Wr4mKRrofncd4=; b=Zk22eLV05oavXdgHxc
	6uViEhCZ2xmkzb+jhoFBnPf/TshYTZeYu61Uw0DxdkGELHuljV0aXi89ZjKSdiUK
	oV8kaQVOLyHyq40ECiBtOmttZPB5RaTOxf/m3hM9DZp8ObS0BBiei2gI3zMzIfYP
	g24aB2ONB44Kl45uCZBaoHezY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3_7cbfA5rZzUfLQ--.2952S2;
	Tue, 01 Dec 2026 15:49:48 +0800 (CST)
From: zhangshida2026@163.com
To: Carlos Maiolino <cem@kernel.org>
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangshida2026@163.com,
	Shida Zhang <zhangshida@kylinos.cn>
Subject: [PATCH v3 0/2] xfs: optimize getfsmap by reusing and advancing the refcount cursor
Date: Tue,  1 Dec 2026 15:49:45 +0800
Message-Id: <20261201074947.3338021-1-zhangshida2026@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3_7cbfA5rZzUfLQ--.2952S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZryDCF4DZw1DGF4DJFyfXrb_yoW8tw4fpr
	Z5Kr43Cw4Dt3WxZan3Cw1UtF1Fq3y8Jw48Xr9xGrW7C34fJryIvrs7KF15Z3sFkryfuF1Y
	qr4q93W5CFWktFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ztXdr_UUUUU=
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6ByEkGsOfBx4rgAA3z

From: Shida Zhang <zhangshida@kylinos.cn>

GETFSMAP walks the rmap btree in increasing startblock order and asks
the refcount btree whether each record's blocks are shared.  Every
record pays a cursor alloc/free and a root-to-leaf btree search, even
though the next query is almost always the next refcount record.

This series keeps one refcount cursor per group, positions it once, and
advances it with xfs_btree_increment() as the rmap walk moves forward.
Patch 1 factors out the cursor cleanup so patch 2 can add the cached
refcount cursor without duplicating it.

Measured with a kernel-isolated FS_IOC_GETFSMAP loop over the whole data
device (3000 reflinked 256KB files, mkfs -m rmapbt=1,reflink=1 -d
agcount=4, Kunpeng 920 + NVMe), mean of three interleaved A/B runs:

                      original    this series
  walk time           3016 us     330 us   (9.1x)
  xfs_btree_lookup    10.9%       ~0%      (% of cycles)

The full fsmap output is byte-identical before and after (6421 records).

---

v3:
 - the advance loop now stops at COW records to match
   xfs_refcount_find_shared() exactly (v2 could skip them)
 - removed Suggested-by
 - renamed rc_eof -> rc_done
 - dropped the summary-only init-helper comment and the single-use
   aglen and cur locals; del_cursors uses a local error flag
 - re-measured with the COW fix

v2: https://lore.kernel.org/linux-xfs/20261126013009.533557-1-zhangshida2026@163.com/
v1: https://lore.kernel.org/linux-xfs/20261123075048.3658960-1-zhangshida@kylinos.cn/

Testing (7.3.4, Kunpeng 920 + NVMe, mkfs -m rmapbt=1,reflink=1):
 - data fsmap byte-identical base vs series (6421 records)
 - with COW records present (reflink + COW writes), fsmap is
   byte-identical base vs series (245 records)
 - realtime reflink (rtrefcountbt) path exercised: fsmap over a reflinked
   realtime volume is byte-identical, 1000 shared records
 - full xfstests -g auto: 1166 tests run; the 29 failures are
   pre-existing/environmental (none use fsmap) and match the
   unpatched base kernel exactly

Shida Zhang (2):
  xfs: factor out a xfs_getfsmap_del_cursors helper
  xfs: optimize getfsmap by reusing and advancing the refcount cursor

 fs/xfs/xfs_fsmap.c | 144 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 119 insertions(+), 25 deletions(-)

-- 
2.34.1

