Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875214;
	b=uZE3Ux8ohy0EsBToujMGD9eH69rFBjJ3mpdY/6Zu5CsUbEDCfoQ5a/prRfW3vnQcCWsm
	 bFJVevugNqEoDJPdhS4gE7ym9SfdiW2C+mQnsQYaUWjsj3O9+dwhd9sSNy053FhfNzxql
	 EGu74it269qfioHuKz4tiOU0iDOyUfHlVkr6Ai6s/JSbhn7xkk1omL+lqg5We6ZTW//U8
	 IG39OS5PD5MzYciq0Ig2vgtnKTkKCpP+qMSoAfHAzDMp17PD1HFoKXfnSWpJkBnFqxMr3
	 rr26lq2YLQ7ndeGXXRfG8XVclMH87lrDdoKBeT2GfuPKQVibxzcgmk1Tgqnze2xtyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fT19CrPd6/9Asp9sMloykP+p1Tha5PJF+6wVmBnsCog=;
	b=vt8Ut16SxLBx88x6K90UrSwNCsA6G7ngfF6AKfUec5kqbmQd2rY0Wvwxc+vDbY5b80+Y
	 GwAkwTFnsN+FG7gdOrxSz3KHBGJNmvVO+EiPTVMjooI3Clg9gK/mSBa6m/ZTY40HBmSiB
	 yzZNLvD2kfL/JU/0DeRE0FI9dlR3r8tVFyoiDm7ALxpt1kpgoyaqqTL+YnXgD+j0jpdW8
	 aIR2Unphlw8HvH90Hj7wpBGbqXgah/iIPiKlOiaJCYKxEbdhxqy5T8k2nXLN7powi+VHN
	 8ArDRdRHhtv6OUesYbtqfs761nivqiDjE/f+Q/GvU2D8mfFanYF2WuzhylCa1asCKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWUMP39e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5D160D1447;
	Mon, 21 Dec 2026 17:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWUMP39e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7C851F000D9;
	Mon, 21 Dec 2026 17:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875214;
	bh=fT19CrPd6/9Asp9sMloykP+p1Tha5PJF+6wVmBnsCog=;
	h=From:To:Cc:Subject:Date;
	b=lWUMP39eZZYBIsBRVeVLJbQa5O4uA03d5eYz2QWCCvZ/dG4Tsozth9uyW0svmU41o
	 Hil100Rx9WVQJkrtbhSDsjq82jJBK4abqSCBGUFV2fv5ImaEtViBXjdHThHA4fKBr4
	 hGH1/QiJtj3lNJel/vtaXlDXFzEARR1a4Uchyk8Y53nO0FFb7LoPdHBkokUfE89PHH
	 PmeyDcNimDtj5ly7NkFEOXm9fQcFv/yVODvWHg1DhkkXt0eymsU12Ern0VONKiFwgH
	 ylX7u7x1Pz8MTYKih+MAeauMrhISxxbAp3nqKscZ5D7uzElDs6RALcNR7hFdv55Iib
	 zx9EkWPOxszpw==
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
Subject: [PATCH v23 00/27] fs-verity support for XFS with post EOF merkle tree
Date: Mon, 21 Dec 2026 18:46:18 +0100
Message-ID: <20261221174645.47242-1-aalbersh@kernel.org>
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

This series adds fsverity support to XFS.

This revision main change is that I added separate metadata scrubber
type for fsverity instead of handling fsverity metadata in inode
scrubber. This fixes some ordering issues with corrupted data fork
repairs.

The other big change is removal of ioend mempool in favor of using
recently added fsverity bio_set.

The rest are less important sashiko finds.

Patches without review:
[PATCH v23 11/28] fsverity: measure i_size under i_rwsem
[PATCH v23 13/28] xfs: introduce fsverity on-disk changes
[PATCH v23 18/28] xfs: use read ioend for fsverity data verification
[PATCH v23 21/28] xfs: add fs-verity support
[PATCH v23 25/28] xfs: scrub fsverity metadata
[PATCH v23 26/28] xfs: repair fsverity metadata
[PATCH v23 27/28] xfs: check and repair the verity inode flag state
[PATCH v23 28/28] xfs: enable ro-compat fs-verity flag

This series based on v7.4

kernel:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfs-linux.git/log/?h=fsverity

xfsprogs:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfsprogs-dev.git/log/?h=fsverity

xfstests:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfstests-dev.git/log/?h=fsverity

v22:
https://lore.kernel.org/fsverity/20261211233232.76047-1-aalbersh@kernel.org/T/#t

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
Changes in v23:
- Add back EBUSY on repeated enable
- Drop ioend mempool in favor of fsverity bio_set
- Move _LARGEST_FILE_FSB out of libxfs
- Drop resetting of S_VERITY from XFS online repair
- Add MMAP lock around inode_set_flags()
- Introduce new scrubber type for fsverity metadata
- Remove fsverity metadata scrubbing from inode scrubber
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

Andrey Albershteyn (26):
  fs: constify inode argument of inode_state_read_once()
  fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
  fs,fsverity: add I_VERITY_BUILDING inode state flag
  iomap: use fsverity_is_building() to check for fsverity IO
  btrfs: use I_VERITY_BUILDING instead of private flags
  ext4: use I_VERITY_BUILDING instead of private flags
  f2fs: use I_VERITY_BUILDING instead of private flags
  iomap: zero uninitialized region marked uptodate
  fsverity: hold shared invalidate_lock over metadata reading
  fsverity: measure i_size under i_rwsem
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
  xfs: scrub fsverity metadata
  xfs: repair fsverity metadata
  xfs: check and repair the verity inode flag state
  xfs: enable ro-compat fs-verity flag

Darrick J. Wong (1):
  xfs: advertise fs-verity being available on filesystem

 Documentation/filesystems/fsverity.rst |  10 +-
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
 fs/verity/enable.c                     |  51 ++-
 fs/verity/pagecache.c                  |  16 +-
 fs/verity/read_metadata.c              |   2 +
 fs/xfs/Makefile                        |   3 +
 fs/xfs/libxfs/xfs_bmap.c               |  26 +-
 fs/xfs/libxfs/xfs_bmap.h               |   6 +-
 fs/xfs/libxfs/xfs_format.h             |  41 +-
 fs/xfs/libxfs/xfs_fs.h                 |   5 +-
 fs/xfs/libxfs/xfs_health.h             |   8 +-
 fs/xfs/libxfs/xfs_inode_buf.c          |  58 +++
 fs/xfs/libxfs/xfs_inode_util.c         |   5 +-
 fs/xfs/libxfs/xfs_sb.c                 |   4 +
 fs/xfs/scrub/common.h                  |   1 +
 fs/xfs/scrub/fsverity.c                | 244 +++++++++++
 fs/xfs/scrub/fsverity.h                |  22 +
 fs/xfs/scrub/fsverity_repair.c         | 156 +++++++
 fs/xfs/scrub/health.c                  |   1 +
 fs/xfs/scrub/inode.c                   |  28 ++
 fs/xfs/scrub/inode_repair.c            |  48 ++-
 fs/xfs/scrub/repair.h                  |   5 +
 fs/xfs/scrub/scrub.c                   |   7 +
 fs/xfs/scrub/scrub.h                   |   1 +
 fs/xfs/scrub/stats.c                   |   1 +
 fs/xfs/scrub/trace.h                   |   4 +-
 fs/xfs/xfs_aops.c                      |  25 +-
 fs/xfs/xfs_aops.h                      |   5 +
 fs/xfs/xfs_bmap_util.c                 |  40 +-
 fs/xfs/xfs_file.c                      |  68 +++-
 fs/xfs/xfs_fsverity.c                  | 539 +++++++++++++++++++++++++
 fs/xfs/xfs_fsverity.h                  |  54 +++
 fs/xfs/xfs_health.c                    |   2 +
 fs/xfs/xfs_ioctl.c                     |  52 +++
 fs/xfs/xfs_ioend.c                     |  78 +++-
 fs/xfs/xfs_ioend.h                     |  22 +-
 fs/xfs/xfs_iomap.c                     |  51 ++-
 fs/xfs/xfs_iomap.h                     |   5 +-
 fs/xfs/xfs_iops.c                      |  38 +-
 fs/xfs/xfs_message.c                   |   4 +
 fs/xfs/xfs_message.h                   |   1 +
 fs/xfs/xfs_mount.h                     |   4 +
 fs/xfs/xfs_pnfs.c                      |  24 +-
 fs/xfs/xfs_reflink.c                   |  14 +
 fs/xfs/xfs_super.c                     |  16 +-
 include/linux/fs.h                     |   9 +-
 include/linux/fsverity.h               |  26 ++
 include/trace/events/writeback.h       |   3 +-
 60 files changed, 1776 insertions(+), 192 deletions(-)
 create mode 100644 fs/xfs/scrub/fsverity.c
 create mode 100644 fs/xfs/scrub/fsverity.h
 create mode 100644 fs/xfs/scrub/fsverity_repair.c
 create mode 100644 fs/xfs/xfs_fsverity.c
 create mode 100644 fs/xfs/xfs_fsverity.h

Range-diff against v22:
 3:  d87ff87c3a70 =  1:  98ab09bf2b9f fs: constify inode argument of inode_state_read_once()
 4:  f3ef4a320cc2 =  2:  181c37b29278 fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
 5:  a241952b67ed !  3:  57a65b1e4f53 fs,fsverity: add I_VERITY_BUILDING inode state flag
    @@ Commit message
         fs,fsverity: add I_VERITY_BUILDING inode state flag
     
         Every filesystem that supports fs-verity keeps a private runtime inode
    -    flag meaning Merkle tree is currently being built *_VERITY_IN_PROGRESS.
    -    They all serve the same two purposes: reject a concurrent enable with
    -    -EBUSY and let the write paths recognize the special writes done while
    -    the tree is under construction. Except in BTRFS, which use only the
    -    former.
    +    flag, *_VERITY_IN_PROGRESS, meaning that the Merkle tree is currently
    +    being built.  ext4 and f2fs use it to let the write paths recognize the
    +    special writes done while the tree is under construction.  All of them
    +    also used it to reject a concurrent enable with -EBUSY. From recently,
    +    those checks are unreachable: a concurrent enable now waits on the inode
    +    lock for the whole Merkle tree build, and then fails with -EEXIST if the
    +    first one succeeded.
     
         Hoist this flag into the VFS as a new inode state flag,
         I_VERITY_BUILDING, and manage its lifetime in the generic fs-verity
    @@ Commit message
         cleared after ->end_enable_verity() returns (both on the success and the
         rollback paths). Add the concurrent-enable guard.
     
    +    Use the new flag to restore the -EBUSY behavior FS_IOC_ENABLE_VERITY
    +    has had. Fail with -EBUSY if verity is already being enabled.  The check
    +    is racy, so an enable that races still waits and then fail with -EEXIST.
    +
         A new helper, fsverity_is_building(), is provided for filesystems to
         query the flag. No filesystem uses it yet; the per-fs flags are
         converted in following patches.
    @@ Commit message
         Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## Documentation/filesystems/fsverity.rst ##
    +@@ Documentation/filesystems/fsverity.rst: with the file, then mark the file as a verity file.  This ioctl may
    + take a long time to execute on large files, and it is interruptible by
    + fatal signals.  The inode lock is held for the duration, so other
    + operations on the file that need it (e.g. chmod, chown, unlink, and
    +-direct I/O reads) will wait until the ioctl finishes.  This includes a
    +-concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
    +-fails with EEXIST if the first one succeeded.  (Older kernels instead
    +-fail immediately with EBUSY in this case.)
    ++direct I/O reads) will wait until the ioctl finishes.  A concurrent
    ++FS_IOC_ENABLE_VERITY on the same file usually fails immediately with
    ++EBUSY.  However, if it races with the start or end of the first one,
    ++it can instead wait and then fail with EEXIST if the first one
    ++succeeded.  Callers should be prepared to handle either error.
    + 
    + FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
    + it must be executed on an O_RDONLY file descriptor and no processes
     @@ Documentation/filesystems/fsverity.rst: FS_IOC_ENABLE_VERITY can fail with the following errors:
      - ``EACCES``: the process does not have write access to the file
      - ``EBADF``: the file descriptor is not open for reading
    @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
      
      	trace_fsverity_enable(inode, &params);
      
    ++	/*
    ++	 * Fail fast with -EBUSY if verity is already being enabled, instead of
    ++	 * blocking on the inode lock for the whole Merkle tree build.  This
    ++	 * check is racy, but that's fine: an enable that gets past it just
    ++	 * waits for the inode lock, then fails with -EEXIST if the other one
    ++	 * succeeded, or proceeds if it failed.
    ++	 */
     +	if (fsverity_is_building(inode)) {
     +		err = -EBUSY;
     +		goto out;
    @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
      	err = inode_lock_killable(inode);
      	if (err)
     @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 	if (err)
      		goto out_unlock;
    - 	}
    - 	err = vops->begin_enable_verity(filp);
    --	if (err)
    -+	if (!err) {
    -+		spin_lock(&inode->i_lock);
    -+		inode_state_set(inode, I_VERITY_BUILDING);
    -+		spin_unlock(&inode->i_lock);
    -+	} else {
    - 		goto out_unlock;
    -+	}
      
    ++	spin_lock(&inode->i_lock);
    ++	inode_state_set(inode, I_VERITY_BUILDING);
    ++	spin_unlock(&inode->i_lock);
    ++
      	/* Build the Merkle tree. */
      	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
    + 	err = build_merkle_tree(filp, &params, desc->root_hash);
     @@ fs/verity/enable.c: static int enable_verity(struct file *filp,
      
      	/* Tell the filesystem to finish enabling verity on the file. */
 6:  85c8b4d5a532 =  4:  e9175351dbc6 iomap: use fsverity_is_building() to check for fsverity IO
 7:  2d977799d68b =  5:  c31cbf8543f1 btrfs: use I_VERITY_BUILDING instead of private flags
 8:  7d8d49379b0a =  6:  1b9fe5e8760a ext4: use I_VERITY_BUILDING instead of private flags
 9:  38ac1577a51c =  7:  716b371f6c34 f2fs: use I_VERITY_BUILDING instead of private flags
10:  82154c99e3d8 !  8:  9ce1cf40d530 iomap: zero uninitialized region marked uptodate
    @@ Commit message
         uninitialized memory as uptodate anyway.
     
         Fixes: 1d140731753a ("iomap: teach iomap to read files with fsverity")
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/iomap/buffered-io.c ##
11:  1415717170c2 !  9:  cd4138c88604 fsverity: hold shared invalidate_lock over metadata reading
    @@ Commit message
     
         Let's hold the lock to serialize it with other inode users.
     
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/verity/pagecache.c ##
 1:  d6cc563f791e ! 10:  31f85df6da88 fs-verity support for XFS with post EOF merkle tree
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
    -    The second part of the patchset is fsverity support for XFS. In this
    -    revision I refactored online repair a bit, to handle more corrupted
    -    cases and don't collide with data fork repairs. The rest are sashiko
    -    fixes.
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
    -    [PATCH v22 09/26] iomap: zero uninitialized region marked uptodate
    -    [PATCH v22 10/26] fsverity: hold shared invalidate_lock over metadata
    -    [PATCH v22 11/26] xfs: don't read-modify inode flags
    -    [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
    -    [PATCH v22 16/26] xfs: handle fsverity I/O in write/read path
    -    [PATCH v22 17/26] xfs: use read ioend for fsverity data verification
    -    [PATCH v22 20/26] xfs: add fs-verity support
    -    [PATCH v22 24/26] xfs: check and repair the verity inode flag state
    -    [PATCH v22 26/26] xfs: enable ro-compat fs-verity flag
    -
    -    This series based on v7.4-rc6. The first patch is already pending in
    -    fsverity for-next.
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
    -    v21:
    -    https://lore.kernel.org/fsverity/20261207171031.147822-1-aalbersh@kernel.org/T/#t
    -
    -    v20:
    -    https://lore.kernel.org/all/20261202165653.767961-1-aalbersh@kernel.org/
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
    -    Changes in v22:
    -    - Rebase to Eric's patch with mmap lock over enablement
    -    - Revert EBUSY on already running enable
    -    - Add a patch zero hole after descriptor in iomap
    -    - Use atomic inode_set_flags() instead of racy ops vfs_fileattr_set()
    -    - statx() report zero alignment while fsverity is building
    -    - Drop xfs_verity.c/h from libxfs as not needed anymore
    -    - Make fsverity to allocate its own bio_set for ioends
    -    - Free bio integrity payload early solving memory pressure deadlock
    -    - Remove double wq hop for fsverity without integrity
    -    - Remove now unnecessary fsverity_is_building() guards due to new lock
    -    - Fix sashiko reported type and overflow issues
    -    - Remove xfs_fsverity_reset_inode() as now better to open-code
    -    - Add guard against enabling fsverity on inode with pNFS layouts in-flight
    -    - Add guards against creating new or commiting layouts in pNFS
    -    - Make sync transaction only on wsync mounts
    -    - Merge reflink patch into main patch with fsverity support
    -    - Removed unnecessary reflink guards replaced by mmap lock
    -    - Refactored scrub and online repair handling of fsverity
    -    - Online repair doesn't repair fsverity inode with broken data fork
    -    - Scrub warns about signature errors on fsverity inode
    -    - Clear XFS_SICK_INO_FSVERITY flag when inode is OK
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
    +    fsverity: measure i_size under i_rwsem
    +
    +    Sample the file size only after taking i_lock.  deny_write_access()
    +    prevents writes through the pagecache, but it doesn't exclude every
    +    operation that can change i_size.  For example, a pNFS client can commit
    +    a larger size to a file that it holds a layout for, without the server
    +    having a writable file open.
    +
    +    The Merkle tree parameters must be computed from the same i_size, so
    +    do that here too.
    +
    +    Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +
    + ## fs/verity/enable.c ##
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 	}
    + 	desc->sig_size = cpu_to_le32(arg->sig_size);
    + 
    +-	desc->data_size = cpu_to_le64(inode->i_size);
    +-
    +-	/* Prepare the Merkle tree parameters */
    +-	err = fsverity_init_merkle_tree_params(&params, inode,
    +-					       arg->hash_algorithm,
    +-					       desc->log_blocksize,
    +-					       desc->salt, desc->salt_size);
    +-	if (err)
    +-		goto out;
    +-
    +-	trace_fsverity_enable(inode, &params);
    +-
    + 	/*
    + 	 * Fail fast with -EBUSY if verity is already being enabled, instead of
    + 	 * blocking on the inode lock for the whole Merkle tree build.  This
    +@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    + 		err = -EEXIST;
    + 		goto out_unlock;
    + 	}
    ++
    ++	/*
    ++	 * Sample the file size now that i_rwsem is held.  deny_write_access()
    ++	 * prevents writes through the pagecache, but it doesn't exclude every
    ++	 * operation that can change i_size.
    ++	 */
    ++	desc->data_size = cpu_to_le64(inode->i_size);
    ++
    ++	/* Prepare the Merkle tree parameters */
    ++	err = fsverity_init_merkle_tree_params(&params, inode,
    ++					       arg->hash_algorithm,
    ++					       desc->log_blocksize,
    ++					       desc->salt, desc->salt_size);
    ++	if (err)
    ++		goto out_unlock;
    ++
    ++	trace_fsverity_enable(inode, &params);
    ++
    + 	err = vops->begin_enable_verity(filp);
    + 	if (err)
    + 		goto out_unlock;
12:  06a4a261433a ! 11:  320dd5a38488 xfs: don't read-modify inode flags
    @@ Commit message
         The read-modify without lock and inode_set_flags() is racy. Other
         threads can modify flags in between.
     
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
    +    Fixes: 840d493dff1a ("fs/xfs: Combine xfs_diflags_to_linux() and xfs_diflags_to_iflags()")
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/xfs/xfs_iops.c ##
13:  1ef078d97ac0 = 12:  115d37a3152b xfs: introduce fsverity on-disk changes
14:  2e86427ee619 = 13:  068ac6a3a36b xfs: don't allow to enable DAX on fs-verity sealed inode
15:  427a3976f6cb = 14:  932571e445cd xfs: disable direct read path for fs-verity files
16:  0c3bf685918e = 15:  49e73188db27 xfs: don't report dio_mem_align and dio_offset_align for fsverity files
17:  ade3fffe0a8a ! 16:  3ed43fe32626 xfs: handle fsverity I/O in write/read path
    @@ Commit message
         ones which are enabling fsverity.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/xfs/Makefile ##
     @@ fs/xfs/Makefile: xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
18:  5b02f0e14e09 ! 17:  e949158961d2 xfs: use read ioend for fsverity data verification
    @@ Commit message
         with triggered metadata reads.
     
         fsverity use additional bio_set to prevent deadlocking with block device
    -    integrity verification under memory pressure.
    -
    -    fsverity data verification could invoke more reads of merkle tree. With
    -    high amount of data verification ioends pending for metadata reads,
    -    mempool could be exhausted. Not to deadlock in this case, fsverity ioend
    -    context is allocated before submitting BIO.
    +    integrity verification under memory pressure. Everything is allocated
    +    from that bio_set - bio, ioend, and work for the fsverity workqueue.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    @@ fs/xfs/xfs_fsverity.c
     +#include <linux/fsverity.h>
     +#include <linux/iomap.h>
     +
    -+struct kmem_cache *xfs_fsverity_ioend_cache;
    -+mempool_t xfs_fsverity_ioend_pool;
    -+
    -+#define XFS_FSVERITY_IOEND_POOL_MIN	128
    -+
     +/*
     + * fsverity data reads get their own bio_set instead of sharing
     + * iomap_ioend_bioset.  Their bios (and the ioend containing them) stay
    @@ fs/xfs/xfs_fsverity.c
     +	.bio_set		= &xfs_fsverity_bioset,
     +};
     +
    -+/*
    -+ * Back the fsverity ioend allocations with a mempool so that allocating a
    -+ * verification context from the read submission path cannot fail.  The
    -+ * allocation must happen before submit_bio(); the bio completion path must
    -+ * never block on the pool, as pool elements are freed on the fsverity
    -+ * workqueue and that workqueue can itself depend on bio completions.
    -+ *
    -+ * For deadlock to happen block device integrity should be in play, so metadata
    -+ * reads end up in the BIO completion.
    -+ */
     +int
     +xfs_fsverity_init(void)
     +{
    -+	int error;
    -+
    -+	error = bioset_init(&xfs_fsverity_bioset, XFS_FSVERITY_BIOSET_MIN,
    -+			offsetof(struct iomap_ioend, io_bio),
    ++	return bioset_init(&xfs_fsverity_bioset, XFS_FSVERITY_BIOSET_MIN,
    ++			offsetof(struct xfs_fsverity_ioend, ioend.io_bio),
     +			BIOSET_NEED_BVECS);
    -+	if (error)
    -+		return error;
    -+	error = mempool_init_slab_pool(&xfs_fsverity_ioend_pool,
    -+			XFS_FSVERITY_IOEND_POOL_MIN, xfs_fsverity_ioend_cache);
    -+	if (error)
    -+		bioset_exit(&xfs_fsverity_bioset);
    -+	return error;
     +}
     +
     +void
     +xfs_fsverity_exit(void)
     +{
    -+	mempool_exit(&xfs_fsverity_ioend_pool);
     +	bioset_exit(&xfs_fsverity_bioset);
     +}
     +
    @@ fs/xfs/xfs_fsverity.h
      #include "xfs_platform.h"
     -#include <linux/fsverity.h>
     +#include <linux/iomap.h>
    -+#include <linux/mempool.h>
    ++#include <linux/workqueue.h>
     +
     +#ifdef CONFIG_FS_VERITY
     +int xfs_fsverity_init(void);
    @@ fs/xfs/xfs_fsverity.h
     +#endif	/* CONFIG_FS_VERITY */
     +
     +struct xfs_fsverity_ioend {
    -+	struct iomap_ioend	*ioend;
     +	struct work_struct	work;
    ++	struct iomap_ioend	ioend;
     +};
     +
    -+extern struct kmem_cache *xfs_fsverity_ioend_cache;
    -+extern mempool_t xfs_fsverity_ioend_pool;
    ++static inline struct xfs_fsverity_ioend *
    ++xfs_fsverity_ioend_from_ioend(struct iomap_ioend *ioend)
    ++{
    ++	return container_of(ioend, struct xfs_fsverity_ioend, ioend);
    ++}
      
      loff_t xfs_fsverity_metadata_offset(const struct xfs_inode *ip);
      bool xfs_fsverity_is_metadata(struct xfs_inode *ip, loff_t offset);
    @@ fs/xfs/xfs_ioend.c
     +{
     +	struct xfs_fsverity_ioend	*fsv_ioend =
     +			container_of(work, struct xfs_fsverity_ioend, work);
    -+	struct iomap_ioend		*ioend = fsv_ioend->ioend;
    ++	struct iomap_ioend		*ioend = &fsv_ioend->ioend;
     +	struct bio			*bio = &ioend->io_bio;
     +
    -+	mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
    -+
     +	fsverity_verify_bio(ioend->io_vi, bio);
     +	iomap_finish_ioends(ioend, blk_status_to_errno(bio->bi_status));
     +}
    @@ fs/xfs/xfs_ioend.c: xfs_end_io_read(
     +			fsverity_enqueue_verify_work(&fsv_ioend->work);
     +			return;
     +		}
    -+		mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
     +	}
     +
     +	if (!bio_complete_in_task(bio))
    @@ fs/xfs/xfs_ioend.c: xfs_ioend_submit_read(
      	}
      
     +	/*
    -+	 * The bio completion handler must never block on the mempool. Pool
    -+	 * elements are only returned by fsverity workqueue workers, and those
    -+	 * can be waiting for metadata I/O whose completion depends on the bio
    -+	 * completion workqueue.
    ++	 * The fsverity ioend and its verification work item are part of the bio
    ++	 * allocation.
     +	 */
     +	if (IS_ENABLED(CONFIG_FS_VERITY) && vi &&
     +	    xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
    -+		struct xfs_fsverity_ioend *fsv_ioend;
    ++		struct xfs_fsverity_ioend *fsv_ioend =
    ++				xfs_fsverity_ioend_from_ioend(ioend);
     +
    -+		fsv_ioend = mempool_alloc(&xfs_fsverity_ioend_pool,
    -+				GFP_NOFS);
    -+		fsv_ioend->ioend = ioend;
     +		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
     +		ioend->io_private = fsv_ioend;
     +	}
    @@ fs/xfs/xfs_super.c
      #include "scrub/stats.h"
      #include "scrub/rcbag_btree.h"
      
    -@@ fs/xfs/xfs_super.c: xfs_init_caches(void)
    - 	if (!xfs_parent_args_cache)
    - 		goto out_destroy_xmi_cache;
    - 
    -+#ifdef CONFIG_FS_VERITY
    -+	xfs_fsverity_ioend_cache = kmem_cache_create("xfs_fsverity_ioend",
    -+					     sizeof(struct xfs_fsverity_ioend),
    -+					     0, 0, NULL);
    -+	if (!xfs_fsverity_ioend_cache)
    -+		goto out_destroy_parent_args_cache;
    -+#endif
    -+
    - 	return 0;
    - 
    -+#ifdef CONFIG_FS_VERITY
    -+ out_destroy_parent_args_cache:
    -+	kmem_cache_destroy(xfs_parent_args_cache);
    -+#endif
    -  out_destroy_xmi_cache:
    - 	kmem_cache_destroy(xfs_xmi_cache);
    -  out_destroy_xmd_cache:
    -@@ fs/xfs/xfs_super.c: xfs_destroy_caches(void)
    - 	 * destroy caches.
    - 	 */
    - 	rcu_barrier();
    -+#ifdef CONFIG_FS_VERITY
    -+	kmem_cache_destroy(xfs_fsverity_ioend_cache);
    -+#endif
    - 	kmem_cache_destroy(xfs_parent_args_cache);
    - 	kmem_cache_destroy(xfs_xmd_cache);
    - 	kmem_cache_destroy(xfs_xmi_cache);
     @@ fs/xfs/xfs_super.c: init_xfs_fs(void)
      	if (error)
      		goto out;
19:  aefca0f9283e = 18:  5ce480d83de4 xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()
20:  5610d7612c53 = 19:  9d72cfb2fdc1 xfs: don't remove written extents past EOF on fsverity inodes
21:  e0807ec8d3cd ! 20:  10ddb1652ffe xfs: add fs-verity support
    @@ Commit message
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    + ## fs/xfs/libxfs/xfs_format.h ##
    +@@ fs/xfs/libxfs/xfs_format.h: struct xfs_acl {
    + #define SGI_ACL_FILE_SIZE	(sizeof(SGI_ACL_FILE)-1)
    + #define SGI_ACL_DEFAULT_SIZE	(sizeof(SGI_ACL_DEFAULT)-1)
    + 
    +-/*
    +- * fs-verity stores the Merkle tree in the data fork past EOF, so the file data
    +- * blocks and the tree blocks share the inode's xfs_fileoff_t address space.
    +- * Cap a verity file at half of the addressable file-offset range (in filesystem
    +- * blocks) so the Merkle tree always fits in the other half.
    +- */
    +-#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
    +-	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
    +-
    + /*
    +  * Largest di_size, in bytes, that an fs-verity inode can have on disk.
    +  *
    +
      ## fs/xfs/xfs_fsverity.c ##
     @@
      #include "xfs_fs.h"
    @@ fs/xfs/xfs_fsverity.c
      #include "xfs_fsverity.h"
     +#include "xfs_iomap.h"
     +#include "xfs_error.h"
    -+#include "xfs_health.h"
     +#include "xfs_bmap_util.h"
     +#include "xfs_icache.h"
      #include <linux/fsverity.h>
      #include <linux/iomap.h>
     +#include <linux/pagemap.h>
    ++
    ++/*
    ++ * fs-verity stores the Merkle tree in the data fork past EOF, so the file data
    ++ * blocks and the tree blocks share the inode's xfs_fileoff_t address space.
    ++ * Cap a verity file at half of the addressable file-offset range (in filesystem
    ++ * blocks) so the Merkle tree always fits in the other half.
    ++ */
    ++#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
    ++	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
      
    - struct kmem_cache *xfs_fsverity_ioend_cache;
    - mempool_t xfs_fsverity_ioend_pool;
    + /*
    +  * fsverity data reads get their own bio_set instead of sharing
     @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_metadata(
      
      	return true;
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_metadata(
     +	u64			desc_pos;
     +	struct xfs_bmbt_irec	rec;
     +	int			is_empty;
    ++	uint			ilock_mode;
     +	uint32_t		blocksize = i_blocksize(VFS_I(ip));
     +	xfs_off_t		last_block_offset;
     +
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_metadata(
     +	if (mp->m_sb.sb_blocksize > PAGE_SIZE)
     +		return -EOPNOTSUPP;
     +
    -+	xfs_ilock(ip, XFS_ILOCK_EXCL);
    -+	/*
    -+	 * Serialize reading of inode->i_flags with xfs_scrub clearing of this
    -+	 * flag if inode is corrupted.
    -+	 */
    -+	if (!(inode->i_flags & S_VERITY)) {
    -+		xfs_iunlock(ip, XFS_ILOCK_EXCL);
    -+		return -ENODATA;
    -+	}
    ++	ilock_mode = xfs_ilock_data_map_shared(ip);
     +	error = xfs_bmap_last_extent(NULL, ip, XFS_DATA_FORK, &rec, &is_empty);
    -+	xfs_iunlock(ip, XFS_ILOCK_EXCL);
    ++	/*
    ++	 * ENODATA from disk implies a disk medium failure; ENODATA
    ++	 * for fsverity means that there is no metadata past EOF
    ++	 */
    ++	if (error == -ENODATA)
    ++		error = -EIO;
    ++	xfs_iunlock(ip, ilock_mode);
     +	if (error)
     +		return error;
     +
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_metadata(
     +	if (rec.br_startoff + rec.br_blockcount >
     +			XFS_B_TO_FSBT(mp, inode->i_sb->s_maxbytes))
     +		return -EFBIG;
    -+	if (XFS_B_TO_FSB(mp, inode->i_size) >
    ++	if (XFS_B_TO_FSB(mp, i_size_read(inode)) >
     +			XFS_FSVERITY_LARGEST_FILE_FSB(mp))
     +		return -EFBIG;
     +
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_metadata(
     +	if (error)
     +		goto out;
     +
    ++	/*
    ++	 * Take the MMAP lock to serialize with page faults and readahead.
    ++	 * Readers pick their read ops, and thus the bio set they allocate
    ++	 * from, before submitting I/O.  Once S_VERITY is set every reader goes
    ++	 * through the fsverity read pipeline and allocates from the separate
    ++	 * xfs_fsverity_bioset.
    ++	 */
    ++	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
     +	inode_set_flags(inode, S_VERITY, S_VERITY);
    ++	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
     +	return error;
     +
     +out:
    @@ fs/xfs/xfs_fsverity.h
      #include "xfs_platform.h"
      #include <linux/iomap.h>
     +#include <linux/fsverity.h>
    - #include <linux/mempool.h>
    + #include <linux/workqueue.h>
      
      #ifdef CONFIG_FS_VERITY
     +extern const struct fsverity_operations xfs_fsverity_ops;
22:  051347a88971 = 21:  497ee31ca451 xfs: initialize fs-verity on file open
23:  340e812ca5f9 = 22:  2aeae58b5dc1 xfs: add fs-verity ioctls
24:  a514e84c8a5f = 23:  d0d1af60f798 xfs: advertise fs-verity being available on filesystem
26:  aa82a35343b6 ! 24:  eab1dd8854de xfs: introduce health state for corrupted fsverity metadata
    @@ Metadata
     Author: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## Commit message ##
    -    xfs: introduce health state for corrupted fsverity metadata
    +    xfs: scrub fsverity metadata
     
    -    Report corrupted fsverity descriptor through health system.
    +    Introduce fsverity scrub type. The scrubber check fsverity metadata on
    +    an inode by trying to get fsverity descriptor.
     
    -    Reviewed-by: Darrick J. Wong <djwong@kernel.org>
    -    Reviewed-by: Christoph Hellwig <hch@lst.de>
    +    We can not always check the descriptor, if data fork is damaged, we mark
    +    inode as fsverity-unchecked. The other case is if kernel don't have
    +    fsverity compiled. Also, runtime errors returned by core fsverity are
    +    also lead to unchecked state (signature policy, missing key etc.). The
    +    fsverity-unchecked scrubbing state just prints warning to the user.
    +
    +    The following patch introduces fsverity repair machinery which will
    +    remove fsverity past EOF metadate and indicate this health state with
    +    XFS_SICK_INO_FSVERITY_ZAPPED.
    +
    +    Signed-off-by: Darrick J. Wong <djwong@kernel.org>
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    + ## fs/xfs/Makefile ##
    +@@ fs/xfs/Makefile: xfs-y				+= $(addprefix scrub/, \
    + 				   dir.o \
    + 				   dirtree.o \
    + 				   fscounters.o \
    ++				   fsverity.o \
    + 				   health.o \
    + 				   ialloc.o \
    + 				   inode.o \
    +
      ## fs/xfs/libxfs/xfs_fs.h ##
     @@ fs/xfs/libxfs/xfs_fs.h: struct xfs_bulkstat {
      #define XFS_BS_SICK_SYMLINK	(1 << 6)  /* symbolic link remote target */
    @@ fs/xfs/libxfs/xfs_fs.h: struct xfs_bulkstat {
      
      /*
       * Project quota id helpers (previously projid was 16bit only
    +@@ fs/xfs/libxfs/xfs_fs.h: struct xfs_scrub_metadata {
    + #define XFS_SCRUB_TYPE_RGSUPER	30	/* realtime superblock */
    + #define XFS_SCRUB_TYPE_RTRMAPBT	31	/* rtgroup reverse mapping btree */
    + #define XFS_SCRUB_TYPE_RTREFCBT	32	/* realtime reference count btree */
    ++#define XFS_SCRUB_TYPE_FSVERITY	33	/* fsverity metadata */
    + 
    + /* Number of scrub subcommands. */
    +-#define XFS_SCRUB_TYPE_NR	33
    ++#define XFS_SCRUB_TYPE_NR	34
    + 
    + /*
    +  * This special type code only applies to the vectored scrub implementation.
     
      ## fs/xfs/libxfs/xfs_health.h ##
     @@ fs/xfs/libxfs/xfs_health.h: struct xfs_rtgroup;
    @@ fs/xfs/libxfs/xfs_health.h: struct xfs_rtgroup;
      #define XFS_SICK_INO_FORGET	(1 << 12)
      #define XFS_SICK_INO_DIRTREE	(1 << 13)  /* directory tree structure */
     +#define XFS_SICK_INO_FSVERITY	(1 << 14)  /* fsverity metadata */
    ++#define XFS_SICK_INO_FSVERITY_ZAPPED	(1 << 15) /* fsverity metadata erased */
      
      /* Primary evidence of health problems in a given group. */
      #define XFS_SICK_FS_PRIMARY	(XFS_SICK_FS_COUNTERS | \
    @@ fs/xfs/libxfs/xfs_health.h: struct xfs_rtgroup;
      
      #define XFS_SICK_INO_ZAPPED	(XFS_SICK_INO_BMBTD_ZAPPED | \
      				 XFS_SICK_INO_BMBTA_ZAPPED | \
    + 				 XFS_SICK_INO_DIR_ZAPPED | \
    +-				 XFS_SICK_INO_SYMLINK_ZAPPED)
    ++				 XFS_SICK_INO_SYMLINK_ZAPPED | \
    ++				 XFS_SICK_INO_FSVERITY_ZAPPED)
    + 
    + /* Secondary state related to (but not primary evidence of) health problems. */
    + #define XFS_SICK_FS_SECONDARY	(0)
     
    - ## fs/xfs/scrub/inode.c ##
    + ## fs/xfs/scrub/common.h ##
    +@@ fs/xfs/scrub/common.h: int xchk_setup_symlink(struct xfs_scrub *sc);
    + int xchk_setup_parent(struct xfs_scrub *sc);
    + int xchk_setup_dirtree(struct xfs_scrub *sc);
    + int xchk_setup_metapath(struct xfs_scrub *sc);
    ++int xchk_setup_fsverity(struct xfs_scrub *sc);
    + #ifdef CONFIG_XFS_RT
    + int xchk_setup_rtbitmap(struct xfs_scrub *sc);
    + int xchk_setup_rtsummary(struct xfs_scrub *sc);
    +
    + ## fs/xfs/scrub/fsverity.c (new) ##
     @@
    - #include "xfs_rmap.h"
    - #include "xfs_bmap_util.h"
    - #include "xfs_rtbitmap.h"
    ++// SPDX-License-Identifier: GPL-2.0-or-later
    ++/*
    ++ * Copyright (C) 2026 Red Hat, Inc.
    ++ */
    ++#include "xfs_platform.h"
    ++#include "xfs_fs.h"
    ++#include "xfs_shared.h"
    ++#include "xfs_format.h"
    ++#include "xfs_trans_resv.h"
    ++#include "xfs_trans_space.h"
    ++#include "xfs_mount.h"
    ++#include "xfs_log_format.h"
    ++#include "xfs_trans.h"
    ++#include "xfs_inode.h"
    ++#include "xfs_bmap_btree.h"
     +#include "xfs_health.h"
    - #include "scrub/scrub.h"
    - #include "scrub/common.h"
    - #include "scrub/btree.h"
    - #include "scrub/trace.h"
    - #include "scrub/repair.h"
    ++#include "scrub/scrub.h"
    ++#include "scrub/common.h"
    ++#include "scrub/fsverity.h"
     +#include "scrub/health.h"
    ++#include "scrub/repair.h"
     +
     +#include <linux/fsverity.h>
    - 
    - /* Prepare the attached inode for scrubbing. */
    - static inline int
    -@@ fs/xfs/scrub/inode.c: xchk_inode(
    - 	if (sc->verity_state == XCHK_VERITY_UNCHECKED)
    - 		xchk_ino_set_warning(sc, sc->sm->sm_ino);
    - 
    ++
    ++/*
    ++ * If the inode has the ondisk verity flag set on it, read the verity info and
    ++ * record in the scrub buffer whether activation failed and why.
    ++ *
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
    ++ * be freed.  Repair drops the page cache for those blocks before it frees
    ++ * them.
    ++ *
    ++ * Callers must hold the IOLOCK and must not hold the ILOCK or a transaction.
    ++ */
    ++static int
    ++xchk_fsverity_activate(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	struct xchk_fsverity	*fsv = sc->buf;
    ++	struct inode		*inode = VFS_I(sc->ip);
    ++	int			error;
    ++
    ++	fsv->state = XCHK_VERITY_OK;
    ++
     +	/*
    -+	 * If this is (or was) a verity inode, record that we checked its
    -+	 * verity state and clear any stale sickness.  After repair zaps
    -+	 * verity, S_VERITY is gone, so the sick bit is what tells us that
    -+	 * there is a stale health flag to clear.  Don't touch non-verity
    -+	 * inodes, and don't clear the sick bit while we cannot activate
    -+	 * fsverity.
    ++	 * Use the ondisk flag instead of IS_VERITY() because repair clears the
    ++	 * ondisk flag but leaves S_VERITY set until the inode is evicted.
     +	 */
    -+	if (sc->verity_state == XCHK_VERITY_OK &&
    -+	    (fsverity_active(VFS_I(sc->ip)) ||
    -+	     xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_FSVERITY)))
    -+		xchk_mark_healthy_if_clean(sc, XFS_SICK_INO_FSVERITY);
    ++	if (!(sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY))
    ++		return 0;
     +
    - 	xchk_inode_check_unlinked(sc);
    - 
    - 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
    -
    - ## fs/xfs/xfs_fsverity.c ##
    -@@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
    - 	if (error)
    - 		return error;
    - 
    --	if (is_empty)
    -+	if (is_empty) {
    -+		xfs_inode_mark_sick(ip, XFS_SICK_INO_FSVERITY);
    - 		return -ENODATA;
    ++	/*
    ++	 * Kernels built without fs-verity can only mount verity filesystems
    ++	 * readonly and cannot validate the verity metadata.
    ++	 */
    ++	if (!IS_ENABLED(CONFIG_FS_VERITY)) {
    ++		fsv->state = XCHK_VERITY_UNCHECKED;
    ++		return 0;
     +	}
    - 
    - 	/*
    - 	 * Make sure we can open large file on a 32-bit kernel
    -@@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
    - 
    - 	last_block_offset =
    - 		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
    --	if (last_block_offset <= xfs_fsverity_metadata_offset(ip))
    -+	if (last_block_offset <= xfs_fsverity_metadata_offset(ip)) {
    -+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
    - 		return -ENODATA;
    ++
    ++	error = fsverity_ensure_verity_info(inode);
    ++	switch (error) {
    ++	case 0:
    ++		/* fsverity is active */
    ++		return 0;
    ++	case -EFSCORRUPTED:
    ++		fsv->state = XCHK_VERITY_BAD_FORK;
    ++		return 0;
    ++	case -EFBIG:
    ++	case -EOPNOTSUPP:
    ++	case -EPERM:
    ++	case -ENOKEY:
    ++	case -EKEYREJECTED:
    ++	case -EKEYEXPIRED:
    ++	case -EKEYREVOKED:
    ++	case -ENOPKG:
    ++		fsv->state = XCHK_VERITY_UNCHECKED;
    ++		return 0;
    ++	case -ENODATA:
    ++	case -EINVAL:
    ++	case -EMSGSIZE:
    ++	case -ERANGE:
    ++	case -EBADMSG:
    ++		if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    ++						   XFS_SICK_INO_BMBTD_ZAPPED)) {
    ++			fsv->state = XCHK_VERITY_BAD_FORK;
    ++		} else {
    ++			fsv->state = XCHK_VERITY_BAD_DESC;
    ++		}
    ++		return 0;
    ++	default:
    ++		/* runtime errors */
    ++		return error;
     +	}
    - 
    - 	desc_size_pos = last_block_offset - sizeof(__be32);
    - 	error = fsverity_pagecache_read(inode, (char *)&d_desc_size,
    -@@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
    - 		return error;
    - 
    - 	desc_size = be32_to_cpu(d_desc_size);
    --	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
    -+	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE)) {
    -+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
    - 		return -ERANGE;
    --	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
    ++}
    ++
    ++/* Set us up to scrub fsverity metadata. */
    ++int
    ++xchk_setup_fsverity(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	unsigned int		resblks = 0;
    ++	int			error;
    ++
    ++	error = xchk_iget_for_scrubbing(sc);
    ++	if (error)
    ++		return error;
    ++
    ++	/* The dinode verifier only allows verity on regular user files. */
    ++	if (!S_ISREG(VFS_I(sc->ip)->i_mode) || xfs_is_internal_inode(sc->ip))
    ++		return -ENOENT;
    ++
    ++	sc->buf = kzalloc_obj(struct xchk_fsverity, XCHK_GFP_FLAGS);
    ++	if (!sc->buf)
    ++		return -ENOMEM;
    ++
    ++	xchk_ilock(sc, XFS_IOLOCK_EXCL);
    ++
    ++	error = xchk_fsverity_activate(sc);
    ++	if (error)
    ++		return error;
    ++
    ++	/*
    ++	 * Unmapping the Merkle tree can split the tail written realtime
    ++	 * extent and convert the part beyond EOF to unwritten, which can grow
    ++	 * the bmbt.  Reserve blocks for that split, like xfs_setattr_size()
    ++	 * does for truncate.  xchk_trans_alloc() ignores this unless we are
    ++	 * repairing.
    ++	 */
    ++	if (xfs_inode_has_bigrtalloc(sc->ip))
    ++		resblks = XFS_DIOSTRAT_SPACE_RES(sc->mp, 0);
    ++
    ++	error = xchk_trans_alloc(sc, resblks);
    ++	if (error)
    ++		return error;
    ++
    ++	error = xchk_ino_dqattach(sc);
    ++	if (error)
    ++		return error;
    ++
    ++	xchk_ilock(sc, XFS_ILOCK_EXCL);
    ++	return 0;
    ++}
    ++
    ++/* fsverity metadata. */
    ++int
    ++xchk_fsverity(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	struct xchk_fsverity	*fsv = sc->buf;
    ++
    ++	switch (fsv->state) {
    ++	case XCHK_VERITY_BAD_DESC:
    ++		xchk_ino_set_corrupt(sc, I_INO(sc->ip));
    ++		return 0;
    ++	case XCHK_VERITY_BAD_FORK:
    ++		/*
    ++		 * The data fork is damaged, so we cannot judge the verity
    ++		 * metadata.  Leave the health state alone; userspace has to
    ++		 * check this file again after the data fork is repaired.
    ++		 */
    ++		sc->sm->sm_flags |= XFS_SCRUB_OFLAG_XFAIL;
    ++		xchk_set_incomplete(sc);
    ++		return 0;
    ++	case XCHK_VERITY_UNCHECKED:
    ++		/*
    ++		 * This kernel cannot validate the verity metadata, so it must
    ++		 * not be recorded as healthy.
    ++		 */
    ++		xchk_ino_set_warning(sc, I_INO(sc->ip));
    ++		xchk_set_incomplete(sc);
    ++		return 0;
    ++	case XCHK_VERITY_OK:
    ++		break;
    ++	}
    ++
    ++	/*
    ++	 * Verity and DAX don't mix. Only clear DAX after we have
    ++	 * successfully activated verity, otherwise DAX wins
    ++	 */
    ++	if (fsv->state == XCHK_VERITY_OK &&
    ++	    (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY) &&
    ++	    (sc->ip->i_diflags2 & XFS_DIFLAG2_DAX)) {
    ++		fsv->clear_dax = true;
    ++		xchk_ino_set_corrupt(sc, I_INO(sc->ip));
    ++		return 0;
     +	}
     +
    -+	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos)) {
    -+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
    - 		return -ERANGE;
    ++	/*
    ++	 * If inode repair cleared the verity flag, the Merkle
    ++	 * tree and descriptor may still be mapped past EOF.
    ++	 */
    ++	if (!(sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)) {
    ++		if (xchk_file_looks_zapped(sc, XFS_SICK_INO_FSVERITY_ZAPPED)) {
    ++			if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    ++						   XFS_SICK_INO_BMBTD_ZAPPED) ||
    ++			    xfs_iread_extents(sc->tp, sc->ip, XFS_DATA_FORK)) {
    ++				/*
    ++				 * We cannot find the orphaned metadata until
    ++				 * the data fork is repaired.
    ++				 */
    ++				sc->sm->sm_flags |= XFS_SCRUB_OFLAG_XFAIL;
    ++				xchk_set_incomplete(sc);
    ++				return 0;
    ++			}
    ++			xchk_ino_set_corrupt(sc, I_INO(sc->ip));
    ++			return 0;
    ++		}
    ++
    ++		/*
    ++		 * There is no fsverity metadata to check, so tell userspace
    ++		 * that this file has nothing to scrub.
    ++		 */
    ++		return -ENOENT;
     +	}
    ++
    ++	/* There is no orphaned fsverity metadata left to remove. */
    ++	xchk_mark_healthy_if_clean(sc, XFS_SICK_INO_FSVERITY_ZAPPED);
    ++	return 0;
    ++}
    +
    + ## fs/xfs/scrub/fsverity.h (new) ##
    +@@
    ++/* SPDX-License-Identifier: GPL-2.0-or-later */
    ++/*
    ++ * Copyright (C) 2026 Red Hat, Inc.
    ++ */
    ++#ifndef __XFS_SCRUB_FSVERITY_H__
    ++#define __XFS_SCRUB_FSVERITY_H__
    ++
    ++/* fsverity state on inode */
    ++enum xchk_verity_state {
    ++	XCHK_VERITY_OK,		/* not a verity file, or activation worked */
    ++	XCHK_VERITY_BAD_DESC,	/* verity metadata is bad or missing */
    ++	XCHK_VERITY_BAD_FORK,	/* data fork is damaged, can't judge verity */
    ++	XCHK_VERITY_UNCHECKED,	/* this kernel can't validate verity metadata */
    ++};
    ++
    ++/* fsverity activation state shared between the scrub and repair functions. */
    ++struct xchk_fsverity {
    ++	enum xchk_verity_state	state;
    ++	bool			clear_dax;
    ++};
    ++
    ++#endif /* __XFS_SCRUB_FSVERITY_H__ */
    +
    + ## fs/xfs/scrub/health.c ##
    +@@ fs/xfs/scrub/health.c: static const struct xchk_health_map type_to_health_flag[XFS_SCRUB_TYPE_NR] = {
    + 	[XFS_SCRUB_TYPE_RGSUPER]	= { XHG_RTGROUP, XFS_SICK_RG_SUPER },
    + 	[XFS_SCRUB_TYPE_RTRMAPBT]	= { XHG_RTGROUP, XFS_SICK_RG_RMAPBT },
    + 	[XFS_SCRUB_TYPE_RTREFCBT]	= { XHG_RTGROUP, XFS_SICK_RG_REFCNTBT },
    ++	[XFS_SCRUB_TYPE_FSVERITY]	= { XHG_INO, XFS_SICK_INO_FSVERITY },
    + };
    + 
    + /* Return the health status mask for this scrub type. */
    +
    + ## fs/xfs/scrub/scrub.c ##
    +@@ fs/xfs/scrub/scrub.c: static const struct xchk_meta_ops meta_scrub_ops[] = {
    + 		.has	= xfs_has_rtreflink,
    + 		.repair	= xrep_rtrefcountbt,
    + 	},
    ++	[XFS_SCRUB_TYPE_FSVERITY] = {	/* fsverity metadata */
    ++		.type	= ST_INODE,
    ++		.setup	= xchk_setup_fsverity,
    ++		.scrub	= xchk_fsverity,
    ++		.has	= xfs_has_verity,
    ++		.repair	= xrep_notsupported,
    ++	},
    + };
    + 
    + static int
    +
    + ## fs/xfs/scrub/scrub.h ##
    +@@ fs/xfs/scrub/scrub.h: int xchk_symlink(struct xfs_scrub *sc);
    + int xchk_parent(struct xfs_scrub *sc);
    + int xchk_dirtree(struct xfs_scrub *sc);
    + int xchk_metapath(struct xfs_scrub *sc);
    ++int xchk_fsverity(struct xfs_scrub *sc);
    + #ifdef CONFIG_XFS_RT
    + int xchk_rtbitmap(struct xfs_scrub *sc);
    + int xchk_rtsummary(struct xfs_scrub *sc);
    +
    + ## fs/xfs/scrub/stats.c ##
    +@@ fs/xfs/scrub/stats.c: static const char *name_map[XFS_SCRUB_TYPE_NR] = {
    + 	[XFS_SCRUB_TYPE_RGSUPER]	= "rgsuper",
    + 	[XFS_SCRUB_TYPE_RTRMAPBT]	= "rtrmapbt",
    + 	[XFS_SCRUB_TYPE_RTREFCBT]	= "rtrefcountbt",
    ++	[XFS_SCRUB_TYPE_FSVERITY]	= "fsverity",
    + 	[XFS_SCRUB_TYPE_HEALTHY]	= "healthy",
    + };
      
    - 	if (!buf_size)
    - 		return desc_size;
    -@@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
    - 		return -ERANGE;
    +
    + ## fs/xfs/scrub/trace.h ##
    +@@ fs/xfs/scrub/trace.h: TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_METAPATH);
    + TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RGSUPER);
    + TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTRMAPBT);
    + TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTREFCBT);
    ++TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_FSVERITY);
      
    - 	desc_pos = round_down(desc_size_pos - desc_size, blocksize);
    --	if (desc_pos < xfs_fsverity_metadata_offset(ip))
    -+	if (desc_pos < xfs_fsverity_metadata_offset(ip)) {
    -+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
    - 		return -ERANGE;
    -+	}
    + #define XFS_SCRUB_TYPE_STRINGS \
    + 	{ XFS_SCRUB_TYPE_PROBE,		"probe" }, \
    +@@ fs/xfs/scrub/trace.h: TRACE_DEFINE_ENUM(XFS_SCRUB_TYPE_RTREFCBT);
    + 	{ XFS_SCRUB_TYPE_METAPATH,	"metapath" }, \
    + 	{ XFS_SCRUB_TYPE_RGSUPER,	"rgsuper" }, \
    + 	{ XFS_SCRUB_TYPE_RTRMAPBT,	"rtrmapbt" }, \
    +-	{ XFS_SCRUB_TYPE_RTREFCBT,	"rtrefcountbt" }
    ++	{ XFS_SCRUB_TYPE_RTREFCBT,	"rtrefcountbt" }, \
    ++	{ XFS_SCRUB_TYPE_FSVERITY,	"fsverity" }
      
    - 	error = fsverity_pagecache_read(inode, buf, desc_size, desc_pos);
    - 	if (error)
    + #define XFS_SCRUB_FLAG_STRINGS \
    + 	{ XFS_SCRUB_IFLAG_REPAIR,		"repair" }, \
     
      ## fs/xfs/xfs_health.c ##
     @@ fs/xfs/xfs_health.c: static const struct ioctl_sick_map ino_map[] = {
    @@ fs/xfs/xfs_health.c: static const struct ioctl_sick_map ino_map[] = {
      	{ XFS_SICK_INO_SYMLINK_ZAPPED,	XFS_BS_SICK_SYMLINK },
      	{ XFS_SICK_INO_DIRTREE,	XFS_BS_SICK_DIRTREE },
     +	{ XFS_SICK_INO_FSVERITY,	XFS_BS_SICK_FSVERITY },
    ++	{ XFS_SICK_INO_FSVERITY_ZAPPED,	XFS_BS_SICK_FSVERITY },
      };
      
      /* Fill out bulkstat health info. */
 2:  7405272f5744 ! 25:  9223ecd2e6f1 fsverity: Hold inode lock while building the Merkle tree
    @@
      ## Metadata ##
    -Author: Eric Biggers <ebiggers@kernel.org>
    +Author: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## Commit message ##
    -    fsverity: Hold inode lock while building the Merkle tree
    -
    -    FS_IOC_ENABLE_VERITY drops i_rwsem while building the Merkle tree,
    -    relying on deny_write_access() to keep the file from changing.
    -
    -    However, that doesn't exclude operations that take i_rwsem without
    -    needing a writable fd.  Some of these are available to the file owner
    -    (or, in the case of F2FS_IOC_SET_PIN_FILE, to anyone who can open the
    -    file) and interfere with enabling verity:
    -
    -    - On ext4, clearing EXT4_EXTENTS_FL on a small file converts it to
    -      indirect block mapping.  Yet, enabling verity still completes.  The
    -      next time the inode is loaded, EXT4_ERROR_INODE() is called, which can
    -      remount the filesystem read-only or panic.
    -
    -    - On f2fs, F2FS_COMPR_FL or F2FS_IOC_SET_PIN_FILE can be set on a file
    -      that has no blocks allocated yet.  That flips its compression or
    -      pinning state while the Merkle tree is being written.
    -
    -    Also, ext4 and f2fs write the Merkle tree using buffered writes to the
    -    pagecache.  That isn't safe without i_rwsem; e.g., concurrently changing
    -    EXT4_JOURNAL_DATA_FL can corrupt the journal or the tree.
    -
    -    Fix this by holding i_rwsem from ->begin_enable_verity() through
    -    ->end_enable_verity().
    -
    -    Since ->read_iter() takes i_rwsem for read for O_DIRECT on ext4 and
    -    btrfs, read the file data using filemap_read() instead of
    -    __kernel_read().  Note: a side effect is that these internal reads no
    -    longer generate fsnotify access events or count towards I/O stats.
    -
    -    This reverses the original decision not to hold i_rwsem during the
    -    build.  chmod, chown, unlink, O_DIRECT reads, etc. on the file will now
    -    wait -- possibly long enough to trigger hung task warnings on very large
    -    files.  That risk is accepted: correctness requires the lock, and
    -    enabling verity is rare and normally done on files not otherwise in use.
    -
    -    A concurrent FS_IOC_ENABLE_VERITY on the same file no longer fails with
    -    EBUSY, but rather waits on the lock (killably) then fails with EEXIST
    -    (or continues on, if the first call failed).  This breaks xfstest
    -    generic/572, which tests the EBUSY case and will need to be updated; it
    -    isn't known to break any real users.  The now-unreachable EBUSY checks
    -    in the filesystems will be removed by later commits.
    -
    -    Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
    -    Link: https://lore.kernel.org/r/20261209073318.GJ2380@sol
    -    Cc: stable@vger.kernel.org
    -    Signed-off-by: Eric Biggers <ebiggers@kernel.org>
    -    Reviewed-by: Christoph Hellwig <hch@lst.de>
    -    Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
    -
    - ## Documentation/filesystems/fsverity.rst ##
    -@@ Documentation/filesystems/fsverity.rst: FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
    - the file and persist it to a filesystem-specific location associated
    - with the file, then mark the file as a verity file.  This ioctl may
    - take a long time to execute on large files, and it is interruptible by
    --fatal signals.
    -+fatal signals.  The inode lock is held for the duration, so other
    -+operations on the file that need it (e.g. chmod, chown, unlink, and
    -+direct I/O reads) will wait until the ioctl finishes.  This includes a
    -+concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
    -+fails with EEXIST if the first one succeeded.  (Older kernels instead
    -+fail immediately with EBUSY in this case.)
    - 
    - FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
    - it must be executed on an O_RDONLY file descriptor and no processes
    -@@ Documentation/filesystems/fsverity.rst: FS_IOC_ENABLE_VERITY can fail with the following errors:
    - - ``EACCES``: the process does not have write access to the file
    - - ``EBADF``: the file descriptor is not open for reading
    - - ``EBADMSG``: the builtin signature is malformed
    --- ``EBUSY``: this ioctl is already running on the file
    - - ``EEXIST``: the file already has verity enabled
    - - ``EFAULT``: the caller provided inaccessible memory
    - - ``EFBIG``: the file is too large to enable verity on
    -
    - ## fs/verity/enable.c ##
    -@@
    - #include <linux/mount.h>
    - #include <linux/sched/signal.h>
    - #include <linux/uaccess.h>
    -+#include <linux/uio.h>
    - 
    - struct block_buffer {
    - 	u32 filled;
    -@@ fs/verity/enable.c: static int hash_one_block(const struct merkle_tree_params *params,
    - 
    - 	/*
    - 	 * Safety check to prevent a buffer overflow in case of a filesystem bug
    --	 * that allows the file size to change despite deny_write_access(), or a
    --	 * bug in the Merkle tree logic itself
    -+	 * that allows the file size to change despite deny_write_access() and
    -+	 * i_rwsem being held, or a bug in the Merkle tree logic itself
    - 	 */
    - 	if (WARN_ON_ONCE(next->is_root_hash && next->filled != 0))
    - 		return -EINVAL;
    -@@ fs/verity/enable.c: static int write_merkle_tree_block(struct file *file, const u8 *buf,
    - 	return err;
    - }
    - 
    -+/*
    -+ * Read file data directly from the pagecache.  ->read_iter() can't be used,
    -+ * since i_rwsem is already held for write and some ->read_iter()
    -+ * implementations (e.g. O_DIRECT on ext4 and btrfs) take it for read.  Clear
    -+ * ki_flags so that IOCB_DIRECT etc. aren't inherited from @filp; this is always
    -+ * a pagecache read.
    -+ */
    -+static ssize_t read_data_block(struct file *filp, void *buf, size_t count,
    -+			       loff_t pos)
    -+{
    -+	struct kvec iov = {
    -+		.iov_base = buf,
    -+		.iov_len = count,
    -+	};
    -+	struct kiocb kiocb;
    -+	struct iov_iter iter;
    -+
    -+	init_sync_kiocb(&kiocb, filp);
    -+	kiocb.ki_flags = 0;
    -+	kiocb.ki_pos = pos;
    -+	iov_iter_kvec(&iter, ITER_DEST, &iov, 1, count);
    -+	return filemap_read(&kiocb, &iter, 0);
    -+}
    -+
    - /*
    -  * Build the Merkle tree for the given file using the given parameters, and
    -  * return the root hash in @root_hash.
    -@@ fs/verity/enable.c: static int build_merkle_tree(struct file *filp,
    - 	/* Hash each data block, also hashing the tree blocks as they fill up */
    - 	for (offset = 0; offset < data_size; offset += params->block_size) {
    - 		ssize_t bytes_read;
    --		loff_t pos = offset;
    - 
    - 		buffers[-1].filled = min_t(u64, params->block_size,
    - 					   data_size - offset);
    --		bytes_read = __kernel_read(filp, buffers[-1].data,
    --					   buffers[-1].filled, &pos);
    -+		bytes_read = read_data_block(filp, buffers[-1].data,
    -+					     buffers[-1].filled, offset);
    - 		if (bytes_read < 0) {
    - 			err = bytes_read;
    - 			fsverity_err(inode, "Error %d reading file data", err);
    -@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    - 	trace_fsverity_enable(inode, &params);
    - 
    - 	/*
    --	 * Start enabling verity on this file, serialized by the inode lock.
    --	 * Fail if verity is already enabled or is already being enabled.
    -+	 * Hold the inode lock continuously from ->begin_enable_verity() through
    -+	 * ->end_enable_verity().  This serializes concurrent enables, and it
    -+	 * excludes operations that deny_write_access() doesn't, i.e. ones that
    -+	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
    -+	 * It's also required because ->write_merkle_tree_block() may do
    -+	 * buffered writes to the pagecache.
    - 	 */
    --	inode_lock(inode);
    --	if (IS_VERITY(inode))
    -+	err = inode_lock_killable(inode);
    -+	if (err)
    -+		goto out;
    -+	if (IS_VERITY(inode)) {
    - 		err = -EEXIST;
    --	else
    --		err = vops->begin_enable_verity(filp);
    --	inode_unlock(inode);
    -+		goto out_unlock;
    +    xfs: repair fsverity metadata
    +
    +    XFS online repair does not regenerate bad fsverity descriptor.  Repair
    +    removes the fsverity metadata that is mapped past EOF and clears the
    +    verity flag. The usage model for fsverity says that programs that care
    +    about verity state must check the flag after opening the file, so
    +    clearing it does not compromise that model.
    +
    +    Repair also frees the orphaned metadata of files marked with
    +    XFS_SICK_INO_FSVERITY_ZAPPED, whose verity flag is already gone.
    +
    +    Only whole realtime allocation units can be freed, so start at the first
    +    allocation unit boundary past EOF.  If the data fork is damaged or its
    +    extents cannot be loaded, fail the repair and leave the health state
    +    alone so that a later run can free the metadata once the data fork has
    +    been repaired.
    +
    +    Drop the page cache for the post-EOF blocks before freeing them.
    +
    +    Signed-off-by: Darrick J. Wong <djwong@kernel.org>
    +    Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +
    + ## fs/xfs/Makefile ##
    +@@ fs/xfs/Makefile: xfs-y				+= $(addprefix scrub/, \
    + 				   dirtree_repair.o \
    + 				   findparent.o \
    + 				   fscounters_repair.o \
    ++				   fsverity_repair.o \
    + 				   ialloc_repair.o \
    + 				   inode_repair.o \
    + 				   newbt.o \
    +
    + ## fs/xfs/scrub/fsverity.c ##
    +@@ fs/xfs/scrub/fsverity.c: xchk_setup_fsverity(
    + 	if (xfs_inode_has_bigrtalloc(sc->ip))
    + 		resblks = XFS_DIOSTRAT_SPACE_RES(sc->mp, 0);
    + 
    ++	/*
    ++	 * Repair will free the Merkle tree, so invalidate those pages first or
    ++	 * they would sit over a hole
    ++	 */
    ++	if (xchk_could_repair(sc)) {
    ++		error = xrep_setup_fsverity(sc);
    ++		if (error)
    ++			return error;
     +	}
    -+	err = vops->begin_enable_verity(filp);
    - 	if (err)
    --		goto out;
    -+		goto out_unlock;
    - 
    --	/*
    --	 * Build the Merkle tree.  Don't hold the inode lock during this, since
    --	 * on huge files this may take a very long time and we don't want to
    --	 * force unrelated syscalls like chown() to block forever.  We don't
    --	 * need the inode lock here because deny_write_access() already prevents
    --	 * the file from being written to or truncated, and we still serialize
    --	 * ->begin_enable_verity() and ->end_enable_verity() using the inode
    --	 * lock and only allow one process to be here at a time on a given file.
    --	 */
    -+	/* Build the Merkle tree. */
    - 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
    - 	err = build_merkle_tree(filp, &params, desc->root_hash);
    - 	if (err) {
    -@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    - 		goto rollback;
    - 	}
    ++
    + 	error = xchk_trans_alloc(sc, resblks);
    + 	if (error)
    + 		return error;
    +@@ fs/xfs/scrub/fsverity.c: xchk_fsverity(
    + 		}
      
    --	/*
    --	 * Tell the filesystem to finish enabling verity on the file.
    --	 * Serialized with ->begin_enable_verity() by the inode lock.
    --	 */
    --	inode_lock(inode);
    -+	/* Tell the filesystem to finish enabling verity on the file. */
    - 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
    --	inode_unlock(inode);
    - 	if (err) {
    - 		fsverity_err(inode, "%ps() failed with err %d",
    - 			     vops->end_enable_verity, err);
    -@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    - 	} else if (WARN_ON_ONCE(!IS_VERITY(inode))) {
    - 		fsverity_remove_info(vi);
    - 		err = -EINVAL;
    --	} else {
    -+	}
    -+	inode_unlock(inode);
    -+	if (!err) {
      		/*
    - 		 * Now that verity is enabled, report the signature (if any) to
    - 		 * LSMs.  We tolerate that a process racing with this ioctl can
    -@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    - 	return err;
    - 
    - rollback:
    --	inode_lock(inode);
    - 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
    -+out_unlock:
    - 	inode_unlock(inode);
    - 	goto out;
    +-		 * There is no fsverity metadata to check, so tell userspace
    +-		 * that this file has nothing to scrub.
    ++		 * Not verity: report clean after a repair removed the
    ++		 * metadata, or to clear a stale health flag.
    + 		 */
    +-		return -ENOENT;
    ++		if (!(sc->flags & XREP_ALREADY_FIXED) &&
    ++		    !xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_FSVERITY))
    ++			return -ENOENT;
    + 	}
    + 
    + 	/* There is no orphaned fsverity metadata left to remove. */
    +
    + ## fs/xfs/scrub/fsverity_repair.c (new) ##
    +@@
    ++// SPDX-License-Identifier: GPL-2.0-or-later
    ++/*
    ++ * Copyright (C) 2026 Red Hat, Inc.
    ++ */
    ++#include "xfs_platform.h"
    ++#include "xfs_fs.h"
    ++#include "xfs_shared.h"
    ++#include "xfs_format.h"
    ++#include "xfs_trans_resv.h"
    ++#include "xfs_mount.h"
    ++#include "xfs_log_format.h"
    ++#include "xfs_trans.h"
    ++#include "xfs_inode.h"
    ++#include "xfs_health.h"
    ++#include "xfs_bmap.h"
    ++#include "scrub/scrub.h"
    ++#include "scrub/common.h"
    ++#include "scrub/fsverity.h"
    ++#include "scrub/health.h"
    ++#include "scrub/repair.h"
    ++
    ++#include <linux/pagemap.h>
    ++
    ++/*
    ++ * fsverity Metadata Repair
    ++ * ========================
    ++ *
    ++ * XFS fsverity repair should not try to regenerate bad fsverity descriptor, so
    ++ * repair removes the post-EOF metadata and clears the verity flag.  The usage
    ++ * model for fsverity requires that any program that cares about verity state
    ++ * call statx/getflags to check that the flag is set after opening the file, so
    ++ * clearing the flag does not compromise that model.
    ++ *
    ++ * Repair clears only the ondisk flag.  fsverity assumes that S_VERITY is set
    ++ * once and never cleared while the inode is in use, so leave the in-core flag
    ++ * alone and mark the dentries dontcache so that the inode is evicted and
    ++ * reloaded from disk soon after repair.
    ++ *
    ++ * Inode repair clears verity flags that cannot be valid, but it leaves the
    ++ * orphaned metadata in place and marks the inode instead.  Repair removes that
    ++ * metadata here, once the data fork is known to be intact.
    ++ */
    ++
    ++/* Will repair remove fsverity metadata from this file? */
    ++static inline bool
    ++xrep_fsverity_will_zap(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	struct xchk_fsverity	*fsv = sc->buf;
    ++
    ++	if (fsv->state == XCHK_VERITY_BAD_DESC)
    ++		return true;
    ++
    ++	/*
    ++	 * Test the ondisk flag, not IS_VERITY(), because the in-core flag is
    ++	 * only cleared when the inode is evicted.
    ++	 */
    ++	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
    ++		return false;
    ++
    ++	return xchk_file_looks_zapped(sc, XFS_SICK_INO_FSVERITY_ZAPPED);
    ++}
    ++
    ++/* Drop the stale post-EOF metadata before repair frees those blocks. */
    ++int
    ++xrep_setup_fsverity(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	if (!xrep_fsverity_will_zap(sc))
    ++		return 0;
    ++
    ++	/* the lock would be unlocked by teardown */
    ++	xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
    ++	truncate_inode_pages(VFS_I(sc->ip)->i_mapping, XFS_ISIZE(sc->ip));
    ++	return 0;
    ++}
    ++
    ++static int
    ++xrep_fsverity_clear_flag(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    ++
    ++	/*
    ++	 * Leave S_VERITY set: fsverity assumes that the flag is never cleared
    ++	 * while the inode is in use.  The inode is reloaded from disk without
    ++	 * the flag after it is evicted.
    ++	 */
    ++	d_mark_dontcache(VFS_I(sc->ip));
    ++
    ++	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
    ++	return xrep_roll_trans(sc);
    ++}
    ++
    ++int
    ++xrep_fsverity(
    ++	struct xfs_scrub	*sc)
    ++{
    ++	struct xchk_fsverity	*fsv = sc->buf;
    ++	int			error;
    ++
    ++	if (fsv->clear_dax) {
    ++		xfs_trans_ijoin(sc->tp, sc->ip, 0);
    ++		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
    ++		xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
    ++
    ++		return xrep_roll_trans(sc);
    ++	}
    ++
    ++	if (!xrep_fsverity_will_zap(sc))
    ++		return 0;
    ++
    ++	/*
    ++	 * We cannot find the metadata without a working data fork.  Fail and
    ++	 * leave the health state alone so that a later repair can retry once
    ++	 * the data fork has been fixed.
    ++	 */
    ++	if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    ++					   XFS_SICK_INO_BMBTD_ZAPPED))
    ++		return -EFSCORRUPTED;
    ++
    ++	xfs_trans_ijoin(sc->tp, sc->ip, 0);
    ++
    ++	/*
    ++	 * xfs_bunmapi_range() subtracts the freed blocks from i_nblocks and
    ++	 * decrements if_nextents without validating either.  If the ondisk
    ++	 * counters were understated, the decrements can underflow and the
    ++	 * deferred rolls can commit the bad values.  Recompute the counters
    ++	 * from the forks before unmapping anything.
    ++	 */
    ++	error = xrep_inode_blockcounts(sc);
    ++	if (error)
    ++		return error;
    ++	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
    ++
    ++	/*
    ++	 * Start the unmap at EOF instead of rounding up to the next realtime
    ++	 * extent boundary: __xfs_bunmapi() splits the tail realtime extent and
    ++	 * converts the part beyond EOF to unwritten, so leftover Merkle tree
    ++	 * blocks read back as zeroes and a later eofblocks scan can free them.
    ++	 * The scrub transaction reserved blocks for that split.
    ++	 */
    ++	error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
    ++			XFS_B_TO_FSB(sc->mp, XFS_ISIZE(sc->ip)),
    ++			XFS_MAX_FILEOFF);
    ++	if (error)
    ++		return error;
    ++
    ++	/* Inode repair already cleared the flag on an orphaned tree. */
    ++	if (fsv->state != XCHK_VERITY_BAD_DESC) {
    ++		if (sc->ip->i_diflags2 & XFS_DIFLAG2_DAX)
    ++			d_mark_dontcache(VFS_I(sc->ip));
    ++		return 0;
    ++	}
    ++	return xrep_fsverity_clear_flag(sc);
    ++}
    +
    + ## fs/xfs/scrub/inode_repair.c ##
    +@@ fs/xfs/scrub/inode_repair.c: xrep_dinode_problems(
    +  * detect, so we don't check them all that rigorously.
    +  */
    + 
    +-/* Make sure block and extent counts are ok. */
    +-STATIC int
    ++/*
    ++ * Make sure block and extent counts are ok.  The caller must hold the ILOCK
    ++ * and must have joined the inode to the scrub transaction.
    ++ */
    ++int
    + xrep_inode_blockcounts(
    + 	struct xfs_scrub	*sc)
    + {
    +
    + ## fs/xfs/scrub/repair.h ##
    +@@ fs/xfs/scrub/repair.h: int xrep_setup_xfbtree(struct xfs_scrub *sc, const char *descr);
    + 
    + int xrep_ino_ensure_extent_count(struct xfs_scrub *sc, int whichfork,
    + 		xfs_extnum_t nextents);
    ++int xrep_inode_blockcounts(struct xfs_scrub *sc);
    + int xrep_reset_perag_resv(struct xfs_scrub *sc);
    + void xrep_reset_fork_to_extents(struct xfs_scrub *sc, int whichfork);
    + int xrep_bmap(struct xfs_scrub *sc, int whichfork, bool allow_unwritten);
    +@@ fs/xfs/scrub/repair.h: int xrep_setup_directory(struct xfs_scrub *sc);
    + int xrep_setup_parent(struct xfs_scrub *sc);
    + int xrep_setup_nlinks(struct xfs_scrub *sc);
    + int xrep_setup_symlink(struct xfs_scrub *sc, unsigned int *resblks);
    ++int xrep_setup_fsverity(struct xfs_scrub *sc);
    + int xrep_setup_dirtree(struct xfs_scrub *sc);
    + int xrep_setup_rtrmapbt(struct xfs_scrub *sc);
    + int xrep_setup_rtrefcountbt(struct xfs_scrub *sc);
    +@@ fs/xfs/scrub/repair.h: int xrep_xattr(struct xfs_scrub *sc);
    + int xrep_directory(struct xfs_scrub *sc);
    + int xrep_parent(struct xfs_scrub *sc);
    + int xrep_symlink(struct xfs_scrub *sc);
    ++int xrep_fsverity(struct xfs_scrub *sc);
    + int xrep_dirtree(struct xfs_scrub *sc);
    + int xrep_metapath(struct xfs_scrub *sc);
    + 
    +@@ fs/xfs/scrub/repair.h: xrep_setup_nothing(
    + 	return 0;
      }
    -@@ fs/verity/enable.c: int fsverity_ioctl_enable(struct file *filp, const void __user *uarg)
    - 	if (err)
    - 		return err;
    - 	/*
    --	 * __kernel_read() is used while building the Merkle tree.  So, we can't
    --	 * allow file descriptors that were opened for ioctl access only, using
    -+	 * We need to read the file data while building the Merkle tree, so
    -+	 * reject file descriptors that were opened for ioctl access only using
    - 	 * the special nonstandard access mode 3.  O_RDONLY only, please!
    - 	 */
    - 	if (!(filp->f_mode & FMODE_READ))
    + #define xrep_setup_ag_allocbt		xrep_setup_nothing
    ++#define xrep_setup_fsverity		xrep_setup_nothing
    + #define xrep_setup_ag_rmapbt		xrep_setup_nothing
    + #define xrep_setup_ag_refcountbt	xrep_setup_nothing
    + #define xrep_setup_xattr		xrep_setup_nothing
    +@@ fs/xfs/scrub/repair.h: static inline int xrep_setup_symlink(struct xfs_scrub *sc, unsigned int *x)
    + #define xrep_directory			xrep_notsupported
    + #define xrep_parent			xrep_notsupported
    + #define xrep_symlink			xrep_notsupported
    ++#define xrep_fsverity			xrep_notsupported
    + #define xrep_dirtree			xrep_notsupported
    + #define xrep_metapath			xrep_notsupported
    + #define xrep_rgsuperblock		xrep_notsupported
     
    - ## include/linux/fsverity.h ##
    -@@ include/linux/fsverity.h: struct fsverity_operations {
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
    - 	 * the on-disk inode.  Finally, on success (only when rollback is no
    - 	 * longer possible!) it must set S_VERITY in the VFS inode.
    - 	 *
    --	 * i_rwsem is held for write, but it may have been dropped between
    --	 * ->begin_enable_verity() and ->end_enable_verity().
    -+	 * i_rwsem is held for write continuously from ->begin_enable_verity()
    -+	 * through ->end_enable_verity().
    - 	 *
    - 	 * Return: 0 on success, -errno on failure
    - 	 */
    -@@ include/linux/fsverity.h: struct fsverity_operations {
    - 	 * @digest_size: size of zero_digest, in bytes
    - 	 *
    - 	 * This is only called between ->begin_enable_verity() and
    --	 * ->end_enable_verity().
    -+	 * ->end_enable_verity(), with i_rwsem held for write.
    - 	 *
    - 	 * Return: 0 on success, -errno on failure
    - 	 */
    + ## fs/xfs/scrub/scrub.c ##
    +@@ fs/xfs/scrub/scrub.c: static const struct xchk_meta_ops meta_scrub_ops[] = {
    + 		.setup	= xchk_setup_fsverity,
    + 		.scrub	= xchk_fsverity,
    + 		.has	= xfs_has_verity,
    +-		.repair	= xrep_notsupported,
    ++		.repair	= xrep_fsverity,
    + 	},
    + };
    + 
25:  562b388bdb39 ! 26:  d207019e6928 xfs: check and repair the verity inode flag state
    @@
      ## Metadata ##
    -Author: Darrick J. Wong <djwong@kernel.org>
    +Author: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## Commit message ##
         xfs: check and repair the verity inode flag state
     
    -    If an inode has the incore verity iflag set, make sure that we can
    -    actually activate fsverity on that inode.  If activation fails due to
    -    a fsverity metadata validation error, clear the flag and delete
    -    fs-verity metadata. The usage model for fsverity requires that any
    -    program that cares about verity state is required to call statx/getflags
    -    to check that the flag is set after opening the file, so clearing the
    -    flag will not compromise that model.
    +    Make sure that the combination of features, file type, and other inode
    +    flags can actually work on inode with fsverity and try to fix it.
    +
    +    The verity flag also cannot be valid if the file size is too large for
    +    fsverity to store its metadata past EOF. We have to strip fsverity flag
    +    as we don't know how to fix the i_size.
    +
    +    Clearing the flag orphans the Merkle tree and the descriptor that are
    +    mapped past EOF. These inodes are marked with
    +    XFS_SICK_INO_FSVERITY_ZAPPED, so that repair can free metadata blocks.
     
         Signed-off-by: Darrick J. Wong <djwong@kernel.org>
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    - ## fs/xfs/scrub/common.c ##
    -@@
    - #include "xfs_rtrmap_btree.h"
    - #include "xfs_bmap_util.h"
    - #include "xfs_rtrefcount_btree.h"
    -+#include "xfs_health.h"
    - #include "scrub/scrub.h"
    - #include "scrub/common.h"
    - #include "scrub/trace.h"
    -@@
    - #include "scrub/health.h"
    - #include "scrub/tempfile.h"
    - 
    -+#include <linux/fsverity.h>
    -+
    - /* Common code for the metadata scrubbers. */
    - 
    - /*
    -@@ fs/xfs/scrub/common.c: xchk_inode_count_blocks(
    - 	return xfs_bmap_count_blocks(sc->tp, sc->ip, whichfork, nextents,
    - 			count);
    - }
    -+
    -+/*
    -+ * If this inode has S_VERITY set on it, read the verity info and record in
    -+ * sc->verity_state whether activation failed and why.
    -+ *
    -+ * - ENODATA: the data fork was read successfully, but nothing is mapped past
    -+ *   EOF
    -+ * - EFSCORRUPTED: the data fork mappings could not be loaded
    -+ * - EINVAL, EMSGSIZE, ERANGE, EBADMSG: the descriptor was read and is
    -+ *   invalid. EBADMSG is also EFSBADCRC for a bad bmbt block checksum, so the
    -+ *   sickness check below catches that case.
    -+ * - EFBIG, EOPNOTSUPP, EPERM, ENOKEY, EKEYREJECTED, EKEYEXPIRED,
    -+ *   EKEYREVOKED, ENOPKG: this kernel cannot handle the file (too large for
    -+ *   the page size or 32-bit page cache, unsupported block size) or the
    -+ *   signature policy or keyring rejects it.
    -+ *
    -+ * If the data fork is damaged, we cannot tell if the verity metadata is bad,
    -+ * and we must not disable fsverity because the post-EOF Merkle tree could not
    -+ * be freed.
    -+ *
    -+ * Callers must hold the IOLOCK and must not hold the ILOCK or a transaction.
    -+ */
    -+int
    -+xchk_inode_setup_verity(
    -+	struct xfs_scrub	*sc)
    -+{
    -+	struct inode		*inode = VFS_I(sc->ip);
    -+	int			error;
    -+
    -+	sc->verity_state = XCHK_VERITY_OK;
    -+
    -+	if (!S_ISREG(inode->i_mode) || xfs_is_internal_inode(sc->ip))
    -+		return 0;
    -+
    -+	if (!fsverity_active(inode))
    -+		return 0;
    -+
    -+	error = fsverity_ensure_verity_info(inode);
    -+	switch (error) {
    -+	case 0:
    -+		/* fsverity is active */
    -+		return 0;
    -+	case -EFSCORRUPTED:
    -+		sc->verity_state = XCHK_VERITY_BAD_FORK;
    -+		return 0;
    -+	case -EFBIG:
    -+	case -EOPNOTSUPP:
    -+	case -EPERM:
    -+	case -ENOKEY:
    -+	case -EKEYREJECTED:
    -+	case -EKEYEXPIRED:
    -+	case -EKEYREVOKED:
    -+	case -ENOPKG:
    -+		sc->verity_state = XCHK_VERITY_UNCHECKED;
    -+		return 0;
    -+	case -ENODATA:
    -+	case -EINVAL:
    -+	case -EMSGSIZE:
    -+	case -ERANGE:
    -+	case -EBADMSG:
    -+		if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    -+						   XFS_SICK_INO_BMBTD_ZAPPED)) {
    -+			sc->verity_state = XCHK_VERITY_BAD_FORK;
    -+		} else {
    -+			sc->verity_state = XCHK_VERITY_BAD_DESC;
    -+
    -+			/*
    -+			 * Repair will free the Merkle tree, invalidate them or
    -+			 * they would sit over a hole.
    -+			 * Scrub teardown releases the MMAPLOCK.
    -+			 */
    -+			if (xchk_could_repair(sc)) {
    -+				xchk_ilock(sc, XFS_MMAPLOCK_EXCL);
    -+				truncate_inode_pages(inode->i_mapping,
    -+						     XFS_ISIZE(sc->ip));
    -+			}
    -+		}
    -+		return 0;
    -+	default:
    -+		/* runtime errors */
    -+		return error;
    -+	}
    -+	return 0;
    -+}
    -
    - ## fs/xfs/scrub/common.h ##
    -@@ fs/xfs/scrub/common.h: int xchk_inode_is_allocated(struct xfs_scrub *sc, xfs_agino_t agino,
    - 		bool *inuse);
    - int xchk_inode_count_blocks(struct xfs_scrub *sc, int whichfork,
    - 		xfs_extnum_t *nextents, xfs_filblks_t *count);
    -+int xchk_inode_setup_verity(struct xfs_scrub *sc);
    - 
    - bool xchk_inode_is_dirtree_root(const struct xfs_inode *ip);
    - bool xchk_inode_is_sb_rooted(const struct xfs_inode *ip);
    -
      ## fs/xfs/scrub/inode.c ##
    -@@ fs/xfs/scrub/inode.c: xchk_prepare_iscrub(
    - 
    - 	xchk_ilock(sc, XFS_IOLOCK_EXCL);
    - 
    -+	error = xchk_inode_setup_verity(sc);
    -+	if (error)
    -+		return error;
    -+
    - 	error = xchk_trans_alloc(sc, 0);
    - 	if (error)
    - 		return error;
    -@@ fs/xfs/scrub/inode.c: xchk_setup_inode(
    - 	if (xchk_need_intent_drain(sc))
    - 		xchk_fsgates_enable(sc, XCHK_FSGATES_DRAIN);
    - 
    -+	sc->verity_state = XCHK_VERITY_OK;
    -+
    - 	/* We want to scan the opened inode, so lock it and exit. */
    - 	if (sc->sm->sm_ino == 0 || sc->sm->sm_ino == I_INO(ip_in)) {
    - 		error = xchk_install_live_inode(sc, ip_in);
     @@ fs/xfs/scrub/inode.c: xchk_inode_flags2(
      	if ((flags2 & XFS_DIFLAG2_NREXT64) && !xfs_has_large_extent_counts(mp))
      		goto bad;
    @@ fs/xfs/scrub/inode.c: xchk_inode_flags2(
     +	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
     +		goto bad;
     +
    -+	/* no verity iflag on metadata inodes */
    -+	if ((flags2 & XFS_DIFLAG2_VERITY) && xfs_is_internal_inode(sc->ip))
    ++	/* no verity iflag on metadata or internal inodes */
    ++	if ((flags2 & XFS_DIFLAG2_VERITY) &&
    ++	    ((flags2 & XFS_DIFLAG2_METADATA) || xfs_is_sb_inum(mp, ino)))
     +		goto bad;
     +
    -+	/* verity and DAX do not mix */
    ++	/*
    ++	 * Verity and DAX do not mix.  We cannot tell from the dinode alone
    ++	 * which flag is the valid one, so warn here and let the fsverity
    ++	 * scrub type resolve the conflict after it validates the verity
    ++	 * metadata.
    ++	 */
     +	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
    -+		goto bad;
    ++		xchk_ino_set_warning(sc, ino);
     +
     +	/*
     +	 * no verity iflag on realtime files that cannot support it, i.e.
    @@ fs/xfs/scrub/inode.c: xchk_inode_flags2(
      	return;
      bad:
      	xchk_ino_set_corrupt(sc, ino);
    -@@ fs/xfs/scrub/inode.c: xchk_inode(
    - 	if (S_ISREG(VFS_I(sc->ip)->i_mode))
    - 		xchk_inode_check_reflink_iflag(sc, I_INO(sc->ip));
    - 
    -+	if (sc->verity_state == XCHK_VERITY_BAD_DESC)
    -+		xchk_ino_set_corrupt(sc, sc->sm->sm_ino);
    -+
    -+	if (sc->verity_state == XCHK_VERITY_UNCHECKED)
    -+		xchk_ino_set_warning(sc, sc->sm->sm_ino);
    -+
    - 	xchk_inode_check_unlinked(sc);
    - 
    - 	xchk_inode_xref(sc, I_INO(sc->ip), &di);
     
      ## fs/xfs/scrub/inode_repair.c ##
     @@
       *   fork data is inconsistent.  It is necessary to run the bmapbtd or bmapbta
       *   repair functions to recover the space mapping.
       *
    -+ * - fsverity is disabled and the Merkle tree is freed if the verity metadata
    -+ *   cannot be activated.  If the data fork is damaged, fsverity is left
    -+ *   enabled so that the bmapbtd repair reattaches the post-EOF Merkle tree to
    -+ *   a verity file; the verity metadata is checked again afterwards.
    ++ * - fsverity flags that cannot be valid are cleared and the inode is marked as
    ++ *   having orphaned fsverity metadata.  The fsverity scrub type frees that
    ++ *   metadata once the data fork is known to be intact.
     + *
       * - ACLs will not be recovered if the attr fork is zapped or the extended
       *   attribute structure itself requires salvaging.
       *
    -@@ fs/xfs/scrub/inode_repair.c: struct xrep_inode {
    - 	/* Must we remove all access from this file? */
    - 	bool			zap_acls;
    - 
    -+	/*
    -+	 * Did we have to clear the fsverity flag while repairing the ondisk
    -+	 * inode?  If so, free the orphaned Merkle tree after reloading the
    -+	 * inode.
    -+	 */
    -+	bool			zap_verity;
    -+
    - 	/* Inode scanner to see if we can find the ftype from dirents */
    - 	struct xchk_iscan	ftype_iscan;
    - 	uint8_t			alleged_ftype;
     @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_nlinks(
      /* Fix any conflicting flags that the verifiers complain about. */
      STATIC void
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_flags(
     +	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
     +	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
     +		flags2 &= ~XFS_DIFLAG2_VERITY;
    -+		ri->zap_verity = true;
    ++		ri->ino_sick_mask |= XFS_SICK_INO_FSVERITY_ZAPPED;
     +	}
     +
      	dip->di_flags = cpu_to_be16(flags);
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_size(
      		dip->di_size = cpu_to_be64(size & ~(1ULL << 63));
     +
     +		/*
    -+		 * A verity inode with an impossible size cannot have valid
    -+		 * metadata.  Clear the flag so that iget can succeed, and let
    -+		 * xrep_inode_verity free the orphaned metadata.
    ++		 * fsverity cannot store its metadata past an EOF this large,
    ++		 * but the size is valid for a regular file.  Clear the verity
    ++		 * flag so that iget can succeed, and let the fsverity scrubber
    ++		 * remove whatever metadata is left past EOF.
     +		 */
     +		if ((be64_to_cpu(dip->di_flags2) & XFS_DIFLAG2_VERITY) &&
     +		    be64_to_cpu(dip->di_size) > XFS_FSVERITY_MAX_DI_SIZE) {
     +			dip->di_flags2 &= cpu_to_be64(~XFS_DIFLAG2_VERITY);
    -+			ri->zap_verity = true;
    ++			ri->ino_sick_mask |= XFS_SICK_INO_FSVERITY_ZAPPED;
     +		}
      		break;
      	case S_IFLNK:
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_core(
      	xrep_dinode_size(ri, dip);
      	xrep_dinode_extsize_hints(sc, dip);
      	xrep_dinode_zap_forks(ri, dip);
    -@@ fs/xfs/scrub/inode_repair.c: xrep_dinode_core(
    - 	if (iget_error)
    - 		return iget_error;
    - 
    --	error = xchk_trans_alloc(sc, 0);
    --	if (error)
    --		return error;
    --
    --	error = xrep_ino_dqattach(sc);
    --	if (error)
    --		return error;
    --
    --	xchk_ilock(sc, XFS_ILOCK_EXCL);
    - 	if (ri->ino_sick_mask)
    - 		xfs_inode_mark_sick(sc->ip, ri->ino_sick_mask);
    -+
    -+	error = xchk_inode_setup_verity(sc);
    -+	if (error)
    -+		return error;
    -+
    -+	error = xchk_trans_alloc(sc, 0);
    -+	if (error)
    -+		return error;
    -+
    -+	error = xrep_ino_dqattach(sc);
    -+	if (error)
    -+		return error;
    -+
    -+	xchk_ilock(sc, XFS_ILOCK_EXCL);
    - 	return 0;
    - }
    - 
    -@@ fs/xfs/scrub/inode_repair.c: xrep_inode_flags(
    - 	if (!xfs_has_reflink(sc->mp) || !S_ISREG(mode))
    - 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_REFLINK;
    - 
    -+	/*
    -+	 * fsverity only applies to regular user files; these inodes should not
    -+	 * have a Merkle tree
    -+	 */
    -+	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
    -+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    -+		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
    -+	}
    -+
    - 	/* DAX only applies to files and dirs. */
    - 	if (!(S_ISREG(mode) || S_ISDIR(mode)))
    - 		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
    -+
    -+	/*
    -+	 * DAX and fsverity do not mix.  Verity flags with bad verity metadata
    -+	 * were already cleared by xrep_inode_verity, so any remaining verity
    -+	 * flag is either valid or waiting for the data fork to be repaired.
    -+	 */
    -+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
    -+		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
    - }
    - 
    - /*
    -@@ fs/xfs/scrub/inode_repair.c: xrep_inode_reset_dquots(
    - # define xrep_inode_reset_dquots(sc)		(0)
    - #endif
    - 
    -+STATIC int
    -+xrep_inode_clear_verity(
    -+	struct xfs_scrub	*sc)
    -+{
    -+	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    -+	inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
    -+
    -+	xfs_trans_log_inode(sc->tp, sc->ip, XFS_ILOG_CORE);
    -+	return xrep_roll_trans(sc);
    -+}
    -+
    -+STATIC int
    -+xrep_inode_zap_verity(
    -+	struct xfs_scrub	*sc)
    -+{
    -+	struct xfs_mount	*mp = sc->mp;
    -+	int			error;
    -+
    -+	if (S_ISREG(VFS_I(sc->ip)->i_mode) && !xfs_is_internal_inode(sc->ip)) {
    -+		error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
    -+				XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)),
    -+				XFS_MAX_FILEOFF);
    -+		if (error)
    -+			return error;
    -+	}
    -+
    -+	return xrep_inode_clear_verity(sc);
    -+}
    -+
    -+static inline bool
    -+xrep_inode_can_unmap_verity(
    -+	struct xfs_scrub	*sc,
    -+	struct xrep_inode	*ri)
    -+{
    -+	if (xfs_inode_has_bigrtalloc(sc->ip))
    -+		return false;
    -+	if (ri->ino_sick_mask & XFS_SICK_INO_BMBTD_ZAPPED)
    -+		return false;
    -+	if (xfs_inode_has_sickness(sc->ip, XFS_SICK_INO_BMBTD |
    -+					   XFS_SICK_INO_BMBTD_ZAPPED))
    -+		return false;
    -+	return xfs_iread_extents(sc->tp, sc->ip, XFS_DATA_FORK) == 0;
    -+}
    -+
    -+STATIC int
    -+xrep_inode_verity(
    -+	struct xfs_scrub	*sc)
    -+{
    -+	struct xrep_inode	*ri = sc->buf;
    -+
    -+	/* xchk_inode_setup_verity dropped the Merkle trees in page cache */
    -+	if (sc->verity_state == XCHK_VERITY_BAD_DESC)
    -+		return xrep_inode_zap_verity(sc);
    -+
    -+	if (ri && ri->zap_verity) {
    -+		if (!xrep_inode_can_unmap_verity(sc, ri)) {
    -+			xfs_inode_set_eofblocks_tag(sc->ip);
    -+			return xrep_inode_clear_verity(sc);
    -+		}
    -+		return xrep_inode_zap_verity(sc);
    -+	}
    -+
    -+	return 0;
    -+}
    -+
    - /* Repair an inode's fields. */
    - int
    - xrep_inode(
    -@@ fs/xfs/scrub/inode_repair.c: xrep_inode(
    - 
    - 	xfs_trans_ijoin(sc->tp, sc->ip, 0);
    - 
    -+	error = xrep_inode_verity(sc);
    -+	if (error)
    -+		return error;
    -+
    - 	/* If we found corruption of any kind, try to fix it. */
    - 	if ((sc->sm->sm_flags & XFS_SCRUB_OFLAG_CORRUPT) ||
    - 	    (sc->sm->sm_flags & XFS_SCRUB_OFLAG_XCORRUPT)) {
    -
    - ## fs/xfs/scrub/scrub.h ##
    -@@ fs/xfs/scrub/scrub.h: struct xchk_rt {
    - 	struct xfs_btree_cur	*refc_cur;
    - };
    - 
    -+/* fsverity state on inode */
    -+enum xchk_verity_state {
    -+	XCHK_VERITY_OK = 0,	/* not a verity file, or activation worked */
    -+	XCHK_VERITY_BAD_DESC,	/* verity metadata is bad or missing */
    -+	XCHK_VERITY_BAD_FORK,	/* data fork is damaged, can't judge verity */
    -+	XCHK_VERITY_UNCHECKED,	/* this kernel can't validate verity metadata */
    -+};
    -+
    - struct xfs_scrub {
    - 	/* General scrub state. */
    - 	struct xfs_mount		*mp;
    -@@ fs/xfs/scrub/scrub.h: struct xfs_scrub {
    - 	 */
    - 	unsigned int			healthy_mask;
    - 
    -+	/* fsverity activation state of the inode being scrubbed. */
    -+	enum xchk_verity_state		verity_state;
    -+
    - 	/* next time we want to cond_resched() */
    - 	struct xchk_relax		relax;
    - 
27:  78e333823f78 = 27:  35d2bd8e8639 xfs: enable ro-compat fs-verity flag
-- 
2.54.0

