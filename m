Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571895;
	b=M/kZ4BSH4IDaFgoyr32sRDh46+5KPyMwOKVFWceP3eGXSEfTBOrMf039nX0Q5+Vi6I7W
	 htzW6mfaG3eikB8ZBZm5cN5Y1HCU26NYRkL0ygCdJzoZD4wddlU7tWVZbNK2WcABnjKj+
	 puzz3cVdjiZkRR5TtKzu00x/EG+08o21+45h+wUblXdzbfF2zAWFNMNsFa+z087Yu1koh
	 C4IN5XojUPsqaf++wqOoQhM44CGnh83nRPB+OjYdSvxela8nt5jV7HYK7K876z0PCrrZS
	 B85Fixa+WPn53OMz5M/E/Qr9Vbmf1KIhRY33tMU+GBRj3vsxne+M7z8k+fuGfvJKVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=feN2UFVGSQTumKGJ949dOuSclHTO4ozKY4AuK469N3I=;
	b=i36mPzRNA7X7H9AZ60YYAvRQWbRhrIhws3K7bm+sHHRAsGM1I2JoFSzx8GJBusmScJX+
	 2U74IIuZsHUbbuWM0hN9cDFLvW6EDzdr6tbBhabCbS23idW7cTbXtDVALJTPXSGokXPW2
	 YTHZvhhb5I3TA3UjTMwhu0/jx2HSVU8EizP+nSbGVexhn4a1J+14UG5gfbjmzFqWzC2+i
	 NGBOF+Sv6EJZ2I5IGTOuMnSevMdKjtU9cBz21z3NYpsXO6vq5DZTBA0tsprtAXV9fPmWM
	 ipAssuodj4C2gmTSD28yWYRarC/d7v7leQoO8U489Tp6b2l/aYKwDrVOjVJ5KpsFDSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=gFMnOqRB;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AA9606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 15:44:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=gFMnOqRB
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so3512405eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 07:44:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796571894; x=1797176694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=feN2UFVGSQTumKGJ949dOuSclHTO4ozKY4AuK469N3I=;
        b=gFMnOqRBVBM61WDU9cSpxCJIXvwx31Wh6skBDg6FIWHyaxM8MMc0ejkt1O6YowiK4R
         gZusc+ILf07XSYVzEbJb8WnFzQcWSnvBrWJ4lUZfctOM6GTq+nzMc+CY3+K5bBf6D3vk
         giA2kerUyhpW8b5vgFJcypRN+S3e6BtM3Z4Ys=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796571894; x=1797176694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feN2UFVGSQTumKGJ949dOuSclHTO4ozKY4AuK469N3I=;
        b=bVHp1J09tmJnqGFXoaZKfyZYvcFLxeac/AWpSSioNXR6W7MPRACISGw6+NQZWM9KFL
         QY8VcZqxNRo4dQWiyYV3SsGWLu++Hm6BAgkngQ7knALUojTC2MjiA4xaMEgJt5tE0OZb
         KStX5tfF1nMe7tWTkWiJ0ptfl3gs/vQ9pIOt/os25D59bbz1IcCYEGok848hcW0FBIo6
         2rZHeFk+baJPfnThjldZa5X2BV2eXlYQx69Cj3NQ1A2O07JfDWMgM8f6fivGKBajxkbm
         s7ayEottKhuhDaOqDnZ/AeK6VHEsygZKKkryAQpR4cbrnkHMjCZQLjGi5KaiZqdEx317
         gU0g==
X-Forwarded-Encrypted: i=1; AL+hErGUOJcoAhrAGj3SMarGXKpHcVm5GG/Dq5izyQeQkcH9hBvAdoq5tggxc1ElP5t7Uh9pPOso6yS2eq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVvBcf7jsL3J7R3tJO29ZF/2psb5HKfD95ee/cRd05Gpn2XY+h
	fs/DPRZZYQihta1Z0LbiZrDyCYrnzchcEC64ynmaY4zkL0RVRWcH5SKWEkkeb3tmaNc=
X-Gm-Gg: AZFdTZf/fGVfenPJG5rE+cwFXLAF37Px0BG8mMDhpFuEv+tlOcchKz//k5UVxqfqqJS
	j+7t75tyIXVALW8D1R2yFGRnjFCaxpRHz5CGPBkR6dPwmQKMu/VVFG2TEHxixJtc94qZCUyA4x9
	TJnqJfLqfjuJpCWZL8ucZ4imnFXJJOnwn735XP1bgfS6Eztf1RjTXxFD28fCEA7/mdfCFzw8ARU
	yIPt2rcFHXQtdfRyAFdbuE0rkzv2Ic52awwLG/hIJf9DUtHV4lgbHDiEfWKNbZ8YAVd809Df8zP
	jXVPq43eY4JQAVFQTYJdgc6suqQfIywK5KJLwT3L+4v8vGAdWcUrtI47EHyv69d+qAuviXBp+36
	SCVo4UbLra01p8fUDQisE2cGHCmOBBNXHYV2FFmdTy6BP1j97APkeNPaZqFH/qTw6QRdNx13Ey+
	R6rxuEwhouh28A0OZtRhQVN3y/9CE0qmv18NqWerj38rIa2/WcptbbJ8Nvc+miHtl/YA3gp/5zr
	pthRk+i6WDYZaZd8b8Berc4kqcGsDke6O129Thk0XgacyxcIubGNVFjNzOnHMZT1tEBAtEs3wyW
	+uBVBvZcckzQdXhuh0pqWdpF9QgZ7qFZkolV19FwuOQC52Jggh08n19Xki5YOIxUL3+sUcwuewD
	9q7jU8luXJoQ08Qw2lCqdtphWA/XfQ7ShbCgkbMeOXCphxKIC2hdQflXy6P0anKsP
X-Received: by 2002:a05:7300:cf0f:b0:387:4e5c:397d with SMTP id 5a478bee46e88-387520afa0emr7963451eec.11.1796571893687;
        Sun, 06 Dec 2026 07:44:53 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm49670386eec.10.2026.12.06.07.44.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:44:53 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Weiming Shi <bestswngs@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] xfs: log recovery reads the size field past a short first region of a log item
Date: Sun,  6 Dec 2026 21:14:48 +0530
Message-Id: <xfs-log-item-short-region.20261206@iiitd.ac.in>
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

Mounting an XFS image whose log is dirty adds each logged region to
its transaction, and xlog_recover_add_to_trans() reads the size field
(bytes 2-3) of the first region of every log item without checking
that the region is that long.  Our fuzzer found an out-of-bounds read
this way, inside mount(2).  The code is identical in 7.4-rc5, mainline
and xfs/for-next, and the line numbers below hold for all three.

This is one of the two reads that our report on buffer log item
regions, <xfs-log-buf-regions.20261206@iiitd.ac.in>, listed as not
covered by its patch ("xlog_recover_add_to_trans() reads the size
field of a first region that may be 1 to 3 bytes long"), and the
patch that follows this mail is the one we offered there for it.

  fs/xfs/xfs_log_recover.c:2209
	ptr = xlog_kvmalloc(len);
	memcpy(ptr, dp, len);
	in_f = (struct xfs_inode_log_format *)ptr;
	...
	if (item->ri_total == 0) {		/* first region to be added */
		if (in_f->ilf_size == 0 ||
		    in_f->ilf_size > XLOG_MAX_REGIONS_IN_ITEM) {
	...
		item->ri_total = in_f->ilf_size;

len is the op header's length, bounded only by the record.  The
comment above the function says that the type and size fields of
every log item format are its first 32 bits and that, regions being
32-bit aligned, a region has both fields or neither; nothing checks
that for a region read from the disk.  e8fa6b483fee ("xfs: prevent
kernel crash due to corrupted inode log format") bounded the count
read here, not the region it is read from.

The image below is one filesystem whose dirty log has its newest large
record rewritten to hold one transaction - a start op, the transaction
header, an ATTRI item whose first region (struct xfs_attri_log_format,
40 bytes) is cut to 2 bytes, its name and value regions and a commit
op - and the record's CRC recomputed:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_add_to_trans+0xd6/0x570
  Read of size 2 at addr ffff88801efef042 by task poc/9450
   xlog_recover_add_to_trans (fs/xfs/xfs_log_recover.c:2225)
   xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2313)
   xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2465)
   xlog_recover_process_data (fs/xfs/xfs_log_recover.c:2510)
   ...
   xlog_recover (fs/xfs/xfs_log_recover.c:3506)
   xfs_log_mount (fs/xfs/xfs_log.c:621)
   xfs_mountfs (fs/xfs/xfs_mount.c:1051)
  The buggy address is located 0 bytes to the right of
   allocated 2-byte region (kmalloc-8: the region,
   xlog_kvmalloc(len) at xfs_log_recover.c:2209)
  XFS (loop0): bad number of regions (0) in inode log format
  XFS (loop0): log mount/recovery failed: error -117

With a 1-byte region the field is read 1 byte past the region; with a
3-byte region its second byte is.  The same transaction with the
region at its logged 40 bytes is replayed and the image mounts, with
and without the patch.

ITEM_TYPE() reads the type field, bytes 0-1, from the same region when
the transaction commits (xlog_find_item_ops(), :1837), and so does the
item tracepoint at the end of xlog_recover_add_to_trans() (:2253) when
it is enabled: past a 1-byte region.  2094dab19d45 ("xfs: fail
recovery on a committed log item with no regions") covers that read
for an item with no region, not for a region shorter than the field.
We did not reach it (in our runs recovery stopped at :2225 first, see
below); this is by the source.

Impact - who can trigger it

  - A crafted XFS image with a dirty log has to be mounted; all of the
    above happens inside mount(2), before the filesystem can be used.
    XFS is not FS_USERNS_MOUNT, so mount(2) needs CAP_SYS_ADMIN in the
    initial user namespace: root, or a service that mounts on a user's
    behalf.  We have not tested whether desktop auto-mounting of
    removable media mounts such an image.  Recovery runs at every mount
    of a dirty log but -o norecovery (which has to be read-only).  The
    image chooses its own geometry and contents.

  - What is read: the 16-bit size field at offset 2 of an allocation
    of 1 to 3 bytes, wholly past its end for 1 and 2 bytes, half for
    3.  The allocation is a kmalloc-8 object here, and xlog_kvmalloc()
    falls back to vmalloc(), so the read stays inside the object or
    page and cannot fault (by the source).  The value becomes the
    item's region count: it is checked against 0 and
    XLOG_MAX_REGIONS_IN_ITEM (257), sizes ri_buf[] and decides how many
    of the following regions the item takes.  An out-of-range value is
    printed in the "bad number of regions" warning.

  - Measured, with init_on_alloc (our config): the bytes past the
    region were 0.  With 1 and 2 bytes the count read was 0 and
    recovery failed at once, as above; with 3 bytes it was 3 (the
    region's own third byte), the item took its three regions, and the
    ATTRI handler then rejected it for its length
    (xfs_attr_item.c:1020).  Every mount failed with EUCLEAN, in our
    runs and the fuzzer's.

  - Measured, booted with init_on_alloc=0 (one boot, six mounts): the
    bytes past the region were the upper bytes of a kernel address,
    each time bits 16-31 (with 3 bytes, bits 24-31) of the region's own
    address, and the warning printed them, e.g. "bad number of regions
    (17891)" for a region at 0xffff888045e350e0.  That fits a SLUB free
    pointer left in the object (CONFIG_SLAB_FREELIST_HARDENED is off
    here); we did not look further.  The mount failed with EUCLEAN in
    all six.  We did not get a count inside 1..257 this way.

Seen on 7.4.0-rc5 (six times, two for each region length) and
REPRODUCED ON UPSTREAM: on ksmbd-for-next (d70570cf8003, 2026-12-04),
our upstream base, whose fs/xfs is identical to mainline master
(9437ee8b6cf6), with KASAN.  fs/xfs/xfs_log_recover.c is also
unchanged in mainline c3500c5ef648 (2026-12-04) and in xfs-linux
for-next (ab1a77ab136c), where the patch applies as is.

Same config and image before and after, the patch the only change;
the fuzzer's own programs included:

  without the patch, one boot per run                   KASAN report
    the fuzzer's programs, first region 2, 1, 3 bytes  3 of 3
    poc, first region 2 bytes                          2 of 2
    poc, first region 1 byte                           1 of 1
    poc, first region 3 bytes                          1 of 1

  with the patch, kasan_multi_shot on: no report in two boots that
  each ran all six of those programs.  Each mount fails with EUCLEAN
  after an XFS_IS_CORRUPT() report and

    xlog_recover_add_to_trans: log item format too short (2 bytes)

  a 4-byte first region: no report on either kernel; it passes the
  new check, and the ATTRI handler rejects the item for its length.

  controls, the region at its logged 40 bytes: both kernels replay
  the item (getxattr returns the logged value) and mount.

Not covered by the patch: format fields beyond the first 32 bits that
are read before the item's handler checks the length of its format
region - the buffer format's blf_flags in xlog_recover_buf_reorder()
(before xfs_buf_log_check_iovec() in pass 1), ICREATE's 28 bytes,
QUOTAOFF's qf_flags and the dquot format's 24 bytes, all named in our
earlier reports.  Each needs its own item type's size, so the check
belongs with that type, not here.  A transaction like ours reaches
the first and the third: on a kernel with this patch, a 4-byte first
region typed XFS_LI_BUF has blf_flags read 0 bytes past it
(xfs_buf_item_recover.c:164, KASAN) and the mount fails at the pass 1
length check; typed XFS_LI_QUOTAOFF, qf_flags is read 0 bytes past it
(xfs_dquot_item_recover.c:201, KASAN) and the mount succeeds.  The
ICREATE and dquot ones are by the source, not run.  We can send
patches for those.

A patch follows in reply to this mail.  In xlog_recover_add_to_trans()
it rejects a first region shorter than the type and size fields
(4 bytes) before reading them, with a corruption report; the mount
then fails with EUCLEAN.  The kernel writes every region in whole
32-bit words (xlog_calc_iovec_len()) and xlog_write_partial() does not
split one before its first word, so a log the kernel wrote has no such
region; and a log that has one cannot be recovered correctly today
either, since the item's region count comes from past the region.

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code, and every access
above was reproduced.  The reproducer is one program that carries its
filesystem image, and we are happy to send it on request.

Kapil Vaswani
Piyus Kedia
