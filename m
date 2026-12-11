Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951225;
	b=oHUpB90IdGsCNYJPuJp3X3JI9I03rpXRxk4RwxtTzQXWlHXC0FO90L5XPc4/lmbQ7a6b
	 vSOIGjNyK2VOJQ7+7JQQrQkQIhCtbJl982GWADa7m/aBFif5UbxwGRgHCKXiPK3/aQcPm
	 oZKE4KsaeD0BnfJaXR9wFRPJolRF95e6y+ARhnd4ufdr1p90krzvPCf4JNWLVtUc/ALkl
	 wjjHU/4x7tJ89tZZLQ6jzCzI26TJp1Fwzjc01IgNnoWoIwy1qTtEC+YeCWGtEq03333VB
	 6TUWOfwSxXYEB8eGDngYtDLNs5dexPYi60fYo5Jjo/WvriH29KWQpPxvujgwO/D0Xcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ODKe/vg7aoDAUsg7V5HLDBZ5ly10egehI/UdaNxbUo=;
	b=QnoCo3Exgv+lB+SQBIDe3l9yXqAk8xIi/yNd+KLcuv8+F+4oYtmvElBe3hxvarGSJ9hu
	 BCsatI/MIg9Ah5wvhUjCuR62rDrqvEvzwNRTZ4v8aMe2ZTRxt+k4f0bmekdCR5L2OkptB
	 TF5Hgiw1jXGgtdLQn+fMZtdhEYcHuE0c4mxGfanf9RjMxFUM9h746apocMaJJlv1D2EgE
	 ely1LepNTQV69zxRVnIUT/OiSPIS2MXMmJmtWBRNk6rHVuAFVV5jtyDbedIHOazirZJpT
	 R0G2QyCSJdM/HFlkEMGAtCEzHhUP9p6Am6jafagnjocn1xB9o0F5bKGWFTB0HGeaxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uWuY1G3G;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA8A606A338
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA8A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=uWuY1G3G
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4cd576f2aso3360277b3.0
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:07:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951223; x=1797556023; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ODKe/vg7aoDAUsg7V5HLDBZ5ly10egehI/UdaNxbUo=;
        b=uWuY1G3GclKwQPOcdOAhsZMzFyT/JYv2pdWKca3ip4KvlF/DPhd+miv0dEa03W/Jvf
         Cd1DrA37Jks1lu0HiTriIvB0OfG+T43jYmVycNUATh/Gk3luRBBNjkNRPYYmsImX0sAd
         Hn7MCoDCh0aWSO7KiHToO/y3XSyYkSk5Qrgw5QzFkIksWp3yYnkJzT552GbzhPEFOpRW
         3kbL+RihFY1zoAzBH5nXyw2d8gd+T6r5hPOOPBrdmkAwqAR4O/XgesAOu6hhI6SQ9KEK
         bk/wuVBs9sI+0LT0XFHBPB4oHrdRQUCspuZeqnKJVMU0DXwMXuXheLW0Hjw27SXU72ok
         0/aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951223; x=1797556023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ODKe/vg7aoDAUsg7V5HLDBZ5ly10egehI/UdaNxbUo=;
        b=RxpAAtmfeSmnv+B02jAcTkza0HhSY8ez0l433Vr7J4MkS2NQBKx59AdWSeJnOgEQ/O
         uJNpBG9B/ip3Sje92TKDeXsEv6yqq+87S18vZ2DtuX7/9mty4s5HV4haSAeyJ+vuv5Ls
         HG8whuDHjplWsgk19cX5lgMKvVsM5953ZDjTZ0I6YLvYdTNXQi2n83B+qtX5p9WP+clT
         8hjNCW6txhtb1iqwz/g62sRu/AVBVrZJnG6A58S3jk2gtRVnsXhDl52BzTybqVs67a9v
         YSn6T8JbEgLxb7+jovhNz9IQQ1Qpr6nxXO1t/3E85zzTfTGfOgNXbRAT72QSDlmInHni
         KfWA==
X-Forwarded-Encrypted: i=1; AL+hErHEWJEsgD7SbEogW2VT8TxWoS2/ByX39p1zxlKvMadMk6YQIdMUQIJUy44Yp5ico8lIEWcumy9GWKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IQLRB0QVCYcDpdghIGU267sR/2hczpXjFK2r+OjXr9gQWcYAl
	2j5qDEB3yteZBBYzmMw7riPObpkccE5NHJATwYzglOqgKtQmUU1bPgLlB5Y3ztrDtyU=
X-Gm-Gg: AZFdTZfu+tL2Q1smBEwncXQTgMBSzRuWHHswJIf0v13dp11P9M2bkHOsOcn6tG440/b
	9wFix2TTUIlJMFa7mzh0sKdkkVdcMpwbQSEOonMIAEnI7e0pywHapi3BF7Z9Knsm0B/xbqXt5oQ
	672KhhIsc0XGVYAqxIT3jtzgOjTcpqbME+duTxWu6/8I6N5ImybR54kJW960tbN5cP7MAIc/U2V
	bdGKdHPd2evHqnGuMxYYgwagZcFe8Cde3JbuQjei/qkW2uAzvXxTc4rAfBIiCVtdMO4BRxZ+daj
	L+9yqlzqdNCJp7m8kb6pZey1sOlEqwOSY/zjlFSH9CF9lIGM20bxbWMqf1STX944B8NQD/kjcst
	w32rdg06uRPMcYmNnUL/IdIbbV0mdv+kpFctNFRfodUJOC8juhe8C0NlaFOMrAsmp/aEw+O8Fvq
	UAuJNpE83HVBoI1Umr7eqtx7e5H9jBIwB31NEcDk8dSEIA2DJWwtVcqTXEhPc01ZdY1C++76EJ2
	K6m1IDLQgtdtnHMMtTp/B3z4rrKNuMNhv4kOqdfmwNYGkaBmhBmvgwrtA7laEXBJuxamFKIGXu+
	1aUdrzf+crNhztcHZL3AvmuQZkpAlNX/AxguH10jX2MKBnMNWetkBJSkJ/JRsI9rY1tSITOx4WE
	DwHRmPksDHIGvvE4zzgJKICwWUBRFfrah2pweLvsayh/BbnGoKqeAZNcnv4JzedGPqxI0Lm8=
X-Received: by 2002:a05:690c:e3eb:b0:8b4:f24d:b702 with SMTP id 00721157ae682-8b75ead0a01mr6634657b3.10.1796951223206;
        Thu, 10 Dec 2026 17:07:03 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.07.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:02 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 11/11] hfs: convert regular file I/O to iomap
Date: Thu, 10 Dec 2026 17:06:33 -0800
Message-ID: <20261211010633.502503-12-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

Switch the HFS regular file data path from buffer heads and
blockdev_direct_IO() to iomap, in the same way as it was done
for HFS+.

Add iomap.h and iomap.c with hfs_iomap_ops, hfs_write_iomap_ops,
hfs_writeback_ops and hfs_write_dio_ops. iomap.c implements
__hfs_iomap_begin(), hfs_write_iomap_end(), hfs_iomap_cont_expand()
and hfs_writeback_range(), which are the basis of the HFS iomap
operations. Direct write completion uses the generic
iomap_dio_end_io() helper, and the part of a direct write that
iomap_dio_rw() could not perform directly is written by means of
the generic iomap_dio_fallback_buffered_write() helper.

The HFS allocation block size is a multiple of 512 bytes, but not
necessarily a power of two. So, __hfs_iomap_begin() converts the file
offset into the allocation block number and the offset inside it by
division, and hfs_ablock_to_phys_bytes() calculates the physical
offset from fs_start and fs_div, which are in logical blocks.
The allocation block numbers are 16-bit; s_maxbytes keeps any valid
offset below that limit.

Implement iomap-based hfs_file_llseek(), hfs_file_read_iter() and
hfs_file_write_iter(). The volume capacity limit for writes is
enforced by generic_write_checks(), since s_maxbytes is set from the
volume capacity. hfs_file_open() sets FMODE_CAN_ODIRECT, since
hfs_aops has no ->direct_IO method anymore.

Redefine hfs_aops as iomap-based operations for regular files (data
and resource forks). As a result, hfs_direct_IO() is removed as a
user of blockdev_direct_IO(), and the LEGACY_DIRECT_IO dependency is
dropped from Kconfig. The B-tree files keep the buffer_head-based
hfs_btree_aops. hfs_file_truncate() extends regular files by means of
hfs_iomap_cont_expand(), while the B-tree files (which are S_IFREG
too, so they are distinguished by CNID) still use the
write_begin/write_end path.

HFS does not support holes, so a write or truncate that extends a
file first zero-fills the range between the old end-of-file and the
new one by means of hfs_iomap_cont_expand(). Introduce
hfs_iomap_extend_size() that grows i_size, zero-fills the gap and
rolls back on failure, and use it in hfs_file_write_iter() and
hfs_inode_setattr(). Introduce hfs_iomap_size_rollback() that waits
for in-flight direct I/O, sets i_size, truncates the page cache beyond
it and calls hfs_file_truncate() to release the blocks allocated
past it. It is not called when phys_size is below the new size, since
hfs_file_truncate() would zero-fill again in that case.

In hfs_file_write_iter(), roll back after the data write if fewer
bytes than requested were written: to the original size if nothing
was written, or to the current i_size after a short write. Queued
asynchronous direct I/O is skipped, because direct I/O beyond
i_size is forced to be synchronous, so a queued request never
extends the file. Waiting for such I/O also keeps the i_size update
in iomap_dio_end_io() under inode_lock().

cc: Christoph Hellwig <hch@lst.de>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/Kconfig  |   2 +-
 fs/hfs/Makefile |   2 +-
 fs/hfs/extent.c |  41 +++++---
 fs/hfs/file.c   | 159 ++++++++++++++++++++++++++++-
 fs/hfs/hfs_fs.h |  19 ++++
 fs/hfs/inode.c  |  98 ++++++++++--------
 fs/hfs/iomap.c  | 265 ++++++++++++++++++++++++++++++++++++++++++++++++
 fs/hfs/iomap.h  |  17 ++++
 8 files changed, 544 insertions(+), 59 deletions(-)
 create mode 100644 fs/hfs/iomap.c
 create mode 100644 fs/hfs/iomap.h

diff --git a/fs/hfs/Kconfig b/fs/hfs/Kconfig
index 7f3cbe43b4b7..841c151fd4b2 100644
--- a/fs/hfs/Kconfig
+++ b/fs/hfs/Kconfig
@@ -4,7 +4,7 @@ config HFS_FS
 	depends on BLOCK
 	select BUFFER_HEAD
 	select NLS
-	select LEGACY_DIRECT_IO
+	select FS_IOMAP
 	help
 	  If you say Y here, you will be able to mount Macintosh-formatted
 	  floppy disks and hard drive partitions with full read-write access.
diff --git a/fs/hfs/Makefile b/fs/hfs/Makefile
index b23b007655c6..c6042c1f724e 100644
--- a/fs/hfs/Makefile
+++ b/fs/hfs/Makefile
@@ -6,7 +6,7 @@
 obj-$(CONFIG_HFS_FS) += hfs.o
 
 hfs-objs := bitmap.o bfind.o bnode.o brec.o btree.o \
-	    catalog.o dir.o extent.o file.o inode.o attr.o mdb.o \
+	    catalog.o dir.o extent.o file.o iomap.o inode.o attr.o mdb.o \
             part_tbl.o string.o super.o sysdep.o trans.o
 
 # KUnit tests
diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index be99f4e27fde..c1819a6b0a55 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -12,6 +12,7 @@
 
 #include "hfs_fs.h"
 #include "btree.h"
+#include "iomap.h"
 
 /*================ File-local functions ================*/
 
@@ -539,20 +540,34 @@ void hfs_file_truncate(struct inode *inode)
 		inode->i_ino, (long long)HFS_I(inode)->phys_size,
 		inode->i_size);
 	if (inode->i_size > HFS_I(inode)->phys_size) {
-		struct address_space *mapping = inode->i_mapping;
-		void *fsdata = NULL;
-		struct folio *folio;
-
-		/* XXX: Can use generic_cont_expand? */
-		size = inode->i_size - 1;
-		res = hfs_write_begin(NULL, mapping, size + 1, 0, &folio,
-				&fsdata);
-		if (!res) {
-			res = generic_write_end(NULL, mapping, size + 1, 0, 0,
-					folio, fsdata);
+		/*
+		 * The B-tree files are S_IFREG too, but they still use
+		 * the buffer_head based hfs_btree_aops.
+		 */
+		if (inode->i_ino >= HFS_FIRSTUSER_CNID) {
+			res = hfs_iomap_cont_expand(inode,
+						    HFS_I(inode)->phys_size,
+						    inode->i_size);
+			if (res)
+				inode->i_size = HFS_I(inode)->phys_size;
+			else
+				mark_inode_dirty(inode);
+		} else {
+			struct address_space *mapping = inode->i_mapping;
+			void *fsdata = NULL;
+			struct folio *folio;
+
+			size = inode->i_size - 1;
+			res = hfs_write_begin(NULL, mapping, size + 1, 0,
+					      &folio, &fsdata);
+			if (!res) {
+				res = generic_write_end(NULL, mapping,
+							size + 1, 0, 0,
+							folio, fsdata);
+			}
+			if (res)
+				inode->i_size = HFS_I(inode)->phys_size;
 		}
-		if (res)
-			inode->i_size = HFS_I(inode)->phys_size;
 		return;
 	}
 
diff --git a/fs/hfs/file.c b/fs/hfs/file.c
index 0017e4425fad..b7c98409f2d8 100644
--- a/fs/hfs/file.c
+++ b/fs/hfs/file.c
@@ -9,14 +9,17 @@
 #include <linux/fs.h>
 #include <linux/uio.h>
 #include <linux/blkdev.h>
+#include <linux/iomap.h>
 
 #include "hfs_fs.h"
+#include "iomap.h"
 
 static int hfs_file_open(struct inode *inode, struct file *file)
 {
 	if (HFS_IS_RSRC(inode))
 		inode = HFS_I(inode)->rsrc_inode;
 	atomic_inc(&HFS_I(inode)->opencnt);
+	file->f_mode |= FMODE_CAN_ODIRECT;
 	return 0;
 }
 
@@ -74,10 +77,160 @@ int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	return ret;
 }
 
+static ssize_t hfs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
+				  unsigned int dio_flags)
+{
+	ssize_t ret;
+
+	ret = iomap_dio_rw(iocb, from, &hfs_write_iomap_ops,
+			   &hfs_write_dio_ops, dio_flags, NULL, 0);
+	if (ret == -ENOTBLK)
+		ret = 0;
+	else if (ret < 0)
+		return ret;
+
+	if (iov_iter_count(from)) {
+		ssize_t written;
+
+		written = iomap_dio_fallback_buffered_write(iocb, from,
+							    &hfs_write_iomap_ops,
+							    NULL, NULL);
+		if (written < 0)
+			return written;
+		ret += written;
+	}
+
+	return ret;
+}
+
+static ssize_t hfs_file_write_iter(struct kiocb *iocb, struct iov_iter *iter)
+{
+	struct file *file = iocb->ki_filp;
+	struct inode *inode = file_inode(file);
+	loff_t old_size;
+	ssize_t count;
+	ssize_t ret;
+	int err;
+
+	inode_lock(inode);
+
+	ret = generic_write_checks(iocb, iter);
+	if (ret <= 0)
+		goto unlock;
+
+	count = ret;
+	old_size = i_size_read(inode);
+
+	err = file_modified(file);
+	if (err) {
+		ret = err;
+		goto unlock;
+	}
+
+	if (iocb->ki_pos > i_size_read(inode)) {
+		err = hfs_iomap_extend_size(inode, iocb->ki_pos);
+		if (err) {
+			ret = err;
+			goto unlock;
+		}
+		mark_inode_dirty(inode);
+	}
+
+	if (iocb->ki_flags & IOCB_DIRECT) {
+		unsigned int dio_flags = 0;
+
+		/*
+		 * A direct write that ends beyond i_size extends the file in
+		 * ->end_io (iomap_dio_end_io()), which updates i_size without
+		 * locking of its own and relies on running under inode_lock().
+		 * Without waiting, the completion of an async write would run
+		 * from a workqueue after inode_unlock(). Also, if the write
+		 * goes beyond phys_size, it allocates new blocks, and the
+		 * rollback below needs the final result of the write to
+		 * release them on failure. So, wait for the completion here.
+		 */
+		if (iocb->ki_pos + iov_iter_count(iter) > i_size_read(inode))
+			dio_flags |= IOMAP_DIO_FORCE_WAIT;
+
+		ret = hfs_dio_write_iter(iocb, iter, dio_flags);
+	} else {
+		ret = iomap_file_buffered_write(iocb, iter,
+						&hfs_write_iomap_ops,
+						NULL, NULL);
+	}
+
+	/*
+	 * On a failed write, undo the zero-filled extension so that the
+	 * file keeps its original size. On a short write, keep what was
+	 * written. Either way, release the blocks allocated beyond the
+	 * resulting end-of-file. Queued async direct I/O never extends
+	 * the file (it is forced synchronous beyond i_size), so there
+	 * is nothing to undo for it.
+	 */
+	if (ret != -EIOCBQUEUED && ret < count) {
+		hfs_iomap_size_rollback(inode,
+					ret > 0 ? i_size_read(inode) :
+						  old_size);
+	}
+
+unlock:
+	inode_unlock(inode);
+
+	if (ret > 0)
+		ret = generic_write_sync(iocb, ret);
+
+	return ret;
+}
+
+static ssize_t hfs_file_read_iter(struct kiocb *iocb, struct iov_iter *iter)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+	ssize_t ret;
+
+	inode_lock_shared(inode);
+
+	if (iocb->ki_flags & IOCB_DIRECT) {
+		file_accessed(iocb->ki_filp);
+		ret = iomap_dio_rw(iocb, iter,
+				   &hfs_iomap_ops,
+				   NULL, 0, NULL, 0);
+	} else
+		ret = generic_file_read_iter(iocb, iter);
+
+	inode_unlock_shared(inode);
+
+	return ret;
+}
+
+static loff_t hfs_file_llseek(struct file *file, loff_t offset, int whence)
+{
+	struct inode *inode = file->f_mapping->host;
+
+	switch (whence) {
+	case SEEK_HOLE:
+		inode_lock_shared(inode);
+		offset = iomap_seek_hole(inode, offset, &hfs_iomap_ops);
+		inode_unlock_shared(inode);
+		break;
+	case SEEK_DATA:
+		inode_lock_shared(inode);
+		offset = iomap_seek_data(inode, offset, &hfs_iomap_ops);
+		inode_unlock_shared(inode);
+		break;
+	default:
+		return generic_file_llseek(file, offset, whence);
+	}
+
+	if (offset < 0)
+		return offset;
+
+	return vfs_setpos(file, offset, inode->i_sb->s_maxbytes);
+}
+
 const struct file_operations hfs_file_operations = {
-	.llseek		= generic_file_llseek,
-	.read_iter	= generic_file_read_iter,
-	.write_iter	= generic_file_write_iter,
+	.llseek		= hfs_file_llseek,
+	.read_iter	= hfs_file_read_iter,
+	.write_iter	= hfs_file_write_iter,
 	.mmap_prepare	= generic_file_mmap_prepare,
 	.splice_read	= filemap_splice_read,
 	.splice_write	= iter_file_splice_write,
diff --git a/fs/hfs/hfs_fs.h b/fs/hfs/hfs_fs.h
index ec40cad86291..47905c49c7e6 100644
--- a/fs/hfs/hfs_fs.h
+++ b/fs/hfs/hfs_fs.h
@@ -365,6 +365,25 @@ static inline void hfs_bitmap_dirty(struct super_block *sb)
 	hfs_mark_mdb_dirty(sb);
 }
 
+/*
+ * Physical byte offset of allocation block 'dblock' on the volume.
+ * The allocation block size is not necessarily a power of two, but it
+ * is a multiple of the logical block size (fs_div blocks), and fs_start
+ * is the first allocation block's position in logical blocks.
+ */
+static inline loff_t hfs_ablock_to_phys_bytes(struct super_block *sb,
+					      u16 dblock)
+{
+	struct hfs_sb_info *sbi = HFS_SB(sb);
+	loff_t phys_bytes;
+
+	phys_bytes = (loff_t)dblock * sbi->fs_div;
+	phys_bytes += sbi->fs_start;
+	phys_bytes <<= sb->s_blocksize_bits;
+
+	return phys_bytes;
+}
+
 #define sb_bread512(sb, sec, data) ({			\
 	struct buffer_head *__bh;			\
 	sector_t __block;				\
diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index af2896c64587..470595bd19e1 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -21,9 +21,11 @@
 #include <linux/fileattr.h>
 #include <linux/unaligned.h>
 #include <kunit/visibility.h>
+#include <linux/iomap.h>
 
 #include "hfs_fs.h"
 #include "btree.h"
+#include "iomap.h"
 
 static const struct inode_operations hfs_file_inode_operations;
 
@@ -31,11 +33,6 @@ static const struct inode_operations hfs_file_inode_operations;
 
 #define HFS_VALID_MODE_BITS  (S_IFREG | S_IFDIR | S_IRWXUGO)
 
-static int hfs_read_folio(struct file *file, struct folio *folio)
-{
-	return block_read_full_folio(folio, hfs_get_block);
-}
-
 static void hfs_write_failed(struct address_space *mapping, loff_t to)
 {
 	struct inode *inode = mapping->host;
@@ -125,33 +122,13 @@ static bool hfs_release_folio(struct folio *folio, gfp_t mask)
 	return res ? try_to_free_buffers(folio) : false;
 }
 
-static ssize_t hfs_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
+static int hfs_btree_read_folio(struct file *file, struct folio *folio)
 {
-	struct file *file = iocb->ki_filp;
-	struct address_space *mapping = file->f_mapping;
-	struct inode *inode = mapping->host;
-	size_t count = iov_iter_count(iter);
-	ssize_t ret;
-
-	ret = blockdev_direct_IO(iocb, inode, iter, hfs_get_block);
-
-	/*
-	 * In case of error extending write may have instantiated a few
-	 * blocks outside i_size. Trim these off again.
-	 */
-	if (unlikely(iov_iter_rw(iter) == WRITE && ret < 0)) {
-		loff_t isize = i_size_read(inode);
-		loff_t end = iocb->ki_pos + count;
-
-		if (end > isize)
-			hfs_write_failed(mapping, end);
-	}
-
-	return ret;
+	return block_read_full_folio(folio, hfs_get_block);
 }
 
-static int hfs_writepages(struct address_space *mapping,
-			  struct writeback_control *wbc)
+static int hfs_btree_writepages(struct address_space *mapping,
+				struct writeback_control *wbc)
 {
 	return mpage_writepages(mapping, wbc, hfs_get_block);
 }
@@ -159,8 +136,8 @@ static int hfs_writepages(struct address_space *mapping,
 const struct address_space_operations hfs_btree_aops = {
 	.dirty_folio	= block_dirty_folio,
 	.invalidate_folio = block_invalidate_folio,
-	.read_folio	= hfs_read_folio,
-	.writepages	= hfs_writepages,
+	.read_folio	= hfs_btree_read_folio,
+	.writepages	= hfs_btree_writepages,
 	.write_begin	= hfs_write_begin,
 	.write_end	= generic_write_end,
 	.migrate_folio	= buffer_migrate_folio,
@@ -168,16 +145,46 @@ const struct address_space_operations hfs_btree_aops = {
 	.release_folio	= hfs_release_folio,
 };
 
+static int hfs_read_folio(struct file *file, struct folio *folio)
+{
+	iomap_bio_read_folio(folio, &hfs_iomap_ops);
+	return 0;
+}
+
+static void hfs_readahead(struct readahead_control *rac)
+{
+	iomap_bio_readahead(rac, &hfs_iomap_ops);
+}
+
+static int hfs_writepages(struct address_space *mapping,
+			  struct writeback_control *wbc)
+{
+	struct iomap_writepage_ctx wpc = {
+		.inode	= mapping->host,
+		.wbc	= wbc,
+		.ops	= &hfs_writeback_ops,
+	};
+
+	return iomap_writepages(&wpc);
+}
+
+static sector_t hfs_aop_bmap(struct address_space *mapping, sector_t block)
+{
+	return iomap_bmap(mapping, block, &hfs_iomap_ops);
+}
+
 const struct address_space_operations hfs_aops = {
-	.dirty_folio	= block_dirty_folio,
-	.invalidate_folio = block_invalidate_folio,
-	.read_folio	= hfs_read_folio,
-	.write_begin	= hfs_write_begin,
-	.write_end	= generic_write_end,
-	.bmap		= hfs_bmap,
-	.direct_IO	= hfs_direct_IO,
-	.writepages	= hfs_writepages,
-	.migrate_folio	= buffer_migrate_folio,
+	.read_folio		= hfs_read_folio,
+	.readahead		= hfs_readahead,
+	.writepages		= hfs_writepages,
+	.dirty_folio		= iomap_dirty_folio,
+	.bmap			= hfs_aop_bmap,
+	.migrate_folio		= filemap_migrate_folio,
+	.is_partially_uptodate	= iomap_is_partially_uptodate,
+	.error_remove_folio	= generic_error_remove_folio,
+	.release_folio		= iomap_release_folio,
+	.invalidate_folio	= iomap_invalidate_folio,
+	.swap_activate		= hfs_iomap_swap_activate,
 };
 
 /*
@@ -799,10 +806,19 @@ int hfs_inode_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 			return error;
 
 		if (attr->ia_size > inode->i_size) {
-			error = generic_cont_expand_simple(inode, attr->ia_size);
+			error = hfs_iomap_extend_size(inode, attr->ia_size);
 			if (error)
 				return error;
+			truncate_setsize(inode, attr->ia_size);
 		} else {
+			bool did_zero = false;
+
+			error = iomap_truncate_page(inode, attr->ia_size,
+						    &did_zero,
+						    &hfs_write_iomap_ops,
+						    NULL, NULL);
+			if (error)
+				return error;
 			truncate_setsize(inode, attr->ia_size);
 			hfs_file_truncate(inode);
 		}
diff --git a/fs/hfs/iomap.c b/fs/hfs/iomap.c
new file mode 100644
index 000000000000..f5b8c8acc7ff
--- /dev/null
+++ b/fs/hfs/iomap.c
@@ -0,0 +1,265 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/iomap.h>
+#include <linux/pagemap.h>
+#include <linux/math64.h>
+
+#include "hfs_fs.h"
+#include "iomap.h"
+
+enum hfs_iomap_alloc {
+	HFS_IOMAP_NO_ALLOC,	/* look up an existing mapping only */
+	HFS_IOMAP_MAY_ALLOC,	/* allocate blocks as needed */
+};
+
+static int __hfs_iomap_begin(struct inode *inode, loff_t offset,
+			     loff_t length, unsigned int flags,
+			     struct iomap *iomap,
+			     enum hfs_iomap_alloc may_alloc)
+{
+	struct super_block *sb = inode->i_sb;
+	struct hfs_sb_info *sbi = HFS_SB(sb);
+	struct hfs_inode_info *hip = HFS_I(inode);
+	u16 dblock, max_blocks;
+	u32 ablock_offset;
+	u64 ablock;
+	loff_t ablock_bytes;
+	loff_t block_start;
+	bool is_new;
+	int err;
+
+	if (!may_alloc) {
+		/* Completely beyond EOF. Treat as hole */
+		if (i_size_read(inode) <= offset) {
+			iomap->type = IOMAP_HOLE;
+			iomap->addr = IOMAP_NULL_ADDR;
+			iomap->offset = offset;
+			iomap->length = length;
+			return 0;
+		}
+
+		/* Clamp length if the requested range goes beyond i_size */
+		if (offset + length > i_size_read(inode)) {
+			loff_t i_size = i_size_read(inode);
+			unsigned int blocksize = i_blocksize(inode);
+
+			length = round_up(i_size, blocksize) - offset;
+		}
+	}
+
+	/*
+	 * The HFS allocation block size is a multiple of 512 bytes,
+	 * but not necessarily a power of two.
+	 */
+	ablock = div_u64_rem(offset, sbi->alloc_blksz, &ablock_offset);
+
+	/*
+	 * The allocation block numbers are 16-bit. s_maxbytes keeps
+	 * any valid offset below that limit.
+	 */
+	if (ablock > U16_MAX)
+		return -EFBIG;
+
+	err = hfs_map_extent(inode, ablock, may_alloc, &dblock,
+			     &max_blocks, NULL);
+	if (err)
+		return err;
+
+	ablock_bytes = (loff_t)max_blocks * sbi->alloc_blksz;
+
+	length = min_t(loff_t, length, ablock_bytes - ablock_offset);
+	block_start = round_down(offset, i_blocksize(inode));
+	is_new = may_alloc && block_start >= hip->phys_size;
+
+	/*
+	 * End a mapping of already initialized blocks at the first block
+	 * boundary at or above phys_size, so that the blocks past it start
+	 * a new mapping flagged IOMAP_F_NEW. The block holding an unaligned
+	 * phys_size (e.g. after the inode is read from disk or truncated)
+	 * stays in this mapping: ending it at phys_size itself would give
+	 * a length that is not a multiple of the logical block size, which
+	 * iomap direct I/O rejects with -EINVAL.
+	 */
+	if (may_alloc && !is_new)
+		length = min_t(loff_t, length,
+			       round_up(hip->phys_size, i_blocksize(inode)) -
+			       offset);
+
+	iomap->bdev = sb->s_bdev;
+	iomap->offset = offset;
+	iomap->length = length;
+	iomap->addr = hfs_ablock_to_phys_bytes(sb, dblock) + ablock_offset;
+	iomap->type = IOMAP_MAPPED;
+	iomap->flags = IOMAP_F_MERGED;
+
+	if (is_new)
+		iomap->flags |= IOMAP_F_NEW;
+
+	return 0;
+}
+
+static int hfs_iomap_begin(struct inode *inode, loff_t offset,
+			   loff_t length, unsigned int flags,
+			   struct iomap *iomap, struct iomap *srcmap)
+{
+	return __hfs_iomap_begin(inode, offset, length, flags, iomap,
+				 HFS_IOMAP_NO_ALLOC);
+}
+
+static int hfs_write_iomap_begin(struct inode *inode, loff_t offset,
+				 loff_t length, unsigned int flags,
+				 struct iomap *iomap, struct iomap *srcmap)
+{
+	return __hfs_iomap_begin(inode, offset, length, flags, iomap,
+				 HFS_IOMAP_MAY_ALLOC);
+}
+
+static DEFINE_IOMAP_ITER_NEXT(hfs_iomap_next, hfs_iomap_begin);
+
+const struct iomap_ops hfs_iomap_ops = {
+	.iomap_next = hfs_iomap_next,
+};
+
+/*
+ * Advance the allocated-and-zeroed high-water mark (hip->phys_size)
+ * to cover the newly written range.
+ *
+ * phys_size stays byte-granular when the written block was not newly
+ * allocated, because the rest of that block was never zeroed on disk.
+ * The block accounting is kept as hfs_inode_read_fork() and
+ * hfs_file_truncate() set it up: fs_blocks is phys_size rounded up
+ * to whole blocks, and the inode's byte count changes in whole blocks.
+ */
+static int hfs_write_iomap_end(struct inode *inode, loff_t pos,
+			       loff_t length, ssize_t written,
+			       unsigned int flags, struct iomap *iomap)
+{
+	struct hfs_inode_info *hip = HFS_I(inode);
+	struct super_block *sb = inode->i_sb;
+	sector_t fs_blocks;
+	loff_t end;
+
+	if (!written)
+		return 0;
+
+	end = pos + written;
+
+	if (iomap->flags & IOMAP_F_NEW)
+		end = round_up(end, sb->s_blocksize);
+
+	if (hip->phys_size >= end)
+		return written;
+
+	fs_blocks = DIV_ROUND_UP_ULL(end, sb->s_blocksize);
+	if (fs_blocks > hip->fs_blocks) {
+		inode_add_bytes(inode, (loff_t)(fs_blocks - hip->fs_blocks) <<
+				       sb->s_blocksize_bits);
+		hip->fs_blocks = fs_blocks;
+	}
+	hip->phys_size = end;
+	mark_inode_dirty(inode);
+
+	return written;
+}
+
+static DEFINE_IOMAP_ITER_NEXT_END(hfs_write_iomap_next,
+				  hfs_write_iomap_begin,
+				  hfs_write_iomap_end);
+
+const struct iomap_ops hfs_write_iomap_ops = {
+	.iomap_next	= hfs_write_iomap_next,
+};
+
+/*
+ * Zero the byte range [from, to) of a file that is being extended, where
+ * 'from' is the old end-of-file and 'to' the new one. Used by the extending
+ * write path, hfs_inode_setattr() (truncate up) and hfs_file_truncate().
+ */
+int hfs_iomap_cont_expand(struct inode *inode, loff_t from, loff_t to)
+{
+	if (to <= from)
+		return 0;
+
+	return iomap_zero_range(inode, from, to - from, NULL,
+				&hfs_write_iomap_ops, NULL, NULL);
+}
+
+/*
+ * Undo a failed or short extending operation: set i_size to @size, drop
+ * the page cache beyond it and release the blocks allocated past it
+ * (including any clump preallocation made by hfs_extend_file()).
+ *
+ * Must be called with the inode lock held exclusively.
+ */
+void hfs_iomap_size_rollback(struct inode *inode, loff_t size)
+{
+	inode_dio_wait(inode);
+
+	i_size_write(inode, size);
+	truncate_pagecache(inode, size);
+
+	/*
+	 * hfs_file_truncate() would try to zero-fill again if
+	 * phys_size were below i_size, which is not what we want here.
+	 */
+	if (HFS_I(inode)->phys_size >= size)
+		hfs_file_truncate(inode);
+}
+
+/*
+ * Grow i_size to @new_size and zero-fill the gap from the old end-of-file,
+ * since HFS cannot represent holes. If zeroing fails part way (typically
+ * with -ENOSPC), roll back to the old i_size and release the blocks that
+ * were allocated for the partially zeroed range.
+ *
+ * Must be called with the inode lock held exclusively.
+ */
+int hfs_iomap_extend_size(struct inode *inode, loff_t new_size)
+{
+	loff_t old_size = i_size_read(inode);
+	int err;
+
+	i_size_write(inode, new_size);
+
+	err = hfs_iomap_cont_expand(inode, old_size, new_size);
+	if (err)
+		hfs_iomap_size_rollback(inode, old_size);
+
+	return err;
+}
+
+/*
+ * Called for each folio during writeback. If the folio falls outside
+ * the current iomap, remaps by calling __hfs_iomap_begin() again.
+ */
+static ssize_t hfs_writeback_range(struct iomap_writepage_ctx *wpc,
+				   struct folio *folio, u64 offset,
+				   unsigned int len, u64 end_pos)
+{
+	int err;
+
+	if (offset < wpc->iomap.offset ||
+	    offset >= wpc->iomap.offset + wpc->iomap.length) {
+		err = __hfs_iomap_begin(wpc->inode, offset, len, 0,
+					&wpc->iomap, HFS_IOMAP_NO_ALLOC);
+		if (err)
+			return err;
+	}
+
+	return iomap_add_to_ioend(wpc, folio, offset, end_pos, len);
+}
+
+const struct iomap_writeback_ops hfs_writeback_ops = {
+	.writeback_range	= hfs_writeback_range,
+	.writeback_submit	= iomap_ioend_writeback_submit,
+};
+
+const struct iomap_dio_ops hfs_write_dio_ops = {
+	.end_io		= iomap_dio_end_io,
+};
+
+int hfs_iomap_swap_activate(struct swap_info_struct *sis,
+			    struct file *file, sector_t *span)
+{
+	return iomap_swapfile_activate(sis, file, span, &hfs_iomap_ops);
+}
diff --git a/fs/hfs/iomap.h b/fs/hfs/iomap.h
new file mode 100644
index 000000000000..723f00c6d814
--- /dev/null
+++ b/fs/hfs/iomap.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+
+#ifndef _LINUX_HFS_IOMAP_H
+#define _LINUX_HFS_IOMAP_H
+
+extern const struct iomap_ops hfs_iomap_ops;
+extern const struct iomap_ops hfs_write_iomap_ops;
+extern const struct iomap_writeback_ops hfs_writeback_ops;
+extern const struct iomap_dio_ops hfs_write_dio_ops;
+
+int hfs_iomap_cont_expand(struct inode *inode, loff_t from, loff_t to);
+void hfs_iomap_size_rollback(struct inode *inode, loff_t size);
+int hfs_iomap_extend_size(struct inode *inode, loff_t new_size);
+int hfs_iomap_swap_activate(struct swap_info_struct *sis,
+			    struct file *file, sector_t *span);
+
+#endif /* _LINUX_HFS_IOMAP_H */
-- 
2.53.0

