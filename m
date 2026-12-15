Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337800;
	b=iRscX/M3bVipKrBWcWOf8+20cK0KkA3UbUxtmauube+1nasU42xQuq8X6Fl+/eFF5WLA
	 EHAawvj/wLC6Ov1ocD8L70cz8WBSWEnHfASUTgPaHZbLsOCCBttBE+mIHcv5vZ0q7M5zG
	 VD0afE0dyop3ogPTZ/vM8vktBTeoDLrjwrNYN2ScskHCkNVihhDoVZy1ZDfHRwkbaIwFz
	 0+7AGcSzRtAWEBHb8n4qQIs+N+osz/JWX3YSZ+zaTAdbkeOJzY49zmyv/Brg76St9bG6N
	 ivFy7b3MtUwHcIXyY3TVq9vp2HEnyaDGslzR0S4Lf/H7ZXElj+uWDfFyOlZGiia5yJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=R2vv8mrMO3aSty6LX3DSc8IP9/V2hE06mH2rD5fs0Ns=;
	b=5B5OVlITL9xtW9jj9AtF8v3BDhO8f/Va2xHNGMFZzCpfTl3xIev0/nQRLFrhip2Ba37a
	 vqNW9qeQ797b5qUPM40Lk7Ra0xt7lr/dFoHTLfR7/EiS1V8e55vkzCtZ36pniu5KQEE2S
	 9yCuDHaUj8j8KEU4NlPJPwqPIhL6jB0MYD9MYv6kzH4T8YZsJRpDm4OOaAmbTybo8kBpg
	 PE1IkgIVQUokIBaB7o4prSEuuCXEBFRGjBIEnTVsb7DLuWbT00a+mN6kuaesoWSyj0wkY
	 bU7ULczPGJWWWEK4EudvDbKn5MNqB3WqauGc8C5z5IfjXb7wRddhjEz/MKp41uToNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afm69QIk;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6AC606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 12:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6AC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afm69QIk
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so170189a91.0
        for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 04:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797337799; x=1797942599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R2vv8mrMO3aSty6LX3DSc8IP9/V2hE06mH2rD5fs0Ns=;
        b=Afm69QIkMyZr+tbbPazYUHhMQnObkwYTnwVM3e/Mljbz0k/zf78Do084qIjj+RTfiL
         O2zhv9Rp6soi2Kc/M1sWp4eMJwVxhMVk4n0PWd1qBQeMLmmNYyP2FhfxmtWy0k9RqCps
         07s8mRZDAVe2RVqCVBv2Ga/8wpccapX1h+nnd4EfBlmRHmHdmN4gOW0AZcQyVF+DUq+f
         tvG/tHqW03XnZVxNFR918iGis0T5Bms68BsArs1ocTppkjd2act4EQLCW5o5/2dzpYfz
         /xidDL3/ojDxzIXBQGyUumanrUm8oDoX7xlin7IOWa7kkSdj8XLEwj8v61w3ObwmUSrT
         COng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337799; x=1797942599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R2vv8mrMO3aSty6LX3DSc8IP9/V2hE06mH2rD5fs0Ns=;
        b=lhwv88DyUcQUO6DYVgZYnqYEfNqWpEcE6klgw6SDwQmeTi8SAkxGy2p7ocusxRX5Z5
         IJVBNOKRs9YmP9quSAjJoV5etobKdkMEE73CM0IKTHNBwbWF9yAGm7ri7vafEMjOxbAF
         WvjxsOF8+QkyZ9v7vaTNIRuPls20EDIo4dDspzTsWNajhyKqs1bX/RY3sQUe7d/8s7gc
         Lkc32PPnZioYweHIBFCxNONT8gMOH4efu+QhxA+zQyFWDdr0YEHLzXwQdz/qT1ZECPbs
         fip+xIH+3oCM+HeStNlwfpXznYTzvYjaZtKB0pNv7ZZvvN8KaXPKV0sKr1cXuZIzg6d0
         mxgA==
X-Gm-Message-State: AB4q+uG793a4B6v6DLdcNsaI2pkFcHNxk9BwR77Bifa/ukAUzKooU4g0
	nKvVV/2z2rnCb6bRuXrxr2xoU1Yxxr6W48vJDlQPb9Ng5aHBgUr+6uYb
X-Gm-Gg: AZFdTZcnt+ueDEdWYCkZVZRskXGLth9v1dN4IoVunfr/CJWEVDjU1/o8mx5wqW3HE6W
	JAgGS5xYyXFe2f1YUPHKGp99kGFcqazY3HjzXPxq3uPX58RNrdJXC14Zo3lCz6GLH6sg2taoBRx
	AyFQhR0X58zYobibtacMunEIxIeRDctc21U328YaIHCHoyVq+TLlhc+Ec7TWBDLplZfV/xtLuUj
	qtbNHNa3iXYrJWVyaxPh0lLv2P07/Lxl+OTHtbas9imQolMYsZe9mS8bzxRnMKSVHWClpYzkYJL
	kGlMDihVXFia2sRg8aEWAM2NePhXlI+trmPC0z5v9VoXw0DKiE1Twcu1Gl9UBxryATi4gHBierb
	yEJM2FEx4XyysViMFfN1v4GsA/SzjLZ+DhodXBAwlKbKiXMpnLdAOlSxK/E3EMpZv+WszEy9mI0
	ia1mPfjLYb6AQiYqnO9VAx6rlOq3waKqLaDU3ayPbsgtf833r6OVHlZPw8x23dhgqfAF4irdGZ2
	Rpyyxvg+0KSmgx7yeyXyNARV6Z2T+RJ6TchVi+TgU32q9kXOeNc2oWK1D5eIqBt1QvHy49O4GFW
	isd9++eom+ZAQRS1yNUrLSsgfUgCgK4hZsYM28qmGjwRGFwYsFe0G/nQZbwvLdZqYZlJ51kUCZn
	4lMP5yBgr8xtFLDX413grzQKW96cdushJCneo7J1ldgzIxbehNTpMRVHS0/8RueweFUFB8j42hh
	lWzzSlRACaq3zMvNe0Lfj4vHDQ4u6F
X-Received: by 2002:a17:90b:5788:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b8ea010227mr8267982a91.12.1797337798454;
        Tue, 15 Dec 2026 04:29:58 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm5033787a91.9.2026.12.15.04.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:29:57 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dchinner@redhat.com>
Cc: linux-xfs@vger.kernel.org,
	Yi Lai <yi1.lai@intel.com>,
	aisec@cuc.edu.cn
Subject: [BUG] xfs: single-task b_sema self-deadlock in xfs_qm_dqflush() -> xfs_log_force() on synchronous log shutdown
Date: Tue, 15 Dec 2026 20:29:47 +0800
Message-Id: <20261215122947.1588943-1-cucdylandeng@gmail.com>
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

Hi Carlos, Christoph, Darrick, Dave, and linux-xfs developers,

We found a deterministic single-task semaphore self-deadlock in XFS quota
flushing where xfs_qm_dqflush() calls xfs_log_force(mp, 0) while holding
bp->b_sema. When xlog_write_iclog() encounters a synchronous pre-submit
error (such as xlog_flush_data_caches() failing on an rtdev), shutdown
callbacks run synchronously in the same thread and call xfs_buf_item_unpin()
-> xfs_buf_lock(bp) (down(&bp->b_sema)), permanently deadlocking the task
against itself.

Note on prior report:
This appears to explain Yi Lai's unanswered Sept 2026 syzkaller bisect
report (https://lore.kernel.org/linux-xfs/aquGEi4DdTPqdQEh@ly-workstation/,
Kernel Bugzilla #222024), which bisected the same stack to commit
ad0033e2dbd3 ("xfs: also flush the RT device cache in xlog_write_iclog")
and hit the same "blocked on a semaphore likely last held by task <self>"
line. At the time, the hang was suspected to be a slow RT backing device delay
(https://lore.kernel.org/linux-xfs/20260918112450.GA15716@lst.de/). Below we
provide root-cause analysis and a small, self-contained C reproducer on a
clean mkfs.xfs filesystem (zero corrupted binary images) that triggers the
self-deadlock 100% deterministically during mount on unmodified mainline
7.4.0-rc6-g07aa4b02beee (Not tainted).

========================================================================
1. Affected Versions & Historical Context
========================================================================

- Verified deterministically on unmodified torvalds/linux mainline:
  7.4.0-rc6-g07aa4b02beee (Not tainted, production XFS config with
  CONFIG_XFS_FS=y, CONFIG_XFS_QUOTA=y, CONFIG_XFS_RT=y,
  CONFIG_XFS_DEBUG=n, CONFIG_XFS_WARN=n).
- Also observed twice during fuzzing on linux-next
  (7.4.0-rc6-next-20261211, commit b9e6e52465c9). Source inspection shows
  fs/xfs/xfs_qm.c, fs/xfs/xfs_dquot.c, fs/xfs/xfs_dquot_item.c,
  fs/xfs/xfs_buf_item.c, and fs/xfs/xfs_log.c are identical between
  07aa4b02beee and next-20261211.
- Historical context:
  - In commit d62016b1a2df ("xfs: avoid dquot buffer pin deadlock"),
    Dave Chinner lifted the first xfs_qm_dqunpin_wait() / xfs_log_force()
    call out of the top of xfs_qm_dqflush() to before locking bp in
    xfs_qm_dqpurge() and xfs_qm_flush_one(), specifically because calling
    xfs_log_force() while holding bp->b_sema deadlocks against
    xfs_buf_item_unpin(lip, 1) if the log shuts down. However, the second
    xfs_log_force(mp, 0) near the end of xfs_qm_dqflush()
    (fs/xfs/xfs_dquot.c:1448-1451) remained under bp->b_sema.
  - Later, commit ad0033e2dbd3 ("xfs: also flush the RT device cache in
    xlog_write_iclog") added an RT device cache flush to
    xlog_flush_data_caches(), making it much easier for
    xlog_write_iclog() to hit a synchronous pre-submit error and run
    xlog_force_shutdown() directly on the xfs_log_force() caller thread.
  - Because bp->b_sema is an uninstrumented struct semaphore, Linux
    lockdep cannot detect this single-task re-entrant lock acquisition.

========================================================================
2. Root Cause Analysis (Mainline 7.4.0-rc6-g07aa4b02beee)
========================================================================

1. xfs_mountfs() -> xfs_qm_mount_quotas() (fs/xfs/xfs_qm.c:1678) runs
   xfs_qm_quotacheck() (:1553) during mount. Quota inode / dquot buffer
   initialization pins the newly allocated dquot buffer (xfs_buf_ispinned(bp)
   > 0 via the CIL) and marks the active iclog with XLOG_ICL_NEED_FLUSH.

2. xfs_qm_dquot_walk(..., xfs_qm_flush_one, &buffer_list) enters
   xfs_qm_flush_one() (fs/xfs/xfs_qm.c:1460-1468):
   - xfs_dquot_use_attached_buf(dqp, &bp) acquires bp->b_sema
     (xfs_buf_lock(bp)).
   - While STILL holding bp->b_sema, xfs_qm_flush_one() calls
     xfs_qm_dqflush(dqp, bp) (line 1468).
   (Note: xfs_qm_dqpurge() at fs/xfs/xfs_qm.c:155-171 and
   xfs_qm_dquot_logitem_push() at fs/xfs/xfs_dquot_item.c:159-175 also
   invoke xfs_qm_dqflush(dqp, bp) while holding bp->b_sema.)

3. Near the end of xfs_qm_dqflush() (fs/xfs/xfs_dquot.c:1448-1451),
   if bp is pinned, it synchronously pushes the log while holding bp->b_sema:

       if (xfs_buf_ispinned(bp)) {
           trace_xfs_dqflush_force(dqp);
           xfs_log_force(mp, 0);
       }

4. xfs_log_force(mp, 0) (fs/xfs/xfs_log.c:2920 -> :760 -> :522) releases
   the iclog into xlog_sync() -> xlog_write_iclog() synchronously on the
   same task. When iclog->ic_flags & XLOG_ICL_NEED_FLUSH is set and
   xlog_flush_data_caches(log->l_mp, &did_flush) fails (e.g. flushing an
   external m_rtdev_targp != m_ddev_targp or m_ddev_targp != m_logdev_targp
   returns -EIO, fs/xfs/xfs_log.c:1615-1632, 1682-1684; or similarly if
   !bio_add_vmalloc() at :1696-1697), xlog_write_iclog() jumps directly
   to shutdown: (:1721):

       xlog_force_shutdown(log, SHUTDOWN_LOG_IO_ERROR);

5. In the same thread (fs/xfs/xfs_log.c:3500 -> :440, fs/xfs/xfs_log_cil.c:
   1025 -> :995 -> :914), xlog_state_shutdown_callbacks() processes
   ic_callbacks -> xlog_cil_committed() -> xfs_buf_item_unpin(lip, 1)
   (fs/xfs/xfs_buf_item.c:542-554):

       if (remove) {
           xfs_buf_lock(bp);
           xfs_buf_fail(bp);
           return;
       }

6. xfs_buf_lock(bp) calls down(&bp->b_sema) (fs/xfs/xfs_buf.c:954) on
   the same bp already locked in step 2 on the exact same call stack,
   resulting in an unrecoverable single-task semaphore self-deadlock.

========================================================================
3. Decoded Mainline 7.4.0-rc6 (07aa4b02beee, Not tainted) Log
========================================================================

Reproduced using a clean 64 MiB mkfs.xfs image (/dev/loop0) mounted with
-o usrquota,rtdev=/dev/xfs_rt_flakey (dm-flakey with error_writes on a
16 MiB /dev/loop1 backing device, hung_task_timeout_secs=3):

[    8.805093] XFS (loop0): Mounting V5 Filesystem a997462a-0e7a-4c83-b1f3-decdf66672e6
[    8.811202] XFS (loop0): Ending clean mount
[    8.811816] XFS (loop0): Quotacheck needed: Please wait.
[    8.823606] XFS (loop0): Filesystem has been shut down due to log error (0x2).
[    8.823625] XFS (loop0): Please unmount the filesystem and rectify the problem(s).
[   14.857419] INFO: task repro_xfs_dqflu:280 blocked for more than 3 seconds.
[   14.857430]       Not tainted 7.4.0-rc6-g07aa4b02beee #1
[   14.857433] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
[   14.857435] task:repro_xfs_dqflu state:D stack:26416 pid:280   tgid:280   ppid:278    task_flags:0x400140 flags:0x00080800
[   14.857446] Call Trace:
[   14.857448]  <TASK>
[   14.857451]  __schedule (kernel/sched/core.c:5606 kernel/sched/core.c:7428)
...
[   14.857539]  __down_common (kernel/locking/semaphore.c:293 kernel/locking/semaphore.c:318)
[   14.857569]  down (kernel/locking/semaphore.c:100)
[   14.857572]  xfs_buf_lock (fs/xfs/xfs_buf.c:954)
[   14.857575]  xfs_buf_item_unpin (fs/xfs/xfs_buf_item.c:551)
[   14.857579]  xlog_cil_ail_insert (fs/xfs/xfs_log_cil.c:914)
[   14.857634]  xlog_cil_committed (fs/xfs/xfs_log_cil.c:995)
[   14.857638]  xlog_cil_process_committed (fs/xfs/xfs_log_cil.c:1025)
[   14.857644]  xlog_state_shutdown_callbacks (fs/xfs/xfs_log.c:440)
[   14.857662]  xlog_force_shutdown (fs/xfs/xfs_log.c:3500)
[   14.857665]  xlog_write_iclog (fs/xfs/xfs_log.c:1721)
[   14.857674]  xlog_state_release_iclog (fs/xfs/xfs_log.c:522)
[   14.857676]  xfs_log_force (fs/xfs/xfs_log.c:760 fs/xfs/xfs_log.c:2843 fs/xfs/xfs_log.c:2920)
[   14.857679]  xfs_qm_dqflush (fs/xfs/xfs_dquot.c:1450)
[   14.857684]  xfs_qm_flush_one (fs/xfs/xfs_qm.c:1468)
[   14.857700]  xfs_qm_dquot_walk.isra.0 (fs/xfs/xfs_qm.c:90)
[   14.857728]  xfs_qm_quotacheck (fs/xfs/xfs_qm.c:1553)
[   14.857775]  xfs_qm_mount_quotas (fs/xfs/xfs_qm.c:1678)
[   14.857778]  xfs_mountfs (fs/xfs/xfs_mount.c:1210)
[   14.857791]  xfs_fs_fill_super (fs/xfs/xfs_super.c:1987)
[   14.857797]  get_tree_bdev_flags (fs/super.c:1821)
[   14.857812]  vfs_get_tree (fs/super.c:1881)
[   14.857814]  fc_mount (fs/namespace.c:1282)
[   14.857817]  path_mount (fs/namespace.c:3941 fs/namespace.c:4017 fs/namespace.c:4368)
[   14.857830]  __x64_sys_mount (fs/namespace.c:4381 fs/namespace.c:4608 fs/namespace.c:4585 fs/namespace.c:4585)
[   14.857841]  do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
[   14.857844]  entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
[   14.857862]  </TASK>
[   14.857867] INFO: task repro_xfs_dqflu:280 blocked on a semaphore likely last held by task repro_xfs_dqflu:280

========================================================================
4. Standalone C Reproducer (Clean mkfs.xfs + dm-flakey)
========================================================================

Requires CONFIG_XFS_FS, CONFIG_XFS_QUOTA, CONFIG_XFS_RT, CONFIG_BLK_DEV_DM,
CONFIG_DM_FLAKEY, and CONFIG_DETECT_HUNG_TASK (+ CONFIG_DETECT_HUNG_TASK_BLOCKER
to print the matching owner pid line). Uses dm_ioctl directly so no external
userspace dmsetup binary is needed.

Build and run on a fresh XFS image:

  gcc -O2 -Wall -Wextra -o repro_xfs_dqflush repro_xfs_dqflush_self_deadlock.c
  truncate -s 64M ddev.raw && mkfs.xfs -f -q ddev.raw
  truncate -s 16M rt.raw
  DDEV=$(losetup -f --show ddev.raw)
  RTBACK=$(losetup -f --show rt.raw)
  ./repro_xfs_dqflush "$DDEV" "$RTBACK" /mnt/xfs_test

Notice why a plain mkfs.xfs image triggers this cleanly: when sb_rblocks == 0
(no RT extents yet), xfs_qm_mount_quotas() allows usrquota together with
-o rtdev=... (fs/xfs/xfs_super.c:510, 629), and xlog_flush_data_caches()
still issues a cache flush to m_rtdev_targp->bt_bdev (bdev_write_cache is
true on loop-backed dm-flakey). Because dm-flakey is configured with
error_writes (up_interval=0, down_interval=999999), the flush bio fails
with -EIO, driving xlog_force_shutdown() synchronously inside
xfs_log_force().

Source (repro_xfs_dqflush_self_deadlock.c):

#define _GNU_SOURCE
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <linux/dm-ioctl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/stat.h>
#include <sys/sysmacros.h>
#include <sys/wait.h>
#include <unistd.h>

#ifndef BLKGETSIZE64
#define BLKGETSIZE64 _IOR(0x12, 114, size_t)
#endif

#define DM_DEV_NAME "xfs_rt_flakey"
#define DM_NODE_PATH "/dev/" DM_DEV_NAME

static int read_int_file(const char *path, long *out)
{
	char buf[64];
	int fd = open(path, O_RDONLY | O_CLOEXEC);

	if (fd < 0)
		return -1;
	ssize_t n = read(fd, buf, sizeof(buf) - 1);
	close(fd);
	if (n <= 0)
		return -1;
	buf[n] = '\0';
	*out = strtol(buf, NULL, 10);
	return 0;
}

static void write_str_best_effort(const char *path, const char *val)
{
	int fd = open(path, O_WRONLY | O_CLOEXEC);

	if (fd < 0)
		return;
	ssize_t n = write(fd, val, strlen(val));
	(void)n;
	close(fd);
}

static void dump_text_file(const char *label, const char *path)
{
	char buf[4096];
	int fd = open(path, O_RDONLY | O_CLOEXEC);

	if (fd < 0) {
		printf("%s: <open %s failed: %s>\n", label, path, strerror(errno));
		return;
	}
	ssize_t n = read(fd, buf, sizeof(buf) - 1);
	close(fd);
	if (n < 0) {
		printf("%s: <read failed: %s>\n", label, strerror(errno));
		return;
	}
	buf[n] = '\0';
	printf("=== %s ===\n%s%s", label, buf, (n > 0 && buf[n - 1] == '\n') ? "" : "\n");
}

static int open_dm_control(void)
{
	int fd = open("/dev/mapper/control", O_RDWR | O_CLOEXEC);

	if (fd >= 0)
		return fd;

	char sysbuf[64];
	int sfd = open("/sys/class/misc/device-mapper/dev", O_RDONLY | O_CLOEXEC);
	if (sfd < 0)
		return -1;
	ssize_t n = read(sfd, sysbuf, sizeof(sysbuf) - 1);
	close(sfd);
	if (n <= 0)
		return -1;
	sysbuf[n] = '\0';

	unsigned int maj = 0, min = 0;
	if (sscanf(sysbuf, "%u:%u", &maj, &min) != 2)
		return -1;

	mkdir("/dev/mapper", 0755);
	unlink("/dev/mapper/control");
	if (mknod("/dev/mapper/control", S_IFCHR | 0600, makedev(maj, min)) < 0)
		return -1;

	return open("/dev/mapper/control", O_RDWR | O_CLOEXEC);
}

static void init_dm_ioctl(struct dm_ioctl *dmi, size_t size, const char *name)
{
	memset(dmi, 0, size);
	dmi->version[0] = DM_VERSION_MAJOR;
	dmi->version[1] = 0;
	dmi->version[2] = 0;
	dmi->data_size = (uint32_t)size;
	dmi->data_start = (uint32_t)((sizeof(*dmi) + 7U) & ~7U);
	if (name)
		snprintf(dmi->name, sizeof(dmi->name), "%s", name);
}

static int create_flakey_dm_node(int dm_fd, const char *backing_dev, uint64_t sectors)
{
	union {
		struct dm_ioctl dmi;
		unsigned char buf[4096];
	} u;

	init_dm_ioctl(&u.dmi, sizeof(u), DM_DEV_NAME);
	(void)ioctl(dm_fd, DM_DEV_REMOVE, &u.dmi);

	init_dm_ioctl(&u.dmi, sizeof(u), DM_DEV_NAME);
	if (ioctl(dm_fd, DM_DEV_CREATE, &u.dmi) < 0) {
		perror("DM_DEV_CREATE");
		return -1;
	}

	init_dm_ioctl(&u.dmi, sizeof(u), DM_DEV_NAME);
	u.dmi.target_count = 1;

	struct dm_target_spec *spec = (struct dm_target_spec *)(u.buf + u.dmi.data_start);
	spec->sector_start = 0;
	spec->length = sectors;
	snprintf(spec->target_type, sizeof(spec->target_type), "%s", "flakey");

	char *params = (char *)(spec + 1);
	int plen = snprintf(params, sizeof(u.buf) - (size_t)(params - (char *)u.buf),
			    "%s 0 0 999999 1 error_writes", backing_dev);
	if (plen < 0 || (size_t)plen >= sizeof(u.buf) - (size_t)(params - (char *)u.buf)) {
		fprintf(stderr, "DM params truncated\n");
		return -1;
	}
	size_t next_off = (sizeof(*spec) + (size_t)plen + 1U + 7U) & ~7U;
	spec->next = (uint32_t)next_off;

	if (ioctl(dm_fd, DM_TABLE_LOAD, &u.dmi) < 0) {
		perror("DM_TABLE_LOAD");
		return -1;
	}

	init_dm_ioctl(&u.dmi, sizeof(u), DM_DEV_NAME);
	if (ioctl(dm_fd, DM_DEV_SUSPEND, &u.dmi) < 0) {
		perror("DM_DEV_SUSPEND (resume)");
		return -1;
	}

	DIR *dir = opendir("/sys/class/block");
	if (!dir) {
		perror("opendir /sys/class/block");
		return -1;
	}

	struct dirent *de;
	int found = 0;
	while ((de = readdir(dir)) != NULL) {
		if (strncmp(de->d_name, "dm-", 3) != 0)
			continue;

		char pbuf[512], namebuf[128], devbuf[64];
		snprintf(pbuf, sizeof(pbuf), "/sys/class/block/%s/dm/name", de->d_name);
		int nfd = open(pbuf, O_RDONLY | O_CLOEXEC);
		if (nfd < 0)
			continue;
		ssize_t nr = read(nfd, namebuf, sizeof(namebuf) - 1);
		close(nfd);
		if (nr <= 0)
			continue;
		namebuf[nr] = '\0';
		char *nl = strchr(namebuf, '\n');
		if (nl)
			*nl = '\0';
		if (strcmp(namebuf, DM_DEV_NAME) != 0)
			continue;

		snprintf(pbuf, sizeof(pbuf), "/sys/class/block/%s/dev", de->d_name);
		int dfd = open(pbuf, O_RDONLY | O_CLOEXEC);
		if (dfd < 0)
			continue;
		ssize_t dr = read(dfd, devbuf, sizeof(devbuf) - 1);
		close(dfd);
		if (dr <= 0)
			continue;
		devbuf[dr] = '\0';

		unsigned int maj = 0, min = 0;
		if (sscanf(devbuf, "%u:%u", &maj, &min) != 2)
			continue;

		unlink(DM_NODE_PATH);
		if (mknod(DM_NODE_PATH, S_IFBLK | 0600, makedev(maj, min)) < 0) {
			perror("mknod " DM_NODE_PATH);
			closedir(dir);
			return -1;
		}
		printf("Created dm-flakey node %s (%s %u:%u sectors=%llu)\n",
		       DM_NODE_PATH, de->d_name, maj, min, (unsigned long long)sectors);
		found = 1;
		break;
	}
	closedir(dir);

	if (!found) {
		fprintf(stderr, "Failed to locate %s in /sys/class/block/dm-*/dm/name\n",
			DM_DEV_NAME);
		return -1;
	}
	return 0;
}

int main(int argc, char **argv)
{
	if (argc != 4) {
		fprintf(stderr, "Usage: %s <xfs_ddev> <rt_backing_bdev> <mountpoint>\n",
			argv[0]);
		return 2;
	}

	const char *ddev = argv[1];
	const char *rt_back = argv[2];
	const char *mnt = argv[3];

	int rfd = open(rt_back, O_RDONLY | O_CLOEXEC);
	if (rfd < 0) {
		perror("open rt_backing_bdev");
		return 1;
	}
	uint64_t bytes = 0;
	if (ioctl(rfd, BLKGETSIZE64, &bytes) < 0) {
		perror("BLKGETSIZE64");
		close(rfd);
		return 1;
	}
	close(rfd);
	uint64_t sectors = bytes >> 9;

	int dm_fd = open_dm_control();
	if (dm_fd < 0) {
		perror("open_dm_control");
		return 1;
	}
	if (create_flakey_dm_node(dm_fd, rt_back, sectors) < 0) {
		close(dm_fd);
		return 1;
	}
	close(dm_fd);

	long before_hung = -1;
	(void)read_int_file("/proc/sys/kernel/hung_task_detect_count", &before_hung);
	write_str_best_effort("/proc/sys/kernel/hung_task_timeout_secs", "3\n");

	mkdir(mnt, 0755);

	char opts[256];
	snprintf(opts, sizeof(opts), "usrquota,rtdev=%s", DM_NODE_PATH);

	printf("Forking mount(%s, %s, \"xfs\", 0, \"%s\")...\n", ddev, mnt, opts);
	fflush(stdout);

	pid_t child = fork();
	if (child < 0) {
		perror("fork");
		return 1;
	}
	if (child == 0) {
		if (mount(ddev, mnt, "xfs", 0, opts) == 0) {
			fprintf(stderr, "Unexpected: mount succeeded cleanly\n");
			umount2(mnt, MNT_DETACH);
			_exit(0);
		}
		fprintf(stderr, "Unexpected: mount returned -1: %s\n", strerror(errno));
		_exit(errno ? errno : 1);
	}

	usleep(500000);
	int st = 0;
	pid_t w = waitpid(child, &st, WNOHANG);
	if (w == child) {
		fprintf(stderr, "Child exited prematurely (status=%d)\n", st);
		return 1;
	}

	char proc_path[128];
	snprintf(proc_path, sizeof(proc_path), "/proc/%d/wchan", (int)child);
	dump_text_file("child /proc/<pid>/wchan", proc_path);
	snprintf(proc_path, sizeof(proc_path), "/proc/%d/stack", (int)child);
	dump_text_file("child /proc/<pid>/stack", proc_path);

	if (before_hung >= 0) {
		for (int i = 0; i < 40; i++) {
			long cur_hung = before_hung;
			if (read_int_file("/proc/sys/kernel/hung_task_detect_count", &cur_hung) == 0 &&
			    cur_hung > before_hung) {
				printf("khungtaskd detected hung task (detect_count: %ld -> %ld)\n",
				       before_hung, cur_hung);
				break;
			}
			usleep(500000);
		}
	} else {
		sleep(10);
	}

	sleep(2);
	fflush(stdout);
	return 0;
}

========================================================================
5. Discussion on Fix Direction
========================================================================

Just like commit d62016b1a2df ("xfs: avoid dquot buffer pin deadlock") lifted
xfs_qm_dqunpin_wait() out from under bp->b_sema, xfs_qm_dqflush()
(fs/xfs/xfs_dquot.c:1444-1451) should never call xfs_log_force(mp, 0) while
holding bp->b_sema:

- Remove the "if (xfs_buf_ispinned(bp)) { trace_xfs_dqflush_force(dqp);
  xfs_log_force(mp, 0); }" push from xfs_qm_dqflush().
- For the three callers of xfs_qm_dqflush():
  1. xfs_qm_flush_one() (fs/xfs/xfs_qm.c:1468-1471): capture
     bool log_force = !error && xfs_buf_ispinned(bp); while bp is locked,
     queue bp via xfs_buf_delwri_queue(bp, buffer_list), drop bp->b_sema
     and reference via xfs_buf_relse(bp), and only then call
     xfs_log_force(dqp->q_mount, 0). (If shutdown runs inside xfs_log_force(),
     xfs_buf_item_unpin(lip, 1) acquires bp->b_sema without contention,
     xfs_buf_stale() clears _XBF_DELWRI_Q, and xfs_buf_delwri_submit()
     cleanly discards it.)
  2. xfs_qm_dqpurge() (fs/xfs/xfs_qm.c:160-172): before calling
     xfs_qm_dqflush(), if xfs_buf_ispinned(bp) is true, unlock bp across
     xfs_log_force(dqp->q_mount, 0) (note xfs_dquot_use_attached_buf() holds
     a b_lockref reference on bp), then re-lock bp before
     xfs_qm_dqflush() and xfs_bwrite(bp). (Note also that xfs_bwrite() ->
     xfs_buf_submit() calls xfs_buf_wait_unpin(bp) at fs/xfs/xfs_buf.c:1406
     while still holding bp->b_sema, so unpinning via an unlocked log force
     beforehand avoids waiting on pin release with bp->b_sema held too.)
  3. xfs_qm_dquot_logitem_push() (fs/xfs/xfs_dquot_item.c:170-175): do NOT
     call blocking xfs_log_force() inside xfsaild's iop_push callback.
     xfs_buf_delwri_submit_nowait(&ailp->ail_buf_list) (fs/xfs/xfs_buf.c:2006)
     already skips pinned buffers, and returning XFS_ITEM_PINNED after
     xfs_buf_relse(bp); xfs_dqfunlock(dqp); when xfs_buf_ispinned(bp) is
     true matches xfs_inode_item_push() (fs/xfs/xfs_inode_item.c:770) and
     lets xfsaild_push() (fs/xfs/xfs_trans_ail.c:522, 564) issue a
     non-blocking xlog_cil_flush().

We would be happy to prepare or test a patch based on your preferred approach.

Best regards,
Yifan Deng <cucdylandeng@gmail.com>
Research Center for AISecurity, CUC (CyberUniCorn Team)
School of Computer and Cyber Sciences, Communication University of China
