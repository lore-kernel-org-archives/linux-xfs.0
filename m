Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538059;
	b=fO8fJVyxd9bC5DPFYBpJSyfu4YU4/hP2x/FQYKT2TlsRQuy+dNQnA5DDTVL1pTLD3Xo/
	 22bZO4+7MK3K3dBtUiWB6FsJ7DTvGBiobUEIxn+XbB7bWMfdBmn6swWgX12+b5JKg3bcd
	 aJ11wJJANZmCE6ChilgSJAbOiYi7yNXRLAiTpf/efr2y/WO54JW6pSDGE12ajTpD1dx6A
	 0Jo8qCnUSN/lekXBIjfP10EGQaXPRHoQByHUjebkfemtWSTZxt/akgw4tyt1/ngdSsCX4
	 tUHwUGiQUH1H+fEYP0nXHONWUIsOcM67V+r37TcxlvFjS2cw2LnFaeLA/fPCtgVeLIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538059;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=Oo5a+3aXL1DtQffxElgwgDcfNlZD1K2gfrvbsEMKgJQ=;
	b=t0aNZNCgaQvwK9Cv14tKAwthlbFHHw11gw0m7WztkSzH7Yv/gHMyDqGV96+P912VLHdR
	 ex4AX/IAug9cMxmUC7zONY+Mgkg/vGx24GCu9YXSG/TgUJEJvKYzyK6qS01xRdS+oZ8BF
	 Oki2GxOmCXv/JtL4HjfORElKxMDr5I5F1cOpnRRyU1VQWpyB+G86ZxDakx0jNv9tbydVL
	 DLSDJlmkz+5AWhXcbuUldWP2HbMlfNe0mMi8dqb3uTZtbU8/RyIX54AQtEfiUzyuc6g9g
	 ZWXdiV9kgX9RzvK7vl3lgxti41MeKuk99mFQLVIKQEgHylSZxH2/i9T5OOSQN+LTs0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OZEf2XQS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91858606A329
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 20:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91858606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OZEf2XQS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797538057;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Oo5a+3aXL1DtQffxElgwgDcfNlZD1K2gfrvbsEMKgJQ=;
	b=OZEf2XQS1ISiF/q6KCa9NI6zhk7GRfDSDE/k1z6fZhJaWYKaO7N9ozLryDw2xxWZjcul4t
	IlhZGvdkf05pR9XKPuwxw7In9tn8sc6RmTtpdydZbRDDSsV1XRU2+Kzo0089sNpKZgj1MU
	vgh3iM7nVdlSDOKn8D1+bgAQl1yFTCU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-501-fQj4jPFPOXywFny0XM1JFA-1; Thu,
 17 Dec 2026 20:07:32 +0000
X-MC-Unique: fQj4jPFPOXywFny0XM1JFA-1
X-Mimecast-MFC-AGG-ID: fQj4jPFPOXywFny0XM1JFA_1797538051
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 394161956094;
	Thu, 17 Dec 2026 20:07:31 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 77AEA420;
	Thu, 17 Dec 2026 20:07:29 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:07:27 -0500
From: Brian Foster <bfoster@redhat.com>
To: MingTao Huang <1037827920@qq.com>
Cc: Dave Chinner <dgc@kernel.org>, Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Chandan Babu R <chandanbabu@kernel.org>,
	MingTao Huang <mintaohuang@tencent.com>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: fix skipped flushing items not counted in
 xfsaild_push()
Message-ID: <ayRA_5e25ACaQtp9@bfoster>
References: <axawKTDbpCCh0tY1@bfoster>
 <tencent_B804D00E80ED3DE9B0B2EB4D8A57B4169307@qq.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_B804D00E80ED3DE9B0B2EB4D8A57B4169307@qq.com>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Wed, Dec 09, 2026 at 03:38:39PM +0800, MingTao Huang wrote:
> On Brian Foster wrote:
> > Thanks for following up and analyzing. Could you post a link or
> > reference to the tool you're referring to here, plus whatever general
> > commands you used to reproduce?
> 
> Hi Brian,
> 
> Thanks for the reply. The tool is stress-ng's lockbus stressor:
> 
>   https://github.com/ColinIanKing/stress-ng (stress-lockbus.c)
> 
> Each worker loops on locked read-modify-write instructions. On x86 some
> operands straddle a cache-line boundary, so every iteration is a split
> lock. The kernel documentation describes the cost:
> 
>   https://docs.kernel.org/arch/x86/buslock.html
> 
>   "This is typically thousands of cycles slower than an atomic
>   operation within a cache line. It also disrupts performance on other
>   cores and brings the whole system to its knees."
> 
> On the fstest idea
> ------------------
> 
> I agree this is a minor flaw exposed by a pathological load rather than
> a functional bug. I don't think the reproducer below fits fstests as a
> pass/fail test: it depends on PREEMPT_NONE, on SMT, and on a CPU whose
> split locks stall other cores. Without those it only shows a few
> seconds of stall, as you saw. 
> 
> Standalone reproducer
> ---------------------
> 
> I now have a standalone reproducer. It is a single Python script and
> needs only root, python3, stress-ng, taskset, losetup, mkfs.xfs and
> mount. Full disclosure: the script was generated with an LLM (Claude)
> and then debugged and run by me on the machines below. It is attached
> as xfsaild-lockup-repro.py. It creates and removes its own loop-backed
> XFS and does not touch existing filesystems, but it does pin xfsaild
> and change watchdog sysctls for the duration of the run, so please use
> a test machine.
> 
> Running ./xfsaild-lockup-repro.py with no arguments does the following:
> 
>  1. Creates a 100G sparse image, attaches it with
>     "losetup --direct-io=on", runs "mkfs.xfs -l size=512m" and mounts
>     it. The 512M log lets one CIL checkpoint reach the 32M
>     XLOG_CIL_SPACE_LIMIT cap, independent of the host's disks.
>  2. Sets watchdog_thresh=10, softlockup_panic=0, pins xfsaild/loopN to
>     one CPU, and pins one "stress-ng --lockbus 1" worker to that CPU's
>     SMT sibling. Seven more lockbus workers run elsewhere.
>  3. Background load scaled by CPU count:
>       stress-ng --cpu ncpu/2 --cpu-load 60 --cpu-method all
>       stress-ng --vm-rw ncpu/4 --vm-bytes 1024M
>       stress-ng --zlib ncpu*2/5
>  4. Every 150s, SIGSTOPs the lockbus workers, creates 524288 empty
>     directories (split over ncpu/12 processes, 4 to 32; a few seconds),
>     then SIGCONTs them. The inodes all land in one checkpoint, so
>     xfsaild has to flush them as one LSN group.
>  5. Samples /proc/<pid>/schedstat for the longest interval in which
>     xfsaild ran without being switched out, and watches /dev/kmsg for
>     the watchdog report. It stops at the first report (30 min max),
>     then unmounts, detaches the loop device, deletes the image and
>     restores the sysctls and xfsaild's affinity.
> 
> On the affected machines it usually reports within 1-4 minutes. With
> "--lock-workers 0" (no lockbus) the longest xfsaild run on every
> machine below stays under the 0.2s sampling interval.
> 
> Results
> -------
> 
> All machines run our downstream kernel with CONFIG_PREEMPT_NONE=y.
> On each of them I reproduced it by simply running
> ./xfsaild-lockup-repro.py with no arguments.
> 
>   Hygon C86-4G/H 7447V
>     2 sockets x 96 cores x 2 threads = 384 CPUs, 12 NUMA nodes,
>     1.5 TiB RAM, no split lock detection
>     -> reproduced
> 
>   AMD EPYC 9754
>     2 sockets x 128 cores x 2 threads = 512 CPUs, 2 NUMA nodes,
>     2.2 TiB RAM, no split lock detection
>     -> reproduced
> 
>   Intel Xeon Platinum 8255C (Cascade Lake)
>     2 sockets x 24 cores x 2 threads = 96 CPUs, 2 NUMA nodes,
>     375 GiB RAM, no split lock detection
>     -> reproduced, 3 of 3 runs, 54-212s each
> 
> The stacks differ, but every report is xfsaild inside one
> xfsaild_push() call. The watchdog just samples wherever it is:
> 

Thanks for the reproducer! I've been playing with it the past couple
days or so. I was not initially able to reproduce the soft lockup, but I
was seeing increased xfsaild runtimes in preempt=none mode.

I've been running in a kvm guest where the host is a 2-socket Intel with
20 cores per socket and 2 threads per core (so 80xcpus total shown in
the guest). I've tried to map a couple of the core_cpus_list cpus from
the host into the guest so the tool will pin to those as well. With all
that and running preempt=none, I see worst case xfsaild runs of ~12-16s,
whereas with voluntary preemption that seems to be around ~11s.

What's interesting is that I threw the patch I had posted on top of the
kernel I was testing to see if it made any difference, and then I was
able to reproduce the lockup warning. I saw runtimes between 17s-27s
depending on preempt=voluntary vs. preempt=none, but both actually
reproduce the warning.

I'm not sure why that is so I'd probably need to take a closer look. I
was also toggling between distro and locally built kernels and playing
around with cpu counts in the guest, so something else could be a factor
here. Anyways, I'll probably have to try and debug what's going on
there, but have you happened to try that patch on your kernel and seen
any different results from what you've already reproduced (for better or
worse)?

Brian

> Hygon 7447V:
>   watchdog: BUG: soft lockup - CPU#8 stuck for 21s! [xfsaild/loop0:1084440]
>   RIP: 0010:part_in_flight+0x2f/0x70
>    update_io_ticks+0x64/0x70
>    blk_mq_submit_bio+0x216/0x630
>    submit_bio_noacct_nocheck+0x14a/0x200
>    xfs_buf_ioapply_map+0x18a/0x210 [xfs]
>    _xfs_buf_ioapply+0xcf/0x1b0 [xfs]
>    __xfs_buf_submit+0x78/0x220 [xfs]
>    xfs_buf_delwri_submit_buffers+0xed/0x250 [xfs]
>    xfsaild_push+0x19b/0x7d0 [xfs]
>    xfsaild+0xb8/0x1a0 [xfs]
>    kthread+0xcc/0x100
> 
> AMD EPYC 9754:
>   watchdog: BUG: soft lockup - CPU#8 stuck for 26s! [xfsaild/loop0:283434]
>   RIP: 0010:part_in_flight+0x2f/0x70
>    update_io_ticks+0x64/0x70
>    blk_mq_submit_bio+0x216/0x630
>    submit_bio_noacct_nocheck+0x14a/0x200
>    xfs_buf_ioapply_map+0x18a/0x210 [xfs]
>    _xfs_buf_ioapply+0xcf/0x1b0 [xfs]
>    __xfs_buf_submit+0x78/0x220 [xfs]
>    xfs_buf_delwri_submit_buffers+0xed/0x250 [xfs]
>    xfsaild_push+0x195/0x770 [xfs]
>    xfsaild+0xb8/0x1a0 [xfs]
>    kthread+0xc9/0x100
> 
> Intel 8255C:
>   watchdog: BUG: soft lockup - CPU#8 stuck for 26s! [xfsaild/loop0:1486067]
>   RIP: 0010:xfs_iflush_fork+0x16/0x530 [xfs]
>    xfs_iflush+0x138/0x3d0 [xfs]
>    xfs_iflush_cluster+0x267/0x2e0 [xfs]
>    xfs_inode_item_push+0xb0/0x130 [xfs]
>    xfsaild_push+0x230/0x770 [xfs]
>    xfsaild+0xb8/0x1a0 [xfs]
>    kthread+0xc9/0x100
> 
> Thanks,
> MingTao

> #!/usr/bin/python3
> # SPDX-License-Identifier: GPL-2.0
> # Generated with an LLM (Claude) and tested by the sender; see the
> # mailing list thread for the machines it was run on.
> """xfsaild-lockup-repro: standalone reproducer for the xfsaild soft lockup
> (a long xfsaild_push() run without scheduling on a PREEMPT_NONE kernel).
> 
> Every run uses its own XFS: a sparse image file on a loop device (direct
> I/O), made with a 512 MiB log so that one CIL checkpoint can reach its 32 MiB
> cap. Nothing depends on what disks the host has, and the image, loop device
> and mount are removed afterwards.
> 
> Load:
>   - background stress-ng cpu / vm-rw / zlib, sized from the CPU count
>   - 8 stress-ng --lockbus workers, one of them on the SMT sibling of the CPU
>     xfsaild is pinned to (the amplifier)
>   - trigger: 524288 empty directories created in a few seconds while lockbus
>     is stopped, so they land in one checkpoint; lockbus then resumes and
>     xfsaild has to flush them
> 
> Verdict: the longest interval in which xfsaild stayed on its CPU without
> being switched out (/proc/<pid>/schedstat pcount and runtime), plus any soft
> lockup warning read from /dev/kmsg.
> 
> Usage (root):
>     ./xfsaild-lockup-repro.py --dry-run      # capability check, ~1 s
>     ./xfsaild-lockup-repro.py                # one trial; stops at the first report, at most 30 min
> 
> Needs: python3, stress-ng, taskset, losetup, mkfs.xfs, mount/umount,
> about 10 GiB free where the image goes (default: current directory).
> Sysctls and xfsaild affinity it changes are restored on exit.
> """
> import argparse
> import atexit
> import json
> import os
> import re
> import shutil
> import signal
> import subprocess
> import sys
> import time
> from pathlib import Path
> 
> STOP = False
> MGMT = 2                # CPUs kept free of background load
> LOG_SIZE = '512m'       # mkfs.xfs -l size=
> CIL_CAP = 32 << 20      # BBTOB(XLOG_TOTAL_REC_SHIFT) << 4 for a v2 log
> BURST_HOLD = 75         # seconds the burst directories are kept
> BURST_PERIOD = 150      # seconds between bursts
> FIRST_BURST = 20        # seconds after the load is ready
> INTERVAL = 0.2          # sampling interval
> LOCKBUS_SETUP = 420     # stress-ng 0.19 lockbus setup can sit in mbind() this long
> 
> 
> def log(msg):
>     print(time.strftime('%H:%M:%S'), msg, flush=True)
> 
> 
> def sh(cmd, timeout=120):
>     try:
>         return subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
>                               text=True, timeout=timeout).stdout
>     except (subprocess.TimeoutExpired, OSError):
>         return ''
> 
> 
> def read(path, default=None):
>     try:
>         return Path(path).read_text().strip()
>     except OSError:
>         return default
> 
> 
> def parse_cpus(text):
>     out = set()
>     for part in filter(None, str(text).replace('\n', ',').split(',')):
>         a, _, b = part.partition('-')
>         try:
>             out.update(range(int(a), int(b or a) + 1))
>         except ValueError:
>             pass
>     return out
> 
> 
> def cpu_list(cpus):
>     cpus = sorted(cpus)
>     out, start, prev = [], None, None
>     for c in cpus + [None]:
>         if start is None:
>             start = prev = c
>         elif c is not None and c == prev + 1:
>             prev = c
>         else:
>             out.append(str(start) if start == prev else '%d-%d' % (start, prev))
>             start = prev = c
>     return ','.join(out)
> 
> 
> def parse_size(text):
>     m = re.fullmatch(r'(\d+)([kKmMgGtT]?)', text.strip())
>     if not m:
>         raise SystemExit('bad size %r' % text)
>     return int(m[1]) << {'': 0, 'k': 10, 'm': 20, 'g': 30, 't': 40}[m[2].lower()]
> 
> 
> def stat_of(pid):
>     """/proc/<pid>/stat fields from `state` on: [0]=state, [1]=ppid, [36]=processor"""
>     try:
>         s = Path('/proc/%d/stat' % pid).read_text()
>         return s[s.rfind(')') + 2:].split()
>     except (OSError, ValueError):
>         return None
> 
> 
> # ---------------------------------------------------------------- capability
> def preempt_model():
>     for p in ('/proc/config.gz', '/boot/config-' + os.uname().release):
>         try:
>             if p.endswith('.gz'):
>                 import gzip
>                 cfg = gzip.open(p, 'rt', errors='replace').read()
>             else:
>                 cfg = Path(p).read_text(errors='replace')
>         except OSError:
>             continue
>         for key, model in (('CONFIG_PREEMPT_NONE=y', 'none'),
>                            ('CONFIG_PREEMPT_VOLUNTARY=y', 'voluntary'),
>                            ('CONFIG_PREEMPT=y', 'full')):
>             if key in cfg:
>                 return model, p
>         if 'CONFIG_PREEMPT_DYNAMIC=y' in cfg:
>             m = read('/sys/kernel/debug/sched/preempt')
>             return (m.split()[0] if m else 'dynamic'), p
>     return 'unknown', None
> 
> 
> def smt_pair(ncpu):
>     """(xfs_cpu, sibling) for the first 2-thread core at CPU >= 8, or None"""
>     for cpu in range(8, ncpu):
>         sib = sorted(parse_cpus(read('/sys/devices/system/cpu/cpu%d/topology/thread_siblings_list' % cpu, '')))
>         if len(sib) == 2 and sib[0] == cpu:
>             return cpu, sib[1]
>     return None
> 
> 
> def split_lock_state():
>     """(detect_on, split_lock_mitigate). With detection on, a user split lock
>     traps (#AC) and, with split_lock_mitigate=1, sleeps 10 ms behind a global
>     semaphore: stress-ng --lockbus is throttled to almost nothing."""
>     flags = next((l for l in (read('/proc/cpuinfo', '') or '').splitlines() if l.startswith('flags')), '')
>     on = ' split_lock_detect' in flags and 'split_lock_detect=off' not in (read('/proc/cmdline', '') or '')
>     return on, read('/proc/sys/kernel/split_lock_mitigate')
> 
> 
> def find_stress():
>     return shutil.which('stress-ng')
> 
> 
> def xfsaild_for(dev):
>     name = 'xfsaild/' + os.path.basename(os.path.realpath(dev))
>     for d in Path('/proc').iterdir():
>         if d.name.isdigit() and read(d / 'comm') == name:
>             return int(d.name)
>     return None
> 
> 
> # ---------------------------------------------------------------- loop XFS
> class LoopFs:
>     def __init__(self, img, size):
>         self.img = Path(img).resolve()
>         self.size = size
>         self.mnt = Path(str(self.img) + '.mnt')
>         self.dev = None
>         self.mounted = False
>         self.keep = False
> 
>     def create(self):
>         if self.img.exists():
>             raise SystemExit('%s exists; remove it or pass --image' % self.img)
>         with open(self.img, 'wb') as f:
>             f.truncate(parse_size(self.size))
>         self.dev = sh(['losetup', '--find', '--show', '--direct-io=on', str(self.img)]).strip()
>         if not self.dev.startswith('/dev/loop'):
>             raise SystemExit('losetup failed: %s' % self.dev)
>         out = subprocess.run(['mkfs.xfs', '-f', '-l', 'size=' + LOG_SIZE, self.dev],
>                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
>         if out.returncode:
>             raise SystemExit('mkfs.xfs failed:\n' + out.stdout)
>         self.mnt.mkdir(exist_ok=True)
>         out = subprocess.run(['mount', self.dev, str(self.mnt)],
>                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
>         if out.returncode:
>             raise SystemExit('mount failed: ' + out.stdout)
>         self.mounted = True
>         dio = read('/sys/block/%s/loop/dio' % os.path.basename(self.dev))
>         log('loop XFS: %s (%s sparse) -> %s (dio=%s), log %s, on %s'
>             % (self.img, self.size, self.dev, dio, LOG_SIZE, self.mnt))
> 
>     def destroy(self):
>         if self.mounted:
>             for _ in range(10):
>                 if subprocess.run(['umount', str(self.mnt)]).returncode == 0:
>                     self.mounted = False
>                     break
>                 time.sleep(3)
>             if self.mounted:
>                 log('WARNING: umount %s failed; %s left attached' % (self.mnt, self.dev))
>                 return
>         if self.dev:
>             subprocess.run(['losetup', '-d', self.dev])
>             self.dev = None
>         try:
>             self.mnt.rmdir()
>         except OSError:
>             pass
>         if not self.keep:
>             try:
>                 self.img.unlink()
>             except OSError:
>                 pass
> 
> 
> # ---------------------------------------------------------------- sampling
> class Kmsg:
>     """New kernel log records only; `dmesg` is too slow on a loaded machine."""
> 
>     PAT = re.compile(r'soft lockup - CPU#(\d+) stuck for (\d+)s!.*\[([^:]+):(\d+)\]')
> 
>     def __init__(self):
>         self.fd = os.open('/dev/kmsg', os.O_RDONLY | os.O_NONBLOCK)
>         while self._read():
>             pass
> 
>     def _read(self):
>         try:
>             return os.read(self.fd, 1 << 16)
>         except OSError:
>             return b''
> 
>     def poll(self):
>         data = b''
>         while True:
>             b = self._read()
>             if not b:
>                 break
>             data += b
>         for line in data.decode(errors='replace').splitlines():
>             m = self.PAT.search(line)
>             if m:
>                 return dict(line=line.split(';', 1)[-1], cpu=int(m[1]), stuck_s=int(m[2]),
>                             comm=m[3], pid=int(m[4]))
>         return None
> 
> 
> class Prober:
>     """Longest interval in which xfsaild stayed on the CPU.
> 
>     /proc/<pid>/schedstat = "exec_runtime_ns run_delay_ns pcount"; pcount
>     (sched_info.pcount) grows on every switch-in. An interval counts as one
>     run while pcount is unchanged and exec_runtime grew by most of the wall
>     time (so waiting on a runqueue after an involuntary switch-out does not
>     count). Checked against a sched_switch trace."""
> 
>     def __init__(self, pid):
>         self.pid = pid
>         self.best, self.best_cpu = 0.0, None
>         self.run_start, self.prev = None, None
> 
>     def poll(self):
>         now = time.monotonic()
>         s = read('/proc/%d/schedstat' % self.pid)
>         f = stat_of(self.pid)
>         if not s or not f or len(f) < 37:
>             return
>         runtime, _, pcount = (int(x) for x in s.split()[:3])
>         cpu = int(f[36])
>         if self.prev:
>             t0, cpu0, rt0, pc0 = self.prev
>             on_cpu = pcount == pc0 and cpu == cpu0 and runtime - rt0 >= 0.8 * (now - t0) * 1e9
>             if on_cpu:
>                 if self.run_start is None:
>                     self.run_start = t0
>                 if now - self.run_start > self.best:
>                     self.best, self.best_cpu = now - self.run_start, cpu
>             else:
>                 self.run_start = None
>         self.prev = (now, cpu, runtime, pcount)
> 
> 
> # ---------------------------------------------------------------- the trial
> class Trial:
>     def __init__(self, a, fs, pid, xfs_cpu, lock_cpu):
>         self.a, self.fs, self.pid = a, fs, pid
>         self.xfs_cpu, self.lock_cpu = xfs_cpu, lock_cpu
>         self.work = Path(str(fs.img) + '.run')
>         self.work.mkdir(exist_ok=True)
>         self.bursts = fs.mnt / 'bursts'
>         self.procs, self.lockbus_pids = [], []
>         self.lb_pid, self.lb_samples, self.lb_running = None, 0, 0
>         self.saved, self.saved_aff = {}, None
>         self.hit, self.nburst = None, 0
>         self.kmsg = Kmsg()
>         self.prober = Prober(pid)
> 
>         ncpu = os.cpu_count()
>         free = set(range(ncpu)) - set(range(MGMT)) - {xfs_cpu, lock_cpu}
>         share = set(sorted(free)[:max(4, len(free) // 8)])
>         self.burst_cpus = cpu_list(share)
>         self.load_cpus = cpu_list(free - share)
>         self.n_cpu = max(2, ncpu // 2)
>         self.n_vm = max(1, ncpu // 4)
>         self.n_zlib = ncpu * 2 // 5 if ncpu >= 32 else 0
>         self.burst_procs = max(4, min(32, ncpu // 12))
>         self.burst_dirs = max(1, a.dirs // self.burst_procs)
> 
>     def marker(self, name, **kw):
>         with (self.work / 'markers.jsonl').open('a') as f:
>             f.write(json.dumps(dict(event=name, t=round(time.monotonic(), 3), **kw)) + '\n')
>         log('%s %s' % (name, json.dumps(kw) if kw else ''))
> 
>     def launch(self, cmd, tag):
>         f = (self.work / (tag + '.log')).open('w')
>         p = subprocess.Popen(cmd, stdin=subprocess.DEVNULL, stdout=f, stderr=subprocess.STDOUT,
>                              cwd=str(self.work), start_new_session=True)
>         self.procs.append(p)
>         return p
> 
>     def lockbus_workers(self, parents, want):
>         """children of the stress-ng --lockbus parents. Identified by parent
>         pid, not by name: stress-ng >= 0.15 renames workers stress-ng-lockbus,
>         older versions (0.13) leave them as stress-ng."""
>         deadline = time.monotonic() + 60
>         out = []
>         while len(out) < want and time.monotonic() < deadline:
>             out = []
>             for d in Path('/proc').iterdir():
>                 if not d.name.isdigit() or not (read(d / 'comm') or '').startswith('stress-ng'):
>                     continue
>                 f = stat_of(int(d.name))
>                 if f and int(f[1]) in parents:
>                     out.append(int(d.name))
>             if len(out) < want:
>                 time.sleep(0.5)
>         return out
> 
>     def signal_lockbus(self, sig):
>         for pid in self.lockbus_pids:
>             try:
>                 os.kill(pid, sig)
>             except ProcessLookupError:
>                 pass
> 
>     def poll(self):
>         self.prober.poll()
>         if self.lb_pid:
>             f = stat_of(self.lb_pid)
>             if f and len(f) > 36:
>                 self.lb_samples += 1
>                 self.lb_running += f[0] == 'R' and int(f[36]) == self.lock_cpu
>         hit = self.kmsg.poll()
>         if hit and not self.hit:
>             hit['target'] = hit['pid'] == self.pid
>             self.hit = hit
>             self.marker('SOFTLOCKUP', **hit)
>         return self.hit
> 
>     def wait(self, seconds):
>         end = time.monotonic() + seconds
>         while time.monotonic() < end and not STOP:
>             if self.poll():
>                 return False
>             time.sleep(INTERVAL)
>         return not STOP
> 
>     def burst(self):
>         self.nburst += 1
>         d = self.bursts / ('b%02d' % self.nburst)
>         d.mkdir(parents=True, exist_ok=True)
>         self.signal_lockbus(signal.SIGSTOP)
>         tag = 'burst-%02d' % self.nburst
>         self.launch(['taskset', '-c', self.burst_cpus, sys.executable, str(Path(__file__).resolve()),
>                      '--mkdtree', str(d), str(self.burst_procs), str(self.burst_dirs), str(BURST_HOLD)], tag)
>         line, deadline = '', time.monotonic() + 600
>         while time.monotonic() < deadline and 'MKDIR_DONE' not in line:
>             time.sleep(0.2)
>             line = read(self.work / (tag + '.log'), '') or ''
>         self.signal_lockbus(signal.SIGCONT)
>         self.marker('BURST', n=self.nburst, mkdir=line.splitlines()[0] if line else '?')
> 
>     def run(self):
>         a = self.a
>         keys = ['watchdog_thresh', 'softlockup_panic', 'hung_task_panic']
>         self.saved = {k: read('/proc/sys/kernel/' + k) for k in keys}
>         self.saved_aff = sorted(os.sched_getaffinity(self.pid))
>         (self.work / 'original.json').write_text(json.dumps(
>             dict(sysctl=self.saved, affinity=self.saved_aff, pid=self.pid)))
>         self.marker('BEGIN', kernel=os.uname().release, dev=self.fs.dev, xfs_cpu=self.xfs_cpu,
>                     lock_cpu=self.lock_cpu, ncpu=os.cpu_count(), stage=a.stage)
>         for k, v in (('watchdog_thresh', 10), ('softlockup_panic', 0), ('hung_task_panic', 0)):
>             Path('/proc/sys/kernel/' + k).write_text('%d\n' % v)
>         os.sched_setaffinity(self.pid, {self.xfs_cpu})
> 
>         T = '%ds' % (a.stage + LOCKBUS_SETUP + 300)
>         s = a.stress
>         self.launch(['taskset', '-c', self.load_cpus, s, '--cpu', str(self.n_cpu), '--cpu-load', '60',
>                      '--cpu-method', 'all', '--timeout', T], 'cpu')
>         self.launch(['taskset', '-c', self.load_cpus, s, '--vm-rw', str(self.n_vm), '--vm-bytes', '1024M',
>                      '--timeout', T], 'vmrw')
>         if self.n_zlib:
>             self.launch(['taskset', '-c', self.load_cpus, s, '--zlib', str(self.n_zlib), '--timeout', T], 'zlib')
>         if not self.wait(20):
>             return
>         if a.lock_workers:
>             sib = self.launch(['taskset', '-c', str(self.lock_cpu), s, '--lockbus', '1', '--timeout', T],                              'lockbus')
>             parents = {sib.pid}
>             if a.lock_workers > 1:
>                 parents.add(self.launch(['taskset', '-c', self.load_cpus, s, '--lockbus',
>                                          str(a.lock_workers - 1), '--timeout', T], 'lockbus-others').pid)
>             self.lockbus_pids = self.lockbus_workers(parents, a.lock_workers)
>             self.lb_pid = next((p for p in self.lockbus_pids if int((stat_of(p) or [0, 0])[1]) == sib.pid), None)
>             if len(self.lockbus_pids) < a.lock_workers or not self.lb_pid:
>                 raise SystemExit('found %d of %d lockbus workers (sibling worker %s); check %s'
>                                  % (len(self.lockbus_pids), a.lock_workers, self.lb_pid,
>                                     self.work / 'lockbus.log'))
>             # wait until the sibling worker really runs (setup can sit in mbind())
>             streak, t0 = 0, time.monotonic()
>             while streak < 10 and time.monotonic() - t0 < LOCKBUS_SETUP and not STOP:
>                 self.prober.poll()
>                 time.sleep(1)
>                 f = stat_of(self.lb_pid) if self.lb_pid else None
>                 streak = streak + 1 if f and f[0] == 'R' and int(f[36]) == self.lock_cpu else 0
>             self.marker('LOCKBUS_READY', streak=streak, waited=round(time.monotonic() - t0, 1),
>                         workers=len(self.lockbus_pids))
> 
>         t_start = time.monotonic()
>         next_burst = t_start + FIRST_BURST
>         while time.monotonic() < t_start + a.stage and not STOP:
>             if self.poll():
>                 break
>             now = time.monotonic()
>             if now >= next_burst and now < t_start + a.stage - BURST_HOLD:
>                 self.burst()
>                 next_burst = time.monotonic() + BURST_PERIOD
>             time.sleep(INTERVAL)
>         self.marker('END', max_run_s=round(self.prober.best, 1), max_run_cpu=self.prober.best_cpu,
>                     bursts=self.nburst, elapsed_s=round(time.monotonic() - t_start))
> 
>     def cleanup(self):
>         self.signal_lockbus(signal.SIGCONT)
>         for p in reversed(self.procs):
>             for sig, wait in ((signal.SIGTERM, 10), (signal.SIGKILL, 5)):
>                 if p.poll() is not None:
>                     break
>                 try:
>                     os.killpg(p.pid, sig)
>                     p.wait(timeout=wait)
>                 except (ProcessLookupError, subprocess.TimeoutExpired):
>                     pass
>         shutil.rmtree(self.bursts, ignore_errors=True)
>         for k, v in self.saved.items():
>             if v is not None:
>                 try:
>                     Path('/proc/sys/kernel/' + k).write_text(v + '\n')
>                 except OSError:
>                     pass
>         if self.saved_aff:
>             try:
>                 os.sched_setaffinity(self.pid, self.saved_aff)
>             except OSError:
>                 pass
> 
> 
> def mkdtree(args):
>     top, procs, dirs, hold = Path(args[0]), int(args[1]), int(args[2]), int(args[3])
>     t0 = time.monotonic()
>     for p in range(procs):
>         if os.fork() == 0:
>             base = top / ('p%02d' % p)
>             os.mkdir(base)
>             for i in range(dirs):
>                 os.mkdir(base / ('d%05d' % i))
>             os._exit(0)
>     for _ in range(procs):
>         os.wait()
>     print('MKDIR_DONE dirs=%d elapsed=%.3f' % (procs * dirs, time.monotonic() - t0), flush=True)
>     time.sleep(hold)
>     for p in range(procs):
>         if os.fork() == 0:
>             base = top / ('p%02d' % p)
>             for i in range(dirs):
>                 try:
>                     os.rmdir(base / ('d%05d' % i))
>                 except OSError:
>                     pass
>             os._exit(0)
>     for _ in range(procs):
>         os.wait()
>     print('RMDIR_DONE', flush=True)
> 
> 
> def main():
>     if len(sys.argv) > 1 and sys.argv[1] == '--mkdtree':
>         mkdtree(sys.argv[2:])
>         return
>     ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
>     ap.add_argument('--dry-run', action='store_true', help='capability check only')
>     ap.add_argument('--stage', type=int, default=1800,
>                     help='max seconds of load after setup; stops at the first report (default 1800)')
>     ap.add_argument('--image', default='xfsaild-repro.img', help='loop image path (default ./xfsaild-repro.img)')
>     ap.add_argument('--size', default='100G', help='sparse image size (default 100G)')
>     ap.add_argument('--dirs', type=int, default=524288, help='directories per burst (default 524288)')
>     ap.add_argument('--lock-workers', type=int, default=8, help='stress-ng --lockbus workers, 0 = control run')
>     ap.add_argument('--keep-image', action='store_true', help='keep the image (and its XFS) afterwards')
>     ap.add_argument('--stress', default='', help='stress-ng path (default: autodetect)')
>     a = ap.parse_args()
> 
>     if os.geteuid() != 0:
>         raise SystemExit('run as root')
>     a.stress = a.stress or find_stress()
>     missing = [t for t in ('taskset', 'losetup', 'mkfs.xfs', 'mount', 'umount') if not shutil.which(t)]
>     if not a.stress:
>         missing.append('stress-ng')
>     if not os.access('/dev/kmsg', os.R_OK):
>         missing.append('/dev/kmsg (readable)')
>     if missing:
>         raise SystemExit('missing: ' + ', '.join(missing))
> 
>     ncpu = os.cpu_count()
>     preempt, cfg = preempt_model()
>     pair = smt_pair(ncpu)
>     xfs_cpu, lock_cpu = pair if pair else (MGMT, MGMT + 1)
>     sld_on, sld_mit = split_lock_state()
>     fs = LoopFs(a.image, a.size)
>     backing = shutil.disk_usage(fs.img.parent).free
> 
>     warn = []
>     if preempt != 'none':
>         warn.append('kernel is %s, not PREEMPT_NONE: xfsaild can be preempted, expect no soft lockup'
>                     % preempt)
>     if not pair:
>         warn.append('no SMT siblings: the lockbus amplifier mostly has no effect')
>     if sld_on and a.lock_workers:
>         warn.append('split lock detection is on (split_lock_mitigate=%s): lockbus split locks trap '
>                     'instead of locking the bus; this reproducer has not reproduced on such a host'
>                     % sld_mit)
>     if backing < 10 << 30:
>         warn.append('only %.1f GiB free under %s' % (backing / 2 ** 30, fs.img.parent))
> 
>     print('==' * 30)
>     print('kernel     : %s, preempt %s%s' % (os.uname().release, preempt, ' (%s)' % cfg if cfg else ''))
>     print('CPU        : %s, %d CPUs, SMT %s' % (
>         next((l.split(':', 1)[1].strip() for l in (read('/proc/cpuinfo', '') or '').splitlines()
>               if l.startswith('model name')), '?'), ncpu, 'yes' if pair else 'NO'))
>     print('XFS        : loop on %s (%s sparse, direct I/O, log %s); %.1f GiB free there'
>           % (fs.img, a.size, LOG_SIZE, backing / 2 ** 30))
>     print('placement  : xfsaild -> CPU%d, lockbus worker -> CPU%d' % (xfs_cpu, lock_cpu))
>     print('load       : cpu %d@60%%, vm-rw %d, zlib %d, lockbus %d, burst %d dirs every %d s'
>           % (max(2, ncpu // 2), max(1, ncpu // 4), ncpu * 2 // 5 if ncpu >= 32 else 0,
>              a.lock_workers, a.dirs, BURST_PERIOD))
>     print('split lock : %s' % ('detection ON, split_lock_mitigate=%s' % sld_mit if sld_on else 'no detection'))
>     for w in warn:
>         print('WARNING    : ' + w)
>     print('==' * 30)
>     if a.dry_run:
>         return
> 
>     global STOP
>     for sig in (signal.SIGINT, signal.SIGTERM):
>         signal.signal(sig, lambda *_: globals().__setitem__('STOP', True))
>     fs.keep = a.keep_image
>     atexit.register(fs.destroy)
>     fs.create()
>     pid = xfsaild_for(fs.dev)
>     if not pid:
>         raise SystemExit('no xfsaild thread for %s' % fs.dev)
>     t = Trial(a, fs, pid, xfs_cpu, lock_cpu)
>     try:
>         t.run()
>     finally:
>         t.cleanup()
>         fs.destroy()
>     hit = t.hit
>     best = round(t.prober.best, 1)
>     lb = round(100.0 * t.lb_running / t.lb_samples, 1) if t.lb_samples else None
>     res = dict(kernel=os.uname().release, preempt=preempt, ncpu=ncpu, smt=bool(pair),
>                split_lock=dict(detect=sld_on, mitigate=sld_mit), dev=fs.dev or 'loop',
>                xfs_cpu=xfs_cpu, lock_cpu=lock_cpu, stage=a.stage, dirs=a.dirs, bursts=t.nburst,
>                lockbus_running_pct=lb, max_run_s=best, max_run_cpu=t.prober.best_cpu,
>                softlockup=hit, warnings=warn)
>     (t.work / 'result.json').write_text(json.dumps(res, indent=1))
>     print('==' * 30)
>     print('bursts               : %d' % t.nburst)
>     print('lockbus on CPU%-6d : running in %s%% of samples' % (lock_cpu, lb))
>     print('longest xfsaild run  : %.1f s (CPU%s)' % (best, t.prober.best_cpu))
>     print('watchdog report      : %s' % ('CPU#%d stuck for %ds' % (hit['cpu'], hit['stuck_s'])
>                                          if hit and hit.get('target') else 'none'))
>     if hit and hit.get('target'):
>         print('VERDICT: REPRODUCED')
>     elif best >= 20:
>         print('VERDICT: near-lockup (run long enough, but no watchdog report)')
>     elif best >= 10:
>         print('VERDICT: long run, below the reporting threshold')
>     else:
>         print('VERDICT: not reproduced')
>     print('results: %s' % t.work)
>     print('==' * 30)
> 
> 
> if __name__ == '__main__':
>     main()

