Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561083;
	b=kABZvWHE2iSJJ/RpuP4UJXyIw4VwzWn+oVt5j0D6DAAUNl0gTgJocsYK/3OWFapV7Vr5
	 DlKi8a7RMrOpRW1zNBfeJVKKKkZxIBGrbB/g6uMxJlIefGt8fZDISQfTCmzGQrVLoG0xD
	 onXVSAi/XCU2mbyKTlcyhHQAZFX44zhrVamvPHD1UdjBF9JDpHwgcTmfGvjwlOwZeiyIc
	 0B0DXoHCkziKF6GTnlcC9ZTUpvr6Rk8lOTZqV8h3otSGn0mW4zKI6UV4ZyF9AQqBk4dnT
	 eym/6M8YHgWYxMMvYTg2KRLDvewwUDE/f+CnHFZvYlCmSpgCJdbHNe0FT3QNELnu/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sjBGKQ41w9FAGuRNkE8XHHdvHSxz2GUpT1/SqvPWLa8=;
	b=Rz5LT7cUAiLkoMWgAxnEzp9XqbuYHsqVg3fm5eioarM5TMdfxs1K9DsWfcCh/i3H0Fzk
	 dI9fwernQ6yLETmNc4nCfM4YZGu4ILY9kp5YzGIgGB9XvCyxt8X9jmQ5CAM38y7BLTT5K
	 82K++E/SUsgRbcdruBCBaSSS8WooHP2toFmYrmY7Vbmm/7wG/0Vv6q4MMryaV+52BEnE0
	 WkKCMLhvmTDMmI1P3wv4z8ogXuNKOExjmsDrAM4sXO2xP1z7WnRL7U5Z35LgSSoyMRcKv
	 SCead6um7QkOYWgIO2aBGfqduG4f6+HAGsFPaVB/rYWvZvvRgYOxRekvGp5j9hX2Q8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SMmeEX7K;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2DE606A33F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2DE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=SMmeEX7K
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so4428878eec.1
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561082; x=1797165882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sjBGKQ41w9FAGuRNkE8XHHdvHSxz2GUpT1/SqvPWLa8=;
        b=SMmeEX7KXkefcAnpOgUTZ0tyhGTW08dNAoXa3huPa4/GUZdMXt58JGqe9kiuYANPrK
         nDUTBmIR/mGU/PjxYZuryhd3oNyGndag75geB0SUyrkLoigKHfxV9qf/ycWi6HPkxXHz
         UGSft++TfP7Qbyp8fvEFSNNF3KYW1b2p8bXig=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561082; x=1797165882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sjBGKQ41w9FAGuRNkE8XHHdvHSxz2GUpT1/SqvPWLa8=;
        b=pm7CzmrGo7pBFPMOEVTOFe8gfLgymhWGauxt1UhPQJgIVQyEZoQQzYJgwtIBcltQaZ
         CMc96CTXieUdrVaFFc8Zv51xO6CeQ/7nm5jlOWZuI8IR+fX0gqZYIkrH7nJMqmDs1aIw
         nrBdHz+lL+WgXOg8rsalXKrU5lhV8IJmmnCgdigAZdoxh60x46GuJKTpkkOW67AS+Ekb
         FF1rhQ6y/ky15kjCKEbZnHtmYVjspSFICVLtl+QGWXer3+7vHVgYwpdz0EgT77QsjjvG
         A1SQNFT5OLflvRaf0l53PZnl+zT0BnVatO3/lQLIkeLjzqW/vctPH80LhhrDSDh/GZk1
         L/PQ==
X-Forwarded-Encrypted: i=1; AL+hErEKBJHrDkrkbeLgx1fOsAmUBOPqrYgh5VnsC40dPVVYlqXFS9W8cAwQW62SQNJNrOc0tHRbvXREn0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH27JdqzoE2ilqHOy4rFxzcp1lPGQ+IGnGUCAnZfCqSWWkPRRKs
	wWtX5GWDYIaFjT5rQpcSP4Sy3lHCBcokduM/GYFw8u8Q8dF+3PXpCMFTM3FNxgKMV48=
X-Gm-Gg: AZFdTZcSe/J6DQIR/EGl9jTNzqa++ul+KmxOgXEMVibXJv8t4Z32SeH+o4PGTzD/p8j
	aIY+Cltlozupom28AKAGyak5/d1zIHrTpHZNCQ1Bj8gQUWGMO1l6mSmXgnMt/lcevup5tzBf9bG
	/NPPnF+/mqdStQaliGn5FYLTrKaU8jvDRB6J4eigOu9p+ZJ1vnmuPj67tLeOWa4MfxnDq4UFQe1
	vck1/70NG5jNtnTyTWBKXepP1mjoug4IunHdOww5raimqpU5RMdcy1KIiQbhkYTJUbMbGjANUJM
	82PFf5DE82zOJMWwairLY8nq6SdCqL7kAqOoJ+8tP97O1QFHWqCmKpask6DunGnqdJD4uPM/30/
	582FwlaOOaAI+jKHDZ/tHtJ+yhAZIl8hqbymABnPVBkuJqLwlH/gYqc4VKDylCXz0O7QLvzgt+4
	XGZlaQIdGP7WC0FXcAFOzHFaFodM2VPKdLlH15CJa2xuep4QZC0hHjlIXnprIS7Nm/t5gtuzEEm
	IOaQV4PfAJOkuaOSrUN0NPiB9qVooZu/N1rF5SSose26MG4v7vvBYNzXwUTo17ExIsokuu7kDz1
	rHaWkOjAxdiZr6ke0qAeER/EFDXMqrvTxVFnsZzamOOEt2YDoxIpD+/4Ori9j+7rT/SzA1q/ZhV
	+3LD0xBjT+fZ3Sqrlv1osyouMLIEIxDRm1cuqMRgw07zjbsLDtXWlhoiypWdyOfBj
X-Received: by 2002:a05:693c:8843:b0:381:c532:3d88 with SMTP id 5a478bee46e88-3875212ff71mr8582205eec.23.1796561082128;
        Sun, 06 Dec 2026 04:44:42 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm31305271eec.13.2026.12.06.04.44.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:44:41 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Dave Chinner <dchinner@redhat.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] xfs: inode buffer verifier reads past a buffer shorter than a block
Date: Sun,  6 Dec 2026 18:14:36 +0530
Message-Id: <xfs-inode-buf-verify-count.20261206@iiitd.ac.in>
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

xfs_inode_buf_verify() counts the inodes in an inode buffer by
rounding the buffer's length up to whole filesystem blocks, and checks
that many.  Log recovery reads inode buffers at the length a log item
gives, which can be less than a block, and the verifier then reads
inodes past the buffer, inside mount(2).  The code is identical in
7.4-rc5, mainline and xfs/for-next, and the line numbers below hold
for all three.

  fs/xfs/libxfs/xfs_inode_buf.c:52
	ni = XFS_BB_TO_FSB(mp, bp->b_length) * mp->m_sb.sb_inopblock;

An inode buffer read through the inode geometry is whole blocks, but
xlog_recover_inode_ra_pass2() and xlog_recover_inode_commit_pass2()
read one at an inode item's ilf_len, which is not checked.  The image
below is one filesystem whose dirty log has a field of its inode items
changed and the record's CRC recomputed; the same log written back
unchanged recovers and mounts on every kernel we ran.  With ilf_len 1
on a 1 KiB-block image, readahead verification reads the second inode
of a 512-byte buffer:

  BUG: KASAN: slab-out-of-bounds in xfs_inode_buf_verify+0x13c/0x2f0
  Read of size 4 at addr ffff888050551660 by task kworker/1:0/26
  Workqueue: xfs-buf/loop0 xfs_buf_ioend_work
   xfs_inode_buf_verify (fs/xfs/libxfs/xfs_inode_buf.c:59)
   xfs_buf_ioend (fs/xfs/xfs_buf.c:1141)
   process_one_work (kernel/workqueue.c:3497)
  The buggy address is located 96 bytes to the right of
   allocated 512-byte region (kmalloc-rcl-512, xfs_buf_alloc() from
   xlog_recover_inode_ra_pass2())

af133e8606d3 ("xfs: verify inode buffers as they are read from
disk") brought that count in; the check it replaced in
xfs_imap_to_bp() used BBTOB(imap->im_len) >> sb_inodelog.  By the
source, a buffer item replayed as an inode buffer (XFS_BLFT_DINO_BUF)
with a blf_len of less than a block reaches the same verifier; we have
not run that.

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

  - What is read: the magic, version and di_next_unlinked of the
    inodes past the buffer, up to the rest of the block.  They decide
    only whether the buffer passes the verifier; in our runs it failed
    and the mount failed.

This one was not hit by the fuzzer: it came up while we checked the
inode item's ilf_len, which the fuzzer had not changed.  On
ksmbd-for-next (d70570cf8003, 2026-12-04), our upstream base, whose
fs/xfs is identical to mainline master (9437ee8b6cf6), with KASAN.
fs/xfs/libxfs/xfs_inode_buf.c is also unchanged in mainline
c3500c5ef648 (2026-12-04) and in xfs-linux for-next (ab1a77ab136c),
where the patch applies as is.

Same config and image before and after, the patch the only change;
one boot per run:

  without the patch                                    KASAN report
    ilf_len 1 (a 512-byte inode buffer)               2 of 2

  with the patch, kasan_multi_shot on: no report, alone in one boot
  and together with our other log recovery fixes in two more; the
  verifier checks the one inode the buffer holds, which in our image
  fails it ("Metadata corruption detected at xfs_inode_buf_verify"),
  and the mount fails with EUCLEAN.

  control, the same log written back unchanged: both kernels recover
  and mount.

A patch follows in reply to this mail.  It counts the inodes in the
buffer's own length, as xfs_imap_to_bp() did before af133e8606d3.
xfsprogs shares this file.

We are reporting four related log recovery bugs separately, each with
its own patch: buffer items whose dirty bitmap outruns their regions,
inode items whose fork regions are missing, an unchecked inode
ilf_boffset, and an unchecked dquot qlf_boffset.

This came up in the analysis of crashes found by AI-driven fuzzing
built on top of syzkaller; the analysis was then checked by hand
against the code, and the access above was reproduced.  The
reproducer is one program that carries its filesystem image, and we
are happy to send it on request.

Kapil Vaswani
Piyus Kedia
