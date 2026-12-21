Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875277;
	b=FUbSu8htvaI6Ls7MqplOrIvIdY3GM7r57h8gAHkC0+G5g0Io+DKhV0aIuwsCXjvqNXu/
	 FNqg8hcQ9ICA8iCbyTuZFKaQhfyPAeb2/hGu8Z0ZRteDM7zcujwFUYu9gjelqAxYqjbI6
	 vUordMy0+ryIKfimfNZcEVIOpUsM60HTG14BQZYEVg7V9RpmLsqtrBPAd8YeL4Alt0bXH
	 xIPUloPNkKQcq7/WoUuBbuy8uX/zbIRilrXyCXb7QNrHixbmGuIZLLyynu8RcPzg3co/a
	 YeS+lVu+iDos1DWsrxXjlZNmTnHtQg1JKmrskDfFGA2/Q8x3Iu7Asv5m3ZrsrjFqTQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875277;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fUhztDiP5occ6esGG5ia7MUfWesW8cKemVR9IafrUqk=;
	b=ykjpmnHviAkiWTfPFSyrLE06ynANpHVU9iqO0T0Zxy7gA7IUwSRG0niflqS4PTeK7xLM
	 FHy4F/2VJkWl2S1rlWfReqTCGuSbL4oMiKaAIu8bEn5ddTtec9aRC0nDkkJg48MNFTihm
	 6OYTLAGmg/NC0f/z9OHtyQ/KlOP6GvH1P2JYIE+CBGNN56LLwYptsEGe1F/TqdSYTKU+h
	 izfn+RI3ou534SlahLMNmg6jUMd1RQC58D8XtoIO53iR6+sL3ncNg6CFPmkuexkuODtSA
	 XjvRPD6hZBAAb8sNwjuDAtlBnTZsAc8xZCxOC7V2cxpTHopCNpfieLo4/qv8TKbZGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+OUVKN6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E00619846B;
	Mon, 21 Dec 2026 17:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+OUVKN6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 420D91F000DD;
	Mon, 21 Dec 2026 17:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875276;
	bh=fUhztDiP5occ6esGG5ia7MUfWesW8cKemVR9IafrUqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R+OUVKN6vGTCVLYhfn8OBofjyTVuTbCzHfS1RtSCwsqE8/wTk21lnjvb+3tTxrc4z
	 nYWEFcl7QNHk81z1dJVlGyr9G7Lx/adb3jnMLrRg2OWYYqPGr0PRdFjQjO0aowL6HP
	 JCYzP9dJJ6lILNqG3rOZmyEz2MgxhuHMgAKFpCa/FnMLq/APOAvNYUn7UVueRjOSCv
	 jRRx5GPKF+9DDDIrjTlsupZrT3IYMxIdw0reZSNvaKK6Cn/LsV0OIu8ZGHIgJ/R4bS
	 h2Ynw4Uo3rQMY55iSct1Y0imumQjXCnojDr5YK+io9KU3sNin9Pa77Hwjp3GtJgNq7
	 98HhAA61EucSg==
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
Subject: [PATCH v23 20/27] xfs: add fs-verity support
Date: Mon, 21 Dec 2026 18:46:38 +0100
Message-ID: <20261221174645.47242-21-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

Add integration with fs-verity. XFS stores fs-verity descriptor and
Merkle tree in the inode data fork at first block aligned to 64k past
EOF.

The Merkle tree reading/writing is done through iomap interface. The
data itself is read to the inode's page cache. When XFS reads from this
region iomap doesn't call into fsverity to verify it against Merkle
tree. For data, verification is done at ioend completion in a workqueue.

The metadata building starts with flushing pagecache and cleaning up any
residue extents past EOF. Over whole initialization period
I_VERITY_BUILDING indicates that merkle tree building is in progress.
After core fsverity code done with building the tree, XFS stores verity
descriptor, then flushes page cache again, then pro-actively remove any
delayed allocation and unwritten extents past EOF and ends up with
setting inode on-disk flag (XFS_DIFLAG2_VERITY).

The descriptor is stored in a new block aligned to 64k after the last
Merkle tree block. The size of the descriptor is stored at the end of
the last descriptor block (descriptor can be multiple blocks).

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h |   9 -
 fs/xfs/xfs_fsverity.c      | 453 ++++++++++++++++++++++++++++++++++++-
 fs/xfs/xfs_fsverity.h      |   2 +
 fs/xfs/xfs_ioctl.c         |  39 ++++
 fs/xfs/xfs_message.c       |   4 +
 fs/xfs/xfs_message.h       |   1 +
 fs/xfs/xfs_mount.h         |   2 +
 fs/xfs/xfs_pnfs.c          |  22 ++
 fs/xfs/xfs_reflink.c       |  14 ++
 fs/xfs/xfs_super.c         |   8 +-
 10 files changed, 543 insertions(+), 11 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index e6711a486883..1e017f4e328c 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -2037,15 +2037,6 @@ struct xfs_acl {
 #define SGI_ACL_FILE_SIZE	(sizeof(SGI_ACL_FILE)-1)
 #define SGI_ACL_DEFAULT_SIZE	(sizeof(SGI_ACL_DEFAULT)-1)
 
-/*
- * fs-verity stores the Merkle tree in the data fork past EOF, so the file data
- * blocks and the tree blocks share the inode's xfs_fileoff_t address space.
- * Cap a verity file at half of the addressable file-offset range (in filesystem
- * blocks) so the Merkle tree always fits in the other half.
- */
-#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
-	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
-
 /*
  * Largest di_size, in bytes, that an fs-verity inode can have on disk.
  *
diff --git a/fs/xfs/xfs_fsverity.c b/fs/xfs/xfs_fsverity.c
index 289095619680..251aa704c643 100644
--- a/fs/xfs/xfs_fsverity.c
+++ b/fs/xfs/xfs_fsverity.c
@@ -6,13 +6,30 @@
 #include "xfs_fs.h"
 #include "xfs_shared.h"
 #include "xfs_format.h"
-#include "xfs_log_format.h"
 #include "xfs_trans_resv.h"
 #include "xfs_mount.h"
 #include "xfs_inode.h"
+#include "xfs_log_format.h"
+#include "xfs_trans.h"
+#include "xfs_trace.h"
+#include "xfs_quota.h"
 #include "xfs_fsverity.h"
+#include "xfs_iomap.h"
+#include "xfs_error.h"
+#include "xfs_bmap_util.h"
+#include "xfs_icache.h"
 #include <linux/fsverity.h>
 #include <linux/iomap.h>
+#include <linux/pagemap.h>
+
+/*
+ * fs-verity stores the Merkle tree in the data fork past EOF, so the file data
+ * blocks and the tree blocks share the inode's xfs_fileoff_t address space.
+ * Cap a verity file at half of the addressable file-offset range (in filesystem
+ * blocks) so the Merkle tree always fits in the other half.
+ */
+#define XFS_FSVERITY_LARGEST_FILE_FSB(mp) \
+	(XFS_B_TO_FSBT((mp), MAX_LFS_FILESIZE) >> 1)
 
 /*
  * fsverity data reads get their own bio_set instead of sharing
@@ -86,3 +103,437 @@ xfs_fsverity_is_metadata(
 
 	return true;
 }
+
+/*
+ * Retrieve the verity descriptor.
+ */
+static int
+xfs_fsverity_get_descriptor(
+	struct inode		*inode,
+	void			*buf,
+	size_t			buf_size)
+{
+	struct xfs_inode	*ip = XFS_I(inode);
+	struct xfs_mount	*mp = ip->i_mount;
+	__be32			d_desc_size;
+	u32			desc_size;
+	u64			desc_size_pos;
+	int			error;
+	u64			desc_pos;
+	struct xfs_bmbt_irec	rec;
+	int			is_empty;
+	uint			ilock_mode;
+	uint32_t		blocksize = i_blocksize(VFS_I(ip));
+	xfs_off_t		last_block_offset;
+
+	/*
+	 * fs-verity cannot be used when the filesystem block size exceeds the
+	 * page size, as the Merkle tree folios are compound and PG_checked is
+	 * not supported on compound folios.  Reject such inodes so that they
+	 * cannot be opened and read as verity files.
+	 */
+	if (mp->m_sb.sb_blocksize > PAGE_SIZE)
+		return -EOPNOTSUPP;
+
+	ilock_mode = xfs_ilock_data_map_shared(ip);
+	error = xfs_bmap_last_extent(NULL, ip, XFS_DATA_FORK, &rec, &is_empty);
+	/*
+	 * ENODATA from disk implies a disk medium failure; ENODATA
+	 * for fsverity means that there is no metadata past EOF
+	 */
+	if (error == -ENODATA)
+		error = -EIO;
+	xfs_iunlock(ip, ilock_mode);
+	if (error)
+		return error;
+
+	if (is_empty)
+		return -ENODATA;
+
+	/*
+	 * Make sure we can open large file on a 32-bit kernel
+	 */
+	if (rec.br_startoff + rec.br_blockcount >
+			XFS_B_TO_FSBT(mp, inode->i_sb->s_maxbytes))
+		return -EFBIG;
+	if (XFS_B_TO_FSB(mp, i_size_read(inode)) >
+			XFS_FSVERITY_LARGEST_FILE_FSB(mp))
+		return -EFBIG;
+
+	last_block_offset =
+		XFS_FSB_TO_B(mp, rec.br_startoff + rec.br_blockcount);
+	if (last_block_offset <= xfs_fsverity_metadata_offset(ip))
+		return -ENODATA;
+
+	desc_size_pos = last_block_offset - sizeof(__be32);
+	error = fsverity_pagecache_read(inode, (char *)&d_desc_size,
+			sizeof(d_desc_size), desc_size_pos);
+	if (error)
+		return error;
+
+	desc_size = be32_to_cpu(d_desc_size);
+	if (XFS_IS_CORRUPT(mp, desc_size > FS_VERITY_MAX_DESCRIPTOR_SIZE))
+		return -ERANGE;
+	if (XFS_IS_CORRUPT(mp, desc_size > desc_size_pos))
+		return -ERANGE;
+
+	if (!buf_size)
+		return desc_size;
+
+	if (desc_size > buf_size)
+		return -ERANGE;
+
+	desc_pos = round_down(desc_size_pos - desc_size, blocksize);
+	if (desc_pos < xfs_fsverity_metadata_offset(ip))
+		return -ERANGE;
+
+	error = fsverity_pagecache_read(inode, buf, desc_size, desc_pos);
+	if (error)
+		return error;
+
+	return desc_size;
+}
+
+static int
+xfs_fsverity_write_descriptor(
+	struct file		*file,
+	const void		*desc,
+	u32			desc_size,
+	u64			merkle_tree_size)
+{
+	int			error;
+	struct inode		*inode = file_inode(file);
+	struct xfs_inode	*ip = XFS_I(inode);
+	unsigned int		blksize = ip->i_mount->m_sb.sb_blocksize;
+	u64			tree_last_block =
+			xfs_fsverity_metadata_offset(ip) + merkle_tree_size;
+	u64			desc_pos =
+			round_up(tree_last_block, XFS_FSVERITY_START_ALIGN);
+	u64			desc_end = desc_pos + desc_size;
+	__be32			desc_size_disk = cpu_to_be32(desc_size);
+	u64			desc_size_pos =
+			round_up(desc_end + sizeof(desc_size_disk), blksize) -
+			sizeof(desc_size_disk);
+
+	if (desc_size_pos + sizeof(desc_size_disk) > inode->i_sb->s_maxbytes)
+		return -EFBIG;
+
+	error = iomap_fsverity_write(file, desc_size_pos, sizeof(__be32),
+			(const void *)&desc_size_disk,
+			xfs_buffered_write_iomap_next,
+			&xfs_iomap_write_ops);
+	if (error)
+		return error;
+
+	return iomap_fsverity_write(file, desc_pos, desc_size, desc,
+			xfs_buffered_write_iomap_next,
+			&xfs_iomap_write_ops);
+}
+
+/*
+ * Try to remove all the fsverity metadata after a failed enablement.
+ */
+static int
+xfs_fsverity_delete_metadata(
+	struct xfs_inode	*ip)
+{
+	struct xfs_trans	*tp;
+	struct xfs_mount	*mp = ip->i_mount;
+	int			error;
+
+	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
+	truncate_inode_pages(VFS_I(ip)->i_mapping, XFS_ISIZE(ip));
+
+	error = xfs_trans_alloc(mp, &M_RES(mp)->tr_itruncate, 0, 0, 0, &tp);
+	if (error) {
+		xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
+		return error;
+	}
+
+	xfs_ilock(ip, XFS_ILOCK_EXCL);
+	xfs_trans_ijoin(tp, ip, 0);
+
+	/*
+	 * We remove post EOF data, no need to update i_size as fsverity
+	 * didn't move i_size in the first place
+	 */
+	error = xfs_itruncate_extents(&tp, ip, XFS_DATA_FORK, XFS_ISIZE(ip));
+	if (error)
+		goto err_cancel;
+
+	error = xfs_trans_commit(tp);
+	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL | XFS_ILOCK_EXCL);
+	return error;
+err_cancel:
+	xfs_trans_cancel(tp);
+	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL | XFS_ILOCK_EXCL);
+	return error;
+}
+
+/*
+ * Prepare to enable fsverity by clearing old metadata.
+ */
+static int
+xfs_fsverity_begin_enable(
+	struct file		*filp)
+{
+	struct inode		*inode = file_inode(filp);
+	struct xfs_inode	*ip = XFS_I(inode);
+	int			error;
+
+	xfs_assert_ilocked(ip, XFS_IOLOCK_EXCL);
+
+	if (IS_DAX(inode) || ip->i_diflags2 & XFS_DIFLAG2_DAX)
+		return -EINVAL;
+
+	/*
+	 * fs-verity tracks verified Merkle tree pages using PG_checked, which
+	 * is only valid on single-page (non-compound) folios.  When the
+	 * filesystem block size is larger than the page size, the page cache
+	 * enforces a minimum folio order > 0, so all Merkle tree folios are
+	 * compound. fs-verity cannot be used on such filesystems.
+	 */
+	if (ip->i_mount->m_sb.sb_blocksize > PAGE_SIZE)
+		return -EOPNOTSUPP;
+
+	/*
+	 * fs-verity doesn't work on zoned
+	 */
+	if (xfs_is_zoned_inode(ip))
+		return -EOPNOTSUPP;
+
+	/*
+	 * fs-verity stores the Merkle tree past EOF in units of the filesystem
+	 * block size, so it cannot support realtime files whose allocation unit
+	 * (extent size) is larger than the block size.
+	 */
+	if (xfs_inode_has_bigrtalloc(ip))
+		return -EINVAL;
+
+	if (XFS_B_TO_FSB(ip->i_mount, inode->i_size) >
+			XFS_FSVERITY_LARGEST_FILE_FSB(ip->i_mount))
+		return -EFBIG;
+
+	/*
+	 * A pNFS client holding a layout can write to the file and commit
+	 * those writes, including extending i_size.  It could also keep
+	 * using the post-EOF blocks we're about to free.  Start recalling any
+	 * layouts and let userspace retry once they're returned.  We can't
+	 * wait for the recall here as that requires dropping the IOLOCK.  No
+	 * new layouts can be handed out while we hold the IOLOCK, and once
+	 * S_VERITY is set xfs_fs_map_blocks() refuses them.
+	 */
+	error = break_layout(inode, false);
+	if (error == -EWOULDBLOCK)
+		return -ETXTBSY;
+	if (error)
+		return error;
+
+	/*
+	 * Flush pagecache before building Merkle tree. Inode is locked and no
+	 * further writes will happen to the file except fsverity metadata
+	 */
+	error = filemap_write_and_wait(inode->i_mapping);
+	if (error)
+		return error;
+
+	error = xfs_qm_dqattach(ip);
+	if (error)
+		return error;
+
+	return xfs_fsverity_delete_metadata(ip);
+}
+
+/*
+ * Complete (or fail) the process of enabling fsverity.
+ */
+static int
+xfs_fsverity_end_enable(
+	struct file		*file,
+	const void		*desc,
+	size_t			desc_size,
+	u64			merkle_tree_size)
+{
+	struct inode		*inode = file_inode(file);
+	struct xfs_inode	*ip = XFS_I(inode);
+	struct xfs_mount	*mp = ip->i_mount;
+	struct xfs_trans	*tp;
+	int			error = 0;
+	int			error2;
+	loff_t			range_start = xfs_fsverity_metadata_offset(ip);
+
+	xfs_assert_ilocked(ip, XFS_IOLOCK_EXCL);
+
+	/* fs-verity failed, just cleanup */
+	if (desc == NULL)
+		goto out;
+
+	error = xfs_fsverity_write_descriptor(file, desc, desc_size,
+			merkle_tree_size);
+	if (error)
+		goto out;
+
+	/*
+	 * Wait for Merkle tree get written to disk before setting on-disk inode
+	 * flag and clearing I_VERITY_BUILDING
+	 */
+	error = filemap_write_and_wait_range(inode->i_mapping, range_start,
+			LLONG_MAX);
+	if (error)
+		goto out;
+
+	/*
+	 * Proactively remove unwritten extents left by COW preallocations and
+	 * write preallocation in the merkle tree holes and past descriptor,
+	 * and any delayed preallocations
+	 */
+	error = xfs_free_eofblocks(ip);
+	if (error)
+		goto out;
+
+	/*
+	 * Set fsverity inode flag
+	 */
+	error = xfs_trans_alloc_inode(ip, &M_RES(mp)->tr_ichange,
+			0, 0, false, &tp);
+	if (error)
+		goto out;
+
+	/*
+	 * Ensure that we've persisted the verity information before we enable
+	 * it on the inode and tell the caller we have sealed the inode.
+	 */
+	ip->i_diflags2 |= XFS_DIFLAG2_VERITY;
+
+	xfs_trans_log_inode(tp, ip, XFS_ILOG_CORE);
+	if (xfs_has_wsync(mp))
+		xfs_trans_set_sync(tp);
+
+	error = xfs_trans_commit(tp);
+	if (error)
+		ip->i_diflags2 &= ~XFS_DIFLAG2_VERITY;
+	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	if (error)
+		goto out;
+
+	/*
+	 * Take the MMAP lock to serialize with page faults and readahead.
+	 * Readers pick their read ops, and thus the bio set they allocate
+	 * from, before submitting I/O.  Once S_VERITY is set every reader goes
+	 * through the fsverity read pipeline and allocates from the separate
+	 * xfs_fsverity_bioset.
+	 */
+	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
+	inode_set_flags(inode, S_VERITY, S_VERITY);
+	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
+	return error;
+
+out:
+	error2 = xfs_fsverity_delete_metadata(ip);
+	if (error2)
+		xfs_alert(ip->i_mount,
+"ino 0x%llx failed to clean up new fsverity metadata, err %d",
+				I_INO(ip), error2);
+
+	return error;
+}
+
+/*
+ * Retrieve a merkle tree block.
+ */
+static struct page *
+xfs_fsverity_read_merkle(
+	struct inode		*inode,
+	pgoff_t			index)
+{
+	index += xfs_fsverity_metadata_offset(XFS_I(inode)) >> PAGE_SHIFT;
+
+	return generic_read_merkle_tree_page(inode, index);
+}
+
+/*
+ * Retrieve a merkle tree block.
+ */
+static void
+xfs_fsverity_readahead_merkle_tree(
+	struct inode		*inode,
+	pgoff_t			index,
+	unsigned long		nr_pages)
+{
+	index += xfs_fsverity_metadata_offset(XFS_I(inode)) >> PAGE_SHIFT;
+
+	generic_readahead_merkle_tree(inode, index, nr_pages);
+}
+
+static inline bool
+xfs_fsverity_is_hashes_of_zeroed_blocks(
+	struct xfs_inode	*ip,
+	const void		*buf,
+	unsigned int		size,
+	const u8		*zero_digest,
+	unsigned int		digest_size)
+{
+	/*
+	 * If this is a block full of hashes of zeroed blocks, don't bother
+	 * storing the block. We can synthesize them later.
+	 *
+	 * However, do this only in case Merkle tree block == fs block size.
+	 * Iomap synthesizes these blocks based on holes in the merkle tree. We
+	 * won't be able to tell if something need to be synthesizes for the
+	 * range in the fs block. For example, for 4k filesystem block
+	 *
+	 *	[ 1k | zero hashes | zero hashes | 1k ]
+	 *
+	 * Iomap won't know about these empty blocks.
+	 */
+	if (size != ip->i_mount->m_sb.sb_blocksize)
+		return false;
+	/*
+	 * First digest is zero_digest
+	 */
+	if (memcmp(buf, zero_digest, digest_size))
+		return false;
+	/*
+	 * Every digest is same as previous, thus all are
+	 * zero_digest
+	 */
+	return memcmp(buf + digest_size, buf, size - digest_size) == 0;
+}
+
+/*
+ * Write a merkle tree block.
+ */
+static int
+xfs_fsverity_write_merkle(
+	struct file		*file,
+	const void		*buf,
+	u64			pos,
+	unsigned int		size,
+	const u8		*zero_digest,
+	unsigned int		digest_size)
+{
+	struct inode		*inode = file_inode(file);
+	struct xfs_inode	*ip = XFS_I(inode);
+	loff_t			position = pos +
+		xfs_fsverity_metadata_offset(ip);
+
+	if (position + size > inode->i_sb->s_maxbytes)
+		return -EFBIG;
+
+	if (xfs_fsverity_is_hashes_of_zeroed_blocks(ip, buf, size, zero_digest,
+						    digest_size))
+		return 0;
+
+	return iomap_fsverity_write(file, position, size, buf,
+			xfs_buffered_write_iomap_next,
+			&xfs_iomap_write_ops);
+}
+
+const struct fsverity_operations xfs_fsverity_ops = {
+	.begin_enable_verity		= xfs_fsverity_begin_enable,
+	.end_enable_verity		= xfs_fsverity_end_enable,
+	.get_verity_descriptor		= xfs_fsverity_get_descriptor,
+	.read_merkle_tree_page		= xfs_fsverity_read_merkle,
+	.readahead_merkle_tree		= xfs_fsverity_readahead_merkle_tree,
+	.write_merkle_tree_block	= xfs_fsverity_write_merkle,
+};
diff --git a/fs/xfs/xfs_fsverity.h b/fs/xfs/xfs_fsverity.h
index 7f6db9041ee4..48b339155129 100644
--- a/fs/xfs/xfs_fsverity.h
+++ b/fs/xfs/xfs_fsverity.h
@@ -7,9 +7,11 @@
 
 #include "xfs_platform.h"
 #include <linux/iomap.h>
+#include <linux/fsverity.h>
 #include <linux/workqueue.h>
 
 #ifdef CONFIG_FS_VERITY
+extern const struct fsverity_operations xfs_fsverity_ops;
 int xfs_fsverity_init(void);
 void xfs_fsverity_exit(void);
 bool xfs_fsverity_is_file_data(const struct xfs_inode *ip, loff_t offset);
diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36dadf95..fbec233a76ec 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -49,6 +49,7 @@
 
 #include <linux/mount.h>
 #include <linux/fileattr.h>
+#include <linux/fsverity.h>
 
 /* Return 0 on success or positive error */
 int
@@ -748,6 +749,40 @@ xfs_ioctl_setattr_check_projid(
 	return 0;
 }
 
+static int
+xfs_ioctl_setattr_check_verity(
+	struct xfs_inode	*ip,
+	struct file_kattr	*fa)
+{
+	struct xfs_mount	*mp = ip->i_mount;
+
+	if (!(IS_VERITY(VFS_IC(ip)) || (ip->i_diflags2 & XFS_DIFLAG2_VERITY)))
+		return 0;
+
+	if (fa->fsx_xflags & FS_XFLAG_DAX &&
+	    !(ip->i_diflags2 & XFS_DIFLAG2_DAX))
+		return -EINVAL;
+
+	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) &&
+	    !(ip->i_diflags & XFS_DIFLAG_EXTSIZE))
+		return -EINVAL;
+
+	if (XFS_B_TO_FSB(mp, fa->fsx_extsize) != ip->i_extsize)
+		return -EINVAL;
+
+	if ((fa->fsx_xflags & FS_XFLAG_COWEXTSIZE) &&
+	    !(ip->i_diflags2 & XFS_DIFLAG2_COWEXTSIZE))
+		return -EINVAL;
+
+	if (XFS_B_TO_FSB(mp, fa->fsx_cowextsize) != ip->i_cowextsize)
+		return -EINVAL;
+
+	if ((fa->fsx_xflags & FS_XFLAG_REALTIME) != XFS_IS_REALTIME_INODE(ip))
+		return -EINVAL;
+
+	return 0;
+}
+
 int
 xfs_fileattr_set(
 	const struct mnt_idmap	*idmap,
@@ -789,6 +824,10 @@ xfs_fileattr_set(
 	if (error)
 		return error;
 
+	error = xfs_ioctl_setattr_check_verity(ip, fa);
+	if (error)
+		return error;
+
 	/*
 	 * If disk quotas is on, we make sure that the dquots do exist on disk,
 	 * before we start any other transactions. Trying to do this later
diff --git a/fs/xfs/xfs_message.c b/fs/xfs/xfs_message.c
index 0243e509a468..44b13d46049c 100644
--- a/fs/xfs/xfs_message.c
+++ b/fs/xfs/xfs_message.c
@@ -149,6 +149,10 @@ xfs_warn_experimental(
 			.opstate	= XFS_OPSTATE_WARNED_LARP,
 			.name		= "logged extended attributes",
 		},
+		[XFS_EXPERIMENTAL_FSVERITY] = {
+			.opstate	= XFS_OPSTATE_WARNED_FSVERITY,
+			.name		= "fsverity",
+		},
 	};
 	ASSERT(feat >= 0 && feat < XFS_EXPERIMENTAL_MAX);
 	BUILD_BUG_ON(ARRAY_SIZE(features) != XFS_EXPERIMENTAL_MAX);
diff --git a/fs/xfs/xfs_message.h b/fs/xfs/xfs_message.h
index 811b885f41c3..364fcc7e42b0 100644
--- a/fs/xfs/xfs_message.h
+++ b/fs/xfs/xfs_message.h
@@ -93,6 +93,7 @@ void xfs_buf_alert_ratelimited(struct xfs_buf *bp, const char *rlmsg,
 enum xfs_experimental_feat {
 	XFS_EXPERIMENTAL_SHRINK,
 	XFS_EXPERIMENTAL_LARP,
+	XFS_EXPERIMENTAL_FSVERITY,
 
 	XFS_EXPERIMENTAL_MAX,
 };
diff --git a/fs/xfs/xfs_mount.h b/fs/xfs/xfs_mount.h
index 700964048587..0b6463663599 100644
--- a/fs/xfs/xfs_mount.h
+++ b/fs/xfs/xfs_mount.h
@@ -599,6 +599,8 @@ __XFS_HAS_FEAT(nouuid, NOUUID)
 #define XFS_OPSTATE_RESUMING_QUOTAON	18
 /* (Zoned) GC is in progress */
 #define XFS_OPSTATE_ZONEGC_RUNNING	20
+/* Kernel has logged a warning about fsverity support */
+#define XFS_OPSTATE_WARNED_FSVERITY	21
 
 #define __XFS_IS_OPSTATE(name, NAME) \
 static inline bool xfs_is_ ## name (struct xfs_mount *mp) \
diff --git a/fs/xfs/xfs_pnfs.c b/fs/xfs/xfs_pnfs.c
index f364835e3b58..7fb2ef7f12ba 100644
--- a/fs/xfs/xfs_pnfs.c
+++ b/fs/xfs/xfs_pnfs.c
@@ -14,6 +14,7 @@
 #include "xfs_iomap.h"
 #include "xfs_pnfs.h"
 #include <linux/exportfs_block.h>
+#include <linux/fsverity.h>
 
 /*
  * Ensure that we do not have any outstanding pNFS layouts that can be used by
@@ -168,6 +169,15 @@ xfs_fs_map_blocks(
 	if (XFS_IS_REALTIME_INODE(ip))
 		goto out_unlock;
 
+	/*
+	 * Don't hand out layouts for fs-verity files.  Clients doing I/O
+	 * directly to the block device would bypass fs-verity.  A concurrent
+	 * enable holds the IOLOCK for write until the Merkle tree has been
+	 * built, so by the time we get here S_VERITY reflects the final state.
+	 */
+	if (fsverity_active(inode))
+		goto out_unlock;
+
 	/*
 	 * The pNFS block layout spec actually supports reflink like
 	 * functionality, but the Linux pNFS server doesn't implement it yet.
@@ -322,6 +332,18 @@ xfs_fs_commit_blocks(
 
 	xfs_ilock(ip, XFS_IOLOCK_EXCL);
 
+	/*
+	 * Layouts are never handed out for fs-verity files, but one granted
+	 * before enablement started can still be committed.  Don't let it
+	 * change the size or the block mappings of a verity file.  A
+	 * concurrent enable holds the IOLOCK for write until the Merkle tree
+	 * has been built, so S_VERITY reflects the final state here.
+	 */
+	if (fsverity_active(inode)) {
+		error = -ENXIO;
+		goto out_drop_iolock;
+	}
+
 	size = i_size_read(inode);
 	if (new_size > size) {
 		update_isize = true;
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec1..efb28c498985 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -37,6 +37,8 @@
 #include "xfs_errortag.h"
 #include "xfs_error.h"
 
+#include <linux/fsverity.h>
+
 /*
  * Copy on Write of Shared Blocks
  *
@@ -1711,6 +1713,18 @@ xfs_reflink_remap_prep(
 
 	/* Check file eligibility and prepare for block sharing. */
 	ret = -EINVAL;
+
+	/*
+	 * Don't modify the destination after verity has been enabled.  A
+	 * concurrent enable is serialized by the IOLOCKs taken above, so by
+	 * the time we get here S_VERITY reflects the final state.
+	 */
+	if (fsverity_active(inode_out) ||
+	    (dest->i_diflags2 & XFS_DIFLAG2_VERITY)) {
+		ret = -EPERM;
+		goto out_unlock;
+	}
+
 	/* Can't reflink between data and rt volumes */
 	if (XFS_IS_REALTIME_INODE(src) != XFS_IS_REALTIME_INODE(dest))
 		goto out_unlock;
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 5295fe4af3c9..7dbb82bf4b5c 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -30,6 +30,7 @@
 #include "xfs_filestream.h"
 #include "xfs_quota.h"
 #include "xfs_sysfs.h"
+#include "xfs_fsverity.h"
 #include "xfs_ondisk.h"
 #include "xfs_rmap_item.h"
 #include "xfs_refcount_item.h"
@@ -50,7 +51,6 @@
 #include "xfs_rtalloc.h"
 #include "xfs_zone_alloc.h"
 #include "xfs_healthmon.h"
-#include "xfs_fsverity.h"
 #include "scrub/stats.h"
 #include "scrub/rcbag_btree.h"
 
@@ -1737,6 +1737,9 @@ xfs_fs_fill_super(
 	sb->s_quota_types = QTYPE_MASK_USR | QTYPE_MASK_GRP | QTYPE_MASK_PRJ;
 #endif
 	sb->s_op = &xfs_super_operations;
+#ifdef CONFIG_FS_VERITY
+	sb->s_vop = &xfs_fsverity_ops;
+#endif
 
 	/*
 	 * Delay mount work if the debug hook is set. This is debug
@@ -1989,6 +1992,9 @@ xfs_fs_fill_super(
 	if (error)
 		goto out_filestream_unmount;
 
+	if (xfs_has_verity(mp))
+		xfs_warn_experimental(mp, XFS_EXPERIMENTAL_FSVERITY);
+
 	root = igrab(VFS_I(mp->m_rootip));
 	if (!root) {
 		error = -ENOENT;
-- 
2.54.0

