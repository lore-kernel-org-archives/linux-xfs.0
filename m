Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360608;
	b=FgZ81lWH+M15ryDRut7yo/pbFLwx1xhEJwYMuGS3y5+q9OPWSaAswCPNkdtWRUB16ecg
	 HXlLS1cxfx5LOuHPH7vvQMgjR1i+gO0opGlb47GZalDAijVvULYo1QZnLozOwY+n4BD/U
	 RmeE15vK18Qk7lcV95V7rpGR4HLv3dO+a2MD7bZ152LwpQPK53y+q5psfa2kNnCeK2Uk6
	 FU9RK+9bTjSBwYPctlNWxkofFcS0wUfx4zJulsuXJylMRD25VF7+nv1xHwrt3bx04m6GR
	 hpZ6Qjd4gElAQXgIxqfQPjhRXKgknzvT65TatBSmHJu00xolmNhG0TwFSn8ULO13xQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360608;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vO53qE/ge9t3rusXOB20Ecj0f4Odpoq/V3zF5Y3VLjQ=;
	b=Q1RO6Y5dX95nQJjm5L99C7ebSkJFpsjPWddvc0VEDuJYRvbMtr4WOeq9XkUtVcyQeNNW
	 grZKC9oL60+O7+oCTGP0rQGPZaBuMxJiQ3kGVdIaYnwVsMN9TAYCcYmXbGoOiTzMmzetT
	 boslgSFKLw0Zbo9sXvDu/iV7G/7lZrKSWIoh24jOXuTw7Jh9Powv7ADcwPT+vJrKLQDkT
	 7YljrXBns3oPaoNhJdOuuuP1ZfDnP7iiOeaKB1gBGtQvQf/q6kRXR2VL+F68M6udp4tCp
	 IoxQjWZa413jXp5vij6UuSBncRO5ZRQV3hgvNWGaVD36qudv5VnAozJ3EMNsH1dTFnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=p7H7vSLf;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=baSlbdv+;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B2E606A322
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 05:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B2E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=p7H7vSLf;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=baSlbdv+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360605;
	bh=u6X/9EWT/2yZNeHP7l1bJRuOPUy4we7TU8psd9Nzees=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=p7H7vSLfynnse38JPUhOtd88HNUam5/wwXJYcIECktcYXXgTPBjpyvhBDSOQBqqyu
	 O4qkfAN+wTdyQB84x4DlalmFVCWS+cgy2TxgnjjkB6AX9GTdnID+NA1nggxRxs6a2r
	 6DCrgdhta53Wd6wxoSEewfFJptqtCHWyfWSwPtjMobN59ef8/ljFvoXTKzG5BAZQXy
	 iXFpbBVZkVzbcqCzLCEvrod4TYVtyH7YVilu+W2Ct3eKAcUd9S6hZKvVQ5yi7WJMp9
	 GmCp3Y64VstjBQi4lh28I6lNq07cHmryz4YUUItkQ23mc+JpZqcWaoT5FBaI9wEbgo
	 rhlPqA4HXxBHQ==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id FwQGALP3SsmiGgNAxT6VcA
  for <linux-xfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:03:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360605; bh=u6X/9EWT/2yZNeHP7l1bJRuOPUy4we7TU8psd9Nzees=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=baSlbdv+PDPAaIv5hiPLwUwKDC5fUuHhwi2FJat/TCuMz1HqHA1nwOzRbYP2IAQ7r
	 t0q+sHXjdo5USSajYSBvnVZpuaMrFqg2j9EoCsuR0wtE1xSjjkRy44krKOfNzyMQ8s
	 5lTeAdEiiHe1vcjL7NACtGvq8KsBFrm1pYZA7+GgFTtWdRaCbELlzSit/yQ67V4PK9
	 0Sw1sG9LpGnBtU67DjV9fJy4HA+a8oPxYEbuTpctLcFN+YNMQyyfSp85O7zca7NPSf
	 jgG2BQ5moR2R6p8+Xg8afuy3++2BIEFBhBqQchkQTkyMolGhar4g+KZiQz4y1zVNoa
	 0k98b2S13LuRA==
X-Session-ID: w9winirQTAWbcst6Ga3WOw
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YZYZKqMlFqJZ+Hm9KAU/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id w9winirQTAWbcst6Ga3WOw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:03:25 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	Dave Chinner <dgc@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Zorro Lang <zlang@kernel.org>
Subject: [PATCH] xfs: test recovery of exchange intents with invalid file sizes
Date: Fri,  4 Dec 2026 14:03:24 +0900
Message-ID: <179633491940.263008.310254239025794976@skku.edu>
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

Create a durable exchange intent by injecting a bmap_finish_one failure,
rewrite the intended file sizes to zero, and update the log record checksum
before recovery.  An unfixed kernel accepts the item and later warns when
the recovered file is extended, while the fix rejects the invalid intent
during recovery.

Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Kernel patch:
https://lore.kernel.org/all/179611520882.292090.10012268204235409105@skku.edu/

This test was written with an LLM-guided test generator's reproducer as its base.

 .gitignore            |   1 +
 src/Makefile          |   2 +-
 src/xfs-xmi-corrupt.c | 252 ++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/611         |  65 +++++++++++
 tests/xfs/611.out     |   7 ++
 5 files changed, 326 insertions(+), 1 deletion(-)
 create mode 100644 src/xfs-xmi-corrupt.c
 create mode 100755 tests/xfs/611
 create mode 100644 tests/xfs/611.out

diff --git a/.gitignore b/.gitignore
index cdcfa06e..3c9f255a 100644
--- a/.gitignore
+++ b/.gitignore
@@ -188,6 +188,7 @@ tags
 /src/writev_on_pagefault
 /src/xfs-exchange-to-eof
 /src/xfs-exchange-dirty-to-eof
+/src/xfs-xmi-corrupt
 /src/xfsctl
 /src/xfsfind
 /src/aio-dio-regress/aio-dio-append-write-fallocate-race
diff --git a/src/Makefile b/src/Makefile
index a1fc38d8..e8813a42 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -38,7 +38,7 @@ LINUX_TARGETS = dirstress fill fill2 getpagesize holes lstat64 \
 	detached_mounts_propagation ext4_resize t_readdir_3 splice2pipe \
 	uuid_ioctl t_snapshot_deleted_subvolume fiemap-fault min_dio_alignment \
 	rw_hint btrfs_ioctl refluxfs xfs-exchange-to-eof \
-	xfs-exchange-to-dirty-eof xfs-swapext-reflink
+	xfs-exchange-to-dirty-eof xfs-swapext-reflink xfs-xmi-corrupt
 
 EXTRA_EXECS = dmerror fill2attr fill2fs fill2fs_check scaleread.sh \
 	      btrfs_crc32c_forged_name.py popdir.pl popattr.py \
diff --git a/src/xfs-xmi-corrupt.c b/src/xfs-xmi-corrupt.c
new file mode 100644
index 00000000..60ac39c4
--- /dev/null
+++ b/src/xfs-xmi-corrupt.c
@@ -0,0 +1,252 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (c) 2026 Kyuwon Cho
+
+/* Set the intended file sizes in outstanding XMI log items to zero. */
+
+#include <errno.h>
+#include <fcntl.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#define BBSIZE 512
+#define XFS_LI_XMI 0x1248
+#define XFS_EXCHMAPS_SET_SIZES (1ULL << 1)
+#define XFS_EXCHMAPS_LOGGED_FLAGS 31ULL
+#define XLOG_HEADER_MAGIC 0xfeedbabeU
+#define XLOG_HEADER_CYCLE_SIZE 32768U
+#define XLOG_REC_SIZE 328U
+#define XLOG_REC_EXT_SIZE 260U
+
+static void die(const char *what)
+{
+	fprintf(stderr, "%s: %s\n", what, strerror(errno));
+	exit(EXIT_FAILURE);
+}
+
+static uint16_t get_native16(const unsigned char *p)
+{
+	uint16_t value;
+
+	memcpy(&value, p, sizeof(value));
+	return value;
+}
+
+static uint64_t get_native64(const unsigned char *p)
+{
+	uint64_t value;
+
+	memcpy(&value, p, sizeof(value));
+	return value;
+}
+
+static void put_native64(unsigned char *p, uint64_t value)
+{
+	memcpy(p, &value, sizeof(value));
+}
+
+static uint32_t get_be32(const unsigned char *p)
+{
+	return (uint32_t)p[0] << 24 | (uint32_t)p[1] << 16 |
+	       (uint32_t)p[2] << 8 | p[3];
+}
+
+static uint64_t get_be64(const unsigned char *p)
+{
+	return (uint64_t)get_be32(p) << 32 | get_be32(p + 4);
+}
+
+static void put_le32(unsigned char *p, uint32_t value)
+{
+	unsigned int i;
+
+	for (i = 0; i < sizeof(value); i++) {
+		p[i] = value;
+		value >>= 8;
+	}
+}
+
+/* Reflected CRC32C, with the same initial and final complements as XFS. */
+static uint32_t crc32c(uint32_t crc, const void *buf, size_t len)
+{
+	const unsigned char *p = buf;
+	unsigned int bit;
+
+	while (len--) {
+		crc ^= *p++;
+		for (bit = 0; bit < 8; bit++)
+			crc = (crc >> 1) ^
+			      (0x82f63b78U & (0U - (crc & 1)));
+	}
+	return crc;
+}
+
+static size_t find_log(int fd, uint64_t *logbytes)
+{
+	unsigned char sb[BBSIZE];
+	uint32_t blocksize, agblocks, logblocks;
+	uint64_t fsblock, agno, agbno, dblock;
+	unsigned int agblklog;
+
+	if (pread(fd, sb, sizeof(sb), 0) != sizeof(sb))
+		die("read superblock");
+	if (memcmp(sb, "XFSB", 4)) {
+		errno = EINVAL;
+		die("bad XFS superblock magic");
+	}
+
+	blocksize = get_be32(sb + 4);
+	fsblock = get_be64(sb + 48);
+	agblocks = get_be32(sb + 84);
+	logblocks = get_be32(sb + 96);
+	agblklog = sb[124];
+	if (!blocksize || !agblocks || !logblocks || agblklog >= 63) {
+		errno = EINVAL;
+		die("invalid XFS log geometry");
+	}
+
+	agno = fsblock >> agblklog;
+	agbno = fsblock & ((1ULL << agblklog) - 1);
+	dblock = agno * agblocks + agbno;
+	*logbytes = (uint64_t)logblocks * blocksize;
+	return dblock * blocksize;
+}
+
+/* Find the log record whose payload contains the candidate XMI. */
+static ssize_t find_record(unsigned char *log, size_t logbytes, size_t pos)
+{
+	size_t header = pos & ~(size_t)(BBSIZE - 1);
+	unsigned int scanned = 0;
+
+	for (;;) {
+		uint32_t hlen, hsize, hblks;
+		size_t data;
+
+		if (header + BBSIZE <= logbytes &&
+		    get_be32(log + header) == XLOG_HEADER_MAGIC) {
+			hlen = get_be32(log + header + 12);
+			hsize = get_be32(log + header + 320);
+			hblks = (hsize + XLOG_HEADER_CYCLE_SIZE - 1) /
+				 XLOG_HEADER_CYCLE_SIZE;
+			data = header + (size_t)hblks * BBSIZE;
+			if (hlen && hlen <= hsize && hsize <= 256U * 1024 &&
+			    hblks && data <= pos && pos + 88 <= data + hlen &&
+			    data + hlen <= logbytes)
+				return header;
+		}
+
+		if (header == 0 || ++scanned == 1024)
+			break;
+		header -= BBSIZE;
+	}
+	return -1;
+}
+
+static void update_record_crc(unsigned char *log, size_t logbytes,
+			      size_t header)
+{
+	uint32_t hlen = get_be32(log + header + 12);
+	uint32_t hsize = get_be32(log + header + 320);
+	uint32_t hblks = (hsize + XLOG_HEADER_CYCLE_SIZE - 1) /
+			 XLOG_HEADER_CYCLE_SIZE;
+	uint32_t xheads = (hlen + XLOG_HEADER_CYCLE_SIZE - 1) /
+			  XLOG_HEADER_CYCLE_SIZE - 1;
+	uint32_t crc;
+	unsigned int i;
+	size_t data = header + (size_t)hblks * BBSIZE;
+
+	if (!hblks || xheads >= hblks || data + hlen > logbytes) {
+		errno = EINVAL;
+		die("unsupported wrapped log record");
+	}
+
+	put_le32(log + header + 32, 0);
+	crc = crc32c(~0U, log + header, XLOG_REC_SIZE);
+	for (i = 0; i < xheads; i++)
+		crc = crc32c(crc, log + header + (i + 1) * BBSIZE,
+			     XLOG_REC_EXT_SIZE);
+	crc = crc32c(crc, log + data, hlen);
+	put_le32(log + header + 32, ~crc);
+}
+
+int main(int argc, char **argv)
+{
+	unsigned char *dirty, *log;
+	uint64_t logbytes64;
+	size_t logbytes, logoff, pos, header;
+	int fd, found = 0, records = 0;
+
+	if (argc != 2) {
+		fprintf(stderr, "Usage: %s device\n", argv[0]);
+		return EXIT_FAILURE;
+	}
+
+	fd = open(argv[1], O_RDWR | O_SYNC);
+	if (fd < 0)
+		die(argv[1]);
+	logoff = find_log(fd, &logbytes64);
+	if (logbytes64 > 128U * 1024 * 1024) {
+		errno = EFBIG;
+		die("XFS log is too large");
+	}
+	logbytes = logbytes64;
+	log = malloc(logbytes);
+	dirty = calloc(logbytes / BBSIZE + 1, 1);
+	if (!log || !dirty)
+		die("allocate log buffer");
+	if (pread(fd, log, logbytes, logoff) != (ssize_t)logbytes)
+		die("read XFS log");
+
+	for (pos = 0; pos + 88 <= logbytes; pos++) {
+		uint64_t flags;
+		ssize_t record;
+
+		if (get_native16(log + pos) != XFS_LI_XMI ||
+		    get_native16(log + pos + 2) != 1 ||
+		    !get_native64(log + pos + 40) ||
+		    !get_native64(log + pos + 48) ||
+		    !get_native64(log + pos + 56))
+			continue;
+		if (log[pos + 4] || log[pos + 5] || log[pos + 6] ||
+		    log[pos + 7])
+			continue;
+
+		flags = get_native64(log + pos + 64);
+		if (!(flags & XFS_EXCHMAPS_SET_SIZES) ||
+		    (flags & ~XFS_EXCHMAPS_LOGGED_FLAGS))
+			continue;
+		record = find_record(log, logbytes, pos);
+		if (record < 0)
+			continue;
+
+		put_native64(log + pos + 72, 0);
+		put_native64(log + pos + 80, 0);
+		dirty[record / BBSIZE] = 1;
+		found++;
+		pos += 87;
+	}
+
+	for (header = 0; header + BBSIZE <= logbytes; header += BBSIZE) {
+		if (!dirty[header / BBSIZE])
+			continue;
+		update_record_crc(log, logbytes, header);
+		records++;
+	}
+	if (!found || !records) {
+		errno = ENOENT;
+		die("outstanding XMI log item not found");
+	}
+	if (pwrite(fd, log, logbytes, logoff) != (ssize_t)logbytes)
+		die("write XFS log");
+	if (fsync(fd))
+		die("sync XFS log");
+
+	printf("patched %d XMI copies in %d log records\n", found, records);
+	free(dirty);
+	free(log);
+	if (close(fd))
+		die("close XFS device");
+	return EXIT_SUCCESS;
+}
diff --git a/tests/xfs/611 b/tests/xfs/611
new file mode 100755
index 00000000..df1f1511
--- /dev/null
+++ b/tests/xfs/611
@@ -0,0 +1,65 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Kyuwon Cho
+#
+# FS QA Test 611
+#
+# Regression test for XFS log recovery accepting exchange intents whose
+# intended file sizes are smaller than their corresponding exchange offsets.
+#
+. ./common/preamble
+_begin_fstest auto quick fiexchange log shutdown
+
+# Import common functions.
+. ./common/inject
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: validate intended file sizes in recovered exchange intents"
+
+_require_check_dmesg
+_require_no_logdev
+_require_test_program "punch-alternating"
+_require_test_program "xfs-xmi-corrupt"
+_scratch_xfs_force_no_metadir
+_require_xfs_scratch_atomicswap
+_require_xfs_io_error_injection "bmap_finish_one"
+
+echo "Format and mount"
+_scratch_mkfs_sized $((400 * 1024 * 1024)) 4096 >> $seqres.full 2>&1
+_scratch_mount "-o logbsize=32k"
+
+file1=$SCRATCH_MNT/file1
+file2=$SCRATCH_MNT/file2
+filesize=$((512 * 4096))
+
+echo "Create fragmented files"
+_pwrite_byte 0x61 0 $filesize $file1 >> $seqres.full
+_pwrite_byte 0x62 0 $filesize $file2 >> $seqres.full
+$here/src/punch-alternating -o 1 $file1
+$here/src/punch-alternating $file2
+_scratch_sync
+
+echo "Leave an exchange intent in the log"
+_scratch_inject_error "bmap_finish_one"
+$XFS_IO_PROG -x -c "exchangerange -s 4096 -d 8192 $file1" $file2 \
+	>> $seqres.full 2>&1
+touch $SCRATCH_MNT/still-online 2>/dev/null && \
+	_fail "exchange did not shut down the filesystem"
+_scratch_unmount
+
+echo "Corrupt the intended file sizes"
+$here/src/xfs-xmi-corrupt $SCRATCH_DEV >> $seqres.full
+
+echo "Replay the log"
+if _try_scratch_mount >> $seqres.full 2>&1; then
+	$XFS_IO_PROG -c "truncate $filesize" $file1 >> $seqres.full 2>&1
+	_scratch_unmount
+else
+	echo "Recovery rejected the invalid exchange intent"
+fi
+
+# Leave a clean filesystem for the post-test check.
+_scratch_mkfs >> $seqres.full 2>&1
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/611.out b/tests/xfs/611.out
new file mode 100644
index 00000000..05f25758
--- /dev/null
+++ b/tests/xfs/611.out
@@ -0,0 +1,7 @@
+QA output created by 611
+Format and mount
+Create fragmented files
+Leave an exchange intent in the log
+Corrupt the intended file sizes
+Replay the log
+Recovery rejected the invalid exchange intent
-- 
2.43.0

