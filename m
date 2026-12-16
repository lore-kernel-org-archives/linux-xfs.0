Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397587;
	b=XHApbRpaLrs3TBwTLsQvG4XgEzkKBZMvSbV64mntUfS2SWX4eS/MnR1c2zfGHBWECD5k
	 PGUb/3/6bwXAAB16a0kZ4ufdgpe+pqAcdv5E0bTVpOdYMNQ5GtGQPNI6s9lSeYCyL776C
	 TaXPG2oBzjMiaVUMLiLKdTGwgdLgK+uIx3OYWbh//Yxy6i9/45ePequa/b9q53wxW5gof
	 sLlw87i9EiyByt3uuYeO2V93tXLn+UWqJmlpnQwuajKuz1W86IVWQj9T0ViK6KVpyX2Ko
	 BDblAnghiCM4c5jhtFoZ8h56PImBj+5HZ/511JzOtioImq+F5OHTROfxUlmPOEn9X0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397587;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:From:To:Subject:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=mm5d5EEcCXq6cBsE7dCD+o9eFAsseeib2FgS3iv7EIE=;
	b=Bo1L0HOipmS2y7xnWTAbym3N1C561a+HIXw1k/4+iTnbpRbIzvsFmHRDQJfq+RD3ogcP
	 bgM0lizN4tzUUJ64wRW2UlJJYrdFFDrDU6BGT03PmefKIr1hNgCor0ipkzx4eC6kNwZRy
	 yoKTUG24Bc4r8kUF3MCa1gUghhmSuiG9LO4JmmQcZoSVK70D9oEA+baMJqNrVrRaQYNtl
	 6/8Jpl0DCyHOdjFTr3Pm2HnK/76g5XQlP98I6YWXrACROoKOOGS9/N4YGxgwevzKMCohd
	 itaIGAoxqOD15585VVxR7EoGuiqJpFT0SimZ2TfwKIdEPak9X7u9RscQbBteSIgIH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=e16-tech.com;
	spf=pass smtp.mailfrom=e16-tech.com;
	arc=none smtp.remote-ip=115.124.28.57
Received: from out28-57.mail.aliyun.com (out28-57.mail.aliyun.com [115.124.28.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C9F606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 05:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C9F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=e16-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e16-tech.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.016575-0.000731481-0.982693;FP=5080144759297214140|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=wangyugui@e16-tech.com;NM=1;PH=DS;RN=1;RT=1;SR=0;TI=SMTPD_---.kP5h4hR_1797397575;
Received: from 192.168.2.112(mailfrom:wangyugui@e16-tech.com fp:SMTPD_---.kP5h4hR_1797397575 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 13:06:15 +0800
Date: Wed, 16 Dec 2026 13:06:16 +0800
From: Wang Yugui <wangyugui@e16-tech.com>
To: linux-xfs@vger.kernel.org
Subject: xfstests generic/323 failed on xfs of 7.4.0-rc7
Message-Id: <20261216130616.7B19.409509F4@e16-tech.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Becky! ver. 2.85.02 [en]

Hi,

xfstests generic/323 failed on xfs of 7.4.0-rc7, but works well on 6.18.y.
Is this a known issue?

# ./check tests/generic/323
FSTYP         -- xfs (non-debug)
PLATFORM      -- Linux/x86_64 T7610-el9 7.4.0-1.el9.x86_64 #1 SMP PREEMPT_DYNAMIC Wed Dec 16 10:44:36 CST 2026
MKFS_OPTIONS  -- -f /dev/sdb2
MOUNT_OPTIONS -- /dev/sdb2 /mnt/scratch

generic/323  123s ... [failed, exit status 1]_check_xfs_filesystem: filesystem on /dev/sdb1 has dirty log
(see /usr/hpc-bio/xfstests/results//generic/323.full for details)
_check_xfs_filesystem: filesystem on /dev/sdb1 is inconsistent (r)
(see /usr/hpc-bio/xfstests/results//generic/323.full for details)
Trying to repair broken TEST_DEV file system
mount: /mnt/test: /dev/sdb1 is not a valid block device.
_repair_test_fs: failed, err=1
(see /usr/hpc-bio/xfstests/results//generic/323.full for details)
mount: /mnt/test: /dev/sdb1 is not a valid block device.
- output mismatch (see /usr/hpc-bio/xfstests/results//generic/323.out.bad)
    --- /usr/hpc-bio/xfstests/tests/generic/323.out     2025-03-03 13:38:52.092713488 +0800
    +++ /usr/hpc-bio/xfstests/results//generic/323.out.bad      2026-12-16 13:02:17.970624658 +0800
    @@ -5,7 +5,9762326 @@
     num_threads: 100
     filename: 'aio-testfile'
     All threads spawned
    +140508024268352: Failed to open file '/mnt/test/aio-testfile'
    +140513277638208: Failed to open file '/mnt/test/aio-testfile'
    +140508024268352: Failed to open file '/mnt/test/aio-testfile'
    +140513277638208: Failed to open file '/mnt/test/aio-testfile'
    ...
    (Run 'diff -u /usr/hpc-bio/xfstests/tests/generic/323.out /usr/hpc-bio/xfstests/results//generic/323.out.bad'  to see the entire diff)
check: possible mount failures (see /usr/hpc-bio/xfstests/results//generic/323.mountfail)
Ran: generic/323
Failures: generic/323
Failed 1 of 1 tests

# cat /usr/hpc-bio/xfstests/results//generic/323.full
umount: /dev/sdb2: not mounted.
_check_xfs_filesystem: filesystem on /dev/sdb1 has dirty log
*** xfs_logprint -t output ***
xfs_logprint: cannot open /dev/sdb1: No such device or address
xfs_logprint:
*** end xfs_logprint output
_check_xfs_filesystem: filesystem on /dev/sdb1 is inconsistent (r)
*** xfs_repair -n output ***
xfs_repair: cannot open /dev/sdb1: No such device or address
*** end xfs_repair output
*** mount output ***
proc on /proc type proc (rw,nosuid,nodev,noexec,relatime)
sysfs on /sys type sysfs (rw,nosuid,nodev,noexec,relatime)
devtmpfs on /dev type devtmpfs (rw,nosuid,size=4096k,nr_inodes=16401765,mode=755,inode64)
securityfs on /sys/kernel/security type securityfs (rw,nosuid,nodev,noexec,relatime)
tmpfs on /dev/shm type tmpfs (rw,nosuid,nodev,inode64)
devpts on /dev/pts type devpts (rw,nosuid,noexec,relatime,gid=5,mode=620,ptmxmode=000)
tmpfs on /run type tmpfs (rw,nosuid,nodev,size=26278668k,nr_inodes=819200,mode=755,inode64)
cgroup2 on /sys/fs/cgroup type cgroup2 (rw,nosuid,nodev,noexec,relatime,nsdelegate,memory_recursiveprot)
none on /sys/fs/pstore type pstore (rw,nosuid,nodev,noexec,relatime)
efivarfs on /sys/firmware/efi/efivars type efivarfs (rw,nosuid,nodev,noexec,relatime)
bpf on /sys/fs/bpf type bpf (rw,nosuid,nodev,noexec,relatime,mode=700)
configfs on /sys/kernel/config type configfs (rw,nosuid,nodev,noexec,relatime)
/dev/sda2 on / type xfs (rw,relatime,inode64,logbufs=8,logbsize=64k,noquota)
rpc_pipefs on /var/lib/nfs/rpc_pipefs type rpc_pipefs (rw,relatime)
systemd-1 on /proc/sys/fs/binfmt_misc type autofs (rw,relatime,fd=28,pgrp=1,timeout=0,minproto=5,maxproto=5,direct,pipe_ino=9859)
mqueue on /dev/mqueue type mqueue (rw,nosuid,nodev,noexec,relatime)
hugetlbfs on /dev/hugepages type hugetlbfs (rw,relatime,pagesize=2M)
debugfs on /sys/kernel/debug type debugfs (rw,nosuid,nodev,noexec,relatime)
tracefs on /sys/kernel/tracing type tracefs (rw,nosuid,nodev,noexec,relatime)
ramfs on /run/credentials/systemd-sysctl.service type ramfs (ro,nosuid,nodev,noexec,relatime,mode=700)
ramfs on /run/credentials/systemd-tmpfiles-setup-dev.service type ramfs (ro,nosuid,nodev,noexec,relatime,mode=700)
fusectl on /sys/fs/fuse/connections type fusectl (rw,nosuid,nodev,noexec,relatime)
nfsd on /proc/fs/nfsd type nfsd (rw,relatime)
/dev/sda1 on /boot/efi type vfat (rw,relatime,fmask=0077,dmask=0077,codepage=437,iocharset=ascii,shortname=winnt,errors=remount-ro)
ramfs on /run/credentials/systemd-tmpfiles-setup.service type ramfs (ro,nosuid,nodev,noexec,relatime,mode=700)
tmpfs on /run/user/0 type tmpfs (rw,nosuid,nodev,relatime,size=13139332k,nr_inodes=3284833,mode=700,inode64)
*** end mount output
_repair_test_fs: failed, err=1
*** fsck.xfs output ***
xfs_repair: cannot open /dev/sdb1: No such device or address
xfs_repair returns 1; replay log?
mount returns 32; zap log?
xfs_repair: cannot open /dev/sdb1: No such device or address
log zap returns 1
xfs_repair: cannot open /dev/sdb1: No such device or address
*** end fsck.xfs output
umount: /dev/sdb2: not mounted.
#

Best Regards
Wang Yugui (wangyugui@e16-tech.com)
2026/12/16

