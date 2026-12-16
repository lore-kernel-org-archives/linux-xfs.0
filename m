Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418331;
	b=xLqQidparGP6qPcZjJhCgJotVrzHs6HIEzAzvM2Uz2OKNoN7rZgWkzPIvUZYbzEmlQ8n
	 ibqGGaTbS/1uhKMu5l/A2aQ//qFYDiokNRzDihOhCf0wkPm7Fx4Tluv94e5Mz3SFI7ILq
	 8eVfNyMdZazcswG1Fy85503Qj12eeITEgH1Ba+DNuIsJwbg/7DROw6VwPeH8bF3l1ATLe
	 qY1Scc0G86Ngkv3T/NJnULESuxsDlFfC07WOu8nzU7GgPBMmv3ex94jq9oEWzWH03egIF
	 ta7s+YtwF2SznMLMwMk21JD27VJ1PcPN+Y1QDht7nQLQloXwHNjr1snBP2WSrfMUCzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
	b=aSlKqzH+bTwouLuuN3I25LyYUkZd8VY4sb+jigdnxK8tmfl9Mu4z0UEwBqzKc2F/lOsf
	 HdCHCLliPivEaBsHj7wdFRTgU3xQws084GcaJCNrs8Adwl71xJ7u5P8ME60sdFGkR16aW
	 Z6GQOcJojISGt8oIgL7Qqzq9rW1Olh4f/uinSyDW2OsGLRZ84khCJ4/chwS9ok2iIw8vS
	 3zFtElTRlkQgRPC3GRuz65fPJC44EtCUwLwsuXYgb860WjmO6iFQIo2jx5mSosLTPEg0I
	 toKSSl86wiJ4qce123UxQNIK1D7zqXLy5XJ+CqoXiN+EMFiIz24efP26butqtgA2HYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FicCp0Zo;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09775606A326
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09775606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FicCp0Zo
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so805795a91.3
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418329; x=1798023129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
        b=FicCp0ZovM/WlsB8j/FHxCJuoL885/SQC5A/V45Lg6gkPGEogWLW9rwcuiI1flc2Rb
         iiWxB8VQvTJ9OhKyE/qMClfNRrtriZqkSSVMDzt59RPm7+aQ5gIft7H6zQdpEjY8Zlo1
         AbxUdUPfWBdzoMI3tj/c9EOhM+m634n8G0pDnh8gDP8n6rQUygQkXfsNBqzWgjuHoag6
         HdslAkBKgCl5Xd292RkOXtvH4E4meGNIzBmdCLAnK2xl7RljhpucLABAsmsu3qu9yZO3
         xFQoI0XRd1ohwSL5ssDrAWdPrsvrAUOSB/LvEbVoBqiW2lAumkNX3KV+cC8/eplFYCnd
         gwxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418329; x=1798023129;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
        b=HwEhmJq8HyBRjbUh6Og68RsCYgiR7UaKzMlSmFTIC7v/m59goHBcyQN5e821as2+bc
         A4ZZPFx2v7VZgiPnvnzucJfOvBLOesx3Gspl6lBMjChz6nins2y+V/n03vJ8qulnuJf7
         jYqFEEn/uKpnWZ3qngXcebBpUp8BzZzw+v7JkCYI8597UvyR65hdh6DQMWYOyhCmBS/1
         zpo6QvBuEgE0AjghKWOFcZPhtNweQFaTkMLJCmZKjxppR3zlhEqcZLqHehx1u4y2BvOL
         spSvXeq2YotifD5VaFV/IYumVJS9uYr35JlVot2uEJlvIww9TFJWgTFvXyl2IAt3SlTN
         JeFQ==
X-Forwarded-Encrypted: i=1; AL+hErGJCNOrGszhtL4Xgr0NFtf+cqSeEkGq3B8IgdvIhoL/9PPEJZfL5mNCXI4vVHr8prpe6SWQtBiOJHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdYeE0S0je6W87fSu4BV41exdvKeMTZYpw0L7+FeFM21DeY5+/
	/qhReXV7ZSencTJYuPUx7xWKFyQI8nBCnPT8uk15A01DnUoQ835M2tNNlF9I3UIU56Q=
X-Gm-Gg: AZFdTZdUf8jsVudvtaQIHNio0Kae6cOw5/jsl5r2z6UvzYpQxXjG2C0sgbR1zdjhi2s
	B1laa+FXR6zpdVSzODMJbHmGuBfkdvmo92qzPaCyeGDit9DtoW/TRt2PlP/Py2t2OP/CQIu3Pzh
	YKC1PXJZWCKzcpz44tWSjwCQ5TzZkKRQMmNIfTAqjGcX5qkj58MPsZCXfor7d3VvgXFeZoGYaQh
	i/naR0HKVDJi1VSGMLB7CPo3afY4kbrLkVUYreQNMZ/yiO2GI5yFhijZ2ko4gFN2e9/que9UbDq
	uQlJC8H7XTNgQlLI1dkzIalU82reI4Saxg8urD1MHt+nadWwU/UAvHqNlwx3sk2eCSVLRgFg2+y
	7dXQ53oQV11W4xnuaihLvMdbezaFls3bCb8xaVetGDp9n5XKxLRWj0wqGVty3OkelO2dxha8nDZ
	8vn22BYLZx2kKq7ncU6x3B/SW29ilDr6YkyFbgvQJjg0QXkO8nO9LbE/Fv8iLZ8tiqKoZzrAr0L
	3Tzns008WCfcUM1U3fYCaNGq2NJGrFpr66HAHyuY4hLsWBC99sXty5h8qsLaTDnGkdx41LSYV1l
	k/IOnMoP0CjSLiODUrQYgAT4FwiYM8d2Z/Na3gSFYk80+fINkepahxNc3MqNMYJMMlwUgfIXFd9
	dS+jwfi7HHOdPBic=
X-Received: by 2002:a17:90b:4acf:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b946189117mr2135167a91.35.1797418329294;
        Wed, 16 Dec 2026 02:52:09 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:08 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] statx: add STATX_PROJID to return project ID
Date: Wed, 16 Dec 2026 03:47:32 -0700
Message-ID: <20261216105146.1375614-1-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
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

ext4, f2fs and xfs keep a project ID in every inode, but the only ways
to read it are FS_IOC_FSGETXATTR on an open file or file_getattr().
Tools that scan a tree to report usage by project, or that back up and
restore project IDs, already call statx() on every file and need one
more syscall per file just for the project ID.

This series adds STATX_PROJID and stx_projid (in the unused __spare2)
and STATX_ATTR_PROJINHERIT with the same value as FS_PROJINHERIT_FL,
and wires them up in ext4, xfs and f2fs.  Overlayfs passes the value
through from the real inode with no change.

Points that reviewers may want to look at:

- The project ID is reported in the initial user namespace, as
  FS_IOC_FSGETXATTR and file_getattr() do, not mapped through the
  caller's projid_map.  Per previous comments from Dave, project IDs
  can only be changed from the initial ns, and fileattr_set_prepare()
  requires the old value be returned unchanged from other namespaces,
  so the value from statx() must match the one from those interfaces.
  Mapping it with from_kprojid_munged() would instead report 65534 for
  every file in a container with no projid_map, which is most of them.

- ext4 and f2fs return STATX_PROJID only when the filesystem has the
  project feature.  Without it the project ID is always 0 and cannot
  be changed.  XFS always has a project ID.

- The filesystems fill in stx_projid only when it is requested, like
  stx_btime.

Tested on x86_64 in a QEMU guest with a new fstests test (posted
separately to fstests@), generic/812, which passes on ext4, xfs and
f2fs with this series.  It fails on all three when stx_projid is not
copied out, and is skipped on kernels without this series.
generic/423 also passes on all three.  test-statx was checked by hand,
including from an unprivileged user namespace and through overlayfs.

The series is based on vfs-7.5.misc, which adds
STATX_ATTR_MULTIGRAIN_TIMESTAMP, and merges cleanly with vfs.all.
On mainline (v7.4-rc7) patch 1 has a one-line context conflict in
include/uapi/linux/stat.h with that change; the bit values do not
overlap.

A statx(2) man page update will follow once the patches are accepted.


Andreas Dilger (5):
  statx: add STATX_PROJID to return the project ID
  ext4: report the project ID and PROJINHERIT in statx()
  xfs: report the project ID and PROJINHERIT in statx()
  f2fs: report the project ID and PROJINHERIT in statx()
  samples/vfs: show the project ID in test-statx

 fs/ext4/inode.c           | 11 ++++++++++-
 fs/f2fs/file.c            | 11 ++++++++++-
 fs/stat.c                 |  2 ++
 fs/xfs/xfs_iops.c         | 10 +++++++++-
 include/linux/stat.h      |  5 ++++-
 include/trace/misc/fs.h   |  3 ++-
 include/uapi/linux/stat.h |  6 +++++-
 samples/vfs/test-statx.c  |  6 ++++--
 8 files changed, 46 insertions(+), 8 deletions(-)


base-commit: 2415fbf8ddc2f8585c3b1bf34768d7090366e5ef
-- 
2.43.0

