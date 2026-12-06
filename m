Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560991;
	b=TYPnBKZe6mULS2KN+KWsYzGq8P6C92hZXuTSIQLGlAV0pr7EVoMQcljcGLNe+FZiz/eq
	 fDWEZxfiBqTzYVl1HYNSdQHbyzAhAmZx9XuG2X1L8RUuXD3IoJ+9I7G9KvcjDS3OBxBiH
	 jBrUC7PLviu230OVkVPRKAlEQtN8gctC168+OfYIoctMEHXAyPQfb/yLmgfq4zsFoO9oc
	 lSX4R1k3sVMMHlLhMaYMNwM5dOWXwNLbLPdDWw5fgzJx/hRg1yLojPsBGxB2SUr5Ye8kL
	 jGZdt1VwqnYk+lNw1RApxjwNSGG/+qhCk7WgWgCPF5tF3VggN77bTssPmhNcnuTjMUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NalABPHx/HhRpOJ4AH35vk3/6xQnFE6ZsZzfQllDm8s=;
	b=IXHQQjtiUk0XBEGY6Ey5C8Q6ThHi7sUtC9YJFAy4PkAXu48ijsZxUMZYiqNdbR72ClfK
	 LZpspkoT/47w/K6arn/MRLUnLWz7KoOp0EuwhBhpx1e/uTsdROayJ98SEuVTlVcR8diIy
	 +WpHDP/AnOtznoW4IGgp3PpENfW4Z5H5ndlrllIquhQ/AczOx4/xCGaO1ftmySyuAwl9z
	 Y1QcVPkH/7YNvXPcziRX8jgHlj38AO9MPLZcwygtVUXygmE1gEATZ+5CZW/YY4wfIWkID
	 C+oK+i2HyyUbiEtQl7/VjGjYITbochFQRew4wDNZlZXIe8roTrYOk5nNYRidfihuJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=EXlCld4e;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C586606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C586606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=EXlCld4e
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4120667c88.1
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796560991; x=1797165791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NalABPHx/HhRpOJ4AH35vk3/6xQnFE6ZsZzfQllDm8s=;
        b=EXlCld4eb9xSgOlrtjhzlZIzWcbjOh0hvaazb1tKgzoK+kwNXxs7Hc44vxVQ7qqvQC
         Fssu6ridK2DIzTWkatqJuQQ2zV/YsxD8pv7N8wRjX4VQcVbBKXuiAa+uCxMgOnaCxGp/
         CXvQS02pwMJktLVH7zJ9wKDpXaeEb4TTLlnpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796560991; x=1797165791;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NalABPHx/HhRpOJ4AH35vk3/6xQnFE6ZsZzfQllDm8s=;
        b=g58D7ONF5cYVhq809NFTxPI/7P5JfT1bWAYNYYm5DJPs1L8xtyR7XAYVf7qcDB+S99
         OUBr4Je9W/e2mDPrBdoMbZQ5hWpnhEebuMXu2lyYegFEAskMOhUqY0h8gkzvSg8O2Bwe
         DidVwwuUEk7KSb532ZJoJJMhDCnBoh9l5qj06SREt0qA3neNnC3R4ZfA3p2uRKB96Uuw
         WwB7lmKyyKtD5GZ4PsYj9XcdH6qhwuNpDUlMGWEKSnqNQq4skgI/JfWsLXIc7E27rtj+
         BWbD/TugrWeFWP4LOzs6ioi1mDby84jZZMyAO1FCZkvS1OqjsyZLX9pvV7ECPXwRwORJ
         Xryg==
X-Forwarded-Encrypted: i=1; AL+hErFswUOJZoyz3m93C88rflJSa3yWgbJoDD1x3dl1doKuTfxLuGqmJG9tm/VzOwUzkbGGbYfDtmhIqAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1gDICy9YyqTo94g7dlzmZ6ayCRsGE9rK6KsA+/xOsNWiMJvCj
	5uXk2z2T5ynNTGgQFfnR1n4YvTls9RgY2QmfWTDgBgKmfJUF99rAvf/w1niyvX/lh6Q=
X-Gm-Gg: AZFdTZfSddE3TuT5KcV53bSkk24oB01QqprWietRuVV/Q6qtJyAJMKVLMQH18AbcWt2
	JMeFFSWJkgcshXm/OSEmgFrCm2f5JhQFDv5zTaBQbyyL7uPJVID4Szzt27XPQ1Ifa5dth2ix1tx
	LiypLwzFjWbDAvUsHbkrLX/pA6LirkPuQJEiMfKfI6ChKf84upZk1GV3/rtZKcSfNxRWfgB+PVj
	jP9TlA6V1slO56Ni7oZOzY1LikOJKNxZ8m7LwXHrwemXttWJ2Vilsyp/KS5C4YFLaU6LZwBeTmS
	SgCP1yJytfoWLt1z/q4S7lDEk+vdaBbXmFrk2MY6++CawP/wvRYInpRQDvp+jq/Kt7Rui8sIzXA
	dOy0pJ931QYwTYaBYDhuPKpC1dnSot25XPkYC8KC19Tl0GCVPed4BN3hdn4LBrUVkkQTOz5TIQ4
	jQfo+3kBtaC06PH9C8SnyRaSHkjcfILbSWDwAqjtNvYLc+mdaFs3XK9nheJk/MTNx7g2Gckjstz
	V3YeAHelR8lSZf+Vh71M4i/cc6FqYoqkH9uZKmSjXOKnv/Tw+mvDYkwfUVBCKH0i5Gg/IH7tqQF
	jIGCSCkhZo/v+HU8ze3BtvPcx15yfk/WVpFV69PQMfFJ0AeDoGjw2BRXzlfdnrf7WdwZP5Nw+Fy
	2/Ko4Kyg+6j3fFbYfCU83MmsbCwKv4qR7FROkf3TmoKZR/UUEZ5XdjWMOnHXzQPMa
X-Received: by 2002:a05:693c:884d:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38751fbf97fmr7523581eec.1.1796560990647;
        Sun, 06 Dec 2026 04:43:10 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm31204652eec.5.2026.12.06.04.43.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:43:10 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] xfs: inode log item recovery reads and writes at an unchecked ilf_boffset
Date: Sun,  6 Dec 2026 18:13:05 +0530
Message-Id: <xfs-log-inode-boffset.20261206@iiitd.ac.in>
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
the log, and xlog_recover_inode_commit_pass2() finds the inode at the
item's ilf_boffset in the buffer it reads for it, without checking the
offset against that buffer.  Our fuzzer found an out-of-bounds read
this way, inside mount(2); with the inode magic placed where the read
lands, the recovered inode is written past the buffer, which we
measured.  The code is identical in 7.4-rc5, mainline and
xfs/for-next, and the line numbers below hold for all three.

  fs/xfs/xfs_inode_item_recover.c:351
	error = xfs_buf_read(mp->m_ddev_targp, in_f->ilf_blkno, in_f->ilf_len,
			0, &bp, &xfs_inode_buf_ops);
	...
	dip = xfs_buf_offset(bp, in_f->ilf_boffset);
	...
	if (XFS_IS_CORRUPT(mp, !xfs_verify_magic16(bp, dip->di_magic))) {

ilf_boffset, an int32_t, is not checked against the buffer, so
di_magic is read wherever it points.  9232301894a0 ("xfs: bound inode
fork length against the fork size during log recovery") bounded the
logged forks by the fork sizes of the inode found there; where the
inode is found is not bounded.  The image below is one filesystem
whose dirty log has fields of its inode items changed and the record's
CRC recomputed; the same log written back unchanged recovers and
mounts on every kernel we ran.  An inode item read as a 1 KiB buffer
(ilf_len 2) with ilf_boffset 1024:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_inode_commit_pass2+0x298/0x1720
  Read of size 2 at addr ffff888050380c00 by task poc/9458
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:362)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   xlog_recover_commit_trans (fs/xfs/xfs_log_recover.c:2089)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 0 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the inode buffer)

(The fuzzer's ilf_boffset of 65536 in a 16 KiB buffer reads 48 KiB
past it: KASAN called that use-after-free in both of its runs; in
ours it did so once, and once the read hit memory KASAN did not
object to, the magic check failed and so did the mount.)  If di_magic
matches, the recovered inode is written there: with ilf_boffset 1022
and "IN" in the last two bytes of the 1 KiB buffer, the magic check
passes, :394 reads di_version past the buffer, and
xfs_log_dinode_to_disk() (:177 on) stores the core past it:

  BUG: KASAN: slab-out-of-bounds in xfs_log_dinode_to_disk+0x55/0x6a0
  Write of size 2 at addr ffff8880258cb400 by task poc/9448
   xfs_log_dinode_to_disk (fs/xfs/xfs_inode_item_recover.c:177)
   xlog_recover_inode_commit_pass2 (fs/xfs/xfs_inode_item_recover.c:495)
  The buggy address is located 0 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the inode buffer)

followed by stores at 2, 3, 4, 6 and 10 bytes past it and more that
the console dropped; KASAN's stack depot then warned about its own
corrupted metadata (lib/stackdepot.c:506), and the mount failed with
EUCLEAN when the recovered inode was verified.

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

  - What is read: di_magic at dip, anywhere within +-2 GiB of the
    buffer.  If it reads "IN", the recovered inode core (176 bytes),
    its forks and its CRC are stored there.  Measured: stores 0 to 10
    bytes past a 1 KiB buffer and more, from an image that put the
    magic in the buffer's last two bytes.

  - The writes land in whatever follows the buffer, here a 1 KiB
    kmalloc object and its KASAN metadata (the stack depot warned that
    it was corrupted).  We have not looked at what such writes could
    be made to do on a kernel without KASAN.

Seen on 7.4.0-rc5 (twice) and REPRODUCED ON UPSTREAM: on
ksmbd-for-next (d70570cf8003, 2026-12-04), our upstream base, whose
fs/xfs is identical to mainline master (9437ee8b6cf6), with KASAN.
fs/xfs/xfs_inode_item_recover.c is also unchanged in mainline
c3500c5ef648 (2026-12-04) and in xfs-linux for-next (ab1a77ab136c),
where the patch applies as is.

Same config and image before and after, the patch the only change;
one boot per run, the fuzzer's own program included where it had one:

  without the patch                                    KASAN report
    ilf_boffset 1024 in a 1 KiB buffer                2 of 2
    ilf_boffset 65536 in a 16 KiB buffer              1 of 2
    ilf_boffset 1022, magic planted, multi_shot       the writes above

  with the patch, kasan_multi_shot on: no report, alone in two
  boots that each ran the three triggers, and together with our other
  log recovery fixes in three more (one of them the fuzzer's own
  programs).  Each mount fails with EUCLEAN after an XFS_IS_CORRUPT()
  report and one of

    Bad inode log item, ino 8256: offset 1024 in 1024-byte buffer.
    Bad inode log item, ino 8256: offset 65536 in 16384-byte buffer.
    Bad inode log item, ino 8256: offset 1022 in 1024-byte buffer.

  controls, the same logs written back unchanged: both kernels recover
  and mount.

ilf_len is not checked either.  The patch compares ilf_boffset with
the buffer actually read, so it holds whatever ilf_len is; a buffer
shorter than a block reaches the inode buffer verifier first, which
has its own over-read, reported separately.

A patch follows in reply to this mail.  After the buffer is read, it
checks that the whole inode at ilf_boffset lies inside the buffer; the
mount then fails with EUCLEAN and the corruption report.

We are reporting four related log recovery bugs separately, each with
its own patch: buffer items whose dirty bitmap outruns their regions,
inode items whose fork regions are missing, an unchecked dquot
qlf_boffset, and the inode buffer verifier's inode count.  Our report
on logged fork roots (<xfs-log-fork-root.20261206@iiitd.ac.in>)
changes the same function; the two patches apply in either order.

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code, and every access
above was reproduced.  The reproducer is one program that carries its
filesystem image, and we are happy to send it on request.

Kapil Vaswani
Piyus Kedia
