Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663454;
	b=4ukxYA/YBFPIF4YurNfRv4R1nrvO8cjfAh4KNyW5nWtMJulviLX9YpM5/AG12+g10FjF
	 EOtgNvLhaoR2WjCJ1d11inC7Ldnol17v4zWsDzo4WhyAuVwJohKqpuxdF+VNZXX6THwsV
	 sqiOqd2UBw5DzE2bNopCBYbWpIDYitDXkkFEh4yc52jy3jCgQoElnoyLn4dwAllsMM0iE
	 9MCvStBxM3/Ll9PjBP/kcYa+zth8URESDqEvkwc2dO0aH8w6bFIJzF5I44yCZ7Yv9mQj3
	 yvdqI1i71mjOy4P3NX2J0odxycUQG1AYVxpuxIfHX9aQm257tJobS+6M/og73dyj7PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OCaK9nsltV5PCdHV6DZq2ryDRbdSoELHtiX/WKbJ5cE=;
	b=upVJL1OhM+iw6X7g8xjTeYVzwugmERywk5xI97cqJ+0taQZ0TejaTDIaQN973s2Q9TfN
	 uxx+QF7POMwFu+XHt3ltyhMLvGxuxrxbZW57VRQCWYRDO8gY979tMkapsKT43C91x6wy2
	 QODqaXT+HYNeXDHFGuK8zBA72/vJI6f7J4Hi0ywmJ0syQ+eBoNPQemRNdEFiSDrOv6ezf
	 dbqGSE6reFoLmY2wU2tyNf9knOBB6U0IasiDOxNNbg7QYORREHTAAEBU4rzHywBdbVJsA
	 9rhrfxmsUbXWwgL/QrPSA5K44yJJbVUNy1JIT/uz7XyuXF6kefiOeF64Q7QkV2wgJkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmKjitr1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B84606A31D;
	Mon,  7 Dec 2026 17:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FmKjitr1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DED791F0093B;
	Mon,  7 Dec 2026 17:10:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663454;
	bh=OCaK9nsltV5PCdHV6DZq2ryDRbdSoELHtiX/WKbJ5cE=;
	h=From:To:Cc:Subject:Date;
	b=FmKjitr1G0hxbnbidlpYyjdlarhhPzEPxJxCgX5WTs17R3VNcdb82yuxS4xbD2VFl
	 avFjjkv0s69qs285rpRCyX1siKgjMiY4o9dxrCu3mi44GkRUC6xZoJO/Mz0eJ7Hv6b
	 7ewrLO7XTkSJABQOTBlfb3XcBDFqPlXfx4pT50e/Aann7sKhg/MlDD/A0Hcp7HFwOo
	 l7j0GtFLRjqmq8PeqoFIK/fHtRO4toyCfgU+hPvytya5sDoHYKw2lUF8d/KCjG9RC/
	 JwBBXp0y/tdhNfc0Aq258+YB5iOMlp9QqfFGCkpd7j7bCaJSue0tOvH/2TWmnhrjO1
	 INnzkyHx+m91g==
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
Subject: [PATCH v21 00/23] fs-verity support for XFS with post EOF merkle tree
Date: Mon,  7 Dec 2026 18:10:07 +0100
Message-ID: <20261207171031.147822-1-aalbersh@kernel.org>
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

The second part of the patchset is fsverity support for XFS.

Testing of the common changes
-g verity passes for all fs, except btrfs/277 and btrfs+generic/574.

The btrfs/277 seems to fail due to difference between what kernel
and userspace versions support (btrfs-progs v7.1 doesn't seem to
support latest streams v3).

The generic/574 on BTRFS fails only for 1024 block size no matter
the change (fails on v7.3 too). I haven't checked why.

Patches without review:
[PATCH v21 08/23] xfs: introduce fsverity on-disk changes
[PATCH v21 12/23] xfs: handle fsverity I/O in write/read path
[PATCH v21 13/23] xfs: use read ioend for fsverity data verification
[PATCH v21 14/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten
[PATCH v21 16/23] xfs: add fs-verity support
[PATCH v21 20/23] xfs: check and repair the verity inode flag state
[PATCH v21 22/23] xfs: reject reflinks that would modify fsverity
[PATCH v21 23/23] xfs: enable ro-compat fs-verity flag

This series based on v7.4-rc6

kernel:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfs-linux.git/log/?h=fsverity

xfsprogs:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfsprogs-dev.git/log/?h=fsverity

xfstests:
https://git.kernel.org/pub/scm/linux/kernel/git/aalbersh/xfstests-dev.git/log/?h=fsverity

v20:
https://lore.kernel.org/all/20261202165653.767961-1-aalbersh@kernel.org/

v19:
https://lore.kernel.org/fsverity/20261120155752.192025-1-aalbersh@kernel.org/T/#t

v18:
https://lore.kernel.org/fsverity/20261102144147.2393369-1-aalbersh@kernel.org/T/#t

v17:
https://lore.kernel.org/fsverity/20261002223705.2175542-1-aalbersh@kernel.org/T/#u

v16:
https://lore.kernel.org/fsverity/arJC542mXklAeswE@aalbersh-thinkpadx1carbongen13.rmtcz.csb/T/#t

v15:
https://lore.kernel.org/fsverity/20260817070240.GA17371@lst.de/T/#t

To: ebiggers@kernel.org
To: hch@lst.de
To: Carlos Maiolino <cem@kernel.org>
To: fsverity@lists.linux.dev
To: linux-xfs@vger.kernel.org

Cc: linux-fsdevel@vger.kernel.org
Cc: david@fromorbit.com

---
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

Andrey Albershteyn (21):
  fs: constify inode argument of inode_state_read_once()
  fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
  fs,fsverity: add I_VERITY_BUILDING inode state flag
  iomap: use fsverity_is_building() to check for fsverity IO
  btrfs: use I_VERITY_BUILDING instead of private flags
  ext4: use I_VERITY_BUILDING instead of private flags
  f2fs: use I_VERITY_BUILDING instead of private flags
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
  xfs: reject reflinks that would modify fsverity inodes
  xfs: initialize fs-verity on file open
  xfs: add fs-verity ioctls
  xfs: introduce health state for corrupted fsverity metadata
  xfs: enable ro-compat fs-verity flag

Darrick J. Wong (2):
  xfs: advertise fs-verity being available on filesystem
  xfs: check and repair the verity inode flag state

 fs/btrfs/btrfs_inode.h           |   7 -
 fs/btrfs/verity.c                |  12 +-
 fs/ext4/ext4.h                   |   7 -
 fs/ext4/file.c                   |   2 +-
 fs/ext4/inode.c                  |  17 +-
 fs/ext4/ioctl-test.c             |  16 +-
 fs/ext4/ioctl.c                  |   3 +-
 fs/ext4/verity.c                 |  19 +-
 fs/f2fs/data.c                   |  10 +-
 fs/f2fs/f2fs.h                   |   7 -
 fs/f2fs/verity.c                 |  12 +-
 fs/file_attr.c                   |  10 +
 fs/iomap/buffered-io.c           |  11 +-
 fs/verity/enable.c               |  22 +-
 fs/xfs/Makefile                  |   2 +
 fs/xfs/libxfs/xfs_bmap.c         |  26 +-
 fs/xfs/libxfs/xfs_bmap.h         |   6 +-
 fs/xfs/libxfs/xfs_format.h       |  50 ++-
 fs/xfs/libxfs/xfs_fs.h           |   2 +
 fs/xfs/libxfs/xfs_health.h       |   4 +-
 fs/xfs/libxfs/xfs_inode_buf.c    |  58 ++++
 fs/xfs/libxfs/xfs_inode_util.c   |   5 +-
 fs/xfs/libxfs/xfs_sb.c           |   4 +
 fs/xfs/libxfs/xfs_verity.c       |  20 ++
 fs/xfs/libxfs/xfs_verity.h       |  13 +
 fs/xfs/scrub/common.c            |  65 ++++
 fs/xfs/scrub/common.h            |   2 +
 fs/xfs/scrub/inode.c             |  44 +++
 fs/xfs/scrub/inode_repair.c      | 150 ++++++++-
 fs/xfs/xfs_aops.c                |  18 +-
 fs/xfs/xfs_bmap_util.c           |  44 ++-
 fs/xfs/xfs_file.c                |  71 +++--
 fs/xfs/xfs_fsverity.c            | 513 +++++++++++++++++++++++++++++++
 fs/xfs/xfs_fsverity.h            |  42 +++
 fs/xfs/xfs_health.c              |   1 +
 fs/xfs/xfs_icache.c              |  11 +-
 fs/xfs/xfs_ioctl.c               |  54 ++++
 fs/xfs/xfs_ioend.c               |  67 +++-
 fs/xfs/xfs_ioend.h               |   4 +-
 fs/xfs/xfs_iomap.c               |  67 +++-
 fs/xfs/xfs_iomap.h               |   5 +-
 fs/xfs/xfs_iops.c                |  20 +-
 fs/xfs/xfs_message.c             |   4 +
 fs/xfs/xfs_message.h             |   1 +
 fs/xfs/xfs_mount.h               |   4 +
 fs/xfs/xfs_pnfs.c                |   2 +-
 fs/xfs/xfs_reflink.c             |  18 ++
 fs/xfs/xfs_reflink.h             |   9 +-
 fs/xfs/xfs_super.c               |  31 +-
 include/linux/fs.h               |   9 +-
 include/linux/fsverity.h         |  29 +-
 include/trace/events/writeback.h |   3 +-
 52 files changed, 1466 insertions(+), 167 deletions(-)
 create mode 100644 fs/xfs/libxfs/xfs_verity.c
 create mode 100644 fs/xfs/libxfs/xfs_verity.h
 create mode 100644 fs/xfs/xfs_fsverity.c
 create mode 100644 fs/xfs/xfs_fsverity.h

Range-diff against v20:
 1:  a0f90a3dc2e4 =  1:  1f104902e2f4 fs: constify inode argument of inode_state_read_once()
 2:  30209262280a =  2:  acf090f5f257 fs: strip FS_VERITY_FL from FS_IOC_SETFLAGS
 3:  899e1c8a85a6 !  3:  d64d72eda867 fs,fsverity: add I_VERITY_BUILDING inode state flag
    @@ include/linux/fsverity.h: static inline bool fsverity_active(const struct inode
     + * This checks whether the inode's Merkle tree is currently being built.
     + * While this is the case the file is read-only to userspace and the only writes
     + * allowed are for the fs-verity metadata, although, inode can still have
    -+ * in-flight data writeback. This becomes false when fsverity metadata is fully
    -+ * created and written to disk or building failed.
    ++ * in-flight data writeback. This becomes false after ->end_enable_verity() has
    ++ * completed.
     + *
     + * Return: true if fs-verity is being enabled on the inode
     + */
 5:  b3e905834f43 !  4:  df4c5d448fdf iomap: use fsverity_is_building() to check for fsverity IO
    @@ Commit message
         instead.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/iomap/buffered-io.c ##
     @@ fs/iomap/buffered-io.c: static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 6:  f1b9fd251602 =  5:  6c815a9cdd91 btrfs: use I_VERITY_BUILDING instead of private flags
 7:  79eed12171a8 !  6:  9d4b505cda93 ext4: use I_VERITY_BUILDING instead of private flags
    @@ fs/ext4/inode.c: static int ext4_da_write_begin(const struct kiocb *iocb,
      		return ext4_write_begin(iocb, mapping, pos,
      					len, foliop, fsdata);
     
    + ## fs/ext4/ioctl-test.c ##
    +@@ fs/ext4/ioctl-test.c: static void test_immutable_dax_and_fileattr(struct kunit *test)
    + 						   EXT4_INLINE_DATA_FL,
    + 						   EXT4_INLINE_DATA_FL |
    + 						   EXT4_DAX_FL));
    +-	/* VERITY_IN_PROGRESS blocks enabling DAX_FL */
    +-	ext4_set_inode_state(reg_inode, EXT4_STATE_VERITY_IN_PROGRESS);
    +-	KUNIT_EXPECT_FALSE(test,
    +-			   ext4_dax_compatible_test(reg_inode, 0, EXT4_DAX_FL));
    +-	ext4_clear_inode_state(reg_inode, EXT4_STATE_VERITY_IN_PROGRESS);
    ++	/*
    ++	 * I_VERITY_BUILDING blocks enabling DAX_FL.  Without CONFIG_FS_VERITY,
    ++	 * fsverity_is_building() always returns false
    ++	 */
    ++	if (IS_ENABLED(CONFIG_FS_VERITY)) {
    ++		inode_state_set_raw(reg_inode, I_VERITY_BUILDING);
    ++		KUNIT_EXPECT_FALSE(test,
    ++				   ext4_dax_compatible_test(reg_inode, 0,
    ++							    EXT4_DAX_FL));
    ++		inode_state_clear_raw(reg_inode, I_VERITY_BUILDING);
    ++	}
    + 
    + 	/* ext4_fileattr_get: strips PROJINHERIT on reg file, keeps on dir */
    + 	rei->i_flags = EXT4_NOATIME_FL | EXT4_PROJINHERIT_FL | EXT4_RESERVED_FL;
    +
      ## fs/ext4/ioctl.c ##
     @@ fs/ext4/ioctl.c: static bool dax_compatible(struct inode *inode, unsigned int oldflags,
      
 8:  65a9eea27c75 !  7:  0f962773dfc0 f2fs: use I_VERITY_BUILDING instead of private flags
    @@ Commit message
         stub.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/f2fs/data.c ##
     @@ fs/f2fs/data.c: int f2fs_write_single_data_page(struct folio *folio, int *submitted,
 9:  a14c4c3e59f2 !  8:  f05153452dd9 xfs: introduce fsverity on-disk changes
    @@ Commit message
         older kernels read-only access. This will be enabled in the further
         patch after full fsverity support.
     
    -    Reviewed-by: Darrick J. Wong <djwong@kernel.org>
    -    Reviewed-by: Christoph Hellwig <hch@lst.de>
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/xfs/libxfs/xfs_format.h ##
    @@ fs/xfs/libxfs/xfs_format.h: struct xfs_acl {
     +	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
     +
     +/*
    ++ * Largest di_size, in bytes, that an fs-verity inode can have on disk.
    ++ *
    ++ * fs-verity stores the Merkle tree and descriptor in the data fork past EOF,
    ++ * so reserve half of the signed 64-bit file offset space for them.
    ++ */
    ++#define XFS_FSVERITY_MAX_DI_SIZE	(LLONG_MAX >> 1)
    ++
    ++/*
     + * Alignment of the fsverity metadata placement. This is largest supported PAGE
     + * SIZE for fsverity. This is used to space out data and metadata in page cache.
     + * The spacing is necessary for non-exposure of metadata to userspace and
    @@ fs/xfs/libxfs/xfs_format.h: struct xfs_acl {
      #endif /* __XFS_FORMAT_H__ */
     
      ## fs/xfs/libxfs/xfs_inode_buf.c ##
    +@@ fs/xfs/libxfs/xfs_inode_buf.c: xfs_dinode_verify_metadir(
    + 	return NULL;
    + }
    + 
    ++static xfs_failaddr_t
    ++xfs_dinode_verify_verity(
    ++	struct xfs_mount	*mp,
    ++	xfs_ino_t		ino,
    ++	struct xfs_dinode	*dip,
    ++	uint16_t		mode,
    ++	uint16_t		flags,
    ++	uint64_t		flags2)
    ++{
    ++	uint64_t		di_size;
    ++
    ++	if (!(flags2 & XFS_DIFLAG2_VERITY))
    ++		return NULL;
    ++
    ++	if (!xfs_has_verity(mp))
    ++		return __this_address;
    ++
    ++	if (!S_ISREG(mode))
    ++		return __this_address;
    ++
    ++	/*
    ++	 * fsverity is only allowed on user regular files, exlude
    ++	 * metadata inodes
    ++	 *
    ++	 * Pre-metadir filesystems do not mark quota and rt metadata
    ++	 * inodes with XFS_DIFLAG2_METADATA, so reject them by inumber.
    ++	 */
    ++	if (flags2 & XFS_DIFLAG2_METADATA)
    ++		return __this_address;
    ++	if (xfs_is_sb_inum(mp, ino))
    ++		return __this_address;
    ++
    ++	di_size = be64_to_cpu(dip->di_size);
    ++	if (di_size > XFS_FSVERITY_MAX_DI_SIZE)
    ++		return __this_address;
    ++
    ++	/*
    ++	 * fs-verity stores the Merkle tree past EOF, so it cannot
    ++	 * coexist with a realtime allocation unit larger than a single
    ++	 * filesystem block. This is because we remove any unwritten
    ++	 * extents beyond EOF for fs-verity inodes. The realtime inode
    ++	 * with larger extents could have EOF in the middle of the
    ++	 * extent. Enabling fsverity on such inode could lead to removal
    ++	 * of data before EOF.
    ++	 */
    ++	if ((flags & XFS_DIFLAG_REALTIME) && mp->m_sb.sb_rextsize > 1)
    ++		return __this_address;
    ++
    ++	if (xfs_has_zoned(mp) && (flags & XFS_DIFLAG_REALTIME))
    ++		return __this_address;
    ++
    ++	return NULL;
    ++}
    ++
    + xfs_failaddr_t
    + xfs_dinode_verify(
    + 	struct xfs_mount	*mp,
     @@ fs/xfs/libxfs/xfs_inode_buf.c: xfs_dinode_verify(
      	    !xfs_has_rtreflink(mp))
      		return __this_address;
      
    -+	/* only regular files can have fsverity */
    -+	if (flags2 & XFS_DIFLAG2_VERITY) {
    -+		if (!xfs_has_verity(mp))
    -+			return __this_address;
    -+		if (!S_ISREG(mode))
    -+			return __this_address;
    -+	}
    ++	fa = xfs_dinode_verify_verity(mp, ino, dip, mode, flags, flags2);
    ++	if (fa)
    ++		return fa;
     +
      	if (xfs_has_zoned(mp) &&
      	    dip->di_metatype == cpu_to_be16(XFS_METAFILE_RTRMAP)) {
10:  8c105dee8aae =  9:  a53671156651 xfs: don't allow to enable DAX on fs-verity sealed inode
11:  d015dbb96f4c = 10:  7d27cedbd690 xfs: disable direct read path for fs-verity files
12:  d88b9f4e83c5 = 11:  3eea6e4f7e0b xfs: don't report dio_mem_align and dio_offset_align for fsverity files
13:  ad90aa77fc54 ! 12:  85dbd200c015 xfs: handle fsverity I/O in write/read path
    @@ Commit message
         xfs: handle fsverity I/O in write/read path
     
         For write path set IOMAP_F_FSVERITY flag telling iomap to not update
    -    inode size and to not skip folios beyond EOF.
    +    inode size.
     
         For read path let iomap know that we are reading fsverity metadata. So,
         treat holes in the tree as request to synthesize tree blocks and hole
         after descriptor as end of the fsverity region.
     
    +    The xfs_bmbt_to_iomap() sets IOMAP_F_FSVERITY for every caller which
    +    tries to write to the fsverity metadata region, on fsverity inodes or
    +    ones which are enabling fsverity.
    +
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/xfs/Makefile ##
    @@ fs/xfs/libxfs/xfs_verity.h (new)
     +#endif	/* __XFS_VERITY_H__ */
     
      ## fs/xfs/xfs_aops.c ##
    -@@
    - #include "xfs_ioend.h"
    - #include "xfs_zone_alloc.h"
    - #include "xfs_rtgroup.h"
    -+#include "xfs_verity.h"
    - 
    - struct xfs_writepage_ctx {
    - 	struct iomap_writepage_ctx ctx;
     @@ fs/xfs/xfs_aops.c: xfs_map_blocks(
      	    isnullstartblock(imap.br_startblock))
      		goto allocate_blocks;
    @@ fs/xfs/xfs_iomap.c
      #include "xfs_icache.h"
      #include "xfs_zone_alloc.h"
     +#include "xfs_verity.h"
    -+#include <linux/fsverity.h>
      
      #define XFS_ALLOC_ALIGN(mp, off) \
      	(((off) >> mp->m_allocsize_log) << mp->m_allocsize_log)
    @@ fs/xfs/xfs_iomap.c: xfs_alert_fsblock_zero(
     +	struct xfs_inode	*ip,
     +	loff_t			offset)
     +{
    -+	return offset >= xfs_fsverity_metadata_offset(ip) &&
    -+	       (fsverity_is_building(VFS_I(ip)) || fsverity_active(VFS_I(ip)));
    ++	struct inode		*inode = VFS_I(ip);
    ++
    ++	if (!(fsverity_active(inode) || fsverity_is_building(inode)))
    ++		return false;
    ++
    ++	if (offset < xfs_fsverity_metadata_offset(ip))
    ++		return false;
    ++
    ++	return true;
     +}
     +
      u64
14:  3f2349fca7a8 ! 13:  ab8b9984d8c9 xfs: use read ioend for fsverity data verification
    @@ Metadata
      ## Commit message ##
         xfs: use read ioend for fsverity data verification
     
    -    Use read ioends for fsverity verification. Do not issue fsverity
    -    metadata I/O through the same workqueue due to risk of a deadlock by a
    -    filled workqueue.
    +    Use read ioends for fsverity verification. The ioends completion is
    +    executed in the BIO completion workqueue context. The data verification
    +    is offloaded to the fsverity workqueue not to deadlock with triggered
    +    metadata reads.
     
         Pass fsverity_info from iomap context down to the ioend as hashtable
         lookups are expensive.
    @@ Commit message
         data that needs verification.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    -    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/xfs/Makefile ##
     @@ fs/xfs/Makefile: xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
    @@ fs/xfs/Makefile: xfs-$(CONFIG_XFS_POSIX_ACL)	+= xfs_acl.o
     
      ## fs/xfs/xfs_aops.c ##
     @@
    + #include "xfs_ioend.h"
      #include "xfs_zone_alloc.h"
      #include "xfs_rtgroup.h"
    - #include "xfs_verity.h"
     +#include "xfs_fsverity.h"
      
      struct xfs_writepage_ctx {
    @@ fs/xfs/xfs_fsverity.c (new)
     +#define XFS_FSVERITY_IOEND_POOL_MIN	128
     +
     +/*
    -+ * Back the fsverity ioend allocations with a mempool so that read I/O
    -+ * completion always makes forward progress and cannot deadlock
    ++ * Back the fsverity ioend allocations with a mempool so that allocating a
    ++ * verification context from the read submission path cannot fail.  The
    ++ * allocation must happen before submit_bio(); the bio completion path must
    ++ * never block on the pool, as pool elements are freed on the fsverity
    ++ * workqueue and that workqueue can itself depend on bio completions.
    ++ *
    ++ * For deadlock to happen block device integrity should be in play, so metadata
    ++ * reads end up in the BIO completion.
     + */
     +int
     +xfs_fsverity_init(void)
    @@ fs/xfs/xfs_ioend.c
     +
     +	mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
     +
    -+	if (!bio->bi_status)
    -+		fsverity_verify_bio(ioend->io_vi, bio);
    -+
    ++	fsverity_verify_bio(ioend->io_vi, bio);
     +	iomap_finish_ioends(ioend, blk_status_to_errno(bio->bi_status));
     +}
      
    @@ fs/xfs/xfs_ioend.c: xfs_read_bounce_and_resubmit(
     +	struct xfs_mount		*mp = ip->i_mount;
     +	int				error =
     +			blk_status_to_errno(bio->bi_status);
    -+	struct xfs_fsverity_ioend	*fsv_ioend;
    ++	struct xfs_fsverity_ioend	*fsv_ioend = ioend->io_private;
      
      	if (!error && (ioend->io_flags & IOMAP_IOEND_INTEGRITY)) {
      		error = iomap_ioend_integrity_verify(ioend);
    @@ fs/xfs/xfs_ioend.c: xfs_end_io_read(
      	}
      
     +	/*
    -+	 * If we have fsverity on this bio, we need to run fsverity verification
    -+	 * of data folios from a separate fsverity workqueue. This is necessary
    -+	 * to avoid deadlocking due to fsverity issuing more reads of fsverity
    -+	 * metadata which would be processed by the same worker in the BIO
    -+	 * completion workqueue.
    ++	 * fsverity verification can issue metadata reads. With block device
    ++	 * integrity those reads end up here on the same workqueue. Offload
    ++	 * verification to the fsverity workqueue to not block those metadata
    ++	 * reads.
     +	 */
    -+	if (IS_ENABLED(CONFIG_FS_VERITY) && !error && ioend->io_vi &&
    -+			xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
    -+		fsv_ioend = mempool_alloc(&xfs_fsverity_ioend_pool,
    -+				GFP_NOFS);
    -+		fsv_ioend->ioend = ioend;
    -+		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
    -+
    -+		fsverity_enqueue_verify_work(&fsv_ioend->work);
    -+		return;
    ++	if (IS_ENABLED(CONFIG_FS_VERITY) && fsv_ioend) {
    ++		ioend->io_private = NULL;
    ++		if (!error) {
    ++			fsverity_enqueue_verify_work(&fsv_ioend->work);
    ++			return;
    ++		}
    ++		mempool_free(fsv_ioend, &xfs_fsverity_ioend_pool);
     +	}
     +
      	iomap_finish_ioends(ioend, error);
    @@ fs/xfs/xfs_ioend.c: xfs_ioend_submit_read(
      	if ((ioend_flags & IOMAP_IOEND_DIRECT) &&
      	    READ_ONCE(mp->m_read_bounce) == XFS_READ_BOUNCE_ALWAYS) {
      		iomap_bounce_read(ioend, bdev_logical_block_size(bio->bi_bdev),
    +@@ fs/xfs/xfs_ioend.c: xfs_ioend_submit_read(
    + 		return;
    + 	}
    + 
    ++	/*
    ++	 * Allocate the verification context before submission.  The bio
    ++	 * completion handler can run from the bio completion workqueue,
    ++	 * which must never block on the mempool: pool elements are only
    ++	 * returned by fsverity workqueue workers, and those can be waiting
    ++	 * for metadata I/O whose completion depends on the bio completion
    ++	 * workqueue.
    ++	 */
    ++	if (IS_ENABLED(CONFIG_FS_VERITY) && vi &&
    ++	    xfs_fsverity_is_file_data(ip, ioend->io_offset)) {
    ++		struct xfs_fsverity_ioend *fsv_ioend;
    ++
    ++		fsv_ioend = mempool_alloc(&xfs_fsverity_ioend_pool,
    ++				GFP_NOFS);
    ++		fsv_ioend->ioend = ioend;
    ++		INIT_WORK(&fsv_ioend->work, xfs_end_fsverity_io_read);
    ++		ioend->io_private = fsv_ioend;
    ++	}
    ++
    + 	if (ioend_flags & IOMAP_IOEND_INTEGRITY)
    + 		fs_bio_integrity_alloc(bio);
    + 	bio->bi_end_io = xfs_end_io_read;
     
      ## fs/xfs/xfs_ioend.h ##
     @@
15:  550e52c75b98 ! 14:  8d4e5e6788a1 xfs: add XFS_BMAPI_UNWRITTEN to unmap unwritten extents in __xfs_bunmapi()
    @@ Commit message
         unwritten extents on fsverity inodes.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    -    Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
    -    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/xfs/libxfs/xfs_bmap.c ##
     @@ fs/xfs/libxfs/xfs_bmap.c: __xfs_bunmapi(
    @@ fs/xfs/libxfs/xfs_bmap.c: __xfs_bunmapi(
      			del.br_blockcount = end + 1 - del.br_startoff;
      
     +		if ((flags & XFS_BMAPI_UNWRITTEN) &&
    -+		    del.br_state != XFS_EXT_UNWRITTEN)
    -+			goto skip;
    ++		    del.br_state != XFS_EXT_UNWRITTEN) {
    ++			end = del.br_startoff - 1;
    ++			continue;
    ++		}
     +
      		if (!isrt || (flags & XFS_BMAPI_REMAP))
      			goto delete;
      
    -@@ fs/xfs/libxfs/xfs_bmap.c: __xfs_bunmapi(
    - 			if (error)
    - 				goto error0;
    - 		}
    --
    -+skip:
    - 		end = del.br_startoff - 1;
    - nodelete:
    - 		/*
     
      ## fs/xfs/libxfs/xfs_bmap.h ##
     @@ fs/xfs/libxfs/xfs_bmap.h: struct xfs_bmalloca {
16:  f7787e59edb3 ! 15:  79d1f6940427 xfs: don't remove written extents past EOF on fsverity inodes
    @@ Commit message
         read-only and won't be changed anymore, none of these unwritten extents
         or preallocations in post EOF region will be used.
     
    -    Let xfs_free_eofblocks() be called on fsverity inode as usual to remove
    -    anything which is not written extent. However, inodes which are
    -    undergoing merkle tree construction need to be skipped in case reclaim
    -    takes place.
    +    Inodes which are undergoing merkle tree construction or have fsverity
    +    enabled need to be skipped in case reclaim takes place.
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
    +    Reviewed-by: Christoph Hellwig <hch@lst.de>
     
      ## fs/xfs/xfs_bmap_util.c ##
     @@
17:  63971a4f3d09 ! 16:  fcda550b5b50 xfs: add fs-verity support
    @@ Commit message
     
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    - ## fs/xfs/libxfs/xfs_inode_buf.c ##
    -@@ fs/xfs/libxfs/xfs_inode_buf.c: xfs_dinode_verify(
    - 			return __this_address;
    - 		if (!S_ISREG(mode))
    - 			return __this_address;
    -+		/*
    -+		 * fs-verity stores the Merkle tree past EOF, so it cannot
    -+		 * coexist with a realtime allocation unit larger than a single
    -+		 * filesystem block. This is because we remove any unwritten
    -+		 * extents beyond EOF for fs-verity inodes. The realtime inode
    -+		 * with larger extents could have EOF in the middle of the
    -+		 * extent. Enabling fsverity on such inode could lead to removal
    -+		 * of data before EOF.
    -+		 */
    -+		if ((flags & XFS_DIFLAG_REALTIME) && mp->m_sb.sb_rextsize > 1)
    -+			return __this_address;
    - 	}
    - 
    - 	if (xfs_has_zoned(mp) &&
    -
      ## fs/xfs/xfs_fsverity.c ##
     @@
      #include "xfs_fs.h"
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_is_file_data(
     +	if (desc_size > buf_size)
     +		return -ERANGE;
     +
    -+	if (XFS_IS_CORRUPT(mp,
    -+			desc_size < sizeof(struct fsverity_descriptor)))
    -+		return -ERANGE;
    -+
     +	desc_pos = round_down(desc_size_pos - desc_size, blocksize);
     +	if (desc_pos < xfs_fsverity_metadata_offset(ip))
     +		return -ERANGE;
    @@ fs/xfs/xfs_ioctl.c
      
      /* Return 0 on success or positive error */
      int
    -@@ fs/xfs/xfs_ioctl.c: xfs_ioctl_setattr_xflags(
    - 		if (xfs_inode_has_filedata(ip))
    - 			return -EINVAL;
    +@@ fs/xfs/xfs_ioctl.c: xfs_ioctl_setattr_check_projid(
    + 	return 0;
    + }
      
    -+		/*
    -+		 * fs-verity is incompatible with a realtime allocation unit
    -+		 * larger than a single filesystem block, so don't let a file be
    -+		 * converted to realtime while verity is being enabled.
    -+		 */
    -+		if (fsverity_is_building(VFS_IC(ip)))
    -+			return -EINVAL;
    -+
    - 		/*
    - 		 * If S_DAX is enabled on this file, we can only switch the
    - 		 * device if both support fsdax, and the zoned code does not.
    -@@ fs/xfs/xfs_ioctl.c: xfs_ioctl_setattr_xflags(
    - 			return -EINVAL;
    - 	}
    - 
    -+	/*
    -+	 * fs-verity is incompatible with DAX, and xfs_fsverity_begin_enable()
    -+	 * verified the inode was not DAX under the inode lock.  That lock is
    -+	 * dropped while the Merkle tree is built, so reject enabling DAX while
    -+	 * verity is being enabled.
    -+	 */
    -+	if ((fa->fsx_xflags & FS_XFLAG_DAX) &&
    -+	    !(ip->i_diflags2 & XFS_DIFLAG2_DAX) &&
    -+	    fsverity_is_building(VFS_IC(ip)))
    ++static int
    ++xfs_ioctl_setattr_check_verity(
    ++	struct xfs_inode	*ip,
    ++	struct file_kattr	*fa)
    ++{
    ++	struct xfs_mount	*mp = ip->i_mount;
    ++	bool			verity = IS_VERITY(VFS_IC(ip)) ||
    ++			(ip->i_diflags2 & XFS_DIFLAG2_VERITY);
    ++
    ++	if (!verity && !fsverity_is_building(VFS_I(ip)))
    ++		return 0;
    ++
    ++	if (fa->fsx_xflags & FS_XFLAG_DAX &&
    ++	    !(ip->i_diflags2 & XFS_DIFLAG2_DAX))
    ++		return -EINVAL;
    ++
    ++	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) &&
    ++	    !(ip->i_diflags & XFS_DIFLAG_EXTSIZE))
    ++		return -EINVAL;
    ++
    ++	if (XFS_B_TO_FSB(mp, fa->fsx_extsize) != ip->i_extsize)
    ++		return -EINVAL;
    ++
    ++	if ((fa->fsx_xflags & FS_XFLAG_COWEXTSIZE) &&
    ++	    !(ip->i_diflags2 & XFS_DIFLAG2_COWEXTSIZE))
    ++		return -EINVAL;
    ++
    ++	if (XFS_B_TO_FSB(mp, fa->fsx_cowextsize) != ip->i_cowextsize)
    ++		return -EINVAL;
    ++
    ++	if ((fa->fsx_xflags & FS_XFLAG_REALTIME) != XFS_IS_REALTIME_INODE(ip))
     +		return -EINVAL;
     +
    - 	if (rtflag) {
    - 		/* If realtime flag is set then must have realtime device */
    - 		if (mp->m_sb.sb_rblocks == 0 || mp->m_sb.sb_rextsize == 0 ||
    ++	return 0;
    ++}
    ++
    + int
    + xfs_fileattr_set(
    + 	const struct mnt_idmap	*idmap,
    +@@ fs/xfs/xfs_ioctl.c: xfs_fileattr_set(
    + 	if (error)
    + 		return error;
    + 
    ++	error = xfs_ioctl_setattr_check_verity(ip, fa);
    ++	if (error)
    ++		return error;
    ++
    + 	/*
    + 	 * If disk quotas is on, we make sure that the dquots do exist on disk,
    + 	 * before we start any other transactions. Trying to do this later
     
      ## fs/xfs/xfs_message.c ##
     @@ fs/xfs/xfs_message.c: xfs_warn_experimental(
 4:  3871964438a6 ! 17:  707253c2f73d fs,fsverity: reject S_APPEND on fsverity inodes
    @@ Metadata
     Author: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## Commit message ##
    -    fs,fsverity: reject S_APPEND on fsverity inodes
    +    xfs: reject reflinks that would modify fsverity inodes
     
    -    fs-verity rejects enabling fsverity on append only files. However, there
    -    are two cases when FS_IOC_SETFLAGS can turn inode append only.
    +    FS_IOC_ENABLE_VERITY does not hold the IOLOCK while it builds the Merkle
    +    tree and relies on deny_write_access() to keep the file stable.
     
    -    The first one is right before the lock is taken in the enable_verity(),
    -    making original check useless.
    +    That does not stop clone or dedupe. These could still race with fsverity
    +    and modify data fork.
     
    -    The second one is after lock in enable_verity() is unlocked, therefore,
    -    when merkle tree is being build and after fs-verity inode is sealed.
    -    This one is not critical, it just sets incompatible flags on inode but
    -    append-only inode will not get any writes anyway.
    +    Reject clone or dedupe if either file is being sealed, or if the
    +    destination is already sealed. Sharing a source file's blocks sets its
    +    reflink flag and initializes its COW fork mid-build, while modifying a
    +    destination's data fork races with the build or breaks the sealed file's
    +    immutability.
     
    -    Fix it by checking S_APPEND again under the lock, serializing this with
    -    vfs_fileattr_set() and reject S_APPEND on fsverity inodes.
    +    Cloning from a sealed file remains allowed because its data
    +    cannot change.
    +
    +    Also stop xfs_can_free_cowblocks() from freeing CoW fork reservations
    +    while a Merkle tree is being built. The build does not hold the IOLOCK,
    +    so background CoW garbage collection could cancel CoW fork reservations
    +    that the Merkle tree writes are using.
     
    -    Fixes: 3fda4c617e84 ("fs-verity: implement FS_IOC_ENABLE_VERITY ioctl")
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    - ## fs/file_attr.c ##
    -@@
    - #include <linux/fs.h>
    - #include <linux/security.h>
    - #include <linux/fscrypt.h>
    -+#include <linux/fsverity.h>
    - #include <linux/fsnotify.h>
    - #include <linux/fileattr.h>
    - #include <linux/export.h>
    -@@ fs/file_attr.c: static int fileattr_set_prepare(struct inode *inode,
    - 	fa->flags &= ~FS_VERITY_FL;
    - 	fa->fsx_xflags &= ~FS_XFLAG_VERITY;
    + ## fs/xfs/xfs_reflink.c ##
    +@@ fs/xfs/xfs_reflink.c: xfs_reflink_remap_prep(
      
    + 	/* Check file eligibility and prepare for block sharing. */
    + 	ret = -EINVAL;
    ++
     +	/*
    -+	 * FS_APPEND_FL is incompatible with fs-verity. FS_IOC_ENABLE_VERITY
    -+	 * rejects append-only files, also reject turning a verity file
    -+	 * append-only.
    -+	 *
    -+	 * Reject in both cases, after it has been sealed and while its Merkle
    -+	 * tree is being built.
    ++	 * Don't let a clone or dedupe operation touch either file while
    ++	 * fs-verity is building the Merkle tree, or modify the destination
    ++	 * after verity has been enabled. The merkle tree build doesn't hold
    ++	 * IOLOCK.
     +	 */
    -+	if ((fa->flags & FS_APPEND_FL) &&
    -+	    ((old_ma->flags & FS_VERITY_FL) || fsverity_is_building(inode)))
    -+		return -EPERM;
    ++	if (fsverity_is_building(inode_in) || fsverity_is_building(inode_out)) {
    ++		ret = -EBUSY;
    ++		goto out_unlock;
    ++	}
     +
    - 	/*
    - 	 * Project Quota ID state is only allowed to change from within the init
    - 	 * namespace. Enforce that restriction only if we are trying to change
    ++	if (fsverity_active(inode_out) ||
    ++	    (dest->i_diflags2 & XFS_DIFLAG2_VERITY)) {
    ++		ret = -EPERM;
    ++		goto out_unlock;
    ++	}
    ++
    + 	/* Can't reflink between data and rt volumes */
    + 	if (XFS_IS_REALTIME_INODE(src) != XFS_IS_REALTIME_INODE(dest))
    + 		goto out_unlock;
     
    - ## fs/verity/enable.c ##
    -@@ fs/verity/enable.c: static int enable_verity(struct file *filp,
    - 		err = -EEXIST;
    - 	} else if (fsverity_is_building(inode)) {
    - 		err = -EBUSY;
    -+	} else if (IS_APPEND(inode)) {
    -+		/*
    -+		 * The check in fsverity_ioctl_enable() is done without the
    -+		 * inode lock, so a concurrent FS_IOC_SETFLAGS could have set
    -+		 * S_APPEND in the meantime.  Recheck it here, serialized with
    -+		 * ->fileattr_set().
    -+		 */
    -+		err = -EPERM;
    - 	} else {
    - 		err = vops->begin_enable_verity(filp);
    - 		if (!err) {
    + ## fs/xfs/xfs_reflink.h ##
    +@@
    + #ifndef __XFS_REFLINK_H
    + #define __XFS_REFLINK_H 1
    + 
    ++#include <linux/fsverity.h>
    ++
    + /*
    +  * Check whether it is safe to free COW fork blocks from an inode. It is unsafe
    +  * to do so when an inode has dirty cache or I/O in-flight, even if no shared
    +  * extents exist in the data fork, because outstanding I/O may target blocks
    +  * that were speculatively allocated to the COW fork.
    ++ *
    ++ * It is also unsafe while fs-verity is building the Merkle tree: the inode
    ++ * can have COW fork reservations that the build still needs, and cancelling
    ++ * them behind the build's back corrupts the Merkle tree.
    +  */
    + static inline bool
    + xfs_can_free_cowblocks(struct xfs_inode *ip)
    + {
    + 	struct inode *inode = VFS_I(ip);
    + 
    +-	if ((inode_state_read_once(inode) & I_DIRTY_PAGES) ||
    ++	if (fsverity_is_building(inode) ||
    ++	    (inode_state_read_once(inode) & I_DIRTY_PAGES) ||
    + 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY) ||
    + 	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_WRITEBACK) ||
    + 	    atomic_read(&inode->i_dio_count))
18:  8bb18397606d = 18:  53a28acc320f xfs: initialize fs-verity on file open
19:  595f010968d3 = 19:  13a57c12a931 xfs: add fs-verity ioctls
20:  2ab9a2b11d75 = 20:  94cb71ccad93 xfs: advertise fs-verity being available on filesystem
21:  80d1aaf6e39c ! 21:  a66f495e7617 xfs: check and repair the verity inode flag state
    @@ Commit message
         Signed-off-by: Darrick J. Wong <djwong@kernel.org>
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
    - ## fs/xfs/libxfs/xfs_inode_buf.c ##
    -@@ fs/xfs/libxfs/xfs_inode_buf.c: xfs_dinode_verify(
    - 		 */
    - 		if ((flags & XFS_DIFLAG_REALTIME) && mp->m_sb.sb_rextsize > 1)
    - 			return __this_address;
    -+
    -+		/*
    -+		 * fs-verity doesn't work on zoned filesystems, where all
    -+		 * data writes are directed to the sequential zones of the
    -+		 * realtime device.
    -+		 */
    -+		if (xfs_has_zoned(mp) && (flags & XFS_DIFLAG_REALTIME))
    -+			return __this_address;
    - 	}
    - 
    - 	if (xfs_has_zoned(mp) &&
    -
      ## fs/xfs/scrub/common.c ##
     @@
      #include "scrub/health.h"
    @@ fs/xfs/scrub/common.c: xchk_inode_count_blocks(
     +{
     +	int			error;
     +
    ++	if (!S_ISREG(VFS_I(sc->ip)->i_mode) || xfs_is_internal_inode(sc->ip))
    ++		return 0;
    ++
     +	if (!fsverity_active(VFS_I(sc->ip)))
     +		return 0;
     +
    @@ fs/xfs/scrub/common.c: xchk_inode_count_blocks(
     +xchk_inode_verity_broken(
     +	struct xfs_inode	*ip)
     +{
    ++	if (!S_ISREG(VFS_I(ip)->i_mode) || xfs_is_internal_inode(ip))
    ++		return false;
    ++
     +	return fsverity_active(VFS_I(ip)) && !fsverity_get_info(VFS_I(ip));
     +}
     
    @@ fs/xfs/scrub/inode.c: xchk_inode_flags2(
     +	    (!xfs_has_verity(mp) || !S_ISREG(mode)))
     +		goto bad;
     +
    ++	/* no verity iflag on metadata inodes */
    ++	if ((flags2 & XFS_DIFLAG2_VERITY) && xfs_is_internal_inode(sc->ip))
    ++		goto bad;
    ++
     +	/* verity and DAX do not mix */
     +	if ((flags2 & XFS_DIFLAG2_VERITY) && (flags2 & XFS_DIFLAG2_DAX))
     +		goto bad;
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_nlinks(
      	uint16_t		flags = be16_to_cpu(dip->di_flags);
      	uint16_t		mode = be16_to_cpu(dip->di_mode);
     +	bool			isrt = ri->rt_extents > 0;
    ++	bool			is_meta = xfs_dinode_is_metadir(dip) ||
    ++					xfs_is_sb_inum(mp, sc->sm->sm_ino);
      
      	trace_xrep_dinode_flags(sc, dip);
      
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_flags(
      		dip->di_nrext64_pad = 0;
      	else if (dip->di_version >= 3)
      		dip->di_v3_pad = 0;
    -+	if (!xfs_has_verity(mp) || !S_ISREG(mode))
    ++	if (!xfs_has_verity(mp) || !S_ISREG(mode) || is_meta)
     +		flags2 &= ~XFS_DIFLAG2_VERITY;
     +
     +	/*
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_flags(
     +	 * has to go.  Free the orphaned Merkle tree past EOF once the inode
     +	 * can be loaded again.
     +	 */
    -+	if (IS_ENABLED(CONFIG_FS_VERITY) &&
    -+	    (flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
    ++	if ((flags & XFS_DIFLAG_REALTIME) && (flags2 & XFS_DIFLAG2_VERITY) &&
     +	    (xfs_has_zoned(mp) || mp->m_sb.sb_rextsize > 1)) {
     +		flags2 &= ~XFS_DIFLAG2_VERITY;
     +		if (xfs_has_verity(mp) && S_ISREG(mode))
    @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_flags(
      
      	if (flags2 & XFS_DIFLAG2_METADATA) {
      		xfs_failaddr_t	fa;
    +@@ fs/xfs/scrub/inode_repair.c: xrep_dinode_size(
    + 	case S_IFREG:
    + 		/* Regular files can't be larger than 2^63-1 bytes. */
    + 		dip->di_size = cpu_to_be64(size & ~(1ULL << 63));
    ++
    ++		/*
    ++		 * A verity inode with an impossible size cannot have valid
    ++		 * metadata.  Clear the flag so that iget can succeed, and let
    ++		 * xrep_inode_verity free the orphaned metadata.
    ++		 */
    ++		if ((be64_to_cpu(dip->di_flags2) & XFS_DIFLAG2_VERITY) &&
    ++		    be64_to_cpu(dip->di_size) > XFS_FSVERITY_MAX_DI_SIZE) {
    ++			dip->di_flags2 &= cpu_to_be64(~XFS_DIFLAG2_VERITY);
    ++			ri->zap_verity = true;
    ++		}
    + 		break;
    + 	case S_IFLNK:
    + 		/*
     @@ fs/xfs/scrub/inode_repair.c: xrep_dinode_core(
      	if (iget_error)
      		goto write;
    @@ fs/xfs/scrub/inode_repair.c: xrep_inode_flags(
     +	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
     +		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_DAX;
     +
    -+	/* APPEND and fsverity do not mix. */
    -+	if (sc->ip->i_diflags2 & XFS_DIFLAG2_VERITY)
    -+		sc->ip->i_diflags &= ~XFS_DIFLAG_APPEND;
    ++	/*
    ++	 * fsverity only applies to regular user files; remove fsverity flag
    ++	 * (corruption) but these inode should not have merkle tree
    ++	 */
    ++	if (!S_ISREG(mode) || xfs_is_internal_inode(sc->ip)) {
    ++		sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
    ++		inode_set_flags(VFS_I(sc->ip), 0, S_VERITY);
    ++	}
      }
      
      /*
    @@ fs/xfs/scrub/inode_repair.c: xrep_inode_reset_dquots(
     +	struct xfs_mount	*mp = sc->mp;
     +	int			error;
     +
    -+	error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
    -+			XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)), XFS_MAX_FILEOFF);
    -+	if (error)
    -+		return error;
    ++	/*
    ++	 * Only user regular files have a Merkle tree in the data fork beyond
    ++	 * EOF.  Metadata inodes may also be S_IFREG (quota) but use the data
    ++	 * fork for dquots or metadata btree blocks, so never unmap anything
    ++	 * there; just clear the stale verity state.
    ++	 */
    ++	if (S_ISREG(inode->i_mode) && !xfs_is_internal_inode(sc->ip)) {
    ++		error = xfs_bunmapi_range(&sc->tp, sc->ip, 0,
    ++				XFS_B_TO_FSB(mp, XFS_ISIZE(sc->ip)),
    ++				XFS_MAX_FILEOFF);
    ++		if (error)
    ++			return error;
    ++	}
     +
     +	sc->ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
     +	inode_set_flags(inode, 0, S_VERITY);
    @@ fs/xfs/scrub/inode_repair.c: xrep_inode_reset_dquots(
     + * wrong with the verity descriptor, so turn verity off and free the orphaned
     + * Merkle tree that XFS keeps in extents beyond EOF.  We also free the Merkle
     + * tree if dinode repair had to clear the verity flag.
    ++ *
    ++ * Metadata inodes are handled by xrep_inode_flags, which clears the flag
    ++ * without touching the data fork.
     + */
     +STATIC int
     +xrep_inode_verity(
22:  cb61498e6095 ! 22:  e3c66b8b05fa xfs: introduce health state for corrupted fsverity metadata
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
      
     -	if (is_empty)
     +	if (is_empty) {
    -+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
    ++		xfs_inode_mark_sick(ip, XFS_SICK_INO_FSVERITY);
      		return -ENODATA;
     +	}
      
    @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
     @@ fs/xfs/xfs_fsverity.c: xfs_fsverity_get_descriptor(
      		return -ERANGE;
      
    - 	if (XFS_IS_CORRUPT(mp,
    --			desc_size < sizeof(struct fsverity_descriptor)))
    -+			desc_size < sizeof(struct fsverity_descriptor))) {
    -+		xfs_inode_mark_sick(XFS_I(inode), XFS_SICK_INO_FSVERITY);
    - 		return -ERANGE;
    -+	}
    - 
      	desc_pos = round_down(desc_size_pos - desc_size, blocksize);
     -	if (desc_pos < xfs_fsverity_metadata_offset(ip))
     +	if (desc_pos < xfs_fsverity_metadata_offset(ip)) {
23:  53d1aafb63f3 ! 23:  8fa6c1e36eff xfs: enable ro-compat fs-verity flag
    @@ Commit message
         Finalize fs-verity integration in XFS by making kernel fs-verity
         aware with ro-compat flag.
     
    -    Reviewed-by: Darrick J. Wong <djwong@kernel.org>
    -    [djwong: add spaces]
    -    Signed-off-by: Darrick J. Wong <djwong@kernel.org>
    -    Reviewed-by: Christoph Hellwig <hch@lst.de>
    +    Guard addition of RO_COMPAT_VERITY with CONFIG_FS_VERITY=y. This way new
    +    kernels knowing about fsverity but without fsverity compiled will not be
    +    able to mount filesystem read-write.
    +
         Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
     
      ## fs/xfs/libxfs/xfs_format.h ##
     @@ fs/xfs/libxfs/xfs_format.h: xfs_sb_has_compat_feature(
    + #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
    + #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
    + #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
    ++
    ++/*
    ++ * Kernels built without fs-verity support don't know how to work with
    ++ * fs-verity inodes, so don't claim the feature is supported.
    ++ */
    ++#ifdef CONFIG_FS_VERITY
    ++# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
    ++#else
    ++# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
    ++#endif
    ++
      #define XFS_SB_FEAT_RO_COMPAT_ALL \
      		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
      		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
    @@ fs/xfs/libxfs/xfs_format.h: xfs_sb_has_compat_feature(
     -		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
     +		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
     +		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
    -+		 XFS_SB_FEAT_RO_COMPAT_VERITY)
    ++		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)
      #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
      static inline bool
      xfs_sb_has_ro_compat_feature(
-- 
2.54.0

