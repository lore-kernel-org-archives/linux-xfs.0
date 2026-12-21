Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836611;
	b=W+Uoo8dOo+nrAqdDtPD4XVFXwNjEkpuO6uWFT61Agu1H6txtwfOLvUbB5WzNW1IZIxWg
	 DcH/mNmy202gbwVUODdh8LkojSog1qT6xKS/IXjnOgCdPi9Zpi7OzvsghVON5SbTxlyuH
	 z32c2g/24msqgkafN9sOhAO4VCDH3tAkGyijd8DFASSm9DatLcEcPrshOuKtRcCeMGqEo
	 iQQ+LELAQecho4Z0rEwPGaunWLyO8oetxZME3Ss6US06P7AAcR0+pmEYmVyyQ99Qij6xn
	 qckDFTzZY/ChgXSf+AuArG/J+OEy7n7sQAIhCLOI/1deX+G2f8ivDfCC1NoTSBONwBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836611;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1OsD4M91LoB30UUuAz9dyu6lAKO45JkreVIpx8roko=;
	b=vR9IjE04I37tk60O1QF/tRMKAIjaJcCiUMwHAAjKwzlhvNld/DgVbF7kbBIa+skgr1/u
	 Hwq5mAR143CiRsnsA4bEA2S3fGFCHSUabdGMftb7L4DeQtO6POvSZeHLLC0LMak8l3Sx8
	 0NR+sdAinOoYtnXsWx8K5dKCG9454VPleF08ZbPy95NOklY4DFdkc+wro7GX5zZ+9tncC
	 IMsP88WLKtZS5aPqHbDoYEhCQriGrTV7duhBE27w2LGgFykawW5Ec+z/tyE+bSIz/ZhPY
	 +bfYgI8DaxghMMyp3SyS1ey+2Y14Mlx6FY2C5uC7NayWOTlKjpEjvi8WrVRjR3J2J7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jG43H4al;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CAE60A3802;
	Mon, 21 Dec 2026 07:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jG43H4al
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836611;
	b=tG9sMNgTnwInL/7gznfcYvq1nbSqcNKp3HktzUTUvsqvqJ5iIK7/uq4YYD9LHiEri0mu
	 jkcdZSodeGLHrM2ozE4j9/PJ1nbrKhohv3K/uSqwjjPFh6XuOsCd+aOfx13Xw+kY/Dt3e
	 oit3tCs7av0JEe0Vp6h6DSS8YERBBSm0NDdldIhiZ5v52oLca7Pcc02lnr4VVjl/hMPVV
	 29r1wc6PkeKkiP1ktDZLdAypScIEz7Eg7pmbX1d9M4+Ckhxk1xxeNlwcMPIzvskF3cvK7
	 +RYNwP32K4qURekYz/i1zHEF94Bo5c9xGSptNsA4pZ7N78RKnqwpJ6DbWyn9Tt+21NA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836611;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1OsD4M91LoB30UUuAz9dyu6lAKO45JkreVIpx8roko=;
	b=14Zco99mvBDIKfJkzl+qQc53QCe7C3XgcHYJlGXCK/+mYl1p/aOykD6E1d4spVP9Pij/
	 44jHb0MKyeiHHml+sWrrVnPVB3oJFRMg1EI04dWwndSN1I/sEw3auYR1R+g9pnwBsIQFj
	 RI1EniHS2x0TqPFwDf56kD7w2eBOAwaKUZk4vn7PHEQyQO3kfYESnJ0+sbfoGxMTY64rh
	 /6IWpR6yfiMwyM0ikgrt41Zp9tnksGCEK5M9sbdbeBEG6vnr7FKE/DDDMRE3smM5/FeM5
	 GF0vcUGmIcmZITXqSIkQXMA3ORo/Cy0qJWBNQ4dBQBkyJxRbKobwEYlNb6XwslNVnAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B24D1F00AFA;
	Mon, 21 Dec 2026 07:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836611;
	bh=B1OsD4M91LoB30UUuAz9dyu6lAKO45JkreVIpx8roko=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jG43H4alQ6vPuizB3tyqSfl58CDntF7lIGOJQvqxhG3xc+B+JZ47mD6qflkE0xBfN
	 KbbnI7Rfypmv/WzfkvI68Vfg5tLWUNMyjozwF5WYNsxShhySeVLtSgccRQBHBAPs4R
	 /nYknOLgj1xHpnrbxfd1chPR53N6PUlbqEBKB+cqew8udXQh6HrbWseNMe0GC5zV0a
	 ponxl2KcApmx9Xr2FAp8UJfGtf56WQhW1DmAub29jZoozTvIoT8iiwutv+hhlZxMYE
	 H48qh5uuVE7KO5HVkWvtzsZqBWMlQIn/2aQP/AxQIl3AbF3UP2jlw82nQ0cZJEciaf
	 AgmpEPw8KBoww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FB6255FBD;
	Mon, 21 Dec 2026 07:03:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:33 +0100
Subject: [PATCH v11 16/20] ntfs: write through the page cache when direct
 I/O hits a hole
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-16-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9830;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=qq2Q8meIK8+NehKstFoRrNu7XaQ4iyFxnTVaPbHBX70=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8xbb7q0WKP06pcgi6+WGH8/3+3Zc/x3fG5HRPdfrW
 QnH9MfbOkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjARAQWG/xmnNpeKexjcsJu/
 cp7z1afih88n2mWd2MzWs9e9kSc+bSXD/2IDbUn1Us3ncSv9j4p82t3mvYfvzYttBda/NphF/Vj
 6jAMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A direct I/O write into a hole allocates the clusters
in ntfs_write_da_iomap_begin_non_resident(): ntfs_attr_map_cluster()
puts the new cluster numbers into the runlist, and the data reaches them
only when the bios complete. Buffered reads that do not take the inode
lock (page faults, splice()), and any read once an asynchronous write
has dropped it, map the new clusters in that window and read what they
held before, data of deleted files. The partial clusters at the start
and the end of the write are zeroed on disk only after the runlist shows
them, which opens the same window for the parts the write does
not cover; a reader can leave the old data in the page cache there.
initialized_size covers the write before it is issued, so appending
writes are affected as well.

Reproducer: fill the free space of a volume with a marker pattern and
delete it, create a sparse file, and fill its holes with O_DIRECT writes
while other processes read the clusters being written through new
mappings and splice() after dropping the page cache. The marker shows
up within the first two writes, with 4 KiB and with 64 KiB clusters.

NTFS has no unwritten extents to hide the clusters until the data
is there, so do what ext2 and gfs2 do: ->iomap_begin() returns -ENOTBLK
for a hole instead of allocating, and ntfs_dio_write_iter() writes
the rest of the request through the page cache with delayed allocation.
That fallback was not reached before, and it had two bugs: it wrote back
the wrong range, and when the buffered write failed it lost the bytes
direct I/O had written. Use direct_write_fallback() for this fallback,
and write back the parts of the edge clusters that the buffered write
zeroed in the page cache. The fallback clears IOCB_DIRECT
for the buffered write; set it again afterwards, so that the rollback
of a failed write still writes back what it zeroes for direct reads.
A NOWAIT write checks its whole range before the first mapping and gets
-EAGAIN when the range has a hole, since -ENOTBLK would make iomap wait
for the bios it has already submitted. Overwrites of allocated clusters
stay direct. The only clusters direct I/O still allocates are those
of a delalloc run whose folios are gone (writeback failed to allocate
it); zero them on disk before the runlist shows them, like a write fault
does, instead of zeroing only the partial clusters at the edges after
they are mapped.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c  | 47 +++++++++++++++++++++-------------
 fs/ntfs/iomap.c | 78 +++++++++++++++++++++++++++++++++++++++------------------
 2 files changed, 83 insertions(+), 42 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a430d681b8..0c49741e9df 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -805,9 +805,11 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		goto out;
 
 	if (iov_iter_count(from)) {
-		loff_t offset, end;
+		struct address_space *mapping = iocb->ki_filp->f_mapping;
+		u32 cs = NTFS_I(file_inode(iocb->ki_filp))->vol->cluster_size;
+		loff_t pos = iocb->ki_pos;
 		ssize_t written;
-		int ret2;
+		int err;
 
 		if (iocb->ki_flags & IOCB_NOWAIT) {
 			if (!ret)
@@ -815,7 +817,6 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 			goto out;
 		}
 
-		offset = iocb->ki_pos;
 		iocb->ki_flags &= ~IOCB_DIRECT;
 
 		/*
@@ -825,22 +826,32 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		inode_dio_wait(file_inode(iocb->ki_filp));
 
 		written = ntfs_file_buffered_write(iocb, from);
-		if (written < 0) {
-			ret = written;
-			goto out;
-		}
-
-		ret += written;
-		end = iocb->ki_pos + written - 1;
-		ret2 = filemap_write_and_wait_range(iocb->ki_filp->f_mapping,
-				offset, end);
-		if (ret2) {
-			ret = ret2;
-			goto out;
+		/*
+		 * The write zeroed the parts of its edge clusters that it does
+		 * not cover in the page cache: write them back with the data,
+		 * and drop them, as direct_write_fallback() drops the rest, so
+		 * that later direct I/O does not find them.
+		 */
+		if (written > 0) {
+			loff_t start = round_down(pos, cs);
+			loff_t end = round_up(iocb->ki_pos, cs) - 1;
+
+			err = filemap_write_and_wait_range(mapping, start, end);
+			if (err) {
+				iocb->ki_pos -= written;
+				written = err;
+			} else {
+				invalidate_mapping_pages(mapping,
+							 start >> PAGE_SHIFT,
+							 end >> PAGE_SHIFT);
+			}
 		}
-		invalidate_mapping_pages(iocb->ki_filp->f_mapping,
-					 offset >> PAGE_SHIFT,
-					 end >> PAGE_SHIFT);
+		ret = direct_write_fallback(iocb, from, ret, written);
+		/*
+		 * The caller's rollback writes back what it zeroes only for
+		 * direct I/O, which a direct read would otherwise miss.
+		 */
+		iocb->ki_flags |= IOCB_DIRECT;
 	}
 
 out:
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 9c1a733ff11..b19a6a6e253 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -742,6 +742,27 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 /* Zero the clusters ->iomap_begin() allocates before mapping them. */
 #define	NTFS_IOMAP_FLAGS_ZERO_NEW	BIT(5)
 
+/*
+ * Return true if clusters [vcn, end) of @ni are all allocated, false if a
+ * hole, a delalloc run or a part of the runlist that is not mapped lies in
+ * the range.
+ */
+static bool ntfs_range_is_allocated(struct ntfs_inode *ni, s64 vcn, s64 end)
+{
+	struct runlist_element *rl;
+
+	lockdep_assert_held(&ni->runlist.lock);
+	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
+	if (IS_ERR(rl))
+		return false;
+	for (; vcn < end; rl++) {
+		if (!rl->length || rl->lcn < 0)
+			return false;
+		vcn = rl->vcn + rl->length;
+	}
+	return true;
+}
+
 static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 		loff_t offset, loff_t length, unsigned int flags,
 		struct iomap *iomap, int ntfs_iomap_flags)
@@ -751,7 +772,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 			ntfs_base_inode(ni) : ni;
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
-	s64 vcn, start_lcn, lcn_count;
+	s64 vcn, end_vcn, start_lcn, lcn_count;
 	bool balloc = false, update_mp, zero_new;
 	int err;
 	s64 max_clu_count =
@@ -770,7 +791,31 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	zero_new = (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
 		    (offset | length) & vol->cluster_size_mask) ||
 		   ntfs_iomap_flags & NTFS_IOMAP_FLAGS_ZERO_NEW;
+	/*
+	 * Direct I/O does not fill holes: the new clusters would be in the
+	 * runlist, readable by buffered reads, page faults and splice(),
+	 * before the data reaches them.  ntfs_dio_write_iter() writes the
+	 * rest of the request through the page cache instead.  It can still
+	 * allocate a delalloc run whose folios are gone (writeback failed to
+	 * allocate it), so zero what it allocates before the runlist shows it.
+	 */
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO)
+		zero_new = true;
 	down_write(&ni->runlist.lock);
+	/*
+	 * iomap submits the bios of each mapping before it asks for the next,
+	 * so a NOWAIT write that met a hole after the first mapping would
+	 * return -EAGAIN with that part written, and one that met a delalloc
+	 * run would block to allocate it.  Check the whole range first.
+	 */
+	end_vcn = ntfs_bytes_to_cluster(vol, round_up(offset + length,
+						      vol->cluster_size));
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && flags & IOMAP_NOWAIT &&
+	    !ntfs_range_is_allocated(ni, vcn, end_vcn)) {
+		up_write(&ni->runlist.lock);
+		mutex_unlock(&mrec_ni->mrec_lock);
+		return -EAGAIN;
+	}
 	/*
 	 * ntfs_writeback_range() checked the uncopied range under an earlier
 	 * hold of this lock.  A write may have started since and made clusters
@@ -785,11 +830,18 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	}
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
-			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
+			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
+					    NTFS_IOMAP_FLAGS_DIO), zero_new);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
 		return err;
+	/*
+	 * ntfs_dio_write_iter() falls back to a buffered write.  A NOWAIT
+	 * write does not get here, the check above found the hole.
+	 */
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_DIO && start_lcn == LCN_HOLE)
+		return -ENOTBLK;
 
 	iomap->bdev = inode->i_sb->s_bdev;
 	iomap->offset = offset;
@@ -809,28 +861,6 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
-	if (balloc == true) {
-		if (flags & IOMAP_DIRECT) {
-			loff_t end = offset + length;
-
-			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
-					end < ni->initialized_size))
-				err = ntfs_dio_zero_range(inode,
-							  start_lcn <<
-							  vol->cluster_size_bits,
-							  vol->cluster_size);
-			if (!err && lcn_count > 1 &&
-			    (iomap->length & vol->cluster_size_mask &&
-			     end < ni->initialized_size))
-				err = ntfs_dio_zero_range(inode,
-							  (start_lcn + lcn_count - 1) <<
-							  vol->cluster_size_bits,
-							  vol->cluster_size);
-		}
-		if (err < 0)
-			return err;
-	}
-
 	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
 	    iomap->offset + iomap->length > ni->initialized_size) {
 		err = ntfs_attr_set_initialized_size(ni,

-- 
2.56.1


