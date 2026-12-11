Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032239;
	b=fk1DWR/2tXAfKIiq192LnMgKMiDKv9Daq3FW0imN2fJbIWMMTB3r1Iv5X1kBcUMTDbk7
	 jERYNScnamBPFEj49Uu5hIP3gKzFIj+aKIshJZYUfE5QFJyvuh9PH4hpXaGfV65Qo7sKu
	 oeYdowLHN1OaQb6xmiswrLHiQr5OmNdZgPupDfvG8WtPQNusBjr4L8dUOz/Kohg7Xu5Jn
	 d/QrTJOf3rSP39WqbDTyXwMlJR4jp1ckg0E8rU73uyYiLvmBOnMiDqXhVbklJnkO5Fxwm
	 hXmGKpNrM2O+8NUjIwF/h3lqOgSiwun197BROPjOD47QmPJxHBaW51Hc/mbmyOKsKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lombKCcyKmPrfIPDHZHg7mGFJCoKUMoUPLwAUAoeY7Y=;
	b=ZtU4iuP+5glVZ+EGKxPRlumvgZBqUTu8rQ3YfLCuGZk5RG8XEVtn+ymeE0HfiIiYYMrB
	 OfIy9dynUUXvf0cbTq1r3FzSZOkBe746UasewGJJ4+HH0KT2cMTBsMYpMZN403ajDs2w0
	 tnI022rZqXKCofRTFmd82B+uKY8nJJbI6YSEx2xOvjDcjTXcgwxkt44d9a0R2OJQihiiU
	 X9Pwki7oYA/LdFDjtzLIKJwykPH4kpuAYUQchoOmoSBmlN40+QZh3AR60kKmN7ppXO4Pj
	 g9FKtQ7ujioxlDhhOdicSQvRGXkaLRU4QdHzShEb4T1/yEJylYryMBs9D2efhEDCAig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0vEMzOk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F3F3606A31A;
	Fri, 11 Dec 2026 23:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0vEMzOk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A2F1F01563;
	Fri, 11 Dec 2026 23:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032239;
	bh=lombKCcyKmPrfIPDHZHg7mGFJCoKUMoUPLwAUAoeY7Y=;
	h=From:To:Cc:Subject:Date;
	b=P0vEMzOk8ordvyLJn+w7t8VfVlUhtWpUpz5mdIEbsko/cuM9x6lpBU6DMwA3Iqrep
	 vP/b7zgubkYh8+So9ceDVmJrC8cGGcQx5zRMrTuEauBxuzomGjI/CHkMkcwPStMzKA
	 twFy5/cnIfEHAC0SKTz837ovDxAL3dAbghYcwP2k9g1LhESCGAy+u7wiiOrf7mCY0t
	 r7LufAjbKK4DEJxbKIwMfOM/BN2tpR4+04YY3f0xj2/uHSXR0BCH/bTunUSTMkhyMx
	 8oNP9FKZ+GhfYVwzCugwT3w5odkpMzxde3EbLFY8TzdYKcLO0vPs5ld4e2ezYANAJi
	 n4hRN/jbi5+hA==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com
Subject: [PATCH v22 00/26] fs-verity support for XFS with post EOF merkle tree
Date: Sat, 12 Dec 2026 00:32:06 +0100
Message-ID: <20261211233232.76047-1-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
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

Hi all,

This series add fsverity support to XFS. This series include more
changes to the common code:

- No-op'ing FS_VERITY_FL in FS_IOC_SETFLAGS ioctl()
- Runtime fsverity construction flag on inode

The second part of the patchset is fsverity support for XFS. In this
revision I refactored online repair a bit, to handle more corrupted
cases and don't collide with data fork repairs. The rest are sashiko
fixes.

Testing of the common changes
-g verity passes for all fs, except btrfs/277 and btrfs+generic/574.

The btrfs/277 seems to fail due to difference between what kernel
and userspace versions support (btrfs-progs v7.1 doesn't seem to
support latest streams v3).

The generic/574 on BTRFS fails only for 1024 block size no matter
the change (fails on v7.3 too). I haven't checked why.

Patches without review:
[PATCH v22 09/26] iomap: zero uninitialized region marked uptodate
[PATCH v22 10/26] fsverity: hold shared invalidate_lock over metadata
[PATCH v22 11/26] xfs: don't read-modify inode flags
[PATCH v22 12/26] xfs: introduce fsverity on-disk changes
[PATCH v22 16/26] xfs: handle fsverity I/O in write/read path
[PATCH v22 17/26] xfs: use read ioend for fsverity data verification
[PATCH v22 20/26] xfs: add fs-verity support
[PATCH v22 24/26] xfs: check and repair the verity inode flag state
[PATCH v22 26/26] xfs: enable ro-compat fs-verity flag

This series based on v7.4-rc6. The first patch is already pending in
fsverity for-next.

kernel:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfs-linux.git/log/?h=fsverity

xfsprogs:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfsprogs-dev.git/log/?h=fsverity

xfstests:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfstests-dev.git/log/?h=fsverity

v21:
https://lore.kernel.org/fsverity/20261207171031.147822-1-aalbersh@kernel.org/T/#t

v20:
https://lore.kernel.org/all/20261202165653.767961-1-aalbersh@kernel.org/

To: ebiggers@kernel.org
To: hch@lst.de
To: Carlos Maiolino <cem@kernel.org>
To: fsverity@lists.linux.dev
To: linux-xfs@vger.kernel.org

Cc: linux-fsdevel@vger.kernel.org
Cc: david@fromorbit.com

---
Changes in v22:
- Rebase to Eric's patch with mmap lock over enablement
- Revert EBUSY on already running enable
- Add a patch zero hole after descriptor in iomap
- Use atomic inode_set_flags() instead of racy ops vfs_fileattr_set()
- statx() report zero alignment while fsverity is building
- Drop xfs_verity.c/h from libxfs as not needed anymore
- Make fsverity to allocate its own bio_set for ioends
- Free bio integrity payload early solving memory pressure deadlock
- Remove double wq hop for fsverity without integrity
- Remove now unnecessary fsverity_is_building() guards due to new lock
- Fix sashiko reported type and overflow issues
- Remove xfs_fsverity_reset_inode() as now better to open-code
- Add guard against enabling fsverity on inode with pNFS layouts in-flight
- Add guards against creating new or commiting layouts in pNFS
- Make sync transaction only on wsync mounts
- Merge reflink patch into main patch with fsverity support
- Removed unnecessary reflink guards replaced by mmap lock
- Refactored scrub and online repair handling of fsverity
- Online repair doesn't repair fsverity inode with broken data fork
- Scrub warns about signature errors on fsverity inode
- Clear XFS_SICK_INO_FSVERITY flag when inode is OK
Changes in v21:
- Allocate fsverity ioends before sending BIO
- Update ext4 KUnit test to I_VERITY_BUILDING flag
- Add on-disk inode size check for fsverity inodes
- Offload on-disk fsverity check to the xfs_dinode_verify_verity() helper
- Add checks for incompatiblity of metadata inodes and fsverity
- Minor headers clean-up
- Fix issue with overflow metadata offset on healthy files
- Minor updates commit messages and comments
- Optimize __xfs_bunmapi() a bit to not count skipped extents
- Remove check for too small descriptor; already checked in common code
- Add xfs_ioctl_setattr_check_verity() helper
- Add extent size checks in vfs_fileattr_set
- xfs_repair: remove fsverity flag on metadata inodes
- xfs_repair: Don't zap fsverity metadata on metadata inodes
- Forbid clone/dedupe reflink operation on fsverity inodes
- Guard XFS_SB_FEAT_RO_COMPAT_VERITY with CONFIG_FS_VERITY=y
Changes in v20:
- Merge with common fsverity code changes patchset
- Add a fix for S_APPEND
- Comments and commit message updates
- Convert WARN in writeback into strict check for folio position
- In xfs scrub/repair zap fsverity metadata on fsverity flag removal
- Treat EINVAL and EFBIG as reason to repair fsverity
- xfs scrub/repair detect invalid fsverity flag combinations on inode
- Refactor xfs_free_eofblocks() to not clear EOF tag on fsverity inode
- Don't treat buf_size smaller than desc_size as a corruption
- Add a corruption check for too small desc_size
Changes in v19:
- Add guard to forbid use on Zoned devices
- Add a guard against using with LBS (compound pages no-go for fsverity)
- move IOMAP_F_FSVERITY to xfs_bmbt_to_iomap()
- Use I_VERITY_BUILDING instead of XFS inode flag
- Add guard against DAX during fsverity enable
- Change XFS_FSVERITY_LARGEST_FILE to macro for 32-bit kernel check
- Forbid opening too large fsverity files on 32-bit kernels
- xfs_free_eofblocks() doesn't depend on I_VERITY (disk flag instead)
- Keep EOF cleanup tag on inode if fsverity build failed
- Invalidate past EOF page cache in scrub on corrupted inodes
- Remove past EOF extents in scrub on corrupted inodes
Changes in v18:
- Rebase to latest origin/for-next and drop core fsverity patches
- Move truncate_inode_pages() before xfs_trans_alloc()
- Move xfs_fsverity_metadata_offset() to libxfs as used in xfs_bmap.c
Changes in v17:
- Add mempool for fsverity ioends cache
- Add xfs_fsverity_reset_inode() as a common clean up function
- Changed ILOCK_SHARED to ILOCK_EXCL for xfs_bmap_last_extent()
- Swap order of truncate_inode_pages() and ilock() due to ABBA
- Add xfs_fsverity_is_hashes_of_zeroed_blocks() helper
- Removed EINVAL and EFBIG from scrub as ambiguous
Changes in v16:
- Rebase to block/for-next
- Removed work_struct from ioend in favor of kmem_cache structs
- Minor adjustments from v15 review
- Skip written extents in lower level of __xfs_bunmapi()
Changes in v15:
- Pull BIO in task context patches
- Drop flag argument in xfs_free_eofblocks()
- Call xfs_free_eofblocks() on fsverity inodes
- Comments and commit messages updates
- Rebased to v7.2-rc7
- Dropped patch for fsverity_fill_zerohash() with highmem optimization
Changes in v14:
- Rebase to lazy-bounce@hch-misc
- Adjust read ioends to BIO in task context flow
- MMAPLOCK/sb_internal deadlock fix reported by sashiko
- Add missing delalloc clean up in verity_end_enable
- Use xfs_free_eofblocks() instead of writing own clean up routine
- Modify xfs_free_eofblocks() to be able to clean unwritten only
- Dropped fix patch for truncate/set_size check
- Various minor code and #include rearrangements for bisecting
Changes in v13:
- Hoisted statx reporting to common code
- Added read ioend sorted for worker self-deadlock fix
- Adjusted fsverity flags in zoned write path
Changes in v12:
- Refactored xfs_fsverity_cancel_unwritten()
- Switched to using inode_set_flags()
- Add a lock for COW fork reading
- Add pagecache truncation in cleanup path
- Added ERANGE and EBADMSG to fsverity scrub handling
- Add missing XFS_FSVERITY_CONSTRUCTION in various xfs_iomap
- Rebase to -rc3
Changes in v11:
- Drop wrong overlayfs patch
- Drop already merged iomap and fsverity patches
- Update to I_INO() use instead of ip->i_ino
- Sashiko.dev fixes. See list of issues below.
Changes in v10:
- Rebase to v7.1-rc3 with relevant adjustments
- Initialize ioend->io_vi to NULL to not get write work onto verity wq
- Range diff below
Changes in v9:
- Fix fsverity_fill_zerohash() parameter names
- A few fixes found by sashiko.dev:
	- Replace ip->i_mount->m_attr_geo->blksize with m_sb.sb_blocksize
	- Don't call xfs_trans_cancel() after xfs_trans_commit() in
	  xfs_fsverity_end_enable()
	- Call xfs_fsverity_delete_metadata() if verity enable failed
	- Change start/end type from xfs_fileoff_t to loff_t
	- Return xfs_trans_commit() error from
	  xfs_fsverity_cancel_unwritten()
Changes in v8:
- Return fsverity_ensure_verity_info() errors from
  ovl_ensure_verity_loaded()
Changes in v7:
- Move kerneldoc to fsverity_ensure_verity_info() definition
- Drop patch adding XFS traces
- Fix overly long line in the comment
- Make order of fserror and fsverity_error consistent
- Add overlay patch converting to fsverity_ensure_verity_info()
Changes in v6:
- Removed stub for fsverity_ensure_verity_info() as it's optimized out
- Rename fsverity_folio_zero_hash() to fsverify_fill_zerohash()
- Merge patches 8 to 10 into one
- Merge patch gerating zero_hash and fsverity_fill_zerohash() into one
- Add kerneldoc to fsverity_ensure_verity_info()
- Add comments to iomap_block_needs_zeroing()
Changes in v5:
- Add fserror_report_data_lost() for data blocks in page spanning EOF
- Issue fsverity metadata readahead in data readahead
- iomap_fsverity_write() return type fix
- Use of S_ISREG(mode)
- Make 65536 #define instead of open-coded
- Use transaction per unwritten extent removal
- Fetch fsverity_info for all fsverity metadata
- Revert fsverity_folio_zero_hash() stub as used in iomap
- Extend cancel_unwritten to whole file range to remove cow leftovers
- Drop delayed allocation on the COW fork on fsverity completion
Changes in v4:
- Use fserror interface in fsverity instead of fs callback
- Hoist pagecache_read from f2fs/ext4 to fsverity
- Refactor iomap code
- Fetch fsverity_info only for file data and merkle tree holes
- Do not disable preallocation, remove unwritten extents instead
- Offload fsverity hash I/O to fsverity workqueue in read path
- Store merkle tree at round_up(i_size, 64k)
- Add a spacing between merkle tree and fsverity descriptor as next 64k
  aligned block
- Squash helpers into first user commits
- Squash on-disk format changes into single commit
- Drop different offset for pagecache/on-disk
- Don't zero out pages in higher order folios in write path
- Link to v3: https://lore.kernel.org/fsverity/20260217231937.1183679-1-aalbersh@kernel.org/T/#t
Changes in v3:
- Different on-disk and pagecache offset
- Use read path ioends
- Switch to hashtable fsverity info
- Synthesize merkle tree blocks full of zeroes
- Other minor refactors
- Link to v2: https://lore.kernel.org/fsverity/20260114164210.GO15583@frogsfrogsfrogs/T/#t
Changes in v2:
- Move to VFS interface for merkle tree block reading
- Drop patchset for per filesystem workqueues
- Change how offsets of the descriptor and tree metadata is calculated
- Store fs-verity descriptor in data fork side by side with merkle tree
- Simplify iomap changes, remove interface for post eof read/write
- Get rid of extended attribute implementation
- Link to v1: https://lore.kernel.org/r/20250728-fsverity-v1-0-9e5443af0e34@kernel.org

Andrey Albershteyn (23):
  fs: constify inode argument of inode_state_read_once()
  fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
  fs,fsverity: add I_VERITY_BUILDING inode state flag
  iomap: use fsverity_is_building() to check for fsverity IO
  btrfs: use I_VERITY_BUILDING instead of private flags
  ext4: use I_VERITY_BUILDING instead of private flags
  f2fs: use I_VERITY_BUILDING instead of private flags
  iomap: zero uninitialized region marked uptodate
  fsverity: hold shared invalidate_lock over metadata reading
  xfs: don't read-modify inode flags
  xfs: introduce fsverity on-disk changes
  xfs: don't allow to enable DAX on fs-verity sealed inode
  xfs: disable direct read path for fs-verity files
  xfs: don't report dio_mem_align and dio_offset_align for fsverity
    files
  xfs: handle fsverity I/O in write/read path
  xfs: use read ioend for fsverity data verification
  xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in
    __xfs_bunmapi()
  xfs: don't remove written extents past EOF on fsverity inodes
  xfs: add fs-verity support
  xfs: initialize fs-verity on file open
  xfs: add fs-verity ioctls
  xfs: introduce health state for corrupted fsverity metadata
  xfs: enable ro-compat fs-verity flag

Darrick J. Wong (2):
  xfs: advertise fs-verity being available on filesystem
  xfs: check and repair the verity inode flag state

Eric Biggers (1):
  fsverity: Hold inode lock while building the Merkle tree

 Documentation/filesystems/fsverity.rst |   7 +-
 fs/btrfs/btrfs_inode.h                 |   7 -
 fs/btrfs/verity.c                      |  12 +-
 fs/ext4/ext4.h                         |   7 -
 fs/ext4/file.c                         |   2 +-
 fs/ext4/inode.c                        |  17 +-
 fs/ext4/ioctl-test.c                   |  16 +-
 fs/ext4/ioctl.c                        |   3 +-
 fs/ext4/verity.c                       |  19 +-
 fs/f2fs/data.c                         |  10 +-
 fs/f2fs/f2fs.h                         |   7 -
 fs/f2fs/verity.c                       |  12 +-
 fs/file_attr.c                         |  10 +
 fs/iomap/buffered-io.c                 |  13 +-
 fs/verity/enable.c                     | 102 +++--
 fs/verity/pagecache.c                  |  16 +-
 fs/verity/read_metadata.c              |   2 +
 fs/xfs/Makefile                        |   1 +
 fs/xfs/libxfs/xfs_bmap.c               |  26 +-
 fs/xfs/libxfs/xfs_bmap.h               |   6 +-
 fs/xfs/libxfs/xfs_format.h             |  50 ++-
 fs/xfs/libxfs/xfs_fs.h                 |   2 +
 fs/xfs/libxfs/xfs_health.h             |   4 +-
 fs/xfs/libxfs/xfs_inode_buf.c          |  58 +++
 fs/xfs/libxfs/xfs_inode_util.c         |   5 +-
 fs/xfs/libxfs/xfs_sb.c                 |   4 +
 fs/xfs/scrub/common.c                  |  87 ++++
 fs/xfs/scrub/common.h                  |   1 +
 fs/xfs/scrub/inode.c                   |  51 +++
 fs/xfs/scrub/inode_repair.c            | 157 ++++++-
 fs/xfs/scrub/scrub.h                   |  11 +
 fs/xfs/xfs_aops.c                      |  25 +-
 fs/xfs/xfs_aops.h                      |   5 +
 fs/xfs/xfs_bmap_util.c                 |  40 +-
 fs/xfs/xfs_file.c                      |  68 ++-
 fs/xfs/xfs_fsverity.c                  | 559 +++++++++++++++++++++++++
 fs/xfs/xfs_fsverity.h                  |  51 +++
 fs/xfs/xfs_health.c                    |   1 +
 fs/xfs/xfs_ioctl.c                     |  52 +++
 fs/xfs/xfs_ioend.c                     |  85 +++-
 fs/xfs/xfs_ioend.h                     |  22 +-
 fs/xfs/xfs_iomap.c                     |  51 ++-
 fs/xfs/xfs_iomap.h                     |   5 +-
 fs/xfs/xfs_iops.c                      |  38 +-
 fs/xfs/xfs_message.c                   |   4 +
 fs/xfs/xfs_message.h                   |   1 +
 fs/xfs/xfs_mount.h                     |   4 +
 fs/xfs/xfs_pnfs.c                      |  24 +-
 fs/xfs/xfs_reflink.c                   |  14 +
 fs/xfs/xfs_super.c                     |  31 +-
 include/linux/fs.h                     |   9 +-
 include/linux/fsverity.h               |  35 +-
 include/trace/events/writeback.h       |   3 +-
 53 files changed, 1632 insertions(+), 220 deletions(-)
 create mode 100644 fs/xfs/xfs_fsverity.c
 create mode 100644 fs/xfs/xfs_fsverity.h

Range-diff against v21:
18:  707253c2f73d !  1:  7405272f5744 xfs: reject reflinks that would modify fsverity inodes
    @@
      ## Metadata ##
    -Author: Andrey Albershteyn <aalbersh@kernel.org>
    +Author: Eric Biggers <ebiggers@kernel.org>
     
      ## Commit message ##
    -    xfs: reject reflinks that would modify fsverity inodes
    +    fsverity: Hold inode lock while building the Merkle tree
     
    -    FS_IOC_ENABLE_VERITY does not hold the IOLOCK while it builds the Merkle
    -    tree and relies on deny_write_access() to keep the file stable.
    +    FS_IOC_ENABLE_VERITY drops i_rwsem while building the Merkle tree,
    +    relying on deny_write_access() to keep the file from changing.
     
    -    That does not stop clone or dedupe. These could still race with fsverity
    -    and modify data fork.
    +    However, that doesn't exclude operations that take i_rwsem without
    +    needing a writable fd.  Some of these are available to the file owner
    +    (or, in the case of F2FS_IOC_SET_PIN_FILE, to anyone who can open the
    +    file) and interfere with enabling verity:
     
    -    Reject clone or dedupe if either file is being sealed, or if the
    -    destination is already sealed. Sharing a source file's blocks sets its
    -    reflink flag and initializes its COW fork mid-build, while modifying a
    -    destination's data fork races with the build or breaks the sealed file's
    -    immutability.
    +    - On ext4, clearing EXT4_EXTENTS_FL on a small file converts it to
    +      indirect block mapping.  Yet, enabling verity still completes.  The
    +      next time the inode is loaded, EXT4_ERROR_INODE() is called, which can
    +      remount the filesystem read-only or panic.
     
    -    Cloning from a sealed file remains allowed because its data
    -    cannot change.
    +    - On f2fs, F2FS_COMPR_FL or F2FS_IOC_SET_PIN_FILE can be set on a file
    +      that has no blocks allocated yet.  That flips its compression or
    +      pinning state while the Merkle tree is being written.
     
    -    Also stop xfs_can_free_cowblocks() from freeing CoW fork reservations
    -    while a Merkle tree is being built. The build does not hold the IOLOCK,
    -    so background CoW garbage collection could cancel CoW fork reservations
    -    that the Merkle tree writes are using.
    +    Also, ext4 and f2fs write the Merkle tree using buffered writes to the
    +    pagecache.  That isn't safe without i_rwsem; e.g., concurrently changing
    +    EXT4_JOURNAL_DATA_FL can corrupt the journal or the tree.
     
    -    Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +    Fix this by holding i_rwsem from ->begin_enable_verity() through
    +    ->end_enable_verity().
     
    - ## fs/xfs/xfs_reflink.c ##
    -@@ fs/xfs/xfs_reflink.c: xfs_reflink_remap_prep(
    +    Since ->read_iter() takes i_rwsem for read for O_DIRECT on ext4 and
    +    btrfs, read the file data using filemap_read() instead of
    +    __kernel_read().  Note: a side effect is that these internal reads no
    +    longer generate fsnotify access events or count towards I/O stats.
    +
    +    This reverses the original decision not to hold i_rwsem during the
    +    build.  chmod, chown, unlink, O_DIRECT reads, etc. on the file will now
    +    wait -- possibly long enough to trigger hung task warnings on very large
    +    files.  That risk is accepted: correctness requires the lock, and
    +    enabling verity is rare and normally done on files not otherwise in use.
    +
    +    A concurrent FS_IOC_ENABLE_VERITY on the same file no longer fails with
    +    EBUSY, but rather waits on the lock (killably) then fails with EEXIST
    +    (or continues on, if the first call failed).  This breaks xfstest
    +    generic/572, which tests the EBUSY case and will need to be updated; it
    +    isn't known to break any real users.  The now-unreachable EBUSY checks
    +    in the filesystems will be removed by later commits.
    +
    +    Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
    +    Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
    +    Cc: stable@vger.kernel.org
    +    Signed-off-by: Eric Biggers <ebiggers@kernel.org>
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
    +    Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
    +
    + ## Documentation/filesystems/fsverity.rst ##
    +@@ Documentation/filesystems/fsverity.rst: FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
    + the file and persist it to a filesystem-specific location associated
    + with the file, then mark the file as a verity file.  This ioctl may
    + take a long time to execute on large files, and it is interruptible by
    +-fatal signals.
    ++fatal signals.  The inode lock is held for the duration, so other
    ++operations on the file that need it (e.g. chmod, chown, unlink, and
    ++direct I/O reads) will wait until the ioctl finishes.  This includes a
    ++concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
    ++fails with EEXIST if the first one succeeded.  (Older kernels instead
    ++fail immediately with EBUSY in this case.)
      
    - 	/* Check file eligibility and prepare for block sharing. */
    - 	ret = -EINVAL;
    -+
    -+	/*
    -+	 * Don't let a clone or dedupe operation touch either file while
    -+	 * fs-verity is building the Merkle tree, or modify the destination
    -+	 * after verity has been enabled. The merkle tree build doesn't hold
    -+	 * IOLOCK.
    -+	 */
    -+	if (fsverity_is_building(inode_in) || fsverity_is_building(inode_out)) {
    -+		ret = -EBUSY;
    -+		goto out_unlock;
    -+	}
    -+
    -+	if (fsverity_active(inode_out) ||
    -+	    (dest->i_diflags2 & XFS_DIFLAG2_VERITY)) {
    -+		ret = -EPERM;
    -+		goto out_unlock;
    -+	}
    -+
    - 	/* Can't reflink between data and rt volumes */
    - 	if (XFS_IS_REALTIME_INODE(src) != XFS_IS_REALTIME_INODE(dest))
    - 		goto out_unlock;
    + FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
    + it must be executed on an O_RDONLY file descriptor and no processes
    +@@ Documentation/filesystems/fsverity.rst: FS_IOC_ENABLE_VERITY can fail with the following errors:
    + - ``EACCES``: the process does not have write access to the file
    + - ``EBADF``: the file descriptor is not open for reading
    + - ``EBADMSG``: the builtin signature is malformed
    +-- ``EBUSY``: this ioctl is already running on the file
    + - ``EEXIST``: the file already has verity enabled
    + - ``EFAULT``: the caller provided inaccessible memory
    + - ``EFBIG``: the file is too large to enable verity on
     
    - ## fs/xfs/xfs_reflink.h ##
    + ## fs/verity/enable.c ##
     @@
    - #ifndef __XFS_REFLINK_H
    - #define __XFS_REFLINK_H 1
    + #include <linux/mount.h>
    + #include <linux/sched/signal.h>
    + #include <linux/uaccess.h>
    ++#include <linux/uio.h>
      
    -+#include <linux/fsverity.h>
    + struct block_buffer {
    + 	u32 filled;
    +@@ fs/verity/enable.c: static int hash_one_block(const struct merkle_tree_params *params,
    + 
    + 	/*
    + 	 * Safety check to prevent a buffer overflow in case of a filesystem bug
    +-	 * that allows the file size to change despite deny_write_access(), or a
    +-	 * bug in the Merkle tree logic itself
    ++	 * that allows the file size to change despite deny_write_access() and
    ++	 * i_rwsem being held, or a bug in the Merkle tree logic itself
    + 	 */
    + 	if (WARN_ON_ONCE(next->is_root_hash && next->filled != 0))
    + 		return -EINVAL;
    +@@ fs/verity/enable.c: static int write_merkle_tree_block(struct file *file, const u8 *buf,
    + 	return err;
    + }
    + 
    ++/*
    ++ * Read file data directly from the pagecache.  ->read_iter() can't be used,
    ++ * since i_rwsem is already held for write and some ->read_iter()
    ++ * implementations (e.g. O_DIRECT on ext4 and btrfs) take it for read.  Clear
    ++ * ki_flags so that IOCB_DIRECT etc. aren't inherited from @filp; this is always
    ++ * a pagecache read.
    ++ */
    ++static ssize_t read_data_block(struct file *filp, void *buf, size_t count,
    ++			       loff_t pos)
    ++{
    ++	struct kvec iov = {
    ++		.iov_base = buf,
    ++		.iov_len = count,
    ++	};
    ++	struct kiocb kiocb;
    ++	struct iov_iter iter;
    ++
    ++	init_sync_kiocb(&kiocb, filp);
    ++	kiocb.ki_flags = 0;
    ++	kiocb.ki_pos = pos;
    ++	iov_iter_kvec(&iter, ITER_DEST, &iov, 1, count);
    ++	return filemap_read(&kiocb, &iter, 0);
    ++}
     +
      /*
    -  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
    -  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
    -  * extents exist in the data fork, because outstanding I/O may target blocks
    -  * that were speculatively allocated to the COW fork.
    -+ *
    -+ * It is also unsafe while fs-verity is building the Merkle tree: the inode
    -+ * can have COW fork reservations that the build still needs, and cancelling
    -+ * them behind the build's back corrupts the Merkle tree.
    -  */
    - static inline bool
    - xfs_can_free_cowblocks(struct xfs_inode *ip)
    - {
    - 	struct inode *inode = VFS_I(ip);
    +  * Build the Merkle tree for the given file using the given parameters, and
    +  * return the root hash in @root_hash.
    +@@ fs/verity/enable.c: static int build_merkle_tree(struct file *filp,
    + 	/* Hash each data block, also hashing the tree blocks as they fill up */
    + 	for (offset = 0; offset < data_size; offset += params->block_size) {
    + 		ssize_t bytes_read;
    +-		loff_t pos = offset;
      
    --	if ((inode_state_read_once(inode) & I_DIRTY_PAGES) ||
    -+	if (fsverity_is_building(inode) ||
    -+	    (inode_state_read_once(inode) & I_DIRTY_PAGES) ||
    - 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY) ||
    - 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_WRITEBACK) ||
    - 	    atomic_read(&inode->i_dio_count))
    + 		buffers[-1].filled = min_t(u64, params->block_size,
    + 					   data_size - offset);
    +-		bytes_read = __kernel_read(filp, buffers[-1].data,
    +-					   buffers[-1].filled, &pos);
    ++		bytes_read = read_data_block(filp, buffers[-1].data,
    ++					     buffers[-1].filled, offset);
    + 		if (bytes_read < 0) {
    + 			err = bytes_read;
    + 			fsverity_err(inode, "Error %d reading file data", err);
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 	trace_fsverity_enable(inode, &params);
    + 
    + 	/*
    +-	 * Start enabling verity on this file, serialized by the inode lock.
    +-	 * Fail if verity is already enabled or is already being enabled.
    ++	 * Hold the inode lock continuously from ->begin_enable_verity() through
    ++	 * ->end_enable_verity().  This serializes concurrent enables, and it
    ++	 * excludes operations that deny_write_access() doesn't, i.e. ones that
    ++	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
    ++	 * It's also required because ->write_merkle_tree_block() may do
    ++	 * buffered writes to the pagecache.
    + 	 */
    +-	inode_lock(inode);
    +-	if (IS_VERITY(inode))
    ++	err = inode_lock_killable(inode);
    ++	if (err)
    ++		goto out;
    ++	if (IS_VERITY(inode)) {
    + 		err = -EEXIST;
    +-	else
    +-		err = vops->begin_enable_verity(filp);
    +-	inode_unlock(inode);
    ++		goto out_unlock;
    ++	}
    ++	err = vops->begin_enable_verity(filp);
    + 	if (err)
    +-		goto out;
    ++		goto out_unlock;
    + 
    +-	/*
    +-	 * Build the Merkle tree.  Don't hold the inode lock during this, since
    +-	 * on huge files this may take a very long time and we don't want to
    +-	 * force unrelated syscalls like chown() to block forever.  We don't
    +-	 * need the inode lock here because deny_write_access() already prevents
    +-	 * the file from being written to or truncated, and we still serialize
    +-	 * ->begin_enable_verity() and ->end_enable_verity() using the inode
    +-	 * lock and only allow one process to be here at a time on a given file.
    +-	 */
    ++	/* Build the Merkle tree. */
    + 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
    + 	err = build_merkle_tree(filp, &params, desc->root_hash);
    + 	if (err) {
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 		goto rollback;
    + 	}
    + 
    +-	/*
    +-	 * Tell the filesystem to finish enabling verity on the file.
    +-	 * Serialized with ->begin_enable_verity() by the inode lock.
    +-	 */
    +-	inode_lock(inode);
    ++	/* Tell the filesystem to finish enabling verity on the file. */
    + 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
    +-	inode_unlock(inode);
    + 	if (err) {
    + 		fsverity_err(inode, "%ps() failed with err %d",
    + 			     vops->end_enable_verity, err);
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 	} else if (WARN_ON_ONCE(!IS_VERITY(inode))) {
    + 		fsverity_remove_info(vi);
    + 		err = -EINVAL;
    +-	} else {
    ++	}
    ++	inode_unlock(inode);
    ++	if (!err) {
    + 		/*
    + 		 * Now that verity is enabled, report the signature (if any) to
    + 		 * LSMs.  We tolerate that a process racing with this ioctl can
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 	return err;
    + 
    + rollback:
    +-	inode_lock(inode);
    + 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
    ++out_unlock:
    + 	inode_unlock(inode);
    + 	goto out;
    + }
    +@@ fs/verity/enable.c: int fsverity_ioctl_enable(struct file *filp, const void __user *uarg)
    + 	if (err)
    + 		return err;
    + 	/*
    +-	 * __kernel_read() is used while building the Merkle tree.  So, we can't
    +-	 * allow file descriptors that were opened for ioctl access only, using
    ++	 * We need to read the file data while building the Merkle tree, so
    ++	 * reject file descriptors that were opened for ioctl access only using
    + 	 * the special nonstandard access mode 3.  O_RDONLY only, please!
    + 	 */
    + 	if (!(filp->f_mode & FMODE_READ))
    +
    + ## include/linux/fsverity.h ##
    +@@ include/linux/fsverity.h: struct fsverity_operations {
    + 	 * @filp: a readonly file descriptor for the file
    + 	 *
    + 	 * The filesystem must do any needed filesystem-specific preparations
    +-	 * for enabling verity, e.g. evicting inline data.  It also must return
    +-	 * -EBUSY if verity is already being enabled on the given file.
    ++	 * for enabling verity, e.g. evicting inline data.
    + 	 *
    + 	 * i_rwsem is held for write.
    + 	 *
    +@@ include/linux/fsverity.h: struct fsverity_operations {
    + 	 * the on-disk inode.  Finally, on success (only when rollback is no
    + 	 * longer possible!) it must set S_VERITY in the VFS inode.
    + 	 *
    +-	 * i_rwsem is held for write, but it may have been dropped between
    +-	 * ->begin_enable_verity() and ->end_enable_verity().
    ++	 * i_rwsem is held for write continuously from ->begin_enable_verity()
    ++	 * through ->end_enable_verity().
    + 	 *
    + 	 * Return: 0 on success, -errno on failure
    + 	 */
    +@@ include/linux/fsverity.h: struct fsverity_operations {
    + 	 * @digest_size: size of zero_digest, in bytes
    + 	 *
    + 	 * This is only called between ->begin_enable_verity() and
    +-	 * ->end_enable_verity().
    ++	 * ->end_enable_verity(), with i_rwsem held for write.
    + 	 *
    + 	 * Return: 0 on success, -errno on failure
    + 	 */
 2:  1f104902e2f4 =  2:  d87ff87c3a70 fs: constify inode argument of inode_state_read_once()
 3:  acf090f5f257 =  3:  f3ef4a320cc2 fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
 4:  d64d72eda867 !  4:  a241952b67ed fs,fsverity: add I_VERITY_BUILDING inode state flag
    @@ Commit message
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
         Reviewed-by: Christoph Hellwig <hch@lst.de>
     
    + ## Documentation/filesystems/fsverity.rst ##
    +@@ Documentation/filesystems/fsverity.rst: FS_IOC_ENABLE_VERITY can fail with the following errors:
    + - ``EACCES``: the process does not have write access to the file
    + - ``EBADF``: the file descriptor is not open for reading
    + - ``EBADMSG``: the builtin signature is malformed
    ++- ``EBUSY``: this ioctl is already running on the file
    + - ``EEXIST``: the file already has verity enabled
    + - ``EFAULT``: the caller provided inaccessible memory
    + - ``EFBIG``: the file is too large to enable verity on
    +
      ## fs/verity/enable.c ##
     @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
      
    - 	/*
    - 	 * Start enabling verity on this file, serialized by the inode lock.
    --	 * Fail if verity is already enabled or is already being enabled.
    -+	 * Fail if verity is already enabled or is already being enabled. Set
    -+	 * I_VERITY_BUILDING inode runtime flag which will be cleared when
    -+	 * enablement succeeded or rolled back.
    - 	 */
    - 	inode_lock(inode);
    --	if (IS_VERITY(inode))
    -+	if (IS_VERITY(inode)) {
    - 		err = -EEXIST;
    --	else
    -+	} else if (fsverity_is_building(inode)) {
    + 	trace_fsverity_enable(inode, &params);
    + 
    ++	if (fsverity_is_building(inode)) {
     +		err = -EBUSY;
    -+	} else {
    - 		err = vops->begin_enable_verity(filp);
    -+		if (!err) {
    -+			spin_lock(&inode->i_lock);
    -+			inode_state_set(inode, I_VERITY_BUILDING);
    -+			spin_unlock(&inode->i_lock);
    -+		}
    ++		goto out;
     +	}
    - 	inode_unlock(inode);
    ++
    + 	/*
    + 	 * Hold the inode lock continuously from ->begin_enable_verity() through
    + 	 * ->end_enable_verity().  This serializes concurrent enables, and it
    + 	 * excludes operations that deny_write_access() doesn't, i.e. ones that
    + 	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
    + 	 * It's also required because ->write_merkle_tree_block() may do
    +-	 * buffered writes to the pagecache.
    ++	 * buffered writes to the pagecache. Set I_VERITY_BUILDING inode runtime
    ++	 * flag which will be cleared when enablement succeeded or rolled back.
    + 	 */
    + 	err = inode_lock_killable(inode);
      	if (err)
    - 		goto out;
     @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    - 	 */
    - 	inode_lock(inode);
    + 		goto out_unlock;
    + 	}
    + 	err = vops->begin_enable_verity(filp);
    +-	if (err)
    ++	if (!err) {
    ++		spin_lock(&inode->i_lock);
    ++		inode_state_set(inode, I_VERITY_BUILDING);
    ++		spin_unlock(&inode->i_lock);
    ++	} else {
    + 		goto out_unlock;
    ++	}
    + 
    + 	/* Build the Merkle tree. */
    + 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 
    + 	/* Tell the filesystem to finish enabling verity on the file. */
      	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
     +	spin_lock(&inode->i_lock);
     +	inode_state_clear(inode, I_VERITY_BUILDING);
     +	spin_unlock(&inode->i_lock);
    - 	inode_unlock(inode);
      	if (err) {
      		fsverity_err(inode, "%ps() failed with err %d",
    + 			     vops->end_enable_verity, err);
     @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
      rollback:
    - 	inode_lock(inode);
      	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
    + out_unlock:
     +	spin_lock(&inode->i_lock);
     +	inode_state_clear(inode, I_VERITY_BUILDING);
     +	spin_unlock(&inode->i_lock);
    @@ include/linux/fs.h: enum inode_state_flags_enum {
     
      ## include/linux/fsverity.h ##
     @@ include/linux/fsverity.h: struct fsverity_operations {
    - 	 * @filp: a readonly file descriptor for the file
    - 	 *
    - 	 * The filesystem must do any needed filesystem-specific preparations
    --	 * for enabling verity, e.g. evicting inline data.  It also must return
    --	 * -EBUSY if verity is already being enabled on the given file.
    -+	 * for enabling verity, e.g. evicting inline data.
    - 	 *
    - 	 * i_rwsem is held for write.
    - 	 *
    -@@ include/linux/fsverity.h: struct fsverity_operations {
    - 	 * i_rwsem is held for write, but it may have been dropped between
    - 	 * ->begin_enable_verity() and ->end_enable_verity().
    + 	 * i_rwsem is held for write continuously from ->begin_enable_verity()
    + 	 * through ->end_enable_verity().
      	 *
     +	 * I_VERITY_BUILDING flag is set for the duration of the enablement. The
     +	 * flag is set right after ->begin_enable_verity() is done and cleared
 5:  df4c5d448fdf !  5:  85c8b4d5a532 iomap: use fsverity_is_building() to check for fsverity IO
    @@ Commit message
         was indicated by stale iomap flag on the IO, now we can check the inode
         instead.
     
    +    Fixes: 63e242afa466 ("iomap: introduce IOMAP_F_FSVERITY and teach writeback to handle fsverity")
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
         Reviewed-by: Christoph Hellwig <hch@lst.de>
     
 6:  6c815a9cdd91 =  6:  2d977799d68b btrfs: use I_VERITY_BUILDING instead of private flags
 7:  9d4b505cda93 =  7:  7d8d49379b0a ext4: use I_VERITY_BUILDING instead of private flags
 8:  0f962773dfc0 =  8:  38ac1577a51c f2fs: use I_VERITY_BUILDING instead of private flags
 -:  ------------ >  9:  82154c99e3d8 iomap: zero uninitialized region marked uptodate
 1:  d54761a2a2b0 ! 10:  1415717170c2 fs-verity support for XFS with post EOF merkle tree
    @@ Metadata
     Author: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## Commit message ##
    -    fs-verity support for XFS with post EOF merkle tree
    -
    -    Hi all,
    -
    -    This series add fsverity support to XFS. This series include more
    -    changes to the common code:
    -
    -    - No-op'ing FS_VERITY_FL in FS_IOC_SETFLAGS ioctl()
    -    - Runtime fsverity construction flag on inode
    -
    -    The second part of the patchset is fsverity support for XFS.
    -
    -    Testing of the common changes
    -    -g verity passes for all fs, except btrfs/277 and btrfs+generic/574.
    -
    -    The btrfs/277 seems to fail due to difference between what kernel
    -    and userspace versions support (btrfs-progs v7.1 doesn't seem to
    -    support latest streams v3).
    -
    -    The generic/574 on BTRFS fails only for 1024 block size no matter
    -    the change (fails on v7.3 too). I haven't checked why.
    -
    -    Patches without review:
    -    [PATCH v21 08/23] xfs: introduce fsverity on-disk changes
    -    [PATCH v21 12/23] xfs: handle fsverity I/O in write/read path
    -    [PATCH v21 13/23] xfs: use read ioend for fsverity data verification
    -    [PATCH v21 14/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten
    -    [PATCH v21 16/23] xfs: add fs-verity support
    -    [PATCH v21 20/23] xfs: check and repair the verity inode flag state
    -    [PATCH v21 22/23] xfs: reject reflinks that would modify fsverity
    -    [PATCH v21 23/23] xfs: enable ro-compat fs-verity flag
    -
    -    This series based on v7.4-rc6
    -
    -    kernel:
    -    https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfs-linux.git/log/?h=fsverity
    -
    -    xfsprogs:
    -    https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfsprogs-dev.git/log/?h=fsverity
    -
    -    xfstests:
    -    https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfstests-dev.git/log/?h=fsverity
    -
    -    v20:
    -    https://lore.kernel.org/all/20261202165653.767961-1-aalbersh@kernel.org/
    -
    -    v19:
    -    https://lore.kernel.org/fsverity/20261120155752.192025-1-aalbersh@kernel.org/T/#t
    -
    -    v18:
    -    https://lore.kernel.org/fsverity/20261102144147.2393369-1-aalbersh@kernel.org/T/#t
    -
    -    v17:
    -    https://lore.kernel.org/fsverity/20261002223705.2175542-1-aalbersh@kernel.org/T/#u
    -
    -    v16:
    -    https://lore.kernel.org/fsverity/arJC542mXklAeswE@aalbersh-thinkpadx1carbongen13.rmtcz.csb/T/#t
    -
    -    v15:
    -    https://lore.kernel.org/fsverity/20260817070240.GA17371@lst.de/T/#t
    -
    -    To: ebiggers@kernel.org
    -    To: hch@lst.de
    -    To: Carlos Maiolino <cem@kernel.org>
    -    To: fsverity@lists.linux.dev
    -    To: linux-xfs@vger.kernel.org
    -
    -    Cc: linux-fsdevel@vger.kernel.org
    -    Cc: david@fromorbit.com
    -
    -    ---
    -    Changes in v21:
    -    - Allocate fsverity ioends before sending BIO
    -    - Update ext4 KUnit test to I_VERITY_BUILDING flag
    -    - Add on-disk inode size check for fsverity inodes
    -    - Offload on-disk fsverity check to the xfs_dinode_verify_verity() helper
    -    - Add checks for incompatiblity of metadata inodes and fsverity
    -    - Minor headers clean-up
    -    - Fix issue with overflow metadata offset on healthy files
    -    - Minor updates commit messages and comments
    -    - Optimize __xfs_bunmapi() a bit to not count skipped extents
    -    - Remove check for too small descriptor; already checked in common code
    -    - Add xfs_ioctl_setattr_check_verity() helper
    -    - Add extent size checks in vfs_fileattr_set
    -    - xfs_repair: remove fsverity flag on metadata inodes
    -    - xfs_repair: Don't zap fsverity metadata on metadata inodes
    -    - Forbid clone/dedupe reflink operation on fsverity inodes
    -    - Guard XFS_SB_FEAT_RO_COMPAT_VERITY with CONFIG_FS_VERITY=y
    -    Changes in v20:
    -    - Merge with common fsverity code changes patchset
    -    - Add a fix for S_APPEND
    -    - Comments and commit message updates
    -    - Convert WARN in writeback into strict check for folio position
    -    - In xfs scrub/repair zap fsverity metadata on fsverity flag removal
    -    - Treat EINVAL and EFBIG as reason to repair fsverity
    -    - xfs scrub/repair detect invalid fsverity flag combinations on inode
    -    - Refactor xfs_free_eofblocks() to not clear EOF tag on fsverity inode
    -    - Don't treat buf_size smaller than desc_size as a corruption
    -    - Add a corruption check for too small desc_size
    -    Changes in v19:
    -    - Add guard to forbid use on Zoned devices
    -    - Add a guard against using with LBS (compound pages no-go for fsverity)
    -    - move IOMAP_F_FSVERITY to xfs_bmbt_to_iomap()
    -    - Use I_VERITY_BUILDING instead of XFS inode flag
    -    - Add guard against DAX during fsverity enable
    -    - Change XFS_FSVERITY_LARGEST_FILE to macro for 32-bit kernel check
    -    - Forbid opening too large fsverity files on 32-bit kernels
    -    - xfs_free_eofblocks() doesn't depend on I_VERITY (disk flag instead)
    -    - Keep EOF cleanup tag on inode if fsverity build failed
    -    - Invalidate past EOF page cache in scrub on corrupted inodes
    -    - Remove past EOF extents in scrub on corrupted inodes
    -    Changes in v18:
    -    - Rebase to latest origin/for-next and drop core fsverity patches
    -    - Move truncate_inode_pages() before xfs_trans_alloc()
    -    - Move xfs_fsverity_metadata_offset() to libxfs as used in xfs_bmap.c
    -    Changes in v17:
    -    - Add mempool for fsverity ioends cache
    -    - Add xfs_fsverity_reset_inode() as a common clean up function
    -    - Changed ILOCK_SHARED to ILOCK_EXCL for xfs_bmap_last_extent()
    -    - Swap order of truncate_inode_pages() and ilock() due to ABBA
    -    - Add xfs_fsverity_is_hashes_of_zeroed_blocks() helper
    -    - Removed EINVAL and EFBIG from scrub as ambiguous
    -    Changes in v16:
    -    - Rebase to block/for-next
    -    - Removed work_struct from ioend in favor of kmem_cache structs
    -    - Minor adjustments from v15 review
    -    - Skip written extents in lower level of __xfs_bunmapi()
    -    Changes in v15:
    -    - Pull BIO in task context patches
    -    - Drop flag argument in xfs_free_eofblocks()
    -    - Call xfs_free_eofblocks() on fsverity inodes
    -    - Comments and commit messages updates
    -    - Rebased to v7.2-rc7
    -    - Dropped patch for fsverity_fill_zerohash() with highmem optimization
    -    Changes in v14:
    -    - Rebase to lazy-bounce@hch-misc
    -    - Adjust read ioends to BIO in task context flow
    -    - MMAPLOCK/sb_internal deadlock fix reported by sashiko
    -    - Add missing delalloc clean up in verity_end_enable
    -    - Use xfs_free_eofblocks() instead of writing own clean up routine
    -    - Modify xfs_free_eofblocks() to be able to clean unwritten only
    -    - Dropped fix patch for truncate/set_size check
    -    - Various minor code and #include rearrangements for bisecting
    -    Changes in v13:
    -    - Hoisted statx reporting to common code
    -    - Added read ioend sorted for worker self-deadlock fix
    -    - Adjusted fsverity flags in zoned write path
    -    Changes in v12:
    -    - Refactored xfs_fsverity_cancel_unwritten()
    -    - Switched to using inode_set_flags()
    -    - Add a lock for COW fork reading
    -    - Add pagecache truncation in cleanup path
    -    - Added ERANGE and EBADMSG to fsverity scrub handling
    -    - Add missing XFS_FSVERITY_CONSTRUCTION in various xfs_iomap
    -    - Rebase to -rc3
    -    Changes in v11:
    -    - Drop wrong overlayfs patch
    -    - Drop already merged iomap and fsverity patches
    -    - Update to I_INO() use instead of ip->i_ino
    -    - Sashiko.dev fixes. See list of issues below.
    -    Changes in v10:
    -    - Rebase to v7.1-rc3 with relevant adjustments
    -    - Initialize ioend->io_vi to NULL to not get write work onto verity wq
    -    - Range diff below
    -    Changes in v9:
    -    - Fix fsverity_fill_zerohash() parameter names
    -    - A few fixes found by sashiko.dev:
    -            - Replace ip->i_mount->m_attr_geo->blksize with m_sb.sb_blocksize
    -            - Don't call xfs_trans_cancel() after xfs_trans_commit() in
    -              xfs_fsverity_end_enable()
    -            - Call xfs_fsverity_delete_metadata() if verity enable failed
    -            - Change start/end type from xfs_fileoff_t to loff_t
    -            - Return xfs_trans_commit() error from
    -              xfs_fsverity_cancel_unwritten()
    -    Changes in v8:
    -    - Return fsverity_ensure_verity_info() errors from
    -      ovl_ensure_verity_loaded()
    -    Changes in v7:
    -    - Move kerneldoc to fsverity_ensure_verity_info() definition
    -    - Drop patch adding XFS traces
    -    - Fix overly long line in the comment
    -    - Make order of fserror and fsverity_error consistent
    -    - Add overlay patch converting to fsverity_ensure_verity_info()
    -    Changes in v6:
    -    - Removed stub for fsverity_ensure_verity_info() as it's optimized out
    -    - Rename fsverity_folio_zero_hash() to fsverify_fill_zerohash()
    -    - Merge patches 8 to 10 into one
    -    - Merge patch gerating zero_hash and fsverity_fill_zerohash() into one
    -    - Add kerneldoc to fsverity_ensure_verity_info()
    -    - Add comments to iomap_block_needs_zeroing()
    -    Changes in v5:
    -    - Add fserror_report_data_lost() for data blocks in page spanning EOF
    -    - Issue fsverity metadata readahead in data readahead
    -    - iomap_fsverity_write() return type fix
    -    - Use of S_ISREG(mode)
    -    - Make 65536 #define instead of open-coded
    -    - Use transaction per unwritten extent removal
    -    - Fetch fsverity_info for all fsverity metadata
    -    - Revert fsverity_folio_zero_hash() stub as used in iomap
    -    - Extend cancel_unwritten to whole file range to remove cow leftovers
    -    - Drop delayed allocation on the COW fork on fsverity completion
    -    Changes in v4:
    -    - Use fserror interface in fsverity instead of fs callback
    -    - Hoist pagecache_read from f2fs/ext4 to fsverity
    -    - Refactor iomap code
    -    - Fetch fsverity_info only for file data and merkle tree holes
    -    - Do not disable preallocation, remove unwritten extents instead
    -    - Offload fsverity hash I/O to fsverity workqueue in read path
    -    - Store merkle tree at round_up(i_size, 64k)
    -    - Add a spacing between merkle tree and fsverity descriptor as next 64k
    -      aligned block
    -    - Squash helpers into first user commits
    -    - Squash on-disk format changes into single commit
    -    - Drop different offset for pagecache/on-disk
    -    - Don't zero out pages in higher order folios in write path
    -    - Link to v3: https://lore.kernel.org/fsverity/20260217231937.1183679-1-aalbersh@kernel.org/T/#t
    -    Changes in v3:
    -    - Different on-disk and pagecache offset
    -    - Use read path ioends
    -    - Switch to hashtable fsverity info
    -    - Synthesize merkle tree blocks full of zeroes
    -    - Other minor refactors
    -    - Link to v2: https://lore.kernel.org/fsverity/20260114164210.GO15583@frogsfrogsfrogs/T/#t
    -    Changes in v2:
    -    - Move to VFS interface for merkle tree block reading
    -    - Drop patchset for per filesystem workqueues
    -    - Change how offsets of the descriptor and tree metadata is calculated
    -    - Store fs-verity descriptor in data fork side by side with merkle tree
    -    - Simplify iomap changes, remove interface for post eof read/write
    -    - Get rid of extended attribute implementation
    -    - Link to v1: https://lore.kernel.org/r/20250728-fsverity-v1-0-9e5443af0e34@kernel.org
    +    fsverity: hold shared invalidate_lock over metadata reading
    +
    +    The reading of fsverity metadata, such as fsverity descriptor and
    +    ioctls, should be done under invalidate lock held. The
    +    read_cache_folio() expects mapping->invalidate_lock to be held. Even
    +    though, fsverity inodes are read-only and should not be changed, future
    +    integration with XFS will have repair features which could strip
    +    fsverity metadata. This will require truncating the page cache under
    +    invalidate lock.
    +
    +    Let's hold the lock to serialize it with other inode users.
    +
    +    Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +
    + ## fs/verity/pagecache.c ##
    +@@ fs/verity/pagecache.c: EXPORT_SYMBOL_GPL(fsverity_fill_zerohash);
    + int fsverity_pagecache_read(struct inode *inode, void *buf, size_t count,
    + 			  loff_t pos)
    + {
    ++	struct address_space *mapping = inode->i_mapping;
    ++	int err = 0;
    ++
    ++	filemap_invalidate_lock_shared(mapping);
    + 	while (count) {
    + 		struct folio *folio;
    + 		size_t n;
    + 
    +-		folio = read_mapping_folio(inode->i_mapping, pos >> PAGE_SHIFT,
    +-					 NULL);
    +-		if (IS_ERR(folio))
    +-			return PTR_ERR(folio);
    ++		folio = read_mapping_folio(mapping, pos >> PAGE_SHIFT, NULL);
    ++		if (IS_ERR(folio)) {
    ++			err = PTR_ERR(folio);
    ++			break;
    ++		}
    + 
    + 		n = memcpy_from_file_folio(buf, folio, pos, count);
    + 		folio_put(folio);
    +@@ fs/verity/pagecache.c: int fsverity_pagecache_read(struct inode *inode, void *buf, size_t count,
    + 		pos += n;
    + 		count -= n;
    + 	}
    +-	return 0;
    ++	filemap_invalidate_unlock_shared(mapping);
    ++	return err;
    + }
    + EXPORT_SYMBOL_GPL(fsverity_pagecache_read);
    +
    + ## fs/verity/read_metadata.c ##
    +@@ fs/verity/read_metadata.c: static int fsverity_read_merkle_tree(struct inode *inode,
    + 		struct page *page;
    + 		const void *virt;
    + 
    ++		filemap_invalidate_lock_shared(inode->i_mapping);
    + 		page = vops->read_merkle_tree_page(inode, index);
    ++		filemap_invalidate_unlock_shared(inode->i_mapping);
    + 		if (IS_ERR(page)) {
    + 			err = PTR_ERR(page);
    + 			fsverity_err(inode,
 -:  ------------ > 11:  06a4a261433a xfs: don't read-modify inode flags
 9:  f05153452dd9 ! 12:  1ef078d97ac0 xfs: introduce fsverity on-disk changes
    @@ fs/xfs/libxfs/xfs_sb.c: xfs_sb_version_to_features(
      	if (sbp->sb_features_incompat & XFS_SB_FEAT_INCOMPAT_SPINODES)
     
      ## fs/xfs/xfs_iops.c ##
    +@@ fs/xfs/xfs_iops.c: xfs_inode_should_enable_dax(
    + 	return false;
    + }
    + 
    ++static bool
    ++xfs_inode_should_enable_verity(
    ++	struct xfs_inode *ip)
    ++{
    ++	if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
    ++		return true;
    ++	return false;
    ++}
    ++
    + void
    + xfs_diflags_to_iflags(
    + 	struct xfs_inode	*ip,
     @@ fs/xfs/xfs_iops.c: xfs_diflags_to_iflags(
    + 	if (xflags & FS_XFLAG_NOATIME)
      		flags |= S_NOATIME;
    - 	if (init && xfs_inode_should_enable_dax(ip))
    - 		flags |= S_DAX;
    -+	if (xflags & FS_XFLAG_VERITY)
    -+		flags |= S_VERITY;
    + 	if (init) {
    +-		mask |= S_DAX;
    ++		mask |= (S_DAX | S_VERITY);
    + 		if (xfs_inode_should_enable_dax(ip))
    + 			flags |= S_DAX;
    ++		if (xfs_inode_should_enable_verity(ip))
    ++			flags |= S_VERITY;
    + 	}
      
      	/*
    - 	 * S_DAX can only be set during inode initialization and is never set by
    - 	 * the VFS, so we cannot mask off S_DAX in i_flags.
    - 	 */
    --	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
    -+	inode->i_flags &=
    -+		~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME | S_VERITY);
    - 	inode->i_flags |= flags;
    - }
    - 
     
      ## fs/xfs/xfs_mount.h ##
     @@ fs/xfs/xfs_mount.h: typedef struct xfs_mount {
10:  a53671156651 = 13:  2e86427ee619 xfs: don't allow to enable DAX on fs-verity sealed inode
11:  7d27cedbd690 ! 14:  427a3976f6cb xfs: disable direct read path for fs-verity files
    @@ fs/xfs/xfs_file.c: xfs_file_dio_read(
      	if (mapping_stable_writes(iocb->ki_filp->f_mapping)) {
      		ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next,
      				&xfs_dio_read_bounce_ops, 0, NULL, 0);
    -@@ fs/xfs/xfs_file.c: xfs_file_dax_read(
    - 	struct kiocb		*iocb,
    - 	struct iov_iter		*to)
    - {
    --	struct xfs_inode	*ip = XFS_I(iocb->ki_filp->f_mapping->host);
    -+	struct inode		*inode = iocb->ki_filp->f_mapping->host;
    -+	struct xfs_inode	*ip = XFS_I(inode);
    - 	ssize_t			ret = 0;
    - 
    - 	trace_xfs_file_dax_read(iocb, to);
     @@ fs/xfs/xfs_file.c: xfs_file_dax_read(
      	return ret;
      }
12:  3eea6e4f7e0b ! 15:  0c3bf685918e xfs: don't report dio_mem_align and dio_offset_align for fsverity files
    @@ fs/xfs/xfs_iops.c: xfs_report_dioalign(
     +	 * Return zero alignment values which also mean that DIO is not
     +	 * supported on this file, see statx(2).
     +	 */
    -+	if (fsverity_active(VFS_I(ip)))
    ++	if (fsverity_active(VFS_I(ip)) || fsverity_is_building(VFS_I(ip)))
     +		return;
     +
      	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
13:  85dbd200c015 ! 16:  ade3fffe0a8a xfs: handle fsverity I/O in write/read path
    @@ Commit message
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/xfs/Makefile ##
    -@@ fs/xfs/Makefile: xfs-y				+= $(addprefix libxfs/, \
    - 				   xfs_trans_resv.o \
    - 				   xfs_trans_space.o \
    - 				   xfs_types.o \
    -+				   xfs_verity.o \
    - 				   )
    - # xfs_rtbitmap is shared with libxfs
    - xfs-$(CONFIG_XFS_RT)		+= $(addprefix libxfs/, \
    +@@ fs/xfs/Makefile: xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
    + xfs-$(CONFIG_SYSCTL)		+= xfs_sysctl.o
    + xfs-$(CONFIG_COMPAT)		+= xfs_ioctl32.o
    + xfs-$(CONFIG_EXPORTFS_BLOCK_OPS)	+= xfs_pnfs.o
    ++xfs-$(CONFIG_FS_VERITY)		+= xfs_fsverity.o
    + 
    + # notify failure
    + ifeq ($(CONFIG_MEMORY_FAILURE),y)
     
      ## fs/xfs/libxfs/xfs_bmap.c ##
     @@ fs/xfs/libxfs/xfs_bmap.c: xfs_bmapi_convert_one_delalloc(
    @@ fs/xfs/libxfs/xfs_bmap.c: xfs_bmapi_convert_one_delalloc(
      	if (seq)
      		*seq = READ_ONCE(ifp->if_seq);
     
    - ## fs/xfs/libxfs/xfs_verity.c (new) ##
    -@@
    -+// SPDX-License-Identifier: GPL-2.0
    -+/*
    -+ * Copyright (C) 2026 Red Hat, Inc.
    -+ */
    -+#include "xfs_platform.h"
    -+#include "xfs_fs.h"
    -+#include "xfs_shared.h"
    -+#include "xfs_format.h"
    -+#include "xfs_log_format.h"
    -+#include "xfs_trans_resv.h"
    -+#include "xfs_mount.h"
    -+#include "xfs_inode.h"
    -+#include "xfs_verity.h"
    -+
    -+loff_t
    -+xfs_fsverity_metadata_offset(
    -+	const struct xfs_inode	*ip)
    -+{
    -+	return round_up(i_size_read(VFS_IC(ip)), XFS_FSVERITY_START_ALIGN);
    -+}
    -
    - ## fs/xfs/libxfs/xfs_verity.h (new) ##
    -@@
    -+// SPDX-License-Identifier: GPL-2.0
    -+/*
    -+ * Copyright (C) 2026 Red Hat, Inc.
    -+ */
    -+#ifndef __XFS_VERITY_H__
    -+#define __XFS_VERITY_H__
    -+
    -+#include "xfs_platform.h"
    -+#include <linux/fsverity.h>
    -+
    -+loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
    -+
    -+#endif	/* __XFS_VERITY_H__ */
    -
      ## fs/xfs/xfs_aops.c ##
     @@ fs/xfs/xfs_aops.c: xfs_map_blocks(
      	    isnullstartblock(imap.br_startblock))
    @@ fs/xfs/xfs_aops.c: xfs_zoned_map_blocks(
      	}
      	end_fsb = min(end_fsb, imap.br_startoff + imap.br_blockcount);
     
    - ## fs/xfs/xfs_iomap.c ##
    + ## fs/xfs/xfs_fsverity.c (new) ##
     @@
    - #include "xfs_rtbitmap.h"
    - #include "xfs_icache.h"
    - #include "xfs_zone_alloc.h"
    -+#include "xfs_verity.h"
    - 
    - #define XFS_ALLOC_ALIGN(mp, off) \
    - 	(((off) >> mp->m_allocsize_log) << mp->m_allocsize_log)
    -@@ fs/xfs/xfs_iomap.c: xfs_alert_fsblock_zero(
    - 	return -EFSCORRUPTED;
    - }
    - 
    -+static bool
    -+xfs_iomap_is_fsverity_metadata(
    ++// SPDX-License-Identifier: GPL-2.0
    ++/*
    ++ * Copyright (C) 2026 Red Hat, Inc.
    ++ */
    ++#include "xfs_platform.h"
    ++#include "xfs_fs.h"
    ++#include "xfs_shared.h"
    ++#include "xfs_format.h"
    ++#include "xfs_log_format.h"
    ++#include "xfs_trans_resv.h"
    ++#include "xfs_mount.h"
    ++#include "xfs_inode.h"
    ++#include "xfs_fsverity.h"
    ++
    ++loff_t
    ++xfs_fsverity_metadata_offset(
    ++	const struct xfs_inode	*ip)
    ++{
    ++	return round_up(i_size_read(VFS_IC(ip)), XFS_FSVERITY_START_ALIGN);
    ++}
    ++
    ++bool
    ++xfs_fsverity_is_metadata(
     +	struct xfs_inode	*ip,
     +	loff_t			offset)
     +{
    @@ fs/xfs/xfs_iomap.c: xfs_alert_fsblock_zero(
     +
     +	return true;
     +}
    +
    + ## fs/xfs/xfs_fsverity.h (new) ##
    +@@
    ++// SPDX-License-Identifier: GPL-2.0
    ++/*
    ++ * Copyright (C) 2026 Red Hat, Inc.
    ++ */
    ++#ifndef __XFS_FSVERITY_H__
    ++#define __XFS_FSVERITY_H__
     +
    - u64
    - xfs_iomap_inode_sequence(
    - 	struct xfs_inode	*ip,
    ++#include "xfs_platform.h"
    ++#include <linux/fsverity.h>
    ++
    ++loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
    ++bool xfs_fsverity_is_metadata(struct xfs_inode *ip, loff_t offset);
    ++
    ++#endif	/* __XFS_FSVERITY_H__ */
    +
    + ## fs/xfs/xfs_ioend.h ##
    +@@
    + #ifndef __XFS_IOEND_H
    + #define __XFS_IOEND_H
    + 
    ++#include "xfs_platform.h"
    ++#include "xfs_shared.h"
    ++#include "xfs_format.h"
    ++#include "xfs_inode.h"
    ++#include "xfs_fsverity.h"
    ++
    + /*
    +  * Fast and loose check if this write could update the on-disk inode size.
    +  */
    +-static inline bool xfs_ioend_is_append(struct iomap_ioend *ioend)
    ++static inline bool xfs_ioend_is_append(
    ++	struct iomap_ioend	*ioend)
    + {
    +-	return ioend->io_offset + ioend->io_size >
    +-		XFS_I(ioend->io_inode)->i_disk_size;
    ++	struct xfs_inode	*ip = XFS_I(ioend->io_inode);
    ++
    ++	if (IS_ENABLED(CONFIG_FS_VERITY) &&
    ++	    xfs_fsverity_is_metadata(ip, ioend->io_offset))
    ++		return false;
    ++
    ++	return ioend->io_offset + ioend->io_size > ip->i_disk_size;
    + }
    + 
    + void xfs_end_bio(struct bio *bio);
    +
    + ## fs/xfs/xfs_iomap.c ##
    +@@
    + #include "xfs_rtbitmap.h"
    + #include "xfs_icache.h"
    + #include "xfs_zone_alloc.h"
    ++#include "xfs_fsverity.h"
    + 
    + #define XFS_ALLOC_ALIGN(mp, off) \
    + 	(((off) >> mp->m_allocsize_log) << mp->m_allocsize_log)
     @@ fs/xfs/xfs_iomap.c: xfs_bmbt_to_iomap(
      	struct xfs_inode	*ip,
      	struct iomap		*iomap,
    @@ fs/xfs/xfs_iomap.c: xfs_bmbt_to_iomap(
     +	 * updates and post-EOF folios correctly.  The attr fork uses a separate
     +	 * offset space, so exclude it.
     +	 */
    -+	if (!(iomap_flags & IOMAP_F_XATTR) &&
    -+	    xfs_iomap_is_fsverity_metadata(ip, offset))
    ++	if (IS_ENABLED(CONFIG_FS_VERITY) && !(iomap_flags & IOMAP_F_XATTR) &&
    ++	    xfs_fsverity_is_metadata(ip, offset))
     +		iomap->flags |= IOMAP_F_FSVERITY;
     +
      	/*
14:  ab8b9984d8c9 ! 17:  5b02f0e14e09 xfs: use read ioend for fsverity data verification
    @@ Commit message
         xfs: use read ioend for fsverity data verification
     
         Use read ioends for fsverity verification. The ioends completion is
    -    executed in the BIO completion workqueue context. The data verification
    -    is offloaded to the fsverity workqueue not to deadlock with triggered
    -    metadata reads.
    +    executed in the BIO completion workqueue context while used with block
    +    device integrity. Otherwise, ioends are executed in atomic context. The
    +    data verification is offloaded to the fsverity workqueue not to deadlock
    +    with triggered metadata reads.
     
    -    Pass fsverity_info from iomap context down to the ioend as hashtable
    -    lookups are expensive.
    +    fsverity use additional bio_set to prevent deadlocking with block device
    +    integrity verification under memory pressure.
     
    -    Add a simple helper to check that this is not fsverity metadata but file
    -    data that needs verification.
    +    fsverity data verification could invoke more reads of merkle tree. With
    +    high amount of data verification ioends pending for metadata reads,
    +    mempool could be exhausted. Not to deadlock in this case, fsverity ioend
    +    context is allocated before submitting BIO.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    - ## fs/xfs/Makefile ##
    -@@ fs/xfs/Makefile: xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
    - xfs-$(CONFIG_SYSCTL)		+= xfs_sysctl.o
    - xfs-$(CONFIG_COMPAT)		+= xfs_ioctl32.o
    - xfs-$(CONFIG_EXPORTFS_BLOCK_OPS)	+= xfs_pnfs.o
    -+xfs-$(CONFIG_FS_VERITY)		+= xfs_fsverity.o
    - 
    - # notify failure
    - ifeq ($(CONFIG_MEMORY_FAILURE),y)
    -
      ## fs/xfs/xfs_aops.c ##
     @@
      #include "xfs_ioend.h"
    @@ fs/xfs/xfs_aops.c
      
      struct xfs_writepage_ctx {
      	struct iomap_writepage_ctx ctx;
    -@@ fs/xfs/xfs_aops.c: xfs_bio_submit_read(
    +@@ fs/xfs/xfs_aops.c: xfs_vm_bmap(
    + 	return iomap_bmap(mapping, block, xfs_read_iomap_next);
    + }
    + 
    +-static void
    ++void
    + xfs_bio_submit_read(
    + 	const struct iomap_iter		*iter,
    + 	struct iomap_read_folio_ctx	*ctx)
      {
      	xfs_ioend_submit_read(iter->inode, ctx->read_ctx,
      			ctx->read_ctx_file_offset,
    @@ fs/xfs/xfs_aops.c: static const struct iomap_read_ops xfs_iomap_read_ops = {
     +	loff_t				pos)
      {
      	struct xfs_inode		*ip = XFS_I(mapping->host);
    ++	const struct iomap_read_ops	*ops;
      
    --	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev))
    -+	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev) ||
    -+	    xfs_fsverity_is_file_data(ip, pos))
    ++	/*
    ++	 * fsverity ops must be first to allocate these from fsverity bio_set,
    ++	 * they too could have integrity csum
    ++	 */
    ++	ops = xfs_fsverity_read_ops(ip, pos);
    ++	if (ops)
    ++		return ops;
    + 	if (bdev_has_integrity_csum(xfs_inode_buftarg(ip)->bt_bdev))
      		return &xfs_iomap_read_ops;
      	return &iomap_bio_read_ops;
    - }
     @@ fs/xfs/xfs_aops.c: xfs_vm_read_folio(
      {
      	struct iomap_read_folio_ctx	ctx = { .cur_folio = folio };
    @@ fs/xfs/xfs_aops.c: xfs_vm_readahead(
      }
      
     
    + ## fs/xfs/xfs_aops.h ##
    +@@
    + #ifndef __XFS_AOPS_H__
    + #define __XFS_AOPS_H__
    + 
    ++struct iomap_iter;
    ++struct iomap_read_folio_ctx;
    ++
    + extern const struct address_space_operations xfs_address_space_operations;
    + extern const struct address_space_operations xfs_dax_aops;
    + 
    + int xfs_setfilesize(struct xfs_inode *ip, xfs_off_t offset, size_t size);
    ++void xfs_bio_submit_read(const struct iomap_iter *iter,
    ++		struct iomap_read_folio_ctx *ctx);
    + 
    + #endif /* __XFS_AOPS_H__ */
    +
      ## fs/xfs/xfs_file.c ##
     @@ fs/xfs/xfs_file.c: xfs_dio_read_bounce_submit_io(
      	loff_t			file_offset)
    @@ fs/xfs/xfs_file.c: xfs_dio_read_bounce_submit_io(
      
      static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
     
    - ## fs/xfs/xfs_fsverity.c (new) ##
    + ## fs/xfs/xfs_fsverity.c ##
     @@
    -+// SPDX-License-Identifier: GPL-2.0
    -+/*
    -+ * Copyright (C) 2026 Red Hat, Inc.
    -+ */
    -+#include "xfs_platform.h"
    -+#include "xfs_fs.h"
    -+#include "xfs_shared.h"
    -+#include "xfs_format.h"
    -+#include "xfs_log_format.h"
    -+#include "xfs_trans_resv.h"
    -+#include "xfs_mount.h"
    -+#include "xfs_inode.h"
    -+#include "xfs_fsverity.h"
    + #include "xfs_mount.h"
    + #include "xfs_inode.h"
    + #include "xfs_fsverity.h"
     +#include <linux/fsverity.h>
     +#include <linux/iomap.h>
     +
    @@ fs/xfs/xfs_fsverity.c (new)
     +#define XFS_FSVERITY_IOEND_POOL_MIN	128
     +
     +/*
    ++ * fsverity data reads get their own bio_set instead of sharing
    ++ * iomap_ioend_bioset.  Their bios (and the ioend containing them) stay
    ++ * allocated until verification finishes on the fsverity workqueue, which
    ++ * itself can issue metadata reads through the same iomap read path.  Sharing
    ++ * the bio_set could exhaust its mempool and deadlock.
    ++ */
    ++static struct bio_set xfs_fsverity_bioset;
    ++
    ++#define XFS_FSVERITY_BIOSET_MIN	(4 * (PAGE_SIZE / SECTOR_SIZE))
    ++
    ++static const struct iomap_read_ops xfs_fsverity_iomap_read_ops = {
    ++	.read_folio_range	= iomap_bio_read_folio_range,
    ++	.submit_read		= xfs_bio_submit_read,
    ++	.bio_set		= &xfs_fsverity_bioset,
    ++};
    ++
    ++/*
     + * Back the fsverity ioend allocations with a mempool so that allocating a
     + * verification context from the read submission path cannot fail.  The
     + * allocation must happen before submit_bio(); the bio completion path must
    @@ fs/xfs/xfs_fsverity.c (new)
     +int
     +xfs_fsverity_init(void)
     +{
    -+	return mempool_init_slab_pool(&xfs_fsverity_ioend_pool,
    ++	int error;
    ++
    ++	error = bioset_init(&xfs_fsverity_bioset, XFS_FSVERITY_BIOSET_MIN,
    ++			offsetof(struct iomap_ioend, io_bio),
    ++			BIOSET_NEED_BVECS);
    ++	if (error)
    ++		return error;
    ++	error = mempool_init_slab_pool(&xfs_fsverity_ioend_pool,
     +			XFS_FSVERITY_IOEND_POOL_MIN, xfs_fsverity_ioend_cache);
    ++	if (error)
    ++		bioset_exit(&xfs_fsverity_bioset);
    ++	return error;
     +}
     +
     +void
     +xfs_fsverity_exit(void)
     +{
     +	mempool_exit(&xfs_fsverity_ioend_pool);
    ++	bioset_exit(&xfs_fsverity_bioset);
     +}
     +
     +bool
    @@ fs/xfs/xfs_fsverity.c (new)
     +	return fsverity_active(VFS_IC(ip)) &&
     +			offset < xfs_fsverity_metadata_offset(ip);
     +}
    ++
    ++const struct iomap_read_ops *
    ++xfs_fsverity_read_ops(
    ++	const struct xfs_inode	*ip,
    ++	loff_t			pos)
    ++{
    ++	if (!xfs_fsverity_is_file_data(ip, pos))
    ++		return NULL;
    ++	return &xfs_fsverity_iomap_read_ops;
    ++}
    + 
    + loff_t
    + xfs_fsverity_metadata_offset(
     
    - ## fs/xfs/xfs_fsverity.h (new) ##
    + ## fs/xfs/xfs_fsverity.h ##
     @@
    -+// SPDX-License-Identifier: GPL-2.0
    -+/*
    -+ * Copyright (C) 2026 Red Hat, Inc.
    -+ */
    -+#ifndef __XFS_FSVERITY_H__
    -+#define __XFS_FSVERITY_H__
    -+
    -+#include "xfs_platform.h"
    -+#include "xfs_verity.h"
    + #define __XFS_FSVERITY_H__
    + 
    + #include "xfs_platform.h"
    +-#include <linux/fsverity.h>
     +#include <linux/iomap.h>
     +#include <linux/mempool.h>
     +
    @@ fs/xfs/xfs_fsverity.h (new)
     +int xfs_fsverity_init(void);
     +void xfs_fsverity_exit(void);
     +bool xfs_fsverity_is_file_data(const struct xfs_inode *ip, loff_t offset);
    ++const struct iomap_read_ops *xfs_fsverity_read_ops(
    ++		const struct xfs_inode *ip, loff_t pos);
     +#else
     +static inline int xfs_fsverity_init(void)
     +{
    @@ fs/xfs/xfs_fsverity.h (new)
     +{
     +	return false;
     +}
    ++static inline const struct iomap_read_ops *
    ++xfs_fsverity_read_ops(const struct xfs_inode *ip, loff_t pos)
    ++{
    ++	return NULL;
    ++}
     +#endif	/* CONFIG_FS_VERITY */
     +
     +struct xfs_fsverity_ioend {
    @@ fs/xfs/xfs_fsverity.h (new)
     +
     +extern struct kmem_cache *xfs_fsverity_ioend_cache;
     +extern mempool_t xfs_fsverity_ioend_pool;
    -+
    -+#endif	/* __XFS_FSVERITY_H__ */
    + 
    + loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
    + bool xfs_fsverity_is_metadata(struct xfs_inode *ip, loff_t offset);
     
      ## fs/xfs/xfs_ioend.c ##
     @@
    @@ fs/xfs/xfs_ioend.c: xfs_end_io_read(
      		}
      	}
      
    +-	iomap_finish_ioends(ioend, error);
     +	/*
     +	 * fsverity verification can issue metadata reads. With block device
     +	 * integrity those reads end up here on the same workqueue. Offload
    @@ fs/xfs/xfs_ioend.c: xfs_end_io_read(
     +	 */
     +	if (IS_ENABLED(CONFIG_FS_VERITY) && fsv_ioend) {
     +		ioend->io_private = NULL;
    ++		/*
    ++		 * Let's not hold integrity payload over fsverity verification,
    ++		 * we don't need it anymore and holding it under memory
    ++		 * preassure could exhaust/deadlock mempool.
    ++		 */
    ++		if (bio_integrity(bio))
    ++			fs_bio_integrity_free(bio);
     +		if (!error) {
     +			fsverity_enqueue_verify_work(&fsv_ioend->work);
     +			return;
    @@ fs/xfs/xfs_ioend.c: xfs_end_io_read(
     +		mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
     +	}
     +
    - 	iomap_finish_ioends(ioend, error);
    ++	if (!bio_complete_in_task(bio))
    ++		iomap_finish_ioends(ioend, error);
      }
      
    + void
     @@ fs/xfs/xfs_ioend.c: xfs_ioend_submit_read(
      	struct inode		*inode,
      	struct bio		*bio,
    @@ fs/xfs/xfs_ioend.c: xfs_ioend_submit_read(
      	}
      
     +	/*
    -+	 * Allocate the verification context before submission.  The bio
    -+	 * completion handler can run from the bio completion workqueue,
    -+	 * which must never block on the mempool: pool elements are only
    -+	 * returned by fsverity workqueue workers, and those can be waiting
    -+	 * for metadata I/O whose completion depends on the bio completion
    -+	 * workqueue.
    ++	 * The bio completion handler must never block on the mempool. Pool
    ++	 * elements are only returned by fsverity workqueue workers, and those
    ++	 * can be waiting for metadata I/O whose completion depends on the bio
    ++	 * completion workqueue.
     +	 */
     +	if (IS_ENABLED(CONFIG_FS_VERITY) && vi &&
     +	    xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
    @@ fs/xfs/xfs_ioend.c: xfs_ioend_submit_read(
      	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
      		fs_bio_integrity_alloc(bio);
      	bio->bi_end_io = xfs_end_io_read;
    +-	bio_set_flag(bio, BIO_COMPLETE_IN_TASK);
    ++	/*
    ++	 * Integrity verification and direct I/O completion require task
    ++	 * context.  Buffered fsverity reads without integrity only enqueue
    ++	 * verification work, which is safe from atomic context, so let them
    ++	 * complete directly and avoid the extra bio completion workqueue hop
    ++	 * before the high priority fsverity workqueue.
    ++	 */
    ++	if (ioend_flags & (IOMAP_IOEND_INTEGRITY | IOMAP_IOEND_DIRECT))
    ++		bio_set_flag(bio, BIO_COMPLETE_IN_TASK);
    + 	submit_bio(bio);
    + }
    + 
     
      ## fs/xfs/xfs_ioend.h ##
     @@
    - #ifndef __XFS_IOEND_H
    - #define __XFS_IOEND_H
    + #include "xfs_inode.h"
    + #include "xfs_fsverity.h"
      
     +#include <linux/fsverity.h>
     +
      /*
       * Fast and loose check if this write could update the on-disk inode size.
       */
    -@@ fs/xfs/xfs_ioend.h: static inline bool xfs_ioend_is_append(struct iomap_ioend *ioend)
    +@@ fs/xfs/xfs_ioend.h: static inline bool xfs_ioend_is_append(
      
      void xfs_end_bio(struct bio *bio);
      void xfs_ioend_submit_read(struct inode *inode, struct bio *bio,
15:  8d4e5e6788a1 ! 18:  aefca0f9283e xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()
    @@ Commit message
         unwritten extents on fsverity inodes.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/xfs/libxfs/xfs_bmap.c ##
     @@ fs/xfs/libxfs/xfs_bmap.c: __xfs_bunmapi(
16:  79d1f6940427 ! 19:  5610d7612c53 xfs: don't remove written extents past EOF on fsverity inodes
    @@ Commit message
         read-only and won't be changed anymore, none of these unwritten extents
         or preallocations in post EOF region will be used.
     
    -    Inodes which are undergoing merkle tree construction or have fsverity
    -    enabled need to be skipped in case reclaim takes place.
    -
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
         Reviewed-by: Christoph Hellwig <hch@lst.de>
     
    @@ fs/xfs/xfs_bmap_util.c: xfs_can_free_eofblocks(
      
     +	/*
     +	 * Don't clean fsverity inodes as they already have been cleaned up and
    -+	 * are read-only. Skip inodes which have merkle tree being built, the
    -+	 * merkle tree is written beyond EOF. Skip inodes which have
    -+	 * XFS_DIFLAG2_VERITY in case this kernel has fsverity disabled.
    ++	 * are read-only
     +	 */
    -+	if (fsverity_active(VFS_IC(ip)) ||
    -+	    fsverity_is_building(VFS_I(ip)) ||
    -+	    ip->i_diflags2 & XFS_DIFLAG2_VERITY)
    ++	if (fsverity_active(VFS_IC(ip)) || ip->i_diflags2 & XFS_DIFLAG2_VERITY)
     +		return false;
     +
      	/*
    @@ fs/xfs/xfs_bmap_util.c: xfs_free_eofblocks(
      	if (error)
      		goto err_cancel;
      
    -
    - ## fs/xfs/xfs_icache.c ##
    -@@
    - #include "xfs_da_format.h"
    - #include "xfs_dir2.h"
    - #include "xfs_metafile.h"
    --
    -+#include <linux/fsverity.h>
    - #include <linux/iversion.h>
    - 
    - /* Radix tree tags for incore inode tree. */
    -@@ fs/xfs/xfs_icache.c: xfs_inode_free_eofblocks(
    - 	if (xfs_can_free_eofblocks(ip))
    - 		return xfs_free_eofblocks(ip);
    - 
    -+	/*
    -+	 * The above xfs_free_eofblocks() is skipped for inodes with fsverity
    -+	 * tree is being built. However, we don't want to clear EOF tag in this
    -+	 * case. If building the tree fails, inode will have EOF blocks which
    -+	 * needs removal.
    -+	 */
    -+	if (fsverity_is_building(VFS_IC(ip)))
    -+		return 0;
    -+
    - 	/* inode could be preallocated */
    - 	trace_xfs_inode_free_eofblocks_invalid(ip);
    - 	xfs_inode_clear_eofblocks_tag(ip);
17:  fcda550b5b50 ! 20:  e0807ec8d3cd xfs: add fs-verity support
    @@ Commit message
     
         The metadata building starts with flushing pagecache and cleaning up any
         residue extents past EOF. Over whole initialization period
    -    I_VERITY_BUILDING indicates that merkle tree building is in progress. No
    -    iolock is held over this period. After core fsverity code done with
    -    building the tree, XFS stores verity descriptor, then flushes page cache
    -    again, then pro-actively remove any delayed allocation and unwritten
    -    extents past EOF and ends up with setting inode on-disk flag
    -    (XFS_DIFLAG2_VERITY).
    +    I_VERITY_BUILDING indicates that merkle tree building is in progress.
    +    After core fsverity code done with building the tree, XFS stores verity
    +    descriptor, then flushes page cache again, then pro-actively remove any
    +    delayed allocation and unwritten extents past EOF and ends up with
    +    setting inode on-disk flag (XFS_DIFLAG2_VERITY).
     
         The descriptor is stored in a new block aligned to 64k after the last
         Merkle tree block. The size of the descriptor is stored at the end of
    @@ fs/xfs/xfs_fsverity.c
      
      struct kmem_cache *xfs_fsverity_ioend_cache;
      mempool_t xfs_fsverity_ioend_pool;
    -@@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
    - 	return fsverity_active(VFS_IC(ip)) &&
    - 			offset < xfs_fsverity_metadata_offset(ip);
    +@@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_metadata(
    + 
    + 	return true;
      }
     +
     +/*
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +	struct xfs_bmbt_irec	rec;
     +	int			is_empty;
     +	uint32_t		blocksize = i_blocksize(VFS_I(ip));
    -+	xfs_fileoff_t		last_block_offset;
    ++	xfs_off_t		last_block_offset;
     +
     +	/*
     +	 * fs-verity cannot be used when the filesystem block size exceeds the
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +	 * Make sure we can open large file on a 32-bit kernel
     +	 */
     +	if (rec.br_startoff + rec.br_blockcount >
    -+			XFS_B_TO_FSB(mp, inode->i_sb->s_maxbytes))
    ++			XFS_B_TO_FSBT(mp, inode->i_sb->s_maxbytes))
    ++		return -EFBIG;
    ++	if (XFS_B_TO_FSB(mp, inode->i_size) >
    ++			XFS_FSVERITY_LARGEST_FILE_FSB(mp))
     +		return -EFBIG;
     +
     +	last_block_offset =
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +	return error;
     +}
     +
    -+static int
    -+xfs_fsverity_reset_inode(
    -+	struct xfs_inode	*ip)
    -+{
    -+	int			error;
    -+	struct xfs_mount	*mp = ip->i_mount;
    -+	struct xfs_trans	*tp;
    -+
    -+	error = xfs_fsverity_delete_metadata(ip);
    -+	if (error)
    -+		return error;
    -+
    -+	/*
    -+	 * First, let's clean in-memory fsverity flag and then reset it on the
    -+	 * disk
    -+	 */
    -+	inode_set_flags(VFS_I(ip), 0, S_VERITY);
    -+
    -+	/*
    -+	 * Set fsverity inode flag
    -+	 */
    -+	error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_ichange,
    -+			0, 0, false, &tp);
    -+	if (error)
    -+		return error;
    -+
    -+	ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    -+
    -+	xfs_trans_log_inode(tp, ip, XFS_ILOG_CORE);
    -+	xfs_trans_set_sync(tp);
    -+
    -+	error = xfs_trans_commit(tp);
    -+	xfs_iunlock(ip, XFS_ILOCK_EXCL);
    -+	return error;
    -+}
    -+
     +/*
     + * Prepare to enable fsverity by clearing old metadata.
     + */
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +		return -EFBIG;
     +
     +	/*
    ++	 * A pNFS client holding a layout can write to the file and commit
    ++	 * those writes, including extending i_size.  It could also keep
    ++	 * using the post-EOF blocks we're about to free.  Start recalling any
    ++	 * layouts and let userspace retry once they're returned.  We can't
    ++	 * wait for the recall here as that requires dropping the IOLOCK.  No
    ++	 * new layouts can be handed out while we hold the IOLOCK, and once
    ++	 * S_VERITY is set xfs_fs_map_blocks() refuses them.
    ++	 */
    ++	error = break_layout(inode, false);
    ++	if (error == -EWOULDBLOCK)
    ++		return -ETXTBSY;
    ++	if (error)
    ++		return error;
    ++
    ++	/*
     +	 * Flush pagecache before building Merkle tree. Inode is locked and no
     +	 * further writes will happen to the file except fsverity metadata
     +	 */
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +	ip->i_diflags2 |= XFS_DIFLAG2_VERITY;
     +
     +	xfs_trans_log_inode(tp, ip, XFS_ILOG_CORE);
    -+	xfs_trans_set_sync(tp);
    ++	if (xfs_has_wsync(mp))
    ++		xfs_trans_set_sync(tp);
     +
     +	error = xfs_trans_commit(tp);
    ++	if (error)
    ++		ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
     +	xfs_iunlock(ip, XFS_ILOCK_EXCL);
     +	if (error)
     +		goto out;
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +	return error;
     +
     +out:
    -+	error2 = xfs_fsverity_reset_inode(ip);
    ++	error2 = xfs_fsverity_delete_metadata(ip);
     +	if (error2)
     +		xfs_alert(ip->i_mount,
     +"ino 0x%llx failed to clean up new fsverity metadata, err %d",
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     
      ## fs/xfs/xfs_fsverity.h ##
     @@
    + 
      #include "xfs_platform.h"
    - #include "xfs_verity.h"
      #include <linux/iomap.h>
     +#include <linux/fsverity.h>
      #include <linux/mempool.h>
    @@ fs/xfs/xfs_ioctl.c: xfs_ioctl_setattr_check_projid(
     +	struct file_kattr	*fa)
     +{
     +	struct xfs_mount	*mp = ip->i_mount;
    -+	bool			verity = IS_VERITY(VFS_IC(ip)) ||
    -+			(ip->i_diflags2 & XFS_DIFLAG2_VERITY);
     +
    -+	if (!verity && !fsverity_is_building(VFS_I(ip)))
    ++	if (!(IS_VERITY(VFS_IC(ip)) || (ip->i_diflags2 & XFS_DIFLAG2_VERITY)))
     +		return 0;
     +
     +	if (fa->fsx_xflags & FS_XFLAG_DAX &&
    @@ fs/xfs/xfs_mount.h: __XFS_HAS_FEAT(nouuid, NOUUID)
      #define __XFS_IS_OPSTATE(name, NAME) \
      static inline bool xfs_is_ ## name (struct xfs_mount *mp) \
     
    + ## fs/xfs/xfs_pnfs.c ##
    +@@
    + #include "xfs_iomap.h"
    + #include "xfs_pnfs.h"
    + #include <linux/exportfs_block.h>
    ++#include <linux/fsverity.h>
    + 
    + /*
    +  * Ensure that we do not have any outstanding pNFS layouts that can be used by
    +@@ fs/xfs/xfs_pnfs.c: xfs_fs_map_blocks(
    + 	if (XFS_IS_REALTIME_INODE(ip))
    + 		goto out_unlock;
    + 
    ++	/*
    ++	 * Don't hand out layouts for fs-verity files.  Clients doing I/O
    ++	 * directly to the block device would bypass fs-verity.  A concurrent
    ++	 * enable holds the IOLOCK for write until the Merkle tree has been
    ++	 * built, so by the time we get here S_VERITY reflects the final state.
    ++	 */
    ++	if (fsverity_active(inode))
    ++		goto out_unlock;
    ++
    + 	/*
    + 	 * The pNFS block layout spec actually supports reflink like
    + 	 * functionality, but the Linux pNFS server doesn't implement it yet.
    +@@ fs/xfs/xfs_pnfs.c: xfs_fs_commit_blocks(
    + 
    + 	xfs_ilock(ip, XFS_IOLOCK_EXCL);
    + 
    ++	/*
    ++	 * Layouts are never handed out for fs-verity files, but one granted
    ++	 * before enablement started can still be committed.  Don't let it
    ++	 * change the size or the block mappings of a verity file.  A
    ++	 * concurrent enable holds the IOLOCK for write until the Merkle tree
    ++	 * has been built, so S_VERITY reflects the final state here.
    ++	 */
    ++	if (fsverity_active(inode)) {
    ++		error = -ENXIO;
    ++		goto out_drop_iolock;
    ++	}
    ++
    + 	size = i_size_read(inode);
    + 	if (new_size > size) {
    + 		update_isize = true;
    +
    + ## fs/xfs/xfs_reflink.c ##
    +@@
    + #include "xfs_errortag.h"
    + #include "xfs_error.h"
    + 
    ++#include <linux/fsverity.h>
    ++
    + /*
    +  * Copy on Write of Shared Blocks
    +  *
    +@@ fs/xfs/xfs_reflink.c: xfs_reflink_remap_prep(
    + 
    + 	/* Check file eligibility and prepare for block sharing. */
    + 	ret = -EINVAL;
    ++
    ++	/*
    ++	 * Don't modify the destination after verity has been enabled.  A
    ++	 * concurrent enable is serialized by the IOLOCKs taken above, so by
    ++	 * the time we get here S_VERITY reflects the final state.
    ++	 */
    ++	if (fsverity_active(inode_out) ||
    ++	    (dest->i_diflags2 & XFS_DIFLAG2_VERITY)) {
    ++		ret = -EPERM;
    ++		goto out_unlock;
    ++	}
    ++
    + 	/* Can't reflink between data and rt volumes */
    + 	if (XFS_IS_REALTIME_INODE(src) != XFS_IS_REALTIME_INODE(dest))
    + 		goto out_unlock;
    +
      ## fs/xfs/xfs_super.c ##
     @@
      #include "xfs_filestream.h"
19:  53a28acc320f = 21:  051347a88971 xfs: initialize fs-verity on file open
20:  13a57c12a931 = 22:  340e812ca5f9 xfs: add fs-verity ioctls
21:  94cb71ccad93 = 23:  a514e84c8a5f xfs: advertise fs-verity being available on filesystem
22:  a66f495e7617 ! 24:  562b388bdb39 xfs: check and repair the verity inode flag state
    @@ Commit message
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/xfs/scrub/common.c ##
    +@@
    + #include "xfs_rtrmap_btree.h"
    + #include "xfs_bmap_util.h"
    + #include "xfs_rtrefcount_btree.h"
    ++#include "xfs_health.h"
    + #include "scrub/scrub.h"
    + #include "scrub/common.h"
    + #include "scrub/trace.h"
     @@
      #include "scrub/health.h"
      #include "scrub/tempfile.h"
    @@ fs/xfs/scrub/common.c: xchk_inode_count_blocks(
      }
     +
     +/*
    -+ * If this inode has S_VERITY set on it, read the verity info. If the reading
    -+ * fails with anything other than ENOMEM, the file is corrupt, which we can
    -+ * detect later with fsverity_active.
    ++ * If this inode has S_VERITY set on it, read the verity info and record in
    ++ * sc->verity_state whether activation failed and why.
     + *
    -+ * Callers must hold the IOLOCK and must not hold the ILOCK of sc->ip because
    -+ * activation reads inode data.
    ++ * - ENODATA: the data fork was read successfully, but nothing is mapped past
    ++ *   EOF
    ++ * - EFSCORRUPTED: the data fork mappings could not be loaded
    ++ * - EINVAL, EMSGSIZE, ERANGE, EBADMSG: the descriptor was read and is
    ++ *   invalid. EBADMSG is also EFSBADCRC for a bad bmbt block checksum, so the
    ++ *   sickness check below catches that case.
    ++ * - EFBIG, EOPNOTSUPP, EPERM, ENOKEY, EKEYREJECTED, EKEYEXPIRED,
    ++ *   EKEYREVOKED, ENOPKG: this kernel cannot handle the file (too large for
    ++ *   the page size or 32-bit page cache, unsupported block size) or the
    ++ *   signature policy or keyring rejects it.
    ++ *
    ++ * If the data fork is damaged, we cannot tell if the verity metadata is bad,
    ++ * and we must not disable fsverity because the post-EOF Merkle tree could not
    ++ * be freed.
    ++ *
    ++ * Callers must hold the IOLOCK and must not hold the ILOCK or a transaction.
     + */
     +int
     +xchk_inode_setup_verity(
     +	struct xfs_scrub	*sc)
     +{
    ++	struct inode		*inode = VFS_I(sc->ip);
     +	int			error;
     +
    -+	if (!S_ISREG(VFS_I(sc->ip)->i_mode) || xfs_is_internal_inode(sc->ip))
    ++	sc->verity_state = XCHK_VERITY_OK;
    ++
    ++	if (!S_ISREG(inode->i_mode) || xfs_is_internal_inode(sc->ip))
     +		return 0;
     +
    -+	if (!fsverity_active(VFS_I(sc->ip)))
    ++	if (!fsverity_active(inode))
     +		return 0;
     +
    -+	error = fsverity_ensure_verity_info(VFS_I(sc->ip));
    ++	error = fsverity_ensure_verity_info(inode);
     +	switch (error) {
     +	case 0:
     +		/* fsverity is active */
    -+		break;
    ++		return 0;
    ++	case -EFSCORRUPTED:
    ++		sc->verity_state = XCHK_VERITY_BAD_FORK;
    ++		return 0;
     +	case -EFBIG:
    -+	case -EINVAL:
    ++	case -EOPNOTSUPP:
    ++	case -EPERM:
    ++	case -ENOKEY:
    ++	case -EKEYREJECTED:
    ++	case -EKEYEXPIRED:
    ++	case -EKEYREVOKED:
    ++	case -ENOPKG:
    ++		sc->verity_state = XCHK_VERITY_UNCHECKED;
    ++		return 0;
     +	case -ENODATA:
    ++	case -EINVAL:
     +	case -EMSGSIZE:
    -+	case -EFSCORRUPTED:
     +	case -ERANGE:
     +	case -EBADMSG:
    -+		/*
    -+		 * The nonzero errno codes above are the error codes that can
    -+		 * be returned from fsverity on metadata validation errors.
    -+		 *
    -+		 * EINVAL and EFBIG are not always mean corruption. For example,
    -+		 * missing hash algorithm could mean kernel doesn't support it
    -+		 * or fsverity descriptor has corrupted value. Let's clear it.
    -+		 */
    ++		if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    ++						   XFS_SICK_INO_BMBTD_ZAPPED)) {
    ++			sc->verity_state = XCHK_VERITY_BAD_FORK;
    ++		} else {
    ++			sc->verity_state = XCHK_VERITY_BAD_DESC;
    ++
    ++			/*
    ++			 * Repair will free the Merkle tree, invalidate them or
    ++			 * they would sit over a hole.
    ++			 * Scrub teardown releases the MMAPLOCK.
    ++			 */
    ++			if (xchk_could_repair(sc)) {
    ++				xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
    ++				truncate_inode_pages(inode->i_mapping,
    ++						     XFS_ISIZE(sc->ip));
    ++			}
    ++		}
     +		return 0;
     +	default:
     +		/* runtime errors */
     +		return error;
     +	}
    -+
     +	return 0;
    -+}
    -+
    -+/*
    -+ * Is this a verity file that failed to activate?  Callers must have tried to
    -+ * activate fsverity via xchk_inode_setup_verity.
    -+ */
    -+bool
    -+xchk_inode_verity_broken(
    -+	struct xfs_inode	*ip)
    -+{
    -+	if (!S_ISREG(VFS_I(ip)->i_mode) || xfs_is_internal_inode(ip))
    -+		return false;
    -+
    -+	return fsverity_active(VFS_I(ip)) && !fsverity_get_info(VFS_I(ip));
     +}
     
      ## fs/xfs/scrub/common.h ##
    @@ fs/xfs/scrub/common.h: int xchk_inode_is_allocated(struct xfs_scrub *sc, xfs_agi
      int xchk_inode_count_blocks(struct xfs_scrub *sc, int whichfork,
      		xfs_extnum_t *nextents, xfs_filblks_t *count);
     +int xchk_inode_setup_verity(struct xfs_scrub *sc);
    -+bool xchk_inode_verity_broken(struct xfs_inode *ip);
      
      bool xchk_inode_is_dirtree_root(const struct xfs_inode *ip);
      bool xchk_inode_is_sb_rooted(const struct xfs_inode *ip);
     
      ## fs/xfs/scrub/inode.c ##
     @@ fs/xfs/scrub/inode.c: xchk_prepare_iscrub(
    - 	struct xfs_scrub	*sc)
    - {
    - 	int			error;
    -+	struct xfs_inode	*ip = sc->ip;
      
      	xchk_ilock(sc, XFS_IOLOCK_EXCL);
      
     +	error = xchk_inode_setup_verity(sc);
     +	if (error)
     +		return error;
    -+
    -+	/*
    -+	 * If we're going to repair a file whose fsverity descriptor cannot be
    -+	 * activated, drop the stale Merkle tree folios. Once the
    -+	 * post-EOF Merkle extents are freed during repair, those uptodate
    -+	 * folios would otherwise sit over a hole and could be exposed as file
    -+	 * data by a later extending write or truncate.
    -+	 *
    -+	 * The lock would be unlocked by global scrub machinery.
    -+	 */
    -+	if (xchk_could_repair(sc) && xchk_inode_verity_broken(ip)) {
    -+		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
    -+		truncate_inode_pages(VFS_I(ip)->i_mapping, XFS_ISIZE(ip));
    -+	}
     +
      	error = xchk_trans_alloc(sc, 0);
      	if (error)
      		return error;
    +@@ fs/xfs/scrub/inode.c: xchk_setup_inode(
    + 	if (xchk_need_intent_drain(sc))
    + 		xchk_fsgates_enable(sc, XCHK_FSGATES_DRAIN);
    + 
    ++	sc->verity_state = XCHK_VERITY_OK;
    ++
    + 	/* We want to scan the opened inode, so lock it and exit. */
    + 	if (sc->sm->sm_ino == 0 || sc->sm->sm_ino == I_INO(ip_in)) {
    + 		error = xchk_install_live_inode(sc, ip_in);
     @@ fs/xfs/scrub/inode.c: xchk_inode_flags2(
      	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
      		goto bad;
    @@ fs/xfs/scrub/inode.c: xchk_inode(
      	if (S_ISREG(VFS_I(sc->ip)->i_mode))
      		xchk_inode_check_reflink_iflag(sc, I_INO(sc->ip));
      
    -+	if (xchk_inode_verity_broken(sc->ip))
    ++	if (sc->verity_state == XCHK_VERITY_BAD_DESC)
     +		xchk_ino_set_corrupt(sc, sc->sm->sm_ino);
    ++
    ++	if (sc->verity_state == XCHK_VERITY_UNCHECKED)
    ++		xchk_ino_set_warning(sc, sc->sm->sm_ino);
     +
      	xchk_inode_check_unlinked(sc);
      
      	xchk_inode_xref(sc, I_INO(sc->ip), &di);
     
      ## fs/xfs/scrub/inode_repair.c ##
    +@@
    +  *   fork data is inconsistent.  It is necessary to run the bmapbtd or bmapbta
    +  *   repair functions to recover the space mapping.
    +  *
    ++ * - fsverity is disabled and the Merkle tree is freed if the verity metadata
    ++ *   cannot be activated.  If the data fork is damaged, fsverity is left
    ++ *   enabled so that the bmapbtd repair reattaches the post-EOF Merkle tree to
    ++ *   a verity file; the verity metadata is checked again afterwards.
    ++ *
    +  * - ACLs will not be recovered if the attr fork is zapped or the extended
    +  *   attribute structure itself requires salvaging.
    +  *
     @@ fs/xfs/scrub/inode_repair.c: struct xrep_inode {
      	/* Must we remove all access from this file? */
      	bool			zap_acls;
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_nlinks(
      	uint16_t		flags = be16_to_cpu(dip->di_flags);
      	uint16_t		mode = be16_to_cpu(dip->di_mode);
     +	bool			isrt = ri->rt_extents > 0;
    -+	bool			is_meta = xfs_dinode_is_metadir(dip) ||
    -+					xfs_is_sb_inum(mp, sc->sm->sm_ino);
      
      	trace_xrep_dinode_flags(sc, dip);
      
     @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_flags(
    - 		dip->di_nrext64_pad = 0;
    - 	else if (dip->di_version >= 3)
    - 		dip->di_v3_pad = 0;
    -+	if (!xfs_has_verity(mp) || !S_ISREG(mode) || is_meta)
    + 		}
    + 	}
    + 
    ++	if (!xfs_has_verity(mp) || !S_ISREG(mode) ||
    ++	    (flags2 & XFS_DIFLAG2_METADATA) ||
    ++	    xfs_is_sb_inum(mp, sc->sm->sm_ino))
     +		flags2 &= ~XFS_DIFLAG2_VERITY;
     +
     +	/*
    -+	 * fs-verity does not work on zoned inodes or on realtime inodes
    -+	 * with a realtime allocation unit larger than a filesystem block.
     +	 * The realtime flag cannot be cleared here because the file's data
     +	 * is already stored on the realtime device, so the fsverity flag
    -+	 * has to go.  Free the orphaned Merkle tree past EOF once the inode
    -+	 * can be loaded again.
    ++	 * has to go.
     +	 */
     +	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
     +	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
     +		flags2 &= ~XFS_DIFLAG2_VERITY;
    -+		if (xfs_has_verity(mp) && S_ISREG(mode))
    -+			ri->zap_verity = true;
    ++		ri->zap_verity = true;
     +	}
    - 
    - 	if (flags2 & XFS_DIFLAG2_METADATA) {
    - 		xfs_failaddr_t	fa;
    ++
    + 	dip->di_flags = cpu_to_be16(flags);
    + 	dip->di_flags2 = cpu_to_be64(flags2);
    + }
     @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_size(
      	case S_IFREG:
      		/* Regular files can't be larger than 2^63-1 bytes. */
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_core(
      	if (iget_error)
      		return iget_error;
      
    +-	error = xchk_trans_alloc(sc, 0);
    +-	if (error)
    +-		return error;
    +-
    +-	error = xrep_ino_dqattach(sc);
    +-	if (error)
    +-		return error;
    +-
    +-	xchk_ilock(sc, XFS_ILOCK_EXCL);
    + 	if (ri->ino_sick_mask)
    + 		xfs_inode_mark_sick(sc->ip, ri->ino_sick_mask);
    ++
     +	error = xchk_inode_setup_verity(sc);
     +	if (error)
     +		return error;
     +
    -+	/*
    -+	 * If verity activation failed, the descriptor read above may have left
    -+	 * uptodate post-EOF folios in the page cache.  Drop them before
    -+	 * xrep_inode_verity frees the Merkle tree, as xchk_prepare_iscrub does
    -+	 * for the normal setup path.
    -+	 */
    -+	if (xchk_inode_verity_broken(sc->ip) || ri->zap_verity) {
    -+		xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
    -+		truncate_inode_pages(VFS_I(sc->ip)->i_mapping,
    -+				XFS_ISIZE(sc->ip));
    -+	}
    ++	error = xchk_trans_alloc(sc, 0);
    ++	if (error)
    ++		return error;
     +
    - 	error = xchk_trans_alloc(sc, 0);
    - 	if (error)
    - 		return error;
    ++	error = xrep_ino_dqattach(sc);
    ++	if (error)
    ++		return error;
    ++
    ++	xchk_ilock(sc, XFS_ILOCK_EXCL);
    + 	return 0;
    + }
    + 
     @@ fs/xfs/scrub/inode_repair.c: xrep_inode_flags(
    + 	if (!xfs_has_reflink(sc->mp) || !S_ISREG(mode))
    + 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_REFLINK;
    + 
    ++	/*
    ++	 * fsverity only applies to regular user files; these inodes should not
    ++	 * have a Merkle tree
    ++	 */
    ++	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
    ++		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    ++		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
    ++	}
    ++
      	/* DAX only applies to files and dirs. */
      	if (!(S_ISREG(mode) || S_ISDIR(mode)))
      		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
     +
    -+	/* DAX and fsverity do not mix. */
    ++	/*
    ++	 * DAX and fsverity do not mix.  Verity flags with bad verity metadata
    ++	 * were already cleared by xrep_inode_verity, so any remaining verity
    ++	 * flag is either valid or waiting for the data fork to be repaired.
    ++	 */
     +	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
     +		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
    -+
    -+	/*
    -+	 * fsverity only applies to regular user files; remove fsverity flag
    -+	 * (corruption) but these inode should not have merkle tree
    -+	 */
    -+	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
    -+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    -+		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
    -+	}
      }
      
      /*
    @@ fs/xfs/scrub/inode_repair.c: xrep_inode_reset_dquots(
      # define xrep_inode_reset_dquots(sc)		(0)
      #endif
      
    -+/*
    -+ * Disable fsverity on this file and free the Merkle tree, which XFS stores
    -+ * in extents beyond EOF.  The stale Merkle tree page cache must have been
    -+ * dropped before calling this function.
    -+ */
    ++STATIC int
    ++xrep_inode_clear_verity(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    ++	inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
    ++
    ++	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
    ++	return xrep_roll_trans(sc);
    ++}
    ++
     +STATIC int
     +xrep_inode_zap_verity(
     +	struct xfs_scrub	*sc)
     +{
    -+	struct inode		*inode = VFS_I(sc->ip);
     +	struct xfs_mount	*mp = sc->mp;
     +	int			error;
     +
    -+	/*
    -+	 * Only user regular files have a Merkle tree in the data fork beyond
    -+	 * EOF.  Metadata inodes may also be S_IFREG (quota) but use the data
    -+	 * fork for dquots or metadata btree blocks, so never unmap anything
    -+	 * there; just clear the stale verity state.
    -+	 */
    -+	if (S_ISREG(inode->i_mode) && !xfs_is_internal_inode(sc->ip)) {
    ++	if (S_ISREG(VFS_I(sc->ip)->i_mode) && !xfs_is_internal_inode(sc->ip)) {
     +		error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
     +				XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)),
     +				XFS_MAX_FILEOFF);
    @@ fs/xfs/scrub/inode_repair.c: xrep_inode_reset_dquots(
     +			return error;
     +	}
     +
    -+	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    -+	inode_set_flags(inode, 0, S_VERITY);
    ++	return xrep_inode_clear_verity(sc);
    ++}
     +
    -+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
    -+	return 0;
    ++static inline bool
    ++xrep_inode_can_unmap_verity(
    ++	struct xfs_scrub	*sc,
    ++	struct xrep_inode	*ri)
    ++{
    ++	if (xfs_inode_has_bigrtalloc(sc->ip))
    ++		return false;
    ++	if (ri->ino_sick_mask & XFS_SICK_INO_BMBTD_ZAPPED)
    ++		return false;
    ++	if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    ++					   XFS_SICK_INO_BMBTD_ZAPPED))
    ++		return false;
    ++	return xfs_iread_extents(sc->tp, sc->ip, XFS_DATA_FORK) == 0;
     +}
     +
    -+/*
    -+ * If this file was a fsverity file, xchk_prepare_iscrub or xrep_dinode_core
    -+ * should have activated it.  If it's still not active, then there's something
    -+ * wrong with the verity descriptor, so turn verity off and free the orphaned
    -+ * Merkle tree that XFS keeps in extents beyond EOF.  We also free the Merkle
    -+ * tree if dinode repair had to clear the verity flag.
    -+ *
    -+ * Metadata inodes are handled by xrep_inode_flags, which clears the flag
    -+ * without touching the data fork.
    -+ */
     +STATIC int
     +xrep_inode_verity(
     +	struct xfs_scrub	*sc)
     +{
     +	struct xrep_inode	*ri = sc->buf;
     +
    -+	/*
    -+	 * If we had to clear the fsverity flag while repairing the ondisk
    -+	 * inode or we failed to activate the fsverity descriptor, clear the
    -+	 * fsverity flag and free the orphaned Merkle tree that XFS stores
    -+	 * past EOF.
    -+	 */
    -+	if (!xchk_inode_verity_broken(sc->ip) && !(ri && ri->zap_verity))
    -+		return 0;
    ++	/* xchk_inode_setup_verity dropped the Merkle trees in page cache */
    ++	if (sc->verity_state == XCHK_VERITY_BAD_DESC)
    ++		return xrep_inode_zap_verity(sc);
     +
    -+	/*
    -+	 * The post-EOF verity folios were dropped by xchk_prepare_iscrub or
    -+	 * xrep_dinode_core before we got here.
    -+	 */
    -+	return xrep_inode_zap_verity(sc);
    ++	if (ri && ri->zap_verity) {
    ++		if (!xrep_inode_can_unmap_verity(sc, ri)) {
    ++			xfs_inode_set_eofblocks_tag(sc->ip);
    ++			return xrep_inode_clear_verity(sc);
    ++		}
    ++		return xrep_inode_zap_verity(sc);
    ++	}
    ++
    ++	return 0;
     +}
     +
      /* Repair an inode's fields. */
      int
      xrep_inode(
     @@ fs/xfs/scrub/inode_repair.c: xrep_inode(
    - 			return error;
    - 	}
      
    -+	/*
    -+	 * Disable fsverity if it cannot be activated.  Activation failure
    -+	 * prohibits the file from being opened, so there cannot be another
    -+	 * program with an open fd to what it thinks is a verity file.
    -+	 */
    + 	xfs_trans_ijoin(sc->tp, sc->ip, 0);
    + 
     +	error = xrep_inode_verity(sc);
     +	if (error)
     +		return error;
     +
    - 	/* Reconnect incore unlinked list */
    - 	error = xrep_inode_unlinked(sc);
    - 	if (error)
    + 	/* If we found corruption of any kind, try to fix it. */
    + 	if ((sc->sm->sm_flags & XFS_SCRUB_OFLAG_CORRUPT) ||
    + 	    (sc->sm->sm_flags & XFS_SCRUB_OFLAG_XCORRUPT)) {
    +
    + ## fs/xfs/scrub/scrub.h ##
    +@@ fs/xfs/scrub/scrub.h: struct xchk_rt {
    + 	struct xfs_btree_cur	*refc_cur;
    + };
    + 
    ++/* fsverity state on inode */
    ++enum xchk_verity_state {
    ++	XCHK_VERITY_OK = 0,	/* not a verity file, or activation worked */
    ++	XCHK_VERITY_BAD_DESC,	/* verity metadata is bad or missing */
    ++	XCHK_VERITY_BAD_FORK,	/* data fork is damaged, can't judge verity */
    ++	XCHK_VERITY_UNCHECKED,	/* this kernel can't validate verity metadata */
    ++};
    ++
    + struct xfs_scrub {
    + 	/* General scrub state. */
    + 	struct xfs_mount		*mp;
    +@@ fs/xfs/scrub/scrub.h: struct xfs_scrub {
    + 	 */
    + 	unsigned int			healthy_mask;
    + 
    ++	/* fsverity activation state of the inode being scrubbed. */
    ++	enum xchk_verity_state		verity_state;
    ++
    + 	/* next time we want to cond_resched() */
    + 	struct xchk_relax		relax;
    + 
23:  e3c66b8b05fa ! 25:  aa82a35343b6 xfs: introduce health state for corrupted fsverity metadata
    @@ fs/xfs/libxfs/xfs_health.h: struct xfs_rtgroup;
      #define XFS_SICK_INO_ZAPPED	(XFS_SICK_INO_BMBTD_ZAPPED | \
      				 XFS_SICK_INO_BMBTA_ZAPPED | \
     
    + ## fs/xfs/scrub/inode.c ##
    +@@
    + #include "xfs_rmap.h"
    + #include "xfs_bmap_util.h"
    + #include "xfs_rtbitmap.h"
    ++#include "xfs_health.h"
    + #include "scrub/scrub.h"
    + #include "scrub/common.h"
    + #include "scrub/btree.h"
    + #include "scrub/trace.h"
    + #include "scrub/repair.h"
    ++#include "scrub/health.h"
    ++
    ++#include <linux/fsverity.h>
    + 
    + /* Prepare the attached inode for scrubbing. */
    + static inline int
    +@@ fs/xfs/scrub/inode.c: xchk_inode(
    + 	if (sc->verity_state == XCHK_VERITY_UNCHECKED)
    + 		xchk_ino_set_warning(sc, sc->sm->sm_ino);
    + 
    ++	/*
    ++	 * If this is (or was) a verity inode, record that we checked its
    ++	 * verity state and clear any stale sickness.  After repair zaps
    ++	 * verity, S_VERITY is gone, so the sick bit is what tells us that
    ++	 * there is a stale health flag to clear.  Don't touch non-verity
    ++	 * inodes, and don't clear the sick bit while we cannot activate
    ++	 * fsverity.
    ++	 */
    ++	if (sc->verity_state == XCHK_VERITY_OK &&
    ++	    (fsverity_active(VFS_I(sc->ip)) ||
    ++	     xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_FSVERITY)))
    ++		xchk_mark_healthy_if_clean(sc, XFS_SICK_INO_FSVERITY);
    ++
    + 	xchk_inode_check_unlinked(sc);
    + 
    + 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
    +
      ## fs/xfs/xfs_fsverity.c ##
     @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
      	if (error)
24:  8fa6c1e36eff = 26:  78e333823f78 xfs: enable ro-compat fs-verity flag
-- 
2.54.0

