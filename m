Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796788381;
	b=ajDRvf2GR0YxtVwLwIO0lJWjOyfVfuvbGSr4Pog2s/Ej0g8XZ4blHystCopSb0wIQLSx
	 PCS/822xuRspNtCP2WGPWaqTfnEbCv2D8qknb5rlpnh2tXt/wDCMeGNDglX/0zN24Hw+s
	 oWdHig1r8SX+IhbJ9wI4GiX9KoJHabEHids95WS9zzrzTERvLnsOH0Kgdj0Kg6lNojBYC
	 BJ/4vQyfPeqgHAyTPcgBgIeSuyykp0QoW9MiOmK7VS5J/838BHwDxP4PyzU+saA6qHC9j
	 yHNuvWu+5JckhI16osuW82dCai6+I8uHmaLbUlURmHacOHJQyYIuoxa54IBgBkSlr3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796788381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YI6lM2bt680331qow6WXRYOrN6he5NZbHnrTaq1RuD4=;
	b=gsCYQi5JgapVmVv5R8fJC+1P4qQzTLS0diRovD8uPB/qivBwbxKgfnmqU9u4F0LXuLms
	 CuB9M5CKAI77YN6gkh2pQY54l5V3+GnnwpUG61dsNu7iKXTdimgCvW2liLgvc3Nvuc6nj
	 CAVDfCrKtbBJr8CpLIRifVu/I2pU5y7MXptRdRwmG+DCzKuNaN+lfONdxb4aGCbbkODkW
	 yFJYWXP6agsjhcLubfjECek2AyrwY5ypYvIj0usvzcIML8UnkRbHh1QYSstqTSoYWevwE
	 6TSgIRrt24LRMWMNDa/enMt/D5lmA3B+fXtx30P9UZ3PkmT6voGuV9lG/8FCjkOntbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ewbHkk6+;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2115606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 03:53:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2115606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ewbHkk6+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796788380; x=1828324380;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=YI6lM2bt680331qow6WXRYOrN6he5NZbHnrTaq1RuD4=;
  b=ewbHkk6+rWpZDxs8KIGhSZ6za2PkiYMF6fDSnzdn/cNdSxPLDcMQyo5j
   mgdmPTP7QWYtOpvIOagGgesSCsMT9um4g4/eyyZUpDbhGutVel+iXiTQX
   sLcuDhzieKRU5mx0xXWRQqzzk5SrkjIVE9gAAlRJ+9YX+oUF2KyWGqvik
   XIHitg5IFIegJiRBA151jxk92mQztIJzVrUyMcSCdWGZJlkXm/ii9bsL4
   qse6uzc7fJSZXaXLAku7EJGwIlbonhYQU/ZRSLVt4p2+0Yhyx0b+Tdrn9
   nRtI9fLFjRsYyo747AHTC7YF0qA+qIw6yONk6/9UKJR8Clq4L4w/9qT+1
   g==;
X-CSE-ConnectionGUID: 4mXU3qqmQGyAXl0nVUm8Ew==
X-CSE-MsgGUID: lMS/F5M5SuKQaBIvYPezFA==
X-IronPort-AV: E=Sophos;i="6.29,87,1794873600"; 
   d="scan'208";a="36368697"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 03:52:55 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:6083]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 1935ae09-c991-41b3-84d4-46f19576b43c; Wed, 9 Dec 2026 03:52:55 +0000 (UTC)
X-Farcaster-Flow-ID: 1935ae09-c991-41b3-84d4-46f19576b43c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 9 Dec 2026 03:52:55 +0000
Received: from dev-dsk-trawets-2b-38e413ed.us-west-2.amazon.com
 (172.22.175.206) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Wed, 9 Dec 2026
 03:52:55 +0000
From: Stewart Smith <trawets@amazon.com>
To: <linux-xfs@vger.kernel.org>
CC: <cem@kernel.org>, <djwong@kernel.org>, <dgc@kernel.org>,
	<trawets@amazon.com>
Subject: [RFC PATCH 0/5] xfs: keep larger shortform directories in the inode
Date: Wed, 9 Dec 2026 03:52:36 +0000
Message-ID: <20261209035241.272946-1-trawets@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)


The data and attr forks share the inode literal area, split at
di_forkoff. An attr that needs room can move the split toward the data
fork (xfs_attr_shortform_bytesfit()). A shortform directory that needs
room cannot move it the other way; it converts to block form.

Since e6a688c33238 ("xfs: initialise attr fork on inode create",
v5.13), an inode that gets xattrs at create has its attr fork set up
in the create transaction at the default offset, which leaves a
192-byte data fork at every isize from 512 up. Before that, the attr
fork was added after the create and sized by bytesfit for the first
attr, so an SELinux-labelled directory started with a data fork of
about 288 bytes at isize 512.

To test what impact this has, I came up with a few sample sets of data,
trying to simulate a container host, desktop machines, and dev boxes
for web or kernel dev.

With parent pointers (the mkfs default since xfsprogs 6.18) or a
security label, every new directory gets an attr fork at create, so a
larger inode no longer keeps more directories in shortform. In a tree
of container image layers, 59,684 of 72,845 directories are shortform
at isize 512, 1024 and 2048 alike, while at isize 1024 the 656-byte
attr fork typically holds 24 to 90 bytes.

This series lets a shortform directory that is about to convert to
block form move di_forkoff toward the attr fork instead:

- the attr fork keeps its current size plus 32 bytes, and never less
  than 40 bytes; the directory gets the rest; (this was an LLM number
  which I *think* makes some amount of sense... but I'm not certain)
- the move is only made when the attr fork is shortform or empty, and
  logs the attr fork (XFS_ILOG_ADATA) with the core;
- a block directory that shrinks enough converts back to shortform at
  the grown size;
- a directory that does convert to block form returns di_forkoff to
  the default.

The conversion to 8-byte inode numbers uses the same limit, as does
the conversion back to shortform at the end of an online directory
repair.

This gives directories about the room they had before 5.13, when a
directory could use all of the literal area its attrs did not; here
the attrs keep 32 bytes to grow into.

The move is made at conversion time, not at create, because only then
is the directory known to need the room. Sizing the attr fork at
create for the attrs it gets then, as before 5.13, would change every
new inode, including the 74-86% of directories in these trees that
never pass 192 bytes, and would leave each of them no attr space
to grow into: a rename to a longer name (a parent pointer replace) or
a relabel would move the attrs to a leaf block. mkfs has no setting
for this: di_forkoff is chosen per inode by the kernel, and the inode
size is the input that no longer helps.

With the series, of the directories in block form today, 10-17% stay
in the inode at isize 512, 61-77% at 1024 and 81-91% at 2048. A cold
find over a tree issues 4-7%, 26-35% and 34-43% fewer device read
requests, and a cold lstat of every path 3-6%, 17-28% and 22-34%
fewer.

Directories that stay in the inode, counted after mkfs.xfs 7.1.1
defaults (parent pointers, 4K blocks) and a tar extract of each tree
on stock and patched kernels, with an SELinux label on every inode:

  tree             dirs   block form  ---- kept in the inode ----
                          on stock      i512      i1024     i2048
  --------------  ------  ----------  --------  --------  ---------
  kernel-dev      24,429     6,308      631 10% 4,057 64%  5,220 83%
  web-dev         77,703    12,528    2,014 16% 9,486 76% 10,956 87%
  desktop-fedora  33,401     4,658      794 17% 2,848 61%  3,774 81%
  desktop-ubuntu  16,868     3,044      314 10% 2,340 77%  2,744 90%
  containers      72,845    13,161    2,086 16% 9,881 75% 11,956 91%

Device read requests (/proc/diskstats) of a cold walk of each tree,
stock and patched: find -xdev (readdir, no stat), and lstat of every
path in a random order, each after drop_caches and a fresh read-only
mount. Medians of 16-19 runs per kernel on each of four hosts (two
c8gd.8xlarge arm64, two c6id.8xlarge x86_64); the counts agree across
runs and hosts to within 0.1%. Each directory kept in the inode is
one find read fewer, to within 14 reads per tree.

  tree            isize   find reads          ratio   lstat reads
                          stock    patched            ratio
  --------------  -----   ------   -------    -----   -----------
  kernel-dev        512   14,932    14,301    0.96      0.97
                   1024   14,936    10,876    0.73      0.83
                   2048   14,936     9,716    0.65      0.78
  web-dev           512   31,660    29,650    0.94      0.95
                   1024   31,663    22,175    0.70      0.75
                   2048   31,671    20,707    0.65      0.71
  desktop-fedora    512   11,090    10,293    0.93      0.96
                   1024   11,084     8,238    0.74      0.83
                   2048   11,084     7,310    0.66      0.77
  desktop-ubuntu    512    6,796     6,483    0.95      0.97
                   1024    6,794     4,454    0.66      0.75
                   2048    6,794     4,049    0.60      0.71
  containers        512   28,126    26,035    0.93      0.94
                   1024   28,124    18,239    0.65      0.72
                   2048   28,116    16,174    0.58      0.66

Wall-clock times from these runs are not conclusive yet. I wouldn't put
this past variation in EC2 and EBS volumes given the IO patterns here.

The trees cover these kind of environments:

  kernel-dev      a kernel developer's machine, Fedora 45: linux.git
                  clone and build, ccache, fstests, lore archive,
                  kernel modules and debuginfo
                  24,429 dirs, 400,553 files, 54 GiB
  web-dev         a web developer's home directory: ten projects in
                  six languages, built and tested, package caches
                  77,703 dirs, 478,518 files, 15 GiB
  desktop-fedora  Fedora 45 Workstation install plus Flathub apps
                  33,401 dirs, 160,029 files, 12.5 GiB
  desktop-ubuntu  Ubuntu 26.04.1 desktop install
                  16,868 dirs, 129,285 files, 5.3 GiB
  containers      one directory per unique layer (287) of 41 public
                  container images
                  72,845 dirs, 615K inodes, 33 GiB

Directory blocks freed, with 4K blocks: 1.2-8.2 MiB per tree at isize
512, 9-39 MiB at 1024 and 11-47 MiB at 2048.

Attrs added or grown later still get any space the directory is not
using: xfs_attr_shortform_bytesfit() sizes the data fork from the
directory's actual size, as it does today, so a directory that grew
and then shrank, or never grew, gives the room back. Only when a
directory has filled its grown fork and its attrs then grow by more
than 32 bytes do the attrs move to a leaf block, as they do today
when an attr fork is full. Attr operations never convert the
directory to block form to make room, so no transaction reservation
changes.

Patch 5 also returns di_forkoff to the default for a directory whose
first attr was added after it was created (no parent pointers or
labels), when it converts to block form. At isize 512 its data fork
then holds 12 extents before it needs a btree, as for a directory
created with an attr fork, instead of up to 18.

No on-disk format change: di_forkoff is already per inode, the
verifiers and xfs_repair check each fork against its own inode's
offset, and kernels before 5.13 wrote the same layout. Filesystems
written by the patched kernel mount and read on a stock kernel: every
walk above reads both kernels' filesystems on both kernels.

Unchanged: extent lists and symlinks keep the default split (4 of
154,026 symlink targets in these trees are longer than 192 bytes), and
online directory repair still chooses between rebuilding in shortform
and in block form by the current data fork size; a grown directory
it rebuilds in block form goes back to shortform when the rebuild is
exchanged in.

Patches:
  1  xfs: factor out the largest attr fork offset (no change)
  2  xfs: add helpers to grow the data fork into unused attr fork space
  3  xfs: grow shortform directories into unused attr fork space
  4  xfs: convert block directories back to shortform at the grown size
  5  xfs: return attr fork space when a directory leaves shortform

Companion patch: xfs_repair fix for the "." link count after a
shortform rebuild.

Testing (arm64 Graviton, KVM guests; fstests for-next v2026.11.10,
xfsprogs 7.3.0 plus the repair fix):
- fstests -g auto with the default mkfs and at isize 512 and 1024
  with SELinux labels; -g quick in four more sections (isize 1024 and
  2048, no parent pointers, old swapext): same failures as unpatched
  for-next [TODO: these ran on patches 1-4; rerun on all five]
- debug kernel (KASAN, lockdep, kmemleak): -g quick, recoveryloop,
  fuzzers and online_repair at isize 1024 (labelled) and 2048; -g log
  at isize 1024 [on Dave's branch only; TODO: on for-next too]; the
  new tests three times each
- new tests at isize 512, 1024 and 2048, with and without labels and
  parent pointers, and with 8-byte inode numbers: growth across 192
  bytes and the new limit, xattr growth on a full directory, rename
  and link churn, repair and scrub, crash recovery, fuzzing
- every patch builds
- native boot on arm64 and x86_64 (c8gd, c6id): 83 boots of stock
  and 81 of patched in the benchmark runs above [update at the end]
- also on top of "Validate journal log items during log recovery" v2
  (https://lore.kernel.org/linux-xfs/20261116231707.3625263-1-dgc@kernel.org/):
  its recovery checks on the fork offset and fork sizes accept the
  inodes this series logs
- not tested: 64K base pages, big-endian

Pretty heavy assistance from claude-opus-5.5 on narrowing this down and
generating the resulting RFC, testing, etc.

Base: ab1a77ab136c (xfs for-next)

Stewart Smith (5):
  xfs: factor out the largest attr fork offset
  xfs: add helpers to grow the data fork into unused attr fork space
  xfs: grow shortform directories into unused attr fork space
  xfs: convert block directories back to shortform at the grown size
  xfs: return attr fork space when a directory leaves shortform

 fs/xfs/libxfs/xfs_attr_leaf.c  |   3 +-
 fs/xfs/libxfs/xfs_bmap.c       |   2 +-
 fs/xfs/libxfs/xfs_dir2_block.c |   5 +-
 fs/xfs/libxfs/xfs_dir2_sf.c    |  34 ++++---
 fs/xfs/libxfs/xfs_exchmaps.c   |   2 +-
 fs/xfs/libxfs/xfs_inode_fork.c | 160 +++++++++++++++++++++++++++++++++
 fs/xfs/libxfs/xfs_inode_fork.h |   6 ++
 fs/xfs/xfs_trace.h             |  36 ++++++++
 8 files changed, 232 insertions(+), 16 deletions(-)


base-commit: ab1a77ab136c24fdbc81291530963d2be5d482d9
-- 
2.50.1

