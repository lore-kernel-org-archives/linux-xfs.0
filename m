Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561039;
	b=Pu5W7a/U0MEpsZGhEpVC/yoohQXXJROZVvdDD8KCc1+eVFFu2zD4C/vyNIAFncMx11xT
	 31QelUY+KUzy+5EbXSmQKGpA2F4xSbCAw/hqG3XEJLhYfSXENvDuKc2hW6nCSIVg9JJbD
	 2hT0V3XdCKXjyAT8HXsfS+dTF1Tv4U9ekRW3+CxfR3osWC98YGy+2Y664mr8RADuF/9lf
	 qHKz+gaXBAFVwWZ/do/PUyTbCdWPN5h2YDiPu/FANFRcx4VYx3sMcudq6+9AZl+mOUdDy
	 nxHk4KvnQW+GqoLx6zY4CLg3Tpuo6wGPKsDn89BhtlNrl3YGJuZI9Nw0H/WVxeBi5aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PFuuuTk+BOHgP2RglIU/O9uXjBMICbYFREScXO9U6yk=;
	b=Mrp/pX8WgX6hLjEgy3LJpAkcQbXEI2xswgfi2qTiU3cJ03gnCSbJ4WFbv7q9pw7OXjT6
	 PakMX8EXmBeZz0EUN1gNqlYH1QKjr+9KRB8IDW76BTmN6GJSMu5t1quDVsKMH8+jEZZev
	 5GOMDzqPqDH0TGQ9GVnEhvwo3eIOD+Th33FRiVVtqAgCChTzua7GzvuY5BKlVQo+Ag0yj
	 Fi9nwzGiOUZd4JNUd5R9pAQryJwAGBN7fHi7X13HnU68hR2taIngJXNuRfQSTJTQYMDxw
	 h+g6YWo6Kny7JOMW4VJgEuAL8dp/TgtBFhm3zQMPL3pwGtVCYeEE0wWmPOGPt51wb7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Vn2Gra0g;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2240606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 12:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2240606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Vn2Gra0g
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so3382716eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 04:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561038; x=1797165838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PFuuuTk+BOHgP2RglIU/O9uXjBMICbYFREScXO9U6yk=;
        b=Vn2Gra0gPDlB++7fp/yx1bq9ZWxNsK2uFH/3k7rsPqQfa4MKXPKHEw5q4tfetrCk0l
         LowalWWJ9wiYjPB3RCKvpcnCMJjyRufQACwu0e2fmS/7Hf2i9pNN9n1KIxr/N3Nicy0j
         nPXPxoaiMoiQhNFlHu5asev4VJdxRVMnfF1zE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561038; x=1797165838;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFuuuTk+BOHgP2RglIU/O9uXjBMICbYFREScXO9U6yk=;
        b=zRFC+SuUro7nTHV+wXh1+i2aKssvwSyLG65SBp/MImFe4jKOG4ohIt/S+ASgY1b5zn
         +Wx+rNULHdUY63df+/aRwsPEPU7pfDvWYEMYzk54X+AXzlr2QzfEC1Z7qwMXyynP6r7S
         vXsKXEIh0T2HCUyo9+NM1+cYGT6wlCtjA7RbaPE8+KvFhoZkAOHVAHj9y8niXU7eI5yf
         2pudKJ0DuyIcvkV78NRhi/TtO/7hgcrTeGPv5GTkd6cpP/Tv4TMxzj5/3RjRAMk4Gt3b
         xaMfUUVvwoL/Hd7guxtczruPtH7ne49fjnPaoJGtsjw9K1RAL3HdX3c0RJWbqekR+6Vq
         TZ+A==
X-Forwarded-Encrypted: i=1; AL+hErHOdBOMA0NiyIEnBUd12ysAgkYJMHZxs0gDCX2+1kixASygCz253YZDLB5wAuQwwogHGocxgL51CkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeCSwOsZwPs6kKuLkFid72BDnQSTTCfv4HwINeyg9jjj8hZe6F
	uODVtQRSkN9RV3IqBNivNB9aSLhq7eu71wagaUhdN8GpxKwQxe6PMsxTZ+8MM7BTX4U=
X-Gm-Gg: AZFdTZf48I0GG3on3OZAOZX2rCPjtGGH6mBMJGygsSuZb6jqUaGufko6PAV0rGuljOT
	bBNpnzbym4azsHhSkvWjY3VFNStJDNtqMSBLAVf0ToL9BmfPl+JPaj+/Kz1zLfOFq8zIQYUyeRq
	QoFPSnFDETdO+UIZnjbo0vmom70O5RLeb7ykWm0882iM49pB3QW9H9wA7oFsP0halayoB4egXHh
	YV6RcrLK5oXQj1p5G6yotznwQxbyeqTq9D/5Q0i8Rw8pWcbQlB7FvEPRZK2Wf12sZpmbdi/PIFH
	5vkd1Ox59aFdB8voHT1kX50WllCxoGbykYp3nIrcWky6BowtAEt2+7LcCclonaxmxM6xS8IYzBU
	j3M8frXHLxBanCGsHvUZR0J9kCN4lwnK9zq3j28H3WkrPF7iYWMT+o1rjIM+W4fxXBHytXVKV/Q
	by/lgkDPXAiDVbI8oxTTNWOObhL5XNRAaTBY/a1Z9nDLRX7Ckrl68Qgf2BMwAHM9XBFzDNBlCqj
	SkroNs7f+vs9FR266ipTpLVCFASmRFanvCnVN+UxdV4EvidGUdcdceuefiMFq9ICZVIIap592tR
	0umYWkS/V5i2WuMEUNamfQOx37OrMe/bDjZyIRyVblOfUtXi6UYExpZcoLzWvornDQb2X7oBrV3
	6VOQE66ThWdWRiIDsuwzOJG2+c9CJb8aZ7rWGLRNRjQG5c41kzzVB6ecm58Sc4eqZ
X-Received: by 2002:a05:7301:106:b0:384:d59d:199c with SMTP id 5a478bee46e88-38751fc30d4mr7761073eec.1.1796561037979;
        Sun, 06 Dec 2026 04:43:57 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm30478854eec.20.2026.12.06.04.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:43:57 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Long Li <leo.lilong@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] xfs: dquot log item recovery reads and writes at an unchecked qlf_boffset
Date: Sun,  6 Dec 2026 18:13:52 +0530
Message-Id: <xfs-log-dquot-boffset.20261206@iiitd.ac.in>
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

Mounting an XFS image whose log is dirty, with quota accounting on,
replays the dquot items in the log, and
xlog_recover_dquot_commit_pass2() finds the dquot at the item's
qlf_boffset in the buffer it reads for it, without checking the
offset against that buffer.  Our fuzzer found an out-of-bounds read
this way, inside mount(2), and the logged dquot is then copied past
the buffer, which we measured.  The code is identical in 7.4-rc5,
mainline and xfs/for-next, and the line numbers below hold for all
three.

  fs/xfs/xfs_dquot_item_recover.c:135
	dqb = xfs_buf_offset(bp, dq_f->qlf_boffset);
	ddq = &dqb->dd_diskdq;
	if (xfs_has_crc(mp)) {
		xfs_lsn_t	lsn = be64_to_cpu(dqb->dd_lsn);
		if (lsn && lsn != -1 && XFS_LSN_CMP(lsn, current_lsn) >= 0)
			goto out_release;
	}
	memcpy(ddq, recddq, item->ri_buf[1].iov_len);

qlf_boffset is not checked against the buffer, and the length of the
copy, ri_buf[1].iov_len, only from below.  The image below is one
filesystem whose dirty log has a field of its dquot items changed and
the record's CRC recomputed; the same log written back unchanged
recovers and mounts on every kernel we ran.  qlf_boffset 1024 on a
1 KiB dquot buffer, mounted -o uquota:

  BUG: KASAN: slab-out-of-bounds in xlog_recover_dquot_commit_pass2+0x2f8/0x5e0
  Read of size 8 at addr ffff88802770b470 by task poc/9461
   xlog_recover_dquot_commit_pass2 (fs/xfs/xfs_dquot_item_recover.c:143)
   xlog_recover_items_pass2 (fs/xfs/xfs_log_recover.c:2020)
   xlog_recover_commit_trans (fs/xfs/xfs_log_recover.c:2089)
   ...
   xfs_log_mount (fs/xfs/xfs_log.c:621)
  The buggy address is located 112 bytes to the right of
   allocated 1024-byte region (kmalloc-rcl-1k, the dquot buffer)

The dd_lsn found there did not stop the replay: with kasan_multi_shot
the next reports are the copy and the checksum,

  BUG: KASAN: slab-out-of-bounds in xlog_recover_dquot_commit_pass2+0x3e2/0x5e0
  Write of size 104 at addr ffff8880285c1c00 by task poc/9455
   xlog_recover_dquot_commit_pass2 (fs/xfs/xfs_dquot_item_recover.c:150)

at the first byte past the buffer, then xfs_update_cksum() (:152).
KASAN's memcpy() skips a copy it reports; in our runs without
kasan_multi_shot only the dd_lsn read is reported, the copy goes
ahead, and recovery stops later at "Bad dquot after recovery" (:159).
Both this function and xlog_recover_dquot_ra_pass2() also take
ri_buf[1] of an item sized for one region (qlf_size 1): the NULL check
there catches a region that did not arrive, not an array entry that
does not exist (KASAN reports the readahead's read, at :37).

Impact - who can trigger it

  - A crafted XFS image with a dirty log has to be mounted with quota
    accounting (m_qflags, from the mount options; -o uquota here); all
    of the above happens inside mount(2), before the filesystem can be
    used.  XFS is not FS_USERNS_MOUNT, so mount(2) needs CAP_SYS_ADMIN
    in the initial user namespace: root, or a service that mounts on a
    user's behalf.  We have not tested whether desktop auto-mounting of
    removable media mounts such an image.  Recovery runs at every mount
    of a dirty log but -o norecovery (which has to be read-only); a
    read-only mount (MS_RDONLY) replays the log too, measured on both
    kernels.  The image chooses its own geometry and contents.

  - What is read, and what is written: the dquot block anywhere up to
    4 GiB past the buffer.  dd_lsn is read there, and unless it looks
    newer than the transaction, the logged dquot (104 bytes as the
    kernel logs it, unbounded above) is copied there and a CRC stored
    after it.  Measured: a 104-byte copy to the first byte past a
    1 KiB buffer (KASAN skips the copies it reports, and in our runs
    without kasan_multi_shot did not report it, so it ran).

  - The write lands in whatever follows the buffer, here a 1 KiB
    kmalloc object.  We have not looked at what such writes could be
    made to do on a kernel without KASAN.

Seen on 7.4.0-rc5 (twice) and REPRODUCED ON UPSTREAM: on
ksmbd-for-next (d70570cf8003, 2026-12-04), our upstream base, whose
fs/xfs is identical to mainline master (9437ee8b6cf6), with KASAN.
fs/xfs/xfs_dquot_item_recover.c is also unchanged in mainline
c3500c5ef648 (2026-12-04) and in xfs-linux for-next (ab1a77ab136c),
where the patch applies as is.

Same config and image before and after, the patch the only change;
one boot per run, the fuzzer's own program included where it had one:

  without the patch                                    KASAN report
    qlf_boffset 1024 in a 1 KiB buffer                4 of 4
    qlf_size 1                                        1 of 1

  with the patch, kasan_multi_shot on: no report, alone in one boot
  and together with our other log recovery fixes in three more (one
  of them the fuzzer's own program).  The mount fails with EUCLEAN
  after an XFS_IS_CORRUPT() report and one of

    dquot ID 0x0 log item offset 1024 in 1024-byte buffer.
    NULL dquot in xlog_recover_dquot_commit_pass2.

  and a read-only mount fails the same way.

  controls, the same logs written back unchanged: both kernels recover
  and mount.

Not covered by the patch, by the source and not run: the dquot format
region (24 bytes) is read in readahead and pass 2 without a length
check, and so is a QUOTAOFF item's qf_flags.  We can send a patch for
those.

A patch follows in reply to this mail.  It checks that the item has
its dquot region, that the region is sizeof(struct xfs_disk_dquot) as
the kernel logs it, and that the dquot block at qlf_boffset lies in
the buffer.  The error goes out through out_release, which
e2b4a856085e ("xfs: don't swallow dquot recovery verification errors")
made return it.

We are reporting four related log recovery bugs separately, each with
its own patch: buffer items whose dirty bitmap outruns their regions,
inode items whose fork regions are missing, an unchecked inode
ilf_boffset, and the inode buffer verifier's inode count.

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code, and every access
above was reproduced.  The reproducer is one program that carries its
filesystem image, and we are happy to send it on request.

Kapil Vaswani
Piyus Kedia
