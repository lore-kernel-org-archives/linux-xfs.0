Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916466;
	b=WoEL2JmYBDRQjMhnIUrllLEHEAApB0wRXE2nEbdEtO0lPKf2yE/mtU7S+9QWHql3+wlE
	 LmdWu7zmR1nANOKXHqImwKS5jhTFz80k7a09znagYXFlAqDth3IJ2fjuLnln7eYxmR2yF
	 SkeF5vhBVuuVodKrvdvUVPrE0+7fDcATVg0MysHxFXrST+sxmFBmSkUL2kNofPLNuMwXZ
	 yKSrsAeOFRL3bh0zYr6QsdzsvhdKxmbAmBIBjvJcgfResyXq8RSTHeXje/qYjdpek+N/i
	 sMUuzFI+XJfKZF/WytaRMSiuH3Qcouum7zPoKwb/M+fbslgEUvDp2CQsQILoT58ilpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d6mTv/7A+F66IuuHsCCORGK4kv9XxXvLhgp/bR4eLgs=;
	b=Lg5xB9c+zBgueaMEO1MJAs6te9PjCJySJT4ja3MFfV4aiw32jtvzjZNs7gzWJ5b940lQ
	 Nx5f/SIMbnkS4c4N/tMX/8rlECB6QhT1JCuSZIvi7Frwh3BS4f2SouuUarxj2bCznHUbj
	 fE83v2pg5NxL5TU1dV/Uo+D0MhL9BsxdHCUGoUkKr9OofOfPFwKw195jAeFGE7tc38KmM
	 GRtTdUhj/4nlgGx6u/9PV50emff4pCS5NO1cf2JB+V6UqvKLysF+OeJpzAzwWazWW/nwl
	 B0j4ZsUSyxHiBypNKeSc7jWdz1gpwKFL8KJn0o5UAINayNK3ZYE+407aLlXYaN/TT0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1BsLun5;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ABD606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1ABD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1BsLun5
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so339626a12.3
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 21:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916465; x=1798521265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d6mTv/7A+F66IuuHsCCORGK4kv9XxXvLhgp/bR4eLgs=;
        b=g1BsLun5Ig0TQy1sy9rEaz7FSzcLR+EVydqaoujmvoSPTr8AwSeSlVWig2nJFy7Gtf
         4nbVm5Jq6rpYlh61m//rsBPxfd5xl+RJH5zR2AIdSLmG+jkuuI0SpvfG4xBaxC1mMOqJ
         VMBt2/PucrHpgLrhRh6jB7zF9MFax804HReaxiYhlgDXhXKXLCSek4CnmpNkWorqCvjJ
         VjVA9GOTq+OiieWCqEL9sDKG4phWMAuzbfneCziyiZwft3guWcaWKPk5+mJwK5CLqnUJ
         tqMcXy6n2R2XIcDTLcRoEoStekfrdR6amrDVQyyyPk4vLhgNdNldSq/nwu5wxUcssMgA
         xtEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916465; x=1798521265;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d6mTv/7A+F66IuuHsCCORGK4kv9XxXvLhgp/bR4eLgs=;
        b=a5ZLm1+LEtaO2qU0w5C4j3BqM37E7uQI9Ql33fZsCSboD3bQC2zvmYsYT26trOGj8u
         howarFaosGSsolKQAg4kLfiLF3KG01EJmoeY1Uy2+Cx4NIfFZUSfmSXWUJ/9FvNAUA//
         MdzthWb1OPNDWsIoQ8FRpbMvwFsTXhYfQZPHXRhqXQKn7sHVEnE2Wg6WhbSNcr/mQ8K0
         PLa93yOEhLk7d7luqduL+iUYtIVUZ8Ahxr6eFnxm5yBl5ox9+KRW7ZoHu2c/B7/h5fq9
         EalOHp3N4CwPnS245pXjShuppoYIqOL33IMZT/6DOqasr2Oi15PyjMofCxMnKhU/lZXH
         qHWQ==
X-Forwarded-Encrypted: i=1; AL+hErHBlrCYldM4zS2EnCf7MZnpHydwK0rQ4beu4XRslFEVB4iHCNKaFNY8mdBlyeThXbrVtWEi0uOD2ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNq8+K2mfPi1HwG+kS/8Dj1NGXA2ccKtlO0RMRZRG0QxW4+NZP
	FjfJp0LyagF4klCt3WFDVz/NeWP58XFD75i5WifSKXR5viyywKAFk6V9
X-Gm-Gg: AZFdTZd9p7W5l4PSwABWpSd/yn84uqhlzF+zHsgP94TgW9uAg2QnJ9jnetDpqVCPyd9
	ogu0CP8qORDmX9aAgRjACYhmy19EYJG1TCmaJ0VWRxBe8Vg3B8yEVUofXkQn5cQMq5n1Irfr9aK
	rDopVB9Y/Ki6THir8kl+K8RTKa4IYNO0Ez1YrFmXlV88NmPjfow4gvd5Z5RUUknEW0ojNMBiRJR
	Zx/6OhCIg7Rio6jN9i+U/E/GhIOebjQudkmo2w/P9KtA79zbnrt0f0KPfh3rwalzaE/BGvMjVkJ
	aSBuQUcsXfUglROXBd3rCEsZfegyroPQK3sW7RTZ+lkFgFfDNnSz2W/ikAuCnWmt6hmhWxpw3FL
	Kzv8hla7uR2tmfn54NTfq2Z3MNNCiCfjq44/CA7x67/vj4D1bS/AMtCkf02V5UuWG4BHd37tSE3
	8xwA7l8ftjZTQgr8Ww70JNgWhaKc32oCPQ8RAmTBUW3AFzjg7d1QsgeacIjpjis48Kh6KpVfPZ6
	rpwzRpRNtbQknysOvFKRoYq8xJmTY4pD3cSnhw03xjIeTZFltxWvAWeFSeRw/E5p7tshkuZmeg1
	a9cNMjZenMbVCXRP8QIhyes9tHrXLHGu4Bx3A0CKnBnCbehmaU+qbvjvPgce5BgVIQpKZOqlDek
	fhwCdIWTZ8diRfo6mvJ0s808ZYyeDPJ8=
X-Received: by 2002:a17:90b:57cf:b0:3bb:9475:aec0 with SMTP id 98e67ed59e1d1-3bbbb48d697mr867817a91.23.1797916464944;
        Mon, 21 Dec 2026 21:14:24 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm2846887a91.2.2026.12.21.21.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:14:24 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Cc: Allison Henderson <allison.henderson@oracle.com>,
	linux-xfs@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 0/4] xfs: bound trylock retry loops in online scrub/repair
Date: Tue, 22 Dec 2026 13:14:09 +0800
Message-ID: <20261222051413.1429075-1-zyhengzhang@gmail.com>
X-Mailer: git-send-email 2.43.7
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

Online scrub and repair already bound some nonblocking trylock retry
loops (for example xchk_dir_trylock_for_pptrs() using HZ and returning
-EDEADLOCK / -ETIMEDOUT, and xrep_dinode_trylock_directory() using a
30s deadline with schedule_timeout_killable(1)).  However, five dual-
inode trylock helpers across orphanage.c, dirtree_repair.c, and
metapath.c still retry indefinitely with xfs_ilock_nowait() + delay(1).

Because down_write_trylock() neither queues a waiter nor sets
RWSEM_FLAG_WAITERS, a continuous stream of shared readers (e.g.
concurrent FIEMAP, read, readdir, or stat calls) prevents the trylock
from succeeding.  Without an external SIGKILL, scrub/repair remains
stuck in the retry loop while holding mnt_want_write_file() (blocking
fsfreeze and read-only remount) and, in metapath repair, a permanent
log transaction sc->tp.  In addition, delay(1) sleeps uninterruptibly
and xchk_should_terminate() only checks fatal_signal_pending() every
100 iterations.

This series fixes a prerequisite parent-pointer attribute fork removal
bug in xfs_attr_shortform_allfit() and then bounds the nonblocking
trylock retry window in all five scrub/repair helpers to HZ jiffies
(with schedule_timeout_killable(1) + fatal_signal_pending() and
-EDEADLOCK integration with XCHK_TRY_HARDER):

  1/4: preserve attr fork on leaf removal when parent pointers are
       enabled (fs/xfs/libxfs/xfs_attr_leaf.c) so DIRTREE rescans can
       still adopt a directory if adopt times out after unlinking its
       last parent pointer.
  2/4: bound xrep_orphanage_iolock_two(), avoid unnecessary orphanage
       locking for non-orphaned inodes in xrep_nlinks_repair_inode(),
       and mark FORCE_REBUILD incomplete on repeated -EDEADLOCK.
  3/4: bound xrep_dirtree_{unlink,adopt}_iolock() trylock retries.
  4/4: bound xchk_metapath_ilock_{both,parent_and_child}() trylock
       retries.

Note that HZ bounds only the nonblocking trylock retry window, not any
blocking lock acquisitions performed outside the trylock (such as
parent/orphanage locks or reacquiring sc->ip's IOLOCK_EXCL on error in
dirtree repair).

Testing (KVM x86_64 guest, xfsprogs 6.13.0, built with W=1,
CONFIG_XFS_ONLINE_SCRUB=y, CONFIG_XFS_ONLINE_REPAIR=y,
CONFIG_XFS_DEBUG=y, CONFIG_LOCKDEP=y, CONFIG_PROVE_LOCKING=y on v7.4):
  - Patch 1/4 + 3/4 (parent=1 directory with EXTENTS data fork and
    LEAF attr fork holding 1 parent pointer, cyclic parent link,
    getdents64 flood on /lost+found and target dir):
    * Before Patch 3/4: DIRTREE repair did not complete within a 12.01s
      observation window (stalled in xrep_dirtree_adopt until SIGKILL).
    * With Patch 1/4 + 3/4: DIRTREE unlinked the last parent pointer,
      adopt timed out in 2.02s (ret=0, sm_flags=0x3), xfs_db confirmed
      the attr fork was preserved as an empty shortform header
      (core.aformat=1, core.forkoff=24, hdr.count=0), and a subsequent
      uncontended DIRTREE rescan adopted the directory cleanly into
      /lost+found (sm_flags=0x1, 0.002s).
  - Patch 2/4 (NLINKS repair):
    * Busy non-orphaned 500-extent file (nlink=5) + other file (nlink=7)
      under 8 FIEMAP threads: skipped orphanage locking, completed in
      0.02s, repaired both link counts (5->1, 7->1).
    * 2000 normal files + 1 true orphan under 8 getdents64 threads on
      /lost+found: before Patch 2/4, did not complete within 15.08s
      observation window; with Patch 2/4, exited in 2.13s (ret=0,
      sm_flags=0x123 = FORCE_REBUILD|INCOMPLETE|CORRUPT|REPAIR) without
      unlinking the orphan, and an uncontended retry adopted it into
      /lost+found cleanly (0.092s, xfs_repair -n clean).
    * Concurrent rename storm (4 rename threads performing 7600 renames
      across 200 files) + 8 getdents64 threads flooding /lost+found: 10
      consecutive NLINKS FORCE_REBUILD repairs completed in 0.075-0.386s
      (sm_flags=0x101, zero false orphan detections or INCOMPLETE
      aborts, xfs_repair -n clean).
  - Patch 4/4 (metadir=1, uquota fs + 16 UQUOTA scrub threads):
    * Before: METAPATH scrub stalled 4.45s in xchk_metapath_ilock_both().
    * After: METAPATH scrub exited in 2.00s (ret=0, sm_flags=0x20
      INCOMPLETE), xfs_freeze OK, and uncontended xfs_scrub -n -v plus
      uncontended xrep_metapath_try_link() (verified via xrep_metapath_lookup
      and xrep_done error 0 tracepoints) passed cleanly.
  - Note on untested branches: xrep_dirtree_unlink_iolock(),
    xchk_metapath_ilock_parent_and_child(), and contention specifically
    during the repair phase of xrep_metapath_try_link() (between
    xchk_metapath() passing and xrep_metapath_try_link() locking) were
    not triggered live from userspace and were verified by compilation
    and static code/lock-order inspection.
  - Zero lockdep, XFS_DEBUG, or kernel warnings in dmesg across all runs.

Ziheng Zhang (4):
  xfs: keep attribute fork when parent pointers are enabled on leaf
    removal
  xfs: bound trylock retries in xrep_orphanage_iolock_two()
  xfs: bound trylock retries in dirtree repair iolock helpers
  xfs: bound trylock retries in metapath ilock helpers

 fs/xfs/libxfs/xfs_attr_leaf.c |  3 +-
 fs/xfs/scrub/dirtree_repair.c | 52 ++++++++++++++++++++--------------
 fs/xfs/scrub/metapath.c       | 37 +++++++++++++++---------
 fs/xfs/scrub/nlinks_repair.c  | 53 ++++++++++++++++++++++++++++++++---
 fs/xfs/scrub/orphanage.c      | 28 ++++++++++++------
 fs/xfs/scrub/repair.c         |  5 ++++
 6 files changed, 130 insertions(+), 48 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.7

