Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796447939;
	b=chq9xf+TkmoT9q3s7sm+yOft17YbEjxeN/D0pjsFaymUpEdl5y7TiOx4OByoaC05ivFD
	 u5wSSVBMZ9GNt9wMfFGLF3G9zLos1DcDzYcgVUdIoLmqgbIsziWIsi66/3vgTH2nVfGc2
	 bhTBwSXpDx9I8UDO+jt69T/oFesGBqe+4aQv1E3JN4GWrXG0FvdOAZe/OWsQWE5Ftzo+u
	 Ii4dTX/RDVrPt3LDDxzBS2/o7Ki6WwngajRfBSG2AU18uBgQHDLeH/Zy5AD/EiFIEsEH7
	 TjiT5436dGat/oHZrF5+D4HLghWQ8aHQunXcu4NImjGX0zKEiBl6l/fmUundWsQBEGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796447939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
	b=5VRZCw7JHPt1uF/FmdIsiQRzBWkJREWU7x0zDlADctc7OjxZEDkbbAgMQf03MTqDnNQZ
	 SdhIpnAz0LWQlDWigmEZrkP/TTMHK7olGDGzI/a+9neTYf9q9NTaQI/3rbf0hlUzUftOH
	 MAOisGH8KTrX9QN9/kwgMI6zDej27KOdSNXK+kIyE3ZCsHiLHFvro0m+DhGczQveSfdGt
	 b7bUORs+9GLRu49nHt7BLQMtrFhKDVZRpt3q3D3OA4qunnOEtYE0Ly9EZtGgd4/DYnbCR
	 BD+pcbwURiSRV8YdNox2R0N1A8WeVy98iWq1QV9AOKq71nq1nj0eEj5hG964uFT9TPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1BiXdfd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A112606A322
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 05:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A112606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1BiXdfd
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52748f6330so136809966b.1
        for <linux-xfs@vger.kernel.org>; Fri, 04 Dec 2026 21:18:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796447938; cv=none;
        d=google.com; s=arc-20260327;
        b=LuU4xfU8UWXpE4HynXYs6VtHg26t9oVFnuzm+2LPPi05QzzA1CE8qbuDM9KG0nTgci
         Ex6PxpSshFHfefzMNH0DOCtcOfbymqKCbLxfORRaRLbttG3pMBXl8AVGfIHBwL/jMUXC
         XcMURkf0q4dCT1JaCceqoz/qHwjdW8ugscNUUIpf6W1kHW1gvEM1YYHHySr5i3K1f7mm
         SLxgYA2JvJPF3wZ5sHilI8srMiXak0Ij0aGo9usklLzEpO3pqVDF5aAqQ3v9PW6zWfFm
         o1RdMKMIS6jZLKtHHPAhMHTCOwOTk7Nfk8RljK8gKBcjoERtZBYGBaOBay1HFV6xdKWx
         BVcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
        fh=79yeQuPtEs/KRExPUIJX/+vvYvyH1sIA0FBJCoS7s7E=;
        b=J3+O0lQVWh5Z3rivrpgzVHKiJnNpNN3rVcCUoSvSaXwKTZmJzHV3/imRMSbrsuKCm0
         jTBqVL++5mtLeJS1aNi0UcuyiFZmkDxvVMRvEBaCFCNSkbL5uyJIei8+8Vz6ui4Pu3us
         Tpjli8OK0Ki6AL15YQu0MbTv9hegnLU8SM44rK9ZvWTwrexPMoRbZIf93Y75h8+NpJ92
         eZOR1GGq0qwa3gyh9nyAKULwJbdznX3Mb4+ea5Mon7b030Nfq7qtOGHWL6f9W9EBuEx5
         hzUZ9pKtog/B3Pq2xYG75FxA2EnXkVNpuhAVzMu1AVAj0ZebGoeuJ5ME6R5oA4vo6wjv
         JW0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796447938; x=1797052738; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
        b=k1BiXdfdHwTNE98W0PwZfNjyGKzXnF3oBTPGs8mRcJNAZJNpBTVC5nnWD1YYxfv3ZW
         YOyRzoKZ+Ho50aMWaFDLUH7qLcxHE3sfOtPmwX6XrNSolTPo5Mu+cTtYcAFbwnKJbYGp
         RitmTQg/b7IIYN28xtssKpu1qrphfq28H0kjtLLrHzjKZAYKyGbXaFNEwPN2Gcyt3dx3
         ZMn1Wh4uh2zOtwUrmZSd6TeFcM8eHB5ECQbmS11HBPSQqEgjKkHeZ3dM91QzS+JtWebm
         Tlxlu0FBd1uT7So6LQXmusG+bsWYwJugJWgsVaWR7XR7xT+3apZZyGk+92axYkp6t/80
         Fx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796447938; x=1797052738;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x0Me8JZ8P6syWheHtPSbuuLxwgvbiy0VQHXlvPM24Tw=;
        b=TRimk0YZW1Gz/zHaykIk4dXn2nMJH6Bu/sVJ/XOP5G1HgnpFou5dBTNySvFFtP7ohR
         XHj4P7VmnPTu5vqVG656w+/TYkog9xgPAa9sUrrlaQkygJi4pcDZ1KKK1tnLioPkbLPq
         QfPSzKOKAxf/KUmUYwGsMV6eVoXcZEuKzIKmb4rGt7qVeRizSd21T0rdIYFD/MT9awDP
         rp0Pz6Suz5GWKR1n6/9noNA086aNJ4pH7xddAXcYjxBSSd2JACiwZpig3OL0WJ8m2dZY
         GvTPOo4XpxPuNNXQLnVfZuxev7KvGkZyUt2i/b2TEmXLIZZxYb158I3C/7PEA3HGJlAx
         +QmA==
X-Forwarded-Encrypted: i=1; AL+hErFLa40vmRgxgn3XsJ7iTp2M1EKw6BinN4qH9KiqNiYRhTJiFpCKCR6/lFRv9QbFvFP+WHqnPcwJwcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UPqvWYLSrIA3V/cbHfiEhUnM/R+DIu/Y25ezRAcDcdWs6oc+r
	lYFKPfURFsKhowbUc/2BvT5Ktm/BpfBShOS8bPJ+FZiR11GR/ReDYtlHJoN8JW2E9xxJrHFiivn
	DCK+4QR7imk2xiUV8ajDU5MNi9cepiL0=
X-Gm-Gg: AZFdTZc5ptOO+yGz479+G04C8YeD6qIa8Pv2OD9F20AKkO0cdZoIHLwFs5+KU65GjOf
	de+omfqyMhIansWIrbh3j+Hpz3c6n1JmI6tgmqhzQZnUownJY09bw00JyEh91aU7OfoceYUeEbJ
	CQFGt06uR/BnyrqoIbaOEmJwIpaDyZBfAA9lt0PrBhlnAd/+bEZuY+YDPMsTmFcgb16ucC+AEMl
	qAhgyf9RzExbny5q9kjXiruxgTe+Ny8fkjEniYTOcUq/PqxhvKE8z3mBOrdI7ZQjta0zh1He+dM
	tcYEEcRmkf9bFcLkaAXNPj3qYLmy3dhd5Su1xkCZVZEPQBckPV8XC2xOQReN1mmOOp0kg769WeM
	BhZOsYv7+dmcmk03koi1FE8tGB2D0L/R36kLIAIc=
X-Received: by 2002:a17:907:5c2:b0:c4c:d6a3:f4bb with SMTP id
 a640c23a62f3a-c52621cb988mr282716766b.10.1796447937332; Fri, 04 Dec 2026
 21:18:57 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiaming Zhang <r772577952@gmail.com>
Date: Sat, 5 Dec 2026 13:18:21 +0800
X-Gm-Features: Aa3M54rQZWAnixDUb48tQd3WLu5SLm7Z_ecACAA_BFCOor_ZcUOc6xnL6t6oSVE
Message-ID: <CANypQFYgKv3Gs-sR1bO7W241rknGqx1byaP+sXQNiKMjQ6s=Sw@mail.gmail.com>
Subject: [Linux Kernel Bug] INFO: task hung in lookup_open
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Eric Sandeen <sandeen@redhat.com>, linux-kernel@vger.kernel.org, 
	Jiaming Zhang <r772577952@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Linux kernel developers and maintainers,

We are writing to report a hung-task issue on the XFS subsystem,
reproducible on the latest version of Linux (v7.4-rc5, commit
fe6ff8d5d675).

It is triggered by mounting a small-block XFS image whose journal is
sized near the minimum log size (requiring CAP_SYS_ADMIN to mount) and
calling setxattr() with a large extended attribute on a directory while
concurrently opening a file inside it.  Below is the kernel report:

INFO: task repro.out:9432 blocked for more than 15 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 schedule_preempt_disabled+0x13/0x30 kernel/sched/core.c:7586
 rwsem_down_read_slowpath+0x708/0x9c0 kernel/locking/rwsem.c:1114
 down_read+0x97/0x320 kernel/locking/rwsem.c:1576
 inode_lock_shared include/linux/fs.h:1042 [inline]
 lookup_open+0x201/0x1760 fs/namei.c:4466
 path_openat+0x6cd/0x1f80 fs/namei.c:5013
 do_file_open+0x203/0x440 fs/namei.c:5045
 do_sys_openat2+0x107/0x1e0 fs/open.c:1443
 __x64_sys_openat+0x138/0x170 fs/open.c:1460
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>
INFO: task repro.out:9442 blocked for more than 15 seconds.
      Not tainted 7.4.0-rc5 #62
Call Trace:
 <TASK>
 __schedule+0x17c5/0x5b30 kernel/sched/core.c:7437
 schedule+0x165/0x2b0 kernel/sched/core.c:7529
 xlog_grant_head_wait+0x443/0xa10 fs/xfs/xfs_log.c:217
 xlog_grant_head_check+0x289/0x420 fs/xfs/xfs_log.c:-1
 xfs_log_reserve+0x2bc/0x780 fs/xfs/xfs_log.c:387
 xfs_trans_reserve fs/xfs/xfs_trans.c:174 [inline]
 xfs_trans_alloc+0x29c/0x980 fs/xfs/xfs_trans.c:260
 xfs_trans_alloc_inode+0x13c/0x4a0 fs/xfs/xfs_trans.c:1088
 xfs_attr_set+0x808/0x13a0 fs/xfs/libxfs/xfs_attr.c:1183
 xfs_xattr_set+0x14d/0x250 fs/xfs/xfs_xattr.c:186
 __vfs_setxattr+0x43c/0x480 fs/xattr.c:223
 __vfs_setxattr_noperm+0x12d/0x660 fs/xattr.c:257
 vfs_setxattr+0x155/0x370 fs/xattr.c:344
 filename_setxattr+0x286/0x610 fs/xattr.c:690
 path_setxattrat+0x367/0x3b0 fs/xattr.c:734
 __x64_sys_setxattr+0xbc/0xe0 fs/xattr.c:764
 do_syscall_64+0x17b/0x560 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
 </TASK>

Showing all locks held in the system:
locks held by repro.out/9432: 2, last CPU#0:
 #0: ffff8880005c6478 (sb_writers#11){.+.+}-{0:0}, at:
mnt_want_write+0x41/0x90 fs/namespace.c:531
 #1: ffff88802994d2d0
(&inode->i_sb->s_type->i_mutex_dir_key){++++}-{4:4}, at:
lookup_open+0x201/0x1760 fs/namei.c:4466
locks held by repro.out/9442: 3, last CPU#1:
 #0: ffff8880005c6478 (sb_writers#11){.+.+}-{0:0}, at:
mnt_want_write+0x41/0x90 fs/namespace.c:531
 #1: ffff88802994d2d0
(&inode->i_sb->s_type->i_mutex_dir_key){++++}-{4:4}, at:
vfs_setxattr+0x12e/0x370 fs/xattr.c:343
 #2: ffff8880005c6668 (sb_internal#2){.+.+}-{0:0}, at:
xfs_trans_alloc+0xd7/0x980 fs/xfs/xfs_trans.c:258

Following is the root cause analysis for this issue.  Note that the
analysis was performed with the assistance of an LLM, and we have tried
our best to ensure its accuracy.

The hung-task triggers because lookup_open() is waiting for a shared
lock on the directory's i_rwsem while a concurrent setxattr() on the
same directory holds that i_rwsem exclusively.  The setxattr() task
sleeps forever in xlog_grant_head_wait() to wait for XFS journal space.

That sleep never finishes because its runtime log reservation disagrees
with the mount-time minimum journal size check.  In XFS, small extended
attributes fit in a logged btree leaf block, whereas large values live
in separate remote blocks written synchronously to disk without being
logged (unless experimental log-assisted xattrs are enabled).

At mount time, xfs_log_calc_max_attrsetm_res() estimates the worst-case
attribute log reservation based on the maximum local size and omits
remote value blocks.  Meanwhile, at runtime, xfs_attr_calc_size() counts
those remote blocks toward disk-space reservation, and
xfs_attr_set_resv() reserves log space for every block in that total.

On a small-block filesystem whose journal was sized near the mount-time
minimum, charging per-block journal space against unlogged remote value
blocks pushes the log reservation above the size of the entire journal.

Since the journal cannot provide more space than its total size, log
flushes cannot satisfy the reservation and xlog_grant_head_wait() never
wakes up.  The setxattr() task sleeps uninterruptibly while holding
i_rwsem and filesystem freeze protection, preventing directory access,
freeze, and unmount, and triggering a hung-task report.

To fix this issue, we can subtract the unlogged remote attribute value
blocks in xfs_attr_set_resv() when log-assisted xattrs are not active,
which keeps the disk block reservation unchanged while matching the
mount-time log reservation model:

diff --git a/fs/xfs/libxfs/xfs_attr.c b/fs/xfs/libxfs/xfs_attr.c
index c4bb59633ce8..ef51158a1948 100644
--- a/fs/xfs/libxfs/xfs_attr.c
+++ b/fs/xfs/libxfs/xfs_attr.c
@@ -332,12 +332,19 @@ xfs_attr_set_resv(
  const struct xfs_da_args *args)
 {
  struct xfs_mount *mp = args->dp->i_mount;
+ unsigned int nblks = args->total;
  struct xfs_trans_res ret = {
- .tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
-    M_RES(mp)->tr_attrsetrt.tr_logres * args->total,
  .tr_logcount = XFS_ATTRSET_LOG_COUNT,
  .tr_logflags = XFS_TRANS_PERM_LOG_RES,
  };
+ int local;
+
+ xfs_attr_leaf_newentsize(args, &local);
+ if (!local && !(args->op_flags & XFS_DA_OP_LOGGED))
+ nblks -= xfs_attr3_rmt_blocks(mp, args->valuelen);
+
+ ret.tr_logres = M_RES(mp)->tr_attrsetm.tr_logres +
+ M_RES(mp)->tr_attrsetrt.tr_logres * nblks;

  return ret;
 }
diff --git a/fs/xfs/libxfs/xfs_attr_leaf.c b/fs/xfs/libxfs/xfs_attr_leaf.c
index 82932b5c02fd..a0ef5c557ef2 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.c
+++ b/fs/xfs/libxfs/xfs_attr_leaf.c
@@ -2920,8 +2920,8 @@ xfs_attr_leaf_entsize(xfs_attr_leafblock_t
*leaf, int index)
  */
 int
 xfs_attr_leaf_newentsize(
- struct xfs_da_args *args,
- int *local)
+ const struct xfs_da_args *args,
+ int *local)
 {
  int size;

diff --git a/fs/xfs/libxfs/xfs_attr_leaf.h b/fs/xfs/libxfs/xfs_attr_leaf.h
index 72639efe6ac3..b74fcf3a3041 100644
--- a/fs/xfs/libxfs/xfs_attr_leaf.h
+++ b/fs/xfs/libxfs/xfs_attr_leaf.h
@@ -100,7 +100,7 @@ void xfs_attr3_leaf_unbalance(struct xfs_da_state *state,
 xfs_dahash_t xfs_attr_leaf_lasthash(struct xfs_buf *bp, int *count);
 int xfs_attr_leaf_order(struct xfs_buf *leaf1_bp,
    struct xfs_buf *leaf2_bp);
-int xfs_attr_leaf_newentsize(struct xfs_da_args *args, int *local);
+int xfs_attr_leaf_newentsize(const struct xfs_da_args *args, int *local);
 int xfs_attr3_leaf_read(struct xfs_trans *tp, struct xfs_inode *dp,
  xfs_ino_t owner, xfs_dablk_t bno, struct xfs_buf **bpp);
 void xfs_attr3_leaf_hdr_from_disk(struct xfs_da_geometry *geo,

The kernel console output, kernel config, and C
reproducer are available on Google Drive:
https://drive.google.com/drive/folders/1nUNZj2FTnUvwAS8FkvgN8WdznOhC20S4?usp=sharing

Best regards,
Jiaming Zhang
