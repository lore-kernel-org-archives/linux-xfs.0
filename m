Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560998;
	b=d7fvcIqGTAm/wQoXKcgA89dh8m8MXIE4STzsNv4bC+a32CVsuMVMmTsA5C9gZ7VrmsVR
	 kYb6RiQ2r9zKb31zgKmNOem4gqvENXlr2x8lfQIHcMT4VCGooqm+np9u33YQZ4mGOM4BB
	 QYYerkTgyCi0vtxuePQVWCJ/2ZGr2dDgHswKoVIfAouVy5SPbBbQ+un/JE9RX4ibkBstX
	 nMboAJ79Q3b6CWRPyzQCAdEsNQSsk1ZAk+RliSHz4EIP6PJrFrzK1qrhakv5FDSU8W8Bx
	 xKpXMjODtX+P4GS3gVG8UeO7uwEwK+Q5gYn17pdaUFjVNJmtEVkR/g5lIfW/7RSBT5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SYbbcROjJkg0RFMVWIip9myAJKiauhZ0PmY+HNN1VU=;
	b=mak+sxempbAEEsbO15WlszDKbMk+ZOcJQMLT87QUTzUm9Io8ZGKg3N2cdcSy9sOH0ERV
	 BokL30Uoq9NDpuljyIg/AdxGq2Ghri87C8Pk6EXxZ3NFQZe6mY+UU/dwxhUikBjkYuQJj
	 dj3BWznq1rPBvyYtClxJZZ+/HcTBS3KwdNwOZTldIAbnGsGDw6oFoKIG+KJCK8nNIZJFQ
	 yELOlpwue/usFMcujytHoEdFojWM9Yqyv4avOhNvXe8olfQG6WAmgS724VNV820IRyfOw
	 Gp7arkCbC158N0phFJAro0Qv3if9DRJ5aScO3t37aRlVflK4Nx3y+TSMDJSL3a1zBFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=CJ8RwbMd;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A664606A322
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A664606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=CJ8RwbMd
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so3493290eec.1
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560997; x=1797165797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SYbbcROjJkg0RFMVWIip9myAJKiauhZ0PmY+HNN1VU=;
        b=CJ8RwbMdGiy4367t6TQNUTL8y9d6EuRvx2lqbBT3BzanIrr52QUNaRXhWdctPiNyan
         1SjdsxWhmsGzIg0CZYgj9+ZgHaDvWAtBXqilwYLJtDFTlwKFG0ylCm9xEslli746wc50
         z99J9V0H0JbWRcklNckyoHLkDWlZb+UFxtetY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560997; x=1797165797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SYbbcROjJkg0RFMVWIip9myAJKiauhZ0PmY+HNN1VU=;
        b=b8oeQfCtg6H+dc4mP4GGPIvp+/iMyYCsylLDcbVX+ir8iaT36QdXpN5hMtwIvSwlCn
         1dlm64zywy0svvtyOKhoZY26R3+eKmy8uW9alhXpK9DZiAzW0enKbaVLltRZsXfeevc1
         OlQn6W/qB7mj8RGn2N1bcCwCQ16eyqcSUgZmvQ8MQe/F8I+EA9pNyXddLHz+B3gzhnSq
         ETL/2yW7hrX0J0dNPQTHYNMWBjibpZ1jaft/+0fAG18J7lTdtFQHP4jNvQvQ1dk8K7oD
         V+KnE0cqVS9jLT7qn4L17AkE2KV5pVuTOk1YnCCKkzb9PiJHhBcJqd1bYII5S9am+Lig
         EGCA==
X-Forwarded-Encrypted: i=1; AL+hErHnJ9kcQX72C5KFuWQ5D6GOUPEKzouk9EVTBLigXvVZhqf1jvfziMvxRcoVgo3AZZLEMRBV7EvBdUI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TWnlOsWOEjpFKYz+IoT4LHaNJdN2iMW9GeRzFxo7mDoNovNDc
	C4FxiWwIPZvE36TFl1PWUp15txMBzKsU+YVet9dVNAGTpSqgWPEnEWife4Ze0Ar1OQ0=
X-Gm-Gg: AZFdTZeQdw2lW6dIyGIPSgSi72mZI9Kv+6Tk4URavIbH98sXeb+1h57jGaKpfkYIh87
	wvQtTWW0DhDSwkmuZ+iFcPsifBLkPr1r/Zo8xejpE+A7KpduwJbJI7Df1vrwoWzD7foJjY29OxP
	KRpWjYx+yTKHRRotxMRM77hMX9+7ido8mnRVv2pIh3gdybIaw8Mdt8dyy1YhzBS99EF0033C1wq
	FHJFGMROxpU3E9+wAFmlp0wbfv9ztc+Jh9wFi8MgquzQnphqU/yIgFPgFT3Bt/RNLnIPLzEL1f0
	fAJAKU2laTaDvQZ1Qzt7wd64vt3pTFxbNqiHgCDPR85M4qF11HqyfqxO1lIE4mWTzSPPyW6xvXk
	lKsN+RvvjA2V8C+WORGInPyCcXuvC86YApGfpF7Xf65TapNb/WnKbObEoqoQwwwLnVea/sUXBBy
	stSYo6xxp83HIcRw9N2dAtnmVjqLHIyQmtKGCyN/YNawxha9QhAmiMj2lSDCzDiR6qN14sJXvIN
	cEYwUz818HbCa6VU16n/bI5/SbZZYIlYHW9OKY6eT8pNQozyb3Za8bOrthp1zfv3K4vawuFws2k
	znN0rId8RCTZekjeRtAl6mJDs2VFgtFId3rGY1Miu6Gou5fa8FcMcYNoWcuY44jZ7WVNtanxjDY
	xO0mzCg89kzAz1xAOpiSBLOkCd7sxqt77Cv6f33ZUElEnb9mwJmgaP0Xe8Rr3EjyP
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr7592486eec.11.1796560996781;
        Sun, 06 Dec 2026 04:43:16 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm32112118eec.22.2026.12.06.04.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:43:16 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: check the inode log item's buffer offset in recovery
Date: Sun,  6 Dec 2026 18:13:11 +0530
Message-Id: <20261206124311.1309858-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xfs-log-inode-boffset.20261206@iiitd.ac.in>
References: <xfs-log-inode-boffset.20261206@iiitd.ac.in>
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

xlog_recover_inode_commit_pass2() finds the inode at ilf_boffset in the
buffer read for it, and the offset, an int32_t from the log, is not
checked against the buffer.  di_magic is read there, and if it matches,
the recovered inode core and forks are written there.  An inode item
read as a 1 KiB buffer (ilf_len 2) with ilf_boffset 1024:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_inode_commit_pass2+0x298/0x1720
  Read of size 2 at addr ffff888050380c00 by task poc/9458
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:362)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
  The buggy address is located 0 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the inode buffer)

With ilf_boffset 1022 and the inode magic in the last two bytes of the
buffer, the magic check passes and xfs_log_dinode_to_disk() stores the
recovered core past the buffer:

  BUG: KASAN: slab-out-of-bounds in xfs_log_dinode_to_disk+0x55/0x6a0
  Write of size 2 at addr ffff8880258cb400 by task poc/9448
   xfs_log_dinode_to_disk (fs/xfs/xfs_inode_item_recover.c:177)
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:495)
  The buggy address is located 0 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the inode buffer)

Check that the whole inode at ilf_boffset lies inside the buffer
before it is used.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://lore.kernel.org/r/xfs-log-inode-boffset.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/xfs is identical to
mainline master (9437ee8b6cf6) and to xfs/for-next (ab1a77ab136c),
where this applies as is; KASAN, the same config and image before and
after.  A dirty log with one field changed and the record CRC
recomputed:

  before   ilf_boffset 1024 in a 1 KiB buffer (ilf_len 2): KASAN at
           :362 in 2 of 2 runs; the fuzzer's 65536 in a 16 KiB buffer:
           1 of 2; ilf_boffset 1022 with the inode magic in the
           buffer's last two bytes: stores past the buffer from
           xfs_log_dinode_to_disk()
  after    no report; the mount fails with EUCLEAN and the message
           added
  control  the same logs written back unchanged: both kernels recover
           and mount

This touches xlog_recover_inode_commit_pass2() as our patches "xfs:
bound logged inode fork roots and the fork offset in log recovery" and
"xfs: check the inode log item's region count in recovery" do; the
three apply in any order.

 fs/xfs/xfs_inode_item_recover.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/xfs/xfs_inode_item_recover.c b/fs/xfs/xfs_inode_item_recover.c
index 8da95131ab55..9abbe5251fcd 100644
--- a/fs/xfs/xfs_inode_item_recover.c
+++ b/fs/xfs/xfs_inode_item_recover.c
@@ -353,6 +353,20 @@ xlog_recover_inode_commit_pass2(
 	if (error)
 		goto error;
 	ASSERT(in_f->ilf_fields & XFS_ILOG_CORE);
+
+	/*
+	 * ilf_boffset comes from the log as well: the inode has to lie inside
+	 * the buffer just read for it.
+	 */
+	if (XFS_IS_CORRUPT(mp, in_f->ilf_boffset < 0 ||
+			   (u64)in_f->ilf_boffset + mp->m_sb.sb_inodesize >
+			   BBTOB(bp->b_length))) {
+		xfs_alert(mp,
+			  "Bad inode log item, ino %lld: offset %d in %u-byte buffer.",
+			  in_f->ilf_ino, in_f->ilf_boffset, BBTOB(bp->b_length));
+		error = -EFSCORRUPTED;
+		goto out_release;
+	}
 	dip = xfs_buf_offset(bp, in_f->ilf_boffset);
 
 	/*
-- 
2.34.1

