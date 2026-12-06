Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560947;
	b=Yyv05rtZBBGFcdPJPSjKsKXWeVzaOWHjw3xccAL8nLdOQU3otbU4IRXfdP5xzUlVWWIH
	 QpeWM4kzJz91cPGP4ezCzIADcnpkFEKOxe6XnPa2DubVfmdU9QTCd/HjfbCTaN9oTMhkw
	 q3V2YvlzQ0SieK0SGmfK8BZTlP8XexcKtq6bBHTuEdtoFkQOJ32Cygy/JYuL7fTPoA7Na
	 yS2Tlr1DUVY2mbjo18HtOyqEqsBbpKOZZR/cRFRq32I6ziqWOU6nE5wHhARIpbSQL3JxE
	 XViWV4pW+rN064rBFplxS3o+RP+ru7uzTC4YiG2vQ6T0JiL6M6isnS4qT9TbDXg+prA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8+qnFAdwFisrrqQ/AJvo3dA6huELSK7QwTzIDTGG60s=;
	b=uDP64+E5I7WEdb9K//Tl59jbZn2q3SW2ZEbOI/doNDfuQ0Kdd/i36p8rYJHRuc9TuQTX
	 wjRBH6E0kCO5+kgHt6He/ziFUK9/q6R7dxp4WTl7txbB2TMA+jEt9YNlnxfR1BK+Hzuh3
	 yw0SWLdtP/J5ezlgQh76DeGRLTYWZpTpmt5JChqVhnngpCPlfsg8NnY3IR1Yy0VfJiOES
	 QXjwfeWtpKzOyAjvfVr+ks4XV4XfaI5ZzDDTkJoa/jZdzTnTBSiVbBnAQeN7/PnE3fCnz
	 hsOqnGUDnJpmylYDCPrUzg1IYv6HXmIAJW82vsyPPEI9R5gKJzrbcf9j5ME2G+v3LDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ULcl9O1r;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F8F606A321
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F8F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=ULcl9O1r
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so4427125eec.1
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560946; x=1797165746; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8+qnFAdwFisrrqQ/AJvo3dA6huELSK7QwTzIDTGG60s=;
        b=ULcl9O1rdpqWQj1Z0YWFtNjwtEXd5tFiJDqLSYPBSjfkTSEsxzTfciCtO428m5VptC
         WMbDF+XtizyNXC0Xfn5FxQ6gjz9oY6eQcc5Pkk+5G/yt4l/TLlLKqariUbMT8xVQp/bt
         H0VW26lyfkLUYG15wGLVC9L2RKNqty88IjG7A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560946; x=1797165746;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8+qnFAdwFisrrqQ/AJvo3dA6huELSK7QwTzIDTGG60s=;
        b=dNTwnDflV94E5yPSTP5msfibK50gS/A35cwJ00XR2AM24f/uFTyNRGtG0sppWlF8aL
         WGlhsWGPKvJBoiJd77uNs5mrqgx7R1F5sLYRuYIjTBWcvZeS5fYAe+/sjzhlxNyMzBPD
         hdJkHg0gxUS2eYF9SjnDAcZynYS70umuUV+rM3bQkGUP87PVdAjfdj1tWkcp+UhmdL7s
         iHHuENPYjZ2cTp5rV+4FcPAI+ZiVB2PtWfbV0NR2H3TlD6DJ7ZhiIjuBJLOS+JZ6R0EL
         AwvE5PYz+2QKHzUZobyJNpRmC3+1tsejBpwq8RwJLOtBF+0P3Fh+JXF55m7FgzJCXy5r
         GxgA==
X-Forwarded-Encrypted: i=1; AL+hErEDcQr730VvKj+WaqhOgGWWaBsm7Ow3Kbi5shVNhIPBqp/Qy1Jaa7L5JeJLGFQDwxP+1Kh9BAJ9MdI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEac91mCeJew8V6UyNeC2AK2dy/s5b5kL6mG/75HHmGJYzHuniB
	mSPUzaaENnv9SK29IBxJ44fNRcmj/1S6BfDrFJcqntBYgjnsrSBku2ZyH4Nfc5OxhYM=
X-Gm-Gg: AZFdTZdgqFeCYfSInrwSy+vWYa5rT7JjF8BRg50szhIAgvlSz29/u1UYyHOXfxc1wZe
	scC2GcZ9YHYGU2NX+VU25mkH3udSI749Z8nv9im8q3DkcekRO+gNmc8QwkwHxLRnyDcRnaYYsfw
	rBKJJVkZgEemL6qUJKk4PP359gYSfG4CoicNoy70TmxKhn4qRJQlBh51RI8O9iUcN/H9eQKM/23
	BMb9WYbg1qkRrgdj+S2CsZUtK6amVxY3MRtSOgSPUYn8Ivq2dc8ryub/hV8lhpCgtqsdXxfDzGH
	zxPA6t3W9TUZZw0tnRgGZJNAokSUDi5hsdqUTaWdZ1/HGwmcYpCCeBE+b4WTzqNo3aimsc15Ijs
	p4XpjsHYXNBBsCdDyOhYpm6ZCVIDgMD/Bmm6XVKNsd0d0eeqVd3TiOXq3EgEZeBs4DZ8vb9gqHQ
	nf23vb9K8U6gHXlAsslaMOV0GNpjzYLzqVJb7gVznLR6YDpFAxBqn9m4lV0+CbBpwIxwh/WzTjD
	Ruhjwe65imXmcPKa/B5cbQZfZUYNL+hp1f0veRtqZe8lhuITV3yxbFwY4yyD/rTWqR32v1b89WI
	jDJQ9ZEhMVmCIFjj2Qd3mQyoDtzk4x5HP77KCu0ExykRGuCzlMxpYlZVTd2yWUNlxdGl5QZBeSk
	P+d42898QjLW8w+6ueYwKmVcZoblZOFuSivhO4sCenonMgut2MHp//zl7J2zYEbbV
X-Received: by 2002:a05:7300:d80d:b0:387:5117:e0 with SMTP id 5a478bee46e88-387520d0e37mr7984089eec.7.1796560945933;
        Sun, 06 Dec 2026 04:42:25 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm28905618eec.6.2026.12.06.04.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:42:25 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] xfs: inode log item recovery reads fork regions the item does not have
Date: Sun,  6 Dec 2026 18:12:20 +0530
Message-Id: <xfs-log-inode-regions.20261206@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Hi,

Mounting an XFS image whose log is dirty replays the inode items in
the log, and xlog_recover_inode_commit_pass2() takes the inode core
and the fork regions from item->ri_buf[] by what ilf_fields says was
logged, without checking that the item has that many regions.  Our
fuzzer found an out-of-bounds read this way, inside mount(2).  The
code is identical in 7.4-rc5, mainline and xfs/for-next, and the line
numbers below hold for all three.

xlog_recover_add_to_trans() sizes item->ri_buf[] by the 16-bit size
field of the item's first region, here ilf_size
(xfs_log_recover.c:2235), and the item is committed with however many
regions arrived, ri_cnt <= ri_total; 2094dab19d45 ("xfs: fail
recovery on a committed log item with no regions") rejects only
ri_cnt == 0.  The image below is one filesystem whose dirty log has a
field of its inode items changed and the record's CRC recomputed; the
same log written back unchanged recovers and mounts on every kernel
we ran.

xlog_recover_inode_commit_pass2() takes the inode core from ri_buf[1]
(:369) and the fork regions from ri_buf[2] and ri_buf[2] or [3], as
ilf_fields says (:503, :560); ilf_size and ilf_fields are compared only
by ASSERTs.  With ilf_size 3 and both a data and an attr fork flag the
attr fork region is ri_buf[3], first read by the bound that
9232301894a0 ("xfs: bound inode fork length against the fork size
during log recovery") added:

  fs/xfs/xfs_inode_item_recover.c:522
	if ((fields & (XFS_ILOG_ADATA | XFS_ILOG_AEXT)) &&
	    item->ri_buf[(fields & XFS_ILOG_DFORK) ? 3 : 2].iov_len >
	    XFS_DFORK_ASIZE(dip, mp)) {

  BUG: KASAN: slab-out-of-bounds in xlog_recover_inode_commit_pass2+0xb47/0x1720
  Read of size 8 at addr ffff88804956c638 by task poc/9458
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:523)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 8 bytes to the right of
   allocated 48-byte region (kmalloc-64: ri_buf[] of three entries)

and then by the attr fork copy at :560 and :561 (reported next with
kasan_multi_shot), which has read it since before git; 9232301894a0
added a read before it rather than the bug.  With ilf_size 1 the core
pointer itself is read past a one-entry array, at :369, and in our run
the pointer read there faulted.

Our separate report on logged fork roots in the same function
(xfs_bmbt_to_bmdr(), <xfs-log-fork-root.20261206@iiitd.ac.in>) is
related: the check its patch adds reads ri_buf[2 or 3] as well, and
the patch for this report makes sure that entry exists first.

Impact - who can trigger it

  - A crafted XFS image with a dirty log has to be mounted; all of the
    above happens inside mount(2), before the filesystem can be used.
    XFS is not FS_USERNS_MOUNT, so mount(2) needs CAP_SYS_ADMIN in the
    initial user namespace: root, or a service that mounts on a user's
    behalf.  We have not tested whether desktop auto-mounting of
    removable media mounts such an image.  Recovery runs at every mount
    of a dirty log but -o norecovery (which has to be read-only); a
    read-only mount (MS_RDONLY) replays the log too (we measured that
    with a dquot item).  The image chooses its own geometry and
    contents.

  - What is read: the struct kvec at ri_buf[3], 16 bytes past a
    48-byte array.  Its length is compared with the attr fork size and
    then sizes the attr fork copy, from its pointer.  Those bytes are
    the unused tail of a 64-byte kmalloc object, which our kernel
    zeroes on allocation (init_on_alloc), so the length read was 0,
    nothing was copied, and the mount succeeded, in our runs and the
    fuzzer's.  Where the tail is not zeroed, those 16 bytes give the
    length and the source of the copy into the inode's attr fork (by
    the source); we have not tested that.  With ilf_size 1 the array
    is a 16-byte object and ri_buf[1], the core pointer, is read from
    past it: a general protection fault in our run.

Seen on 7.4.0-rc5 (twice) and REPRODUCED ON UPSTREAM: on
ksmbd-for-next (d70570cf8003, 2026-12-04), our upstream base, whose
fs/xfs is identical to mainline master (9437ee8b6cf6), with KASAN.
fs/xfs/xfs_inode_item_recover.c is also unchanged in mainline
c3500c5ef648 (2026-12-04) and in xfs-linux for-next (ab1a77ab136c),
where the patch applies as is.

Same config and image before and after, the patch the only change;
one boot per run, the fuzzer's own program included where it had one:

  without the patch                                    KASAN report
    ri_buf[3] (ilf_size 3, data and attr fork)        3 of 3
    ri_buf[1] (ilf_size 1)                            1 of 1, + fault

  with the patch, kasan_multi_shot on: no report, alone in two
  boots that each ran both triggers, and together with our other log
  recovery fixes in three more (one of them the fuzzer's own
  programs).  Each mount fails with EUCLEAN after an XFS_IS_CORRUPT()
  report and

    Bad inode log item, ino 8256: 3 regions, fields 0x83 need 4.
    Bad inode log item, ino 8262: 1 regions, fields 0x1 need 2.

  controls, the same logs written back unchanged: both kernels recover
  and mount.

We looked at every other item type's recovery.  EFI/EFD, RUI/RUD,
CUI/CUD, BUI/BUD, XMI/XMD and ATTRI/ATTRD read only ri_buf[0], after
checking its length against the size their format computes, and ATTRI
checks the region count per opcode (ad206ae50eca, d72f2084e309);
ICREATE range-checks every field.  Not covered by this patch, by the
source and not run: format regions shorter than the struct read from
them (ICREATE reads 28 bytes with no length check, QUOTAOFF its
qf_flags), and the inode core region, bounded only from above (:475),
which xfs_log_dinode_to_disk() reads to the size its logged di_version
implies.  We can send patches for those.

A patch follows in reply to this mail.  Before the buffer is read, it
checks that the item has the core and one region for each fork
ilf_fields names; the mount then fails with EUCLEAN and the corruption
report.

We are reporting four related log recovery bugs separately, each with
its own patch: buffer items whose dirty bitmap outruns their regions,
an unchecked inode ilf_boffset, an unchecked dquot qlf_boffset, and
the inode buffer verifier's inode count.

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code, and every access
above was reproduced.  The reproducer is one program that carries its
filesystem image, and we are happy to send it on request.

Kapil Vaswani
Piyus Kedia
