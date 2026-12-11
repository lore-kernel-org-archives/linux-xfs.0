Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951207;
	b=S3bBQ5LksxGSxwgMSiSue+1SnFTP+HJfU9S013q4gv5JG/PVYrdb0k1i2ygcYM8H2tSH
	 s57WebPgShpu9pU/YjBn5gFqHqU7f1zn/ixAzP0zBCYew4HHR5N4ohRPDph2o+/+/uy0M
	 gLTMi46DQeA6OfHiFSy8aZ5CaOyYuYuw+wTJ/s9GhMA8lP4a9hf/SHYsGpoIUBlxZbAF6
	 Epgmvde80tXWgrxT23V5hEnp8pt5/kgNzqOKfIdvURXGXYRr7oGql+5ZAI/RX71K9UJhq
	 oHptIoIYaKTKjOO3W2xmS89Ivq8YGbPN8lGBGNg8SHoYKh+OlXNBJpfHysG+7YW79cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CP8ICAwfgBaRHCrr5GKBkCjVIhdU2Ndyxl+qwZc8ZvI=;
	b=DrQ+xciSSAL3y2xzkLlk1jj0s8JS+7TTnT7XiTk4H60bw99kRU6Y1ZtHYsN2YuWxeFu5
	 18jTTS66qXAuOrIXfCLO3A0lNO3XqfODW4VltsUEWimyC182VIpDXeTzoOn03fPxJLZPC
	 8N7f/jvJ+dHU6b2xpitp9JbX32bDItmaJB7cTrX/lu84DB2B6Y3VbSMTHVEuybeMD1rf9
	 EQCChnHU+QQLCXuXZzXVKlYJOZUH12+qcbNmsd4m3gUYVe7eKZL+brbiIV5GqYXg4U/Hu
	 OTgv4FIl6HASdQ+SFRUMVXyFUsml29Ez6HUgvqisOPkZh7P76wcSl5UhplD7+0VzuIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qurOzr3o;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B127606A325
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B127606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qurOzr3o
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b6fc6923f7so1667527b3.3
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:06:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951205; x=1797556005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CP8ICAwfgBaRHCrr5GKBkCjVIhdU2Ndyxl+qwZc8ZvI=;
        b=qurOzr3oJIFsntY0nAwQ5uM7LfXkx55iEsJ/hPop/GJIuJQWRXA+Y47zi0UbXAoOgu
         MhKbqABXlvyjRW3aGvMT4IDZhnnS9Y9zneOs7w6Jrm8hZjXvkf/zREdxmppavOVmFfPn
         81zGO8wLFl6hP23H03CnuezB3Q+OMABifOr7yomN9qd+i4j42fR4+JbWDh5W2n1E3flb
         /z/SCtz/1WKne0WVcioMxgH2xvRB8Q7d1sDxJB+Jf/ATOlEAX0lN92Ca6e76T8UepIR6
         mr4xXCq58gd2FGz2TTmhSsi/YCoqhakizYdNYSYQUHQv4Ha+Uumw2+NDhGqk8RGiD1oY
         AfGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951205; x=1797556005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CP8ICAwfgBaRHCrr5GKBkCjVIhdU2Ndyxl+qwZc8ZvI=;
        b=OhkjybfKtYKAj56rfnKGwg8UCdhmNwj8hBh/Rw43H1VKEkQJKgkm5kwx65MdvzaPb/
         qbLNymVjYOr7mvLpOPiMFjmihRZ3FePOSli7YoNRUMa8Kx4cxXL1BVNdY7sFdZOb8ohD
         Brpd9yNcU7ZQZS07RvYbtaKEF7NuxIrKTlvBinTtiXPpMH4gyKLpgQKpkudJ1e4Pb+zW
         TfEH/vlPNPinN2qneMvi9peY1XV0g8svs8QCVkRdwwTvw5quzls886niZ/QqwLZzzDPO
         2Tpnpta4GlFC/ZTE71fv75pc/Marq9mktTvPciJyTEuF0nLHXZj304CnlYVQVa5r1Lqt
         /Fow==
X-Forwarded-Encrypted: i=1; AL+hErGj+g1OPRgmkFhowhgRfPcUVKUh9iI4smWnumWj82rmCEoJzRLjYd890W6aawYL6xPRcINF5oDmiPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HBCtzEtbwNq98Wo+BZB/U+PQB3L/X5x/gQALdOfDDReNJzzoZ
	5w/QfJmIHktsw1AOeZbxTiemKMv2kxgobM5sBsgz0fO3j/hBS/TI6FwUGQb3Zn3WJ+I=
X-Gm-Gg: AZFdTZevNC6lsHnYSVo1VQi+meXyuSZtT/aSTDodk2Pshu2g1hwubIE15qsjqGWg3Mw
	Fmhp251lifm5ZTvl/ELLCwgjgUTM2bCl0RjdfFuh16e7KoJUPw/0BXt13iryvCYDiTleU1tRUPf
	EdHYzmTFtTdJHmB2IJT7/buVCVgBD/Ai/j9V5WiSry8daCudzU1f2lIlKZVJxFjNdTQd2Z8U6PU
	i5DVDdchvUkc6qAgziimcLdXFjdxb7J7OgnxLbYu452c20eyGCqXXYuFoYUI/jZjy++YpSZDC/v
	JWkhqIFweEJMlcwnemOVJ4PXWacjZ+81n8RKWQOXEbhob4cz37OTSOHb9nGkWTpZoBMfqb6kQfq
	lGZV8u8Vfhg/eG+YOTglQn3bnFDTYAGKqqG6+bpP5OK1OkoSIxU1OV6PJ6gC8fB4cTzW3eNcNAm
	rgll2GbAAT+zzCztOKa7wcilqrgeXMXqs5Rlx+6rpHmCe4H7wUqH1UcKecknG9rQxv+bi6V5Uc9
	fYOl9kKWMXuTeZC3nVmsANoDla5OeCqid+qTuVjuzQslaIa5toknm3U/vxR8VR0U0d6XsMq1D3J
	KkaxWcXLlneXo3uT2PhLr/WyA72AB1HE+3re9hbUNM2bZHTL0lWQrw4qIz5OnH/ACAM0lMm+V95
	+iIFYsUCyCpzpWLhi67dsRoqqarHfZvv4NrwhvJQZCA2RiMpz92R9Ffvxs454waseaJptTpo=
X-Received: by 2002:a05:690c:a209:20b0:8ab:4c8f:2844 with SMTP id 00721157ae682-8b75ead046emr3995167b3.39.1796951204809;
        Thu, 10 Dec 2026 17:06:44 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:44 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J . Wong" <djwong@kernel.org>
Subject: [PATCH v6 00/11] hfsplus/hfs: convert regular file I/O to iomap
Date: Thu, 10 Dec 2026 17:06:22 -0800
Message-ID: <20261211010633.502503-1-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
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

Switch the HFS+ and HFS regular file data path from buffer heads and
blockdev_direct_IO() to iomap.

Patches 1-2 add generic iomap helpers. iomap_dio_end_io() is an
->end_io handler that extends i_size after a direct write.
iomap_dio_fallback_buffered_write() writes the part of a direct write
that iomap_dio_rw() could not perform directly through the page cache,
after waiting for in-flight direct I/O.

Patches 3-6 convert HFS+. The file operations are moved to file.c,
the extent lookup/allocation logic is split out of hfsplus_get_block()
into hfsplus_map_extent(), and hfsplus_map_extent() returns -EIO
instead of mapping allocation block 0 when no extent covers the
requested block. Patch 6 converts the regular file I/O to iomap. The
B-tree files keep the buffer_head-based address space operations.

Patches 7-11 convert HFS in the same way. Patch 7 makes
hfs_file_fsync() commit the MDB directly instead of flushing
mdb_work: the completion of an asynchronous O_DSYNC direct write runs
on the WQ_MEM_RECLAIM s_dio_done_wq and calls fsync, which must not
flush a !WQ_MEM_RECLAIM work (generic/113 triggers the warning after
the iomap conversion). The differences from HFS+:
- The HFS allocation block size is a multiple of 512 bytes, but not
  necessarily a power of two (for example, mkfs.hfs uses 131584 bytes
  for an 8GB volume). So, the file offset is converted into the
  allocation block number by division, and the physical offset is
  calculated from fs_start and fs_div.
- The allocation block numbers are 16-bit.
- The B-tree files are S_IFREG too. They keep the buffer_head-based
  hfs_btree_aops, and hfs_file_truncate() distinguishes them by CNID.
- HFS has no symlinks, so no separate symlink aops are needed.
- HFS doesn't support holes, so extending writes and truncates
  zero-fill the gap up to the new end-of-file.

Testing (KASAN and lockdep enabled):
- HFS+, xfstests -g auto: 8 failures out of 799 (generic/193, 285,
  294, 405, 563, 631, 634, 740) vs 14 without the series. These 8 fail
  without the series too, and generic/091, 263, 363, 617, 760 and 803
  pass now.
- HFS, xfstests -g quick (with "hfs: fix next unused CNID correction
  after catalog record delete" applied for testing): 4 failures out
  of 650 (generic/452, 563, 634, 740) vs 12 without the series; these
  4 fail without the series too.
- HFS smoke tests on volumes with 512-byte and 4K logical blocks:
  buffered and O_DIRECT writes, writes beyond EOF (zero-fill),
  truncate up/down, fragmented files, O_DIRECT overwrite, mmap writes,
  SEEK_HOLE, rollback of a failed truncate up, data check after
  remount, fsck.hfs.
- No KASAN, lockdep or WARNING reports.

Viacheslav Dubeyko (11):
  iomap: add iomap_dio_end_io() helper
  iomap: add iomap_dio_fallback_buffered_write() helper
  hfsplus: move file related operations to file.c
  hfsplus: rework hfsplus_get_block() logic
  hfsplus: return -EIO from hfsplus_map_extent() if no extent covers the
    block
  hfsplus: convert regular file I/O to iomap
  hfs: don't flush mdb_work from hfs_file_fsync()
  hfs: move file related operations to file.c
  hfs: rework hfs_get_block() logic
  hfs: return -EIO from hfs_map_extent() if no extent covers the block
  hfs: convert regular file I/O to iomap

 fs/hfs/Kconfig          |   2 +-
 fs/hfs/Makefile         |   2 +-
 fs/hfs/btree.c          |   2 +-
 fs/hfs/extent.c         | 158 +++++++++++++++-------
 fs/hfs/file.c           | 240 +++++++++++++++++++++++++++++++++
 fs/hfs/hfs_fs.h         |  28 +++-
 fs/hfs/inode.c          | 161 ++++++++--------------
 fs/hfs/iomap.c          | 265 ++++++++++++++++++++++++++++++++++++
 fs/hfs/iomap.h          |  17 +++
 fs/hfsplus/Kconfig      |   2 +-
 fs/hfsplus/Makefile     |   5 +-
 fs/hfsplus/extents.c    | 180 +++++++++++++++++--------
 fs/hfsplus/file.c       | 288 ++++++++++++++++++++++++++++++++++++++++
 fs/hfsplus/hfsplus_fs.h |  27 +++-
 fs/hfsplus/inode.c      | 274 +++++++++++---------------------------
 fs/hfsplus/iomap.c      | 254 +++++++++++++++++++++++++++++++++++
 fs/hfsplus/iomap.h      |  17 +++
 fs/iomap/direct-io.c    |  96 ++++++++++++++
 include/linux/iomap.h   |   5 +
 19 files changed, 1615 insertions(+), 408 deletions(-)
 create mode 100644 fs/hfs/file.c
 create mode 100644 fs/hfs/iomap.c
 create mode 100644 fs/hfs/iomap.h
 create mode 100644 fs/hfsplus/file.c
 create mode 100644 fs/hfsplus/iomap.c
 create mode 100644 fs/hfsplus/iomap.h


base-commit: a3d51b7e9f42337f0a6e6df61e4961e0ebd5868d
-- 
2.53.0

