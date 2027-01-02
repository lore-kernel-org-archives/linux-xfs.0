Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867716;
	b=cqSsZCP0XV7j9b9jOON/Z2MxbF4pSRb/XUA1+Pf24hn9OBbQdEYFqSAX2GYbT0OkYbo0
	 4VvkAXoyurf9QnzqUNflh8WtTR13XLFSbQH9bWXwhpB8iLtSDYm4d05BgK3E0gx+uog89
	 +NHSgyZKGA660Zewa1vFDLqWQYH+g6T4HiSFjGAvpwcB6i10i372dCrLl3IU7Z8nX12w/
	 Nwf2BagHSh/YmP00eV3BHSB491HE89ahztUHXSfCh4GfL8O6hADVw3s87/zr5lrquppjV
	 beyssfYsM2W3bM7RmZIyAvhb7z52APFyz+rnd9volgLXWhRyhFm2yTRDTSsP0s3qnEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7SD3OcPMN64YLDAhaCmUEDuDINWM0M+r2BKJ+tfQI50=;
	b=eaVPRIaF76xSr6Mwubo3xXKOttcLc77AUyltTnfKOrtX43XdYXjDHHqTxEjJ+HjO+iAQ
	 HUcTxCiOXvXS+48hUChrkXBUMUSZnk/QrFk39TfKwlE5grDT/V6sYsYDq/yXBoLXTHWD3
	 2al7yV4QGbcN4T980bZJvy4axkHZMNvCZF0DQjd4FVf9yseoMR6pWqTLja69C8qOrPfmO
	 kApCZZ+C1S5/TsoKg8DFBtTUo5Ul3CTvbDXtYzm99o2tLoB1V25KyzzmuwxLy+2ubEzMp
	 Xn6q40X0U0GLAnJkAx4AyXg87rU0efeT3xqX46GiVXuyJTg9lG8bue9oQb36qSo3e9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUjnCZPv;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3682D606A68C
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 05:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3682D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUjnCZPv
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56081eabd66so115649471cf.2
        for <linux-xfs@vger.kernel.org>; Fri, 01 Jan 2027 21:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798867714; x=1799472514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7SD3OcPMN64YLDAhaCmUEDuDINWM0M+r2BKJ+tfQI50=;
        b=aUjnCZPv5gcoWieJPEyak4D+ziYQQWPezsL/R0RgJyEKgy27ZtE42cg+wMfqCFObdI
         QNihuh7FHKJR8iIopcirb1v2+N5JkTSYtsbG6jQ+XuvDtkcqlXz6IRAS9NX8d85cknfI
         av7D9pjeYV8B3KS6a+rQcTFT/U3j9Nz/68QXDkRz3fn02L4HX9keI9ucuYZdArcgB0eo
         zVTuQslc7QGGArDNcJiHIi2C+Tjq8lHmUwzihFXxJ90K8XJmakyZashGcevGSR4jgSGb
         oejLGV8wDWqZR8bb1+SjGUKW5LWarvCzcug9YRII54Odbw9T/gSAMMKgMA+Sxt5lqilB
         Rk1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798867714; x=1799472514;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SD3OcPMN64YLDAhaCmUEDuDINWM0M+r2BKJ+tfQI50=;
        b=KonooUrCU1Ju8hhrPh+EwI8dL7N71otepUM4MqVlB3Z8pSF0R0TEr42Vqd/xC/v1JZ
         cfWuZvnAqc2idSUV9ngKJljjqXgVeRFWIlg2bi2FRtidAU7v7lyMOlW6H7Rr0bZ3TQBx
         nyVda2DhHKl8DzzmzdmY/CZ0Hd/es+OH2MgjhaMnqRIuv1YSWLKI9gesr+V1iq3dtjB9
         glGtp7EmCbklH2Qjj9qQePVam75+WaY6OI/eo8t/GMPWuLQ3nNmfPnS2Umiz/M/2ZdpP
         a7S3OFQAP9kNMXcjskLVArU69RKYG4WpDClwIn5GCk9TTk8S+eT5tV7v9o2dTA+vM0ry
         vOeg==
X-Gm-Message-State: AB4q+uHJZEdb5Oz2ZypiQmZE2CU6zAZPJRQU5Vcazlds+JNIY1jY6vkA
	m/Cue0lJlcpDmzg6tn5pUYVkAscsv7z21kJtN9iP6Gy2CWwgsOKeD0/I
X-Gm-Gg: AZFdTZdIEZD6EeYnG0PYpestLdfBNygx0qlrgyIT05RJDLBvnWxX9PZB021+AP+NNVY
	Brfs9Db84BdVDDd4mN+ZvN33105DZIOJZFdYc04//KsIceKmLgik1IwFfQ5CKTGE/NCgb1+sl4V
	uizoaZdEURmdnlOmy+XtcbCmfnIyhDEcgqgnq+K2GV7S6/UAQNaeb+00Mm9hmgy3Pe9UJO74DWA
	dHBJww+/IcuZAUVig59aJ8Thf8z+Ogoq5L5nu9gr9CQIjtW+Bw4LQQHd2GjZBghn+tOXQxQ4yl/
	j2cT+Coi5orOJO8ffIVj1SWdPeiTGRNrDFnf7BhKA9fHZBQAngEZiOswr4aCeB5no+fGqPSLZm8
	BzQMEypBZswhrX7f6Nh6vCl94/yeF8psVjf+CLQI00BCn9f0nhXNRxAMrM3ofudJmOXX2ZR1BhF
	EtiiFgUWF34+JjBTi35ZY27lkb9lxhuLRKphxBX0ZWvdk8OeSkPK2J58d/AYF17UciO9/fkz/W5
	Bhfq+J8S9q4/ElneDyFCLDigZsbMX4XopKORdVuhEMBKWsUPNIIZEDk4R2BA9eGgZgYyVW/zZNg
	jlTE1m4KoOOkNOB9CNSLbL387tkbWxd8zhvTwBdo6vhTV8bN9dLlw7nxwBJN4zc+qAYlSUS+ySU
	+Dx4I8xRrQnfrhe/Y4sp+q+sq+rfJi4+Tg5eHIYq3aAWMKEkgj0IU3KTSBepylaSZYoTXI8Yc8J
	DwbdTu0J12Sg==
X-Received: by 2002:a05:622b:289:20b0:560:2144:8d69 with SMTP id d75a77b69052e-5608f3bce34mr490759661cf.8.1798867714115;
        Fri, 01 Jan 2027 21:28:34 -0800 (PST)
Received: from desktop.myastound.com (216-164-35-7.s7685.c3-0.snb-ubr1.chi-snb.il.cable.rcncustomer.com. [216.164.35.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56092fcebf6sm251424851cf.11.2027.01.01.21.28.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 21:28:33 -0800 (PST)
From: Eddie Susalla <ejsusalla@gmail.com>
To: cem@kernel.org,
	brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 3/3] xfs: keep direct I/O mappings alive until data I/O completes
Date: Sat,  2 Jan 2027 00:27:39 -0500
Message-ID: <20270102052739.343755-4-ejsusalla@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102052739.343755-1-ejsusalla@gmail.com>
References: <20270102052739.343755-1-ejsusalla@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoW completion can replace a data fork mapping while another direct I/O
still uses it. ILOCK protects the lookup but does not keep the mapped
blocks allocated through submission and completion. If those blocks are
freed and reused, the I/O can read or overwrite data belonging to
another file.

Count mapping users from before the first lookup until the last data
bio and submission reference are released. Close admission and drain
that count before normal or atomic CoW remapping, and before cancelling
written CoW extents. Take the admission lock before any transaction
reservation or ILOCK acquisition. The count is dropped before direct I/O
metadata completion, so CoW completion does not wait for itself.

Use NOFS allocation scopes, separate bio reserves for bounced reads, and
release write integrity buffers before metadata completion. This avoids
reclaim and mempool dependencies on the blocked writeback.

Do this on all reflink-enabled mounts, because atomic writes use the CoW
fork for files that have never been reflinked, too. Bypass the simple
direct read path on those mounts, because it does not provide the
mapping methods. NOWAIT requests return -EAGAIN if admission is closed.

AI tools assisted with the discovery, code, and testing.

Fixes: 43caeb187deb ("xfs: move mappings from cow fork to data fork after copy-write")
Cc: stable@kernel.org
Signed-off-by: Eddie Susalla <ejsusalla@gmail.com>
---
 fs/xfs/xfs_file.c    | 75 +++++++++++++++++++++++++++++++++++++++++---
 fs/xfs/xfs_inode.h   | 62 ++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_ioend.c   |  8 +++++
 fs/xfs/xfs_reflink.c | 28 ++++++++++++++++-
 fs/xfs/xfs_super.c   |  2 ++
 5 files changed, 169 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84552bc07979cd2ed315c303ff47fe6a9..f890784a5ba11c5922880711fe7210f3c8c15b9e 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -188,6 +188,48 @@ static const struct iomap_dio_ops xfs_dio_read_bounce_ops = {
 	.submit_flags	= IOMAP_SUBMIT_F_IOEND,
 };
 
+/*
+ * CoW remapping frees the blocks that it replaces.  On file systems that
+ * support it, keep that from happening to the blocks that direct I/O has looked
+ * up until the data transfer is done.
+ */
+static int
+xfs_dio_begin_mapping(
+	struct kiocb		*iocb)
+{
+	return xfs_dio_mapping_begin(XFS_I(file_inode(iocb->ki_filp)),
+			iocb->ki_flags & IOCB_NOWAIT);
+}
+
+static void
+xfs_dio_end_mapping(
+	struct kiocb		*iocb)
+{
+	xfs_dio_mapping_end(XFS_I(file_inode(iocb->ki_filp)));
+}
+
+static struct block_device *
+xfs_dio_data_bdev(
+	struct inode		*inode)
+{
+	return xfs_inode_buftarg(XFS_I(inode))->bt_bdev;
+}
+
+static const struct iomap_dio_ops xfs_dio_reflink_read_ops = {
+	.begin_mapping	= xfs_dio_begin_mapping,
+	.end_mapping	= xfs_dio_end_mapping,
+	.data_bdev	= xfs_dio_data_bdev,
+};
+
+static const struct iomap_dio_ops xfs_dio_reflink_read_bounce_ops = {
+	.begin_mapping	= xfs_dio_begin_mapping,
+	.end_mapping	= xfs_dio_end_mapping,
+	.data_bdev	= xfs_dio_data_bdev,
+	.submit_io	= xfs_dio_read_bounce_submit_io,
+	.bio_set	= &iomap_dio_ioend_bioset,
+	.submit_flags	= IOMAP_SUBMIT_F_IOEND,
+};
+
 static int
 xfs_read_simple_begin(
 	struct kiocb		*iocb,
@@ -239,6 +281,7 @@ xfs_file_dio_read(
 	struct iov_iter		*to)
 {
 	struct xfs_inode	*ip = XFS_I(file_inode(iocb->ki_filp));
+	bool			reflink = xfs_has_reflink(ip->i_mount);
 	ssize_t			ret;
 
 	trace_xfs_file_direct_read(iocb, to);
@@ -253,7 +296,13 @@ xfs_file_dio_read(
 		return ret;
 	if (mapping_stable_writes(iocb->ki_filp->f_mapping)) {
 		ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next,
-				&xfs_dio_read_bounce_ops, 0, NULL, 0);
+				reflink ? &xfs_dio_reflink_read_bounce_ops :
+					  &xfs_dio_read_bounce_ops,
+				0, NULL, 0);
+	} else if (reflink) {
+		/* The simple path can't protect the mapping against CoW. */
+		ret = iomap_dio_rw(iocb, to, xfs_read_iomap_next,
+				&xfs_dio_reflink_read_ops, 0, NULL, 0);
 	} else {
 		ret = iomap_dio_read_simple(iocb, to, xfs_read_simple_begin);
 		if (ret == -ENOTBLK)
@@ -702,6 +751,22 @@ static const struct iomap_dio_ops xfs_dio_write_ops = {
 	.end_io		= xfs_dio_write_end_io,
 };
 
+static const struct iomap_dio_ops xfs_dio_reflink_write_ops = {
+	.begin_mapping	= xfs_dio_begin_mapping,
+	.end_mapping	= xfs_dio_end_mapping,
+	.data_bdev	= xfs_dio_data_bdev,
+	.end_io		= xfs_dio_write_end_io,
+};
+
+static inline const struct iomap_dio_ops *
+xfs_dio_get_write_ops(
+	struct xfs_inode	*ip)
+{
+	if (xfs_has_reflink(ip->i_mount))
+		return &xfs_dio_reflink_write_ops;
+	return &xfs_dio_write_ops;
+}
+
 static void
 xfs_dio_zoned_submit_io(
 	const struct iomap_iter	*iter,
@@ -866,8 +931,8 @@ retry:
 	trace_xfs_file_direct_write(iocb, from);
 	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
 		dio_flags |= IOMAP_DIO_BOUNCE;
-	ret = iomap_dio_rw(iocb, from, next, &xfs_dio_write_ops, dio_flags,
-			NULL, 0);
+	ret = iomap_dio_rw(iocb, from, next, xfs_dio_get_write_ops(ip),
+			dio_flags, NULL, 0);
 
 	/*
 	 * The retry mechanism is based on the iomap_iter_next_fn callback
@@ -964,7 +1029,7 @@ retry_exclusive:
 
 	trace_xfs_file_direct_write(iocb, from);
 	ret = iomap_dio_rw(iocb, from, xfs_direct_write_iomap_next,
-			   &xfs_dio_write_ops, flags, NULL, 0);
+			   xfs_dio_get_write_ops(ip), flags, NULL, 0);
 
 	/*
 	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
@@ -1020,7 +1085,7 @@ xfs_file_dio_write(
 		else
 			ret = xfs_file_dio_write_aligned(ip, iocb, from,
 					&xfs_direct_write_iomap_next,
-					&xfs_dio_write_ops, NULL);
+					xfs_dio_get_write_ops(ip), NULL);
 		if (ret != -EAGAIN || (iocb->ki_flags & IOCB_NOWAIT))
 			return ret;
 	}
diff --git a/fs/xfs/xfs_inode.h b/fs/xfs/xfs_inode.h
index b16eee99b567b9e47cfc73d2ee3f949b877067b6..63f7981effa823ad5fbc6592de3586ac9ec77adc 100644
--- a/fs/xfs/xfs_inode.h
+++ b/fs/xfs/xfs_inode.h
@@ -6,6 +6,8 @@
 #ifndef	__XFS_INODE_H__
 #define	__XFS_INODE_H__
 
+#include <linux/wait_bit.h>
+
 #include "xfs_inode_buf.h"
 #include "xfs_inode_fork.h"
 #include "xfs_inode_util.h"
@@ -41,6 +43,8 @@ typedef struct xfs_inode {
 	struct xfs_inode_log_item *i_itemp;	/* logging information */
 	struct rw_semaphore	i_lock;		/* inode lock */
 	atomic_t		i_pincount;	/* inode pin count */
+	struct rw_semaphore	i_dio_mapping_lock;
+	atomic_t		i_dio_mapping_count;
 	struct llist_node	i_gclist;	/* deferred inactivation list */
 
 	/*
@@ -100,6 +104,64 @@ typedef struct xfs_inode {
 	struct list_head	i_ioend_list;
 } xfs_inode_t;
 
+/*
+ * Admit DIO before its first mapping lookup, after page-cache writeback and
+ * invalidation.  The count protects mappings until all data I/O has finished.
+ * Unlike i_dio_count, it excludes the subsequent metadata completion work.
+ * The admission lock is not held across I/O or transferred between tasks.
+ *
+ * A task that holds a mapping reference must not fault on user memory.  Page
+ * faults, mmap_lock, and the locks of page cache folios can all depend on CoW
+ * writeback that is itself waiting for this reference.  iomap pins the user
+ * pages before it calls ->begin_mapping for that reason.
+ */
+static inline int
+xfs_dio_mapping_begin(
+	struct xfs_inode	*ip,
+	bool			nowait)
+{
+	if (nowait) {
+		if (!down_read_trylock(&ip->i_dio_mapping_lock))
+			return -EAGAIN;
+	} else {
+		down_read(&ip->i_dio_mapping_lock);
+	}
+	atomic_inc(&ip->i_dio_mapping_count);
+	up_read(&ip->i_dio_mapping_lock);
+	return 0;
+}
+
+/* Called at the last data/submission reference, before metadata completion. */
+static inline void
+xfs_dio_mapping_end(
+	struct xfs_inode	*ip)
+{
+	if (atomic_dec_and_test(&ip->i_dio_mapping_count))
+		wake_up_var(&ip->i_dio_mapping_count);
+}
+
+/*
+ * Exclude new mappings and drain existing users before retiring disk blocks.
+ * Take this lock before reserving a transaction or taking ILOCK.  An admitted
+ * DIO may need both resources to finish submission and drop its reference.
+ * DIO must drop its mapping reference before entering CoW completion itself.
+ */
+static inline void
+xfs_dio_mapping_drain(
+	struct xfs_inode	*ip)
+{
+	down_write(&ip->i_dio_mapping_lock);
+	wait_var_event(&ip->i_dio_mapping_count,
+		!atomic_read_acquire(&ip->i_dio_mapping_count));
+}
+
+static inline void
+xfs_dio_mapping_resume(
+	struct xfs_inode	*ip)
+{
+	up_write(&ip->i_dio_mapping_lock);
+}
+
 static inline bool xfs_inode_on_unlinked_list(const struct xfs_inode *ip)
 {
 	return ip->i_prev_unlinked != 0;
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 900e9593e32deb4cdeb9fd19237b4fea75334075..53e8d5283c27ebe61185060f4e9b2e2cb2a424f4 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -311,6 +311,14 @@ xfs_end_bio(
 		xfs_mark_rtg_boundary(ioend);
 	}
 
+	/*
+	 * Write integrity data is no longer needed after device completion.
+	 * Return its mempool reserves before metadata completion can wait for
+	 * direct I/O, which may need those reserves to finish submission.
+	 */
+	if (bio_integrity(bio))
+		fs_bio_integrity_free(bio);
+
 	spin_lock_irqsave(&ip->i_ioend_lock, flags);
 	if (list_empty(&ip->i_ioend_list))
 		WARN_ON_ONCE(!queue_work(mp->m_unwritten_workqueue,
diff --git a/fs/xfs/xfs_reflink.c b/fs/xfs/xfs_reflink.c
index 466415a2fec1cda9af738711b0257cb47aa1cbd6..c2239f4169a2a231bde41f76808697c45f3f29fd 100644
--- a/fs/xfs/xfs_reflink.c
+++ b/fs/xfs/xfs_reflink.c
@@ -748,6 +748,7 @@ xfs_reflink_cancel_cow_range(
 	struct xfs_trans	*tp;
 	xfs_fileoff_t		offset_fsb;
 	xfs_fileoff_t		end_fsb;
+	unsigned int		nofs_flag;
 	int			error;
 
 	trace_xfs_reflink_cancel_cow_range(ip, offset, count);
@@ -759,6 +760,11 @@ xfs_reflink_cancel_cow_range(
 	else
 		end_fsb = XFS_B_TO_FSB(ip->i_mount, offset + count);
 
+	/* Written CoW extents can still be mapped by another direct I/O. */
+	nofs_flag = memalloc_nofs_save();
+	if (cancel_real)
+		xfs_dio_mapping_drain(ip);
+
 	/* Start a rolling transaction to remove the mappings */
 	error = xfs_trans_alloc(ip->i_mount, &M_RES(ip->i_mount)->tr_write,
 			0, 0, 0, &tp);
@@ -777,12 +783,18 @@ xfs_reflink_cancel_cow_range(
 	error = xfs_trans_commit(tp);
 
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	if (cancel_real)
+		xfs_dio_mapping_resume(ip);
+	memalloc_nofs_restore(nofs_flag);
 	return error;
 
 out_cancel:
 	xfs_trans_cancel(tp);
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
 out:
+	if (cancel_real)
+		xfs_dio_mapping_resume(ip);
+	memalloc_nofs_restore(nofs_flag);
 	trace_xfs_reflink_cancel_cow_range_error(ip, error, _RET_IP_);
 	return error;
 }
@@ -978,6 +990,7 @@ xfs_reflink_end_cow(
 {
 	xfs_fileoff_t			offset_fsb;
 	xfs_fileoff_t			end_fsb;
+	unsigned int			nofs_flag;
 	int				error = 0;
 
 	trace_xfs_reflink_end_cow(ip, offset, count);
@@ -1017,8 +1030,13 @@ xfs_reflink_end_cow(
 	 * have never supported this 100%.  If either disk write succeeds the
 	 * blocks will be remapped.
 	 */
+	/* Keep old mappings alive until every admitted DIO has finished. */
+	nofs_flag = memalloc_nofs_save();
+	xfs_dio_mapping_drain(ip);
 	while (end_fsb > offset_fsb && !error)
 		error = xfs_reflink_end_cow_extent(ip, &offset_fsb, end_fsb);
+	xfs_dio_mapping_resume(ip);
+	memalloc_nofs_restore(nofs_flag);
 
 	if (error)
 		trace_xfs_reflink_end_cow_error(ip, error, _RET_IP_);
@@ -1043,6 +1061,7 @@ xfs_reflink_end_atomic_cow(
 	struct xfs_mount		*mp = ip->i_mount;
 	struct xfs_trans		*tp;
 	unsigned int			resblks;
+	unsigned int			nofs_flag;
 
 	trace_xfs_reflink_end_cow(ip, offset, count);
 
@@ -1056,10 +1075,12 @@ xfs_reflink_end_atomic_cow(
 	resblks = (end_fsb - offset_fsb) *
 			XFS_NEXTENTADD_SPACE_RES(mp, 1, XFS_DATA_FORK);
 
+	nofs_flag = memalloc_nofs_save();
+	xfs_dio_mapping_drain(ip);
 	error = xfs_trans_alloc(mp, &M_RES(mp)->tr_atomic_ioend, resblks, 0,
 			XFS_TRANS_RESERVE, &tp);
 	if (error)
-		return error;
+		goto out_unlock_mapping;
 
 	xfs_ilock(ip, XFS_ILOCK_EXCL);
 	xfs_trans_ijoin(tp, ip, 0);
@@ -1074,10 +1095,15 @@ xfs_reflink_end_atomic_cow(
 	}
 	error = xfs_trans_commit(tp);
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+	xfs_dio_mapping_resume(ip);
+	memalloc_nofs_restore(nofs_flag);
 	return error;
 out_cancel:
 	xfs_trans_cancel(tp);
 	xfs_iunlock(ip, XFS_ILOCK_EXCL);
+out_unlock_mapping:
+	xfs_dio_mapping_resume(ip);
+	memalloc_nofs_restore(nofs_flag);
 	return error;
 }
 
diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index b35ec70a7b4191f99be816856e62383a7eee53f2..f3487a45363565ecbbed70297dcfc7fcf198e467 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -790,6 +790,8 @@ xfs_fs_inode_init_once(
 	atomic_set(&ip->i_pincount, 0);
 	spin_lock_init(&ip->i_flags_lock);
 	init_rwsem(&ip->i_lock);
+	init_rwsem(&ip->i_dio_mapping_lock);
+	atomic_set(&ip->i_dio_mapping_count, 0);
 }
 
 /*
