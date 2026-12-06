Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560899;
	b=Mm+V52VD4LDpNdSUdJgAB5Bg803wnUfsVUiNODVbjK1NBGK7WKZlto/XRGL/cOaBVxEN
	 1h6UWLTeSMb9wLBrcHXiyw5wdsyvpUjQ2t47+6apprGu1kFmg//xOIjP1M91HjFUM4b3c
	 kL3IYG/BZV++oUmwZ9t0GqT+pb9ZLWcR/xnn87/ZEC5fK4VSvNIVbJR36KbFrbSy4tVj2
	 ktJIoUGHklnvCv8+zltoiTwO9LdzY8zUKnXAmvB2PY5mCc8dJ2AQ0aYof/Z2FtlJpnk3q
	 WuIwGdJoRUrdRqpJStgRhBuuD4bfw8NeRLYXonYFML5jzPKckUf54f5HcD7pWRNFQwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3gkULCcYd+3gsR6CX9U1MSJxadwdgMt1ucQbe+SIdm0=;
	b=P99HMfCYzOY4Y0xLT2HDOg1XvmJdDpxckrKjnPCOi3G2Ac//scHiMTN/qmdQxVf7G0A+
	 FDhnXRefLPDZwr4uFpP+2vO16jnMgDq35LWmL4usCAyQbjI/ED2T6NB5RCVlJWSZCOHOP
	 9xM8mafrwNXHb+zvgRWIaPoNsDvUYhznDyiU6/rLT7eu4BdysvvPuMvzgajH4kvai7zze
	 WSdRSa0BIjgAWJDCcHlyqRim4NTWF7xs0Tx5BY+dB6x2FUT4LzmDSxx44PmtzpVyokcnO
	 u+jhKSTxk43Rf/TmtZ6+S2gT+9WewBP/iJyGSFyyZXQrr9ZyVjmXUpBjOLzxHZUnkPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NyvzmT4t;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8136A606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8136A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=NyvzmT4t
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so3966635eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560897; x=1797165697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3gkULCcYd+3gsR6CX9U1MSJxadwdgMt1ucQbe+SIdm0=;
        b=NyvzmT4tltIfL/IsTAbgwTLDyYiM0H5dxzUrwL4XLnemcGpXzDkRkwI4rO1kAIpMWu
         ZKD5qGw4vA1hIvOuGxbOzPOvlVRs3eZFn7Zc1q7ZScn4BFNta/jGOEOw+PrNqteqEVSl
         PJoQeEYjG2zBKCgoQnHjF/1uCq1Cp94QW5h6M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560897; x=1797165697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3gkULCcYd+3gsR6CX9U1MSJxadwdgMt1ucQbe+SIdm0=;
        b=rOzJm6JjB5aCSbaHhuXN//nGxaA4um6fZi3Yoda8yiDG0I/Ouf5FsY8kAdn3RGBqRg
         Vc9uY+IWvCKVJp8o1HbgvSqDqXiSob8rSvUTCg1O/4eYFuJeNjEDiObQlYvjldCiQGNZ
         KHVqKQz6htEL83Pk/I8+tUCifgTHHlU7Q0WpuGtG3B51cUgScuBxdxWExEZ1KjaO8pbY
         UcGF+2AjzCiLlZrWkuMn46XhpNUoDKozqyyrtEtm4X9lJg8YdLRpPjclZGO+5rN4J6Ho
         CzAQZt+3/bitOXrynKLqMqlZvk1516k8V0Ixg+Posiw8ZX7ahPz/imSREo81AxYUTbwb
         dJaQ==
X-Forwarded-Encrypted: i=1; AL+hErEmHFFwksSNl8YebUpGABmqqOncdWotaJ5Rs+N8JzCXbz0WlJxffjO+70GAp7KDSYassEW50V9ljXE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlmXK7oX/k4dhrdRSZHUbjKqwS8MAiylk73zSlTnkf6KT549Nv
	Fa8X/YIsb3MaX7XzFQh8j8kLDY9RiePdTHKUlRnp2E96RA5lorBOWR6eF+kX/IC10Ls=
X-Gm-Gg: AZFdTZduU47d7kMBS54fALLk4R5aYGMHCy/Woi4zlJYeWHMkCbUsdkvwX91E0THrieV
	xj4A0W4EgUbQtoNKO33L9PSoEI94xSGdOk4474sNDRKQALPKnW+9rXCafx2RkMD1wvVj81W45x9
	UK4Lwee8Z7/xnBHyerwAIfXhi0Wpw7qtdWDob4dc1KopaD/FPiEpSuG2UgrR6yKk975EROjM3rV
	FEnRMVau0edk6ccdYr7ySxSlsBVYuyZUap9Pe8pYvj24HHprUvovsdW+/b0HOgbXobmTPwvVAQ/
	zH2a3PUNbkyo3SNDldCb1gHHh2CYqdKUedT+UCwEEwK9uvc0/7ipyXhtgP4ipA5e+IdYDBcHzfQ
	bWE/PGiVOWjEzlm49GtHoV3aCgLgozgNYFsLgarzJUjdgkjYvUUIcpmY2zRhJoD/9IyHf659S2h
	yJWVNtN9ERLUodvok0GxbinoGQYs4lTI8WbHhQMev9gg7q6dcGcoULlnXqBuBpDJMnE4tKKmuo8
	NczfryOrV3CTr2YU+Hq/LvPpGnw8vAQDelnDiZBQv47IzVbmstIe6sLodBzVwu+H8JXupJDnYK/
	NIuumoK5xALJrFhwMRYE1nnyrfpXFuiJGlYUPEL6u6b+nnnzgbz28GFG2cziqI4RZvtVjIiesRK
	Pdhw8A46gRulFdbGUFgzQJImbOP54VYt/b27HHslYPBvMFeXWca6DMq5KJGxYssX3d28PZ2L4mC
	WHG0xYw6qJGw==
X-Received: by 2002:a05:7301:f24:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38751fc5337mr8273392eec.5.1796560897395;
        Sun, 06 Dec 2026 04:41:37 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm30002415eec.24.2026.12.06.04.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:41:36 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Ibrahim Hashimov <security@auditcode.ai>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] xfs: buffer log item recovery indexes regions by the dirty bitmap without a bound
Date: Sun,  6 Dec 2026 18:11:31 +0530
Message-Id: <xfs-log-buf-regions.20261206@iiitd.ac.in>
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

Mounting an XFS image whose log is dirty replays the buffer items in
the log, and both ways a buffer item is replayed find the logged
region for each run of set bits in the item's dirty bitmap by counting
runs into item->ri_buf[], without checking that the region exists or
that it is as long as its run.  Our fuzzer found two out-of-bounds
reads this way, both inside mount(2).  The code is identical in
7.4-rc5, mainline and xfs/for-next, and the line numbers below hold
for all three.

xlog_recover_add_to_trans() sizes item->ri_buf[] by the item's
blf_size (xfs_log_recover.c:2235), and the item is committed with
however many regions arrived, ri_cnt <= ri_total; 2094dab19d45 ("xfs:
fail recovery on a committed log item with no regions") rejects only
ri_cnt == 0.  Each image below is one filesystem whose dirty log has a
field of its items changed and the record's CRC recomputed; the same
log written back unchanged recovers and mounts on every kernel we ran.

xlog_recover_do_reg_buffer() copies one region per run of set bits in
blf_data_map, and nothing bounds i:

  fs/xfs/xfs_buf_item_recover.c:480
	i = 1;  /* 0 is the buf format structure */
	while (1) {
		bit = xfs_next_bit(buf_f->blf_data_map, ...);
		...
		if (item->ri_buf[i].iov_len < (nbits << XFS_BLF_SHIFT))
			nbits = item->ri_buf[i].iov_len >> XFS_BLF_SHIFT;
		...
		memcpy(xfs_buf_offset(bp, (uint)bit << XFS_BLF_SHIFT),
		       item->ri_buf[i].iov_base, nbits << XFS_BLF_SHIFT);
		i++;
		bit += nbits;
	}
	/* Shouldn't be any more regions */
	ASSERT(i == item->ri_total);

813f8136a2ce ("xfs: bounds-check buffer log item's dirty bitmap")
bounds each run by the buffer, not by the regions.  A buffer item with
one data region (blf_size 2) and a bitmap of every other 128-byte
chunk:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_do_reg_buffer+0x235/0x580
  Read of size 8 at addr ffff8880216d70e8 by task x/9437
   xlog_recover_do_reg_buffer (fs/xfs/xfs_buf_item_recover.c:518)
   xlog_recover_buf_commit_pass2 (fs/xfs/xfs_buf_item_recover.c:1128)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   xlog_recover_commit_trans (fs/xfs/xfs_log_recover.c:2089)
   ...
   xlog_recover (fs/xfs/xfs_log_recover.c:3506)
   xfs_log_mount (fs/xfs/xfs_log.c:621)
   xfs_mountfs (fs/xfs/xfs_mount.c:1051)
  The buggy address is located 8 bytes to the right of
   allocated 32-byte region (kmalloc-32: ri_buf[] of two entries,
   xlog_recover_add_to_trans(), xfs_log_recover.c:2236)

That is ri_buf[2].iov_len; ri_buf[2].iov_base, the 8 bytes after the
array (without KASAN, the start of the next kmalloc-32 object), is
then the memcpy() source at :549, and in all three of our runs and
both of the fuzzer's it was not a valid pointer:

  Oops: general protection fault, ... non-canonical address 0x9a025400000010
  RIP: 0010:memcpy_orig+0x16/0x140
   xlog_recover_do_reg_buffer (fs/xfs/xfs_buf_item_recover.c:549)

xlog_recover_do_inode_buffer(), for XFS_BLF_INODE_BUF items, counts
runs the same way into item_index and reads each inode's
di_next_unlinked from its run's region, at its offset in the run:

  fs/xfs/xfs_buf_item_recover.c:700
		logged_nextp = item->ri_buf[item_index].iov_base +
				next_unlinked_offset - reg_buf_offset;
		if (XFS_IS_CORRUPT(mp, *logged_nextp == 0)) {

Neither item_index nor the offset is checked against what was logged.
The unlink of a file logs one 128-byte region of its 16 KiB inode
cluster buffer; with that item's bitmap moved to chunks 3 and 4, inode
1's di_next_unlinked (buffer offset 608) is read 224 bytes into the
region:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_do_inode_buffer+0x29a/0x4c0
  Read of size 4 at addr ffff88801cd77fe0 by task poc/9456
   xlog_recover_do_inode_buffer (fs/xfs/xfs_buf_item_recover.c:702)
   xlog_recover_buf_commit_pass2 (fs/xfs/xfs_buf_item_recover.c:1100)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
  The buggy address is located 96 bytes to the right of
   allocated 128-byte region (kmalloc-128: the logged region,
   xlog_recover_add_to_trans(), xfs_log_recover.c:2209)

With chunks 1 and 4 instead (two runs, one region) ri_buf[2] is read
past its end at :700 and its iov_base dereferenced, a general
protection fault as above.  The fuzzer set XFS_BLF_INODE_BUF on 4 KiB
buffer items of one 128-byte region with a run over chunks 1 to 31:
the read was 480 bytes into the region, and KASAN called it
use-after-free once and out-of-bounds once, after what lay there.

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

  - What is read, and what it feeds:
    1. xlog_recover_do_reg_buffer(): one 16-byte struct kvec per run
       beyond the item's regions, past ri_buf[] (16 * blf_size bytes,
       kmalloc).  Its length and pointer become the length (at most
       the run, which 813f8136a2ce keeps in the buffer) and the source
       of a memcpy() into the metadata buffer being recovered.  Every
       run of ours and the fuzzer's ended in a general protection fault
       there.  By the source, if the bytes past the array hold a kernel
       pointer, the memcpy() copies that kernel memory into the buffer,
       which recovery then writes to the image if the buffer's verifier
       passes; we have not tested that.
    2. xlog_recover_do_inode_buffer(): 4 bytes at the region plus the
       field's offset in its run, up to the buffer's length (16 KiB
       here) past a region of 128 bytes, or a struct kvec past ri_buf[]
       as in 1.  A non-zero value is stored as that inode's
       di_next_unlinked, the inode's CRC recomputed and the buffer
       written back (by the source); in our runs it read 0, which XFS
       rejects, and the mount failed.

Seen on 7.4.0-rc5 (each read twice) and REPRODUCED ON UPSTREAM: on
ksmbd-for-next (d70570cf8003, 2026-12-04), our upstream base, whose
fs/xfs is identical to mainline master (9437ee8b6cf6), with KASAN.
fs/xfs/xfs_buf_item_recover.c is also unchanged in mainline
c3500c5ef648 (2026-12-04) and in xfs-linux for-next (ab1a77ab136c),
where the patch applies as is.

Same config and image before and after, the patch the only change;
one boot per run, the fuzzer's own program included where it had one:

  without the patch                                    KASAN report
    reg_buffer: bitmap of every other chunk           3 of 3, + fault
    inode buffer: run 96 bytes past the region        3 of 3
    inode buffer: two runs, one region                1 of 1, + fault

  with the patch, kasan_multi_shot on: no report, alone in two
  boots that each ran every trigger above (and the fuzzer's bitmap),
  and together with our other log recovery fixes in three more (one
  of them the fuzzer's own programs).  Each mount fails with EUCLEAN
  after an XFS_IS_CORRUPT() report and one of

    Too few regions (1) for buffer log item bitmap at daddr 0x0.
    No logged region for inode buffer offset 608 at daddr 0x24c0.

  controls, the same logs written back unchanged: both kernels recover
  and mount.

Not covered by the patch, by the source and not run: the buffer
format's blf_flags is read by xlog_recover_buf_reorder() before
xfs_buf_log_check_iovec() checks the format region's length in pass 1,
and xlog_recover_add_to_trans() reads the size field of a first region
that may be 1 to 3 bytes long.  We can send a patch for those.

A patch follows in reply to this mail.  In both functions it stops at
a bitmap run that has no region left, and in
xlog_recover_do_inode_buffer() it checks that di_next_unlinked lies in
the region it is read from; the mount then fails with EUCLEAN and the
corruption report.

We are reporting four related log recovery bugs separately, each with
its own patch: inode items whose fork regions are missing, an
unchecked inode ilf_boffset, an unchecked dquot qlf_boffset, and the
inode buffer verifier's inode count.

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code, and every access
above was reproduced.  The reproducer is one program that carries its
filesystem image, and we are happy to send it on request.

Kapil Vaswani
Piyus Kedia
