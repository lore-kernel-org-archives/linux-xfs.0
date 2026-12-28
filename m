Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488436;
	b=bvZQhoyKR5vWXiONSihfgQYpDwePeJY+/FnUCaJf320yRqg3gT/1pbffEPDKOAn8Iv5o
	 POhTPLPXgMSp+vR248mtjCmWr1di1diHMkbhMI+wl5xJCbMS2jeuxZuSWwTcjONXod/aZ
	 21bgfOD+1DQ9LVS3pq4UdkIOTKcqlv0ASzacZ/5px0MTU7rtCfBuX3exZRTV+Ix3F57oH
	 YLuTr31KmnZxhU7E4lb1RFt1yWwvYPFMMquKqsnkL3sfl6Rt17UuqRcB3zMJwyosvdUBM
	 fcoMzKYsJX+DGXZsg8H3WczIGtmP1I+082LWR4uWNsKPtqiIUrednjAmDF8EemchrTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/USWbbkGLGkl9YT/D8Mm699vxC5GiKfnsP8lrA1fgGk=;
	b=ghn74G6WRjFrXjmIGrPkV50If21n3btmGNh4IfKN0gRq12V/+eNQm1889MGw94ZhB13V
	 BonJjJK3CYXmjrvyXox8o+FzyqZFHcX7y225wjpHQNY5txhN72LVsVkULMH64CAeJRNh6
	 QzsihPCFdMDqWczkhxN76OokBO5HlbMS/+JcZ9rqox2OYwsFi8KVceNeUHDGauB/271Ac
	 Re7bXUUdyVuvIMM8aqZdR0SE6/YW+h43WGZFfq5fhcDBQZ9pmMXRKPTZArbKiRC2FoQms
	 9/fz0Dd0Ux9dbc5QUTYTkGochVwMTSLjYBSAS8y+uIZuOfKQmgRawR8SwnK7NrHn4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDkdREV3;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E42D606A31F
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 20:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E42D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDkdREV3
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bbd5501dd9so2235430a91.0
        for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 12:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798488434; x=1799093234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/USWbbkGLGkl9YT/D8Mm699vxC5GiKfnsP8lrA1fgGk=;
        b=rDkdREV31eqZmN7Ytnnii5FPsrpiZRyHTSjH45zyDWUj/3Bh6ruTh/9thLqYRRVpDQ
         1PKXaYJdwRZKxcGs+aRRUpIrzkQ46KNKcVrK5rxt+8L2xtOu+OrY/V8hdXxS5NVHr6Ak
         QY9XwDRWF/x74drrcDsyHIU8I283RayS8E+PHAOIisYhvPFOQzyudHYsW0SOBQg9Qrnp
         Zf+eUw98bvg1kXggoZ0n0zWoCMLWEtq4Po9EEImO/1hGrwsTfLVdk16r4w12IrON7Z3F
         bDrx9LgM5CHbkV4QrSUz7gDnykEz9005WvbstKwtU7gGo7C/IlhQl4alNXoS+z4r9G7V
         taJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798488434; x=1799093234;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/USWbbkGLGkl9YT/D8Mm699vxC5GiKfnsP8lrA1fgGk=;
        b=UheZPmIeiEiMkvBEcmQNVnqRM7Qc5erlIUxuwIJGlFSl+snSJYigUi64ft+m4XgmPo
         dAtAnUlY9vHr4dCO3Jx5942vQG5ML6Nw+kybJ4pB9b3y3HypUJomui3ZkjhprPJfaAPW
         pv4oo9zR/pNknp85dhigs6IQ3/YqThu/ZK3ic4a+y2XGhKhrKCS+/DA4s4OunWL2fqFH
         8honvob0LNQ3IeKk+Q4G7YWpdP/hOip3s4Tw+BKIChQvtWxyUjV6gyeWh3D318WvLUoR
         5TVxJmPYW7A5l8+uCbSBJ8Qo5LOz4CKFI4wA2b1+P00dZ5aP6Hi6P1rwkYeiVUNrGlYp
         D2pQ==
X-Forwarded-Encrypted: i=1; AL+hErH/7zS/jRTeEBi7TIqR900tJDN4lr+xXcSPqvDiPr7WNvcQ/QVO7wa/GV89oqRLVp1+rAMYq2PQrPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX6qoWlltttFBvfUK1DKeHAR66++1A5d0jGoVrj6BFzaDql4Cn
	mt8kkaqAhSevaHxO6j6DyAovasV4G1aPcbXM2VRoS5reT0OJy3fgfYB1
X-Gm-Gg: AZFdTZeq8KrqIMQSXUqNHL1U/ZJrUDLHVArsYDzUz4aRvk8dn4+WNp/ncgpM4RjxQ+o
	SBCAL7lmL/IZYy9nrdlaH/jD1DHWlNnGYC45Ant0eVtvctHpFL0P10h042z/HImJIz8qz5LzXyY
	gb9vDinGeXZhX0/753B/7RxpFm+2+1+ll/LOBk9BpBrhGbvmTt5sHSYOIcgyp1pQfMqn48FlaWa
	2xK59M7E5rPUozgc/lPRBZ+Ow0T9hhmUAQU8/e0JnaTK1yjHluwMDlZmg4kI5aYhUkyulgMdhfH
	1FSjEr0juG8zUGoHCUtxRx2wBiwC+wMPWcddlaUdXxTdPCqJ3N4jkPP0sobzX5Locti3iFmUHZW
	vmRKpFlX/Rzak3+C/lY6cOZEYc5Z+nN0zCu9CU3IBB+vS9mBS95b2wY4Tkvz/MBK2K1DS/jfvU7
	/Ht83E/qM5I3DB7BR+CRYOxVygGOr3p/7sp5R0pYFsNzHnJUYeJyT0tzi8R7d4h3SYDB0GrLO+c
	E/8u8nQT04Lu2pEWEg0YtfgCvqU3ncAmziwbLoGxQZ/HfSoOyPXKFbjElOC/l31HPVL8tZcpbeI
	6hnMbe9OsUq9pM+9TGzMS+j5WmbIfkEYYSV6rh3sVAn10nqCFXSWkyqBRNCE/fplnKyWPlrBUny
	sbo7A9w==
X-Received: by 2002:a17:90a:2c9:b0:3bb:f357:ce6a with SMTP id 98e67ed59e1d1-3bbf357e690mr9632008a91.28.1798488434468;
        Mon, 28 Dec 2026 12:07:14 -0800 (PST)
Received: from ms7d25.tail50fddd.ts.net ([2401:4900:88d2:c523:dabb:c1ff:fe8f:48ae])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm23060643a91.2.2026.12.28.12.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:07:13 -0800 (PST)
From: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	Eric Sandeen <sandeen@redhat.com>,
	Dave Chinner <dchinner@redhat.com>,
	Kefeng Wang <wangkefeng.wang@huawei.com>,
	syzbot@lists.linux.dev,
	Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>,
	syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
Subject: [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()
Date: Tue, 29 Dec 2026 01:37:03 +0530
Message-ID: <20261228200703.666939-1-ayaanmirzabaig85@gmail.com>
X-Mailer: git-send-email 2.55.0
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

__xfs_btree_init_block() initializes all fields of a CRC-enabled struct
xfs_btree_block header except bb_crc, leaving 4 bytes uninitialized.
For xfs_buf-backed on-disk btree blocks this is masked because buffers
are zeroed or checksummed by write verifiers before I/O. However,
in-core inode fork btree root buffers (ifp->if_broot) are allocated
without __GFP_ZERO in xfs_broot_alloc() and xfs_broot_realloc() and
never pass through a buffer write verifier.

When an inode fork is logged via xfs_inode_item_format_attr_fork() or
xfs_inode_item_format_data_fork(), xlog_format_copy() copies the entire
if_broot buffer into the log, writing those 4 uninitialized heap bytes
to the underlying block device and leaking them when userspace reads
the device, triggering a KMSAN kernel-infoleak.

Zero-initialize bb_crc in both the long-pointer and short-pointer CRC
branches of __xfs_btree_init_block(), matching how bb_pad and bb_lsn
are initialized. Neither struct xfs_btree_block_lhdr nor struct
xfs_btree_block_shdr contains implicit padding holes.

Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=2fdbe744a0798c3d3a14
Signed-off-by: Ayaan Mirza Baig <ayaanmirzabaig85@gmail.com>
---
 fs/xfs/libxfs/xfs_btree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
index e03b83b1d9b2..78292d3475e3 100644
--- a/fs/xfs/libxfs/xfs_btree.c
+++ b/fs/xfs/libxfs/xfs_btree.c
@@ -1254,6 +1254,7 @@ __xfs_btree_init_block(
 			buf->bb_u.l.bb_blkno = cpu_to_be64(blkno);
 			buf->bb_u.l.bb_owner = cpu_to_be64(owner);
 			uuid_copy(&buf->bb_u.l.bb_uuid, &mp->m_sb.sb_meta_uuid);
+			buf->bb_u.l.bb_crc = 0;
 			buf->bb_u.l.bb_pad = 0;
 			buf->bb_u.l.bb_lsn = 0;
 		}
@@ -1265,6 +1266,7 @@ __xfs_btree_init_block(
 			/* owner is a 32 bit value on short blocks */
 			buf->bb_u.s.bb_owner = cpu_to_be32((__u32)owner);
 			uuid_copy(&buf->bb_u.s.bb_uuid, &mp->m_sb.sb_meta_uuid);
+			buf->bb_u.s.bb_crc = 0;
 			buf->bb_u.s.bb_lsn = 0;
 		}
 	}
-- 
2.55.0

