Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469702;
	b=s7eXAQAgaVGnF4laaP32dPi9xx2cGnddTwr3BYyg+tw9Mc4YJ8VEB3Vt8G8EikXjZRqV
	 TErYAngYibTKSHYUWcnaU9NDuY2PcX21BQXH7K25h0P5WmcGpt8zKG4tXjU5zjiYwZr4H
	 5cwUBhuMok2C1mvw3dHXqYDSyiXVdsmVux+8n0vmjAosHzynIBMHnGiweWeS6v4fkZ6Tz
	 7ckhnsUHz1F01IFCd2hYzRRmSTzOMmPS+5oLdgbA8kShWSc6MEMahEluuFMIG9ulSvUcI
	 FRoHVKO1HtoCpMvbGgZDf/Jr4BWxtv8czX1rdfnkbaxNxZyaMly/n+QmEYO8N7t5zXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469702;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fpcrKa2fd0PJu4dIFU+NfAPy/9TFGKWYHFn5reNi1O8=;
	b=bf9LvhP7XLN2gZ8Q1turK8Egb3oNEwRuRli3j4qQIVrlphRe9W1Z/xPVIG4Zf0VVGEEi
	 8bY+qZUf98X4aMYQtabdQSlxRMKT7S8I69rO8PlCJUZUtahaAbbqmVIOYo0dYLToxj6U3
	 uIwjkiiVriaJHWa1DKg6IGV8DrtZBri2o6mWPGM8zWwaGS/MOZPsyJRCO4OsY/SZjoHAA
	 ykmHykqW7awYoQmmuPOJr7l2GXd2xuDMYOxz6BmEybJIBkoAlcjD8yYydXIFlz1fEu6cr
	 v7FIxrslmQTyH+JPgRc6Tq6t4gylW/QmeY7s4mVMILMp7CXelBbj09Vhl4PKKut2Lmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9p5lCD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C57606A69D;
	Mon, 28 Dec 2026 14:55:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9p5lCD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5621F00AEA;
	Mon, 28 Dec 2026 14:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469702;
	bh=fpcrKa2fd0PJu4dIFU+NfAPy/9TFGKWYHFn5reNi1O8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=S9p5lCD80Sb492aly7f82JWeNYznAWY/fz+R9t/FaoxTAnHrvLD/MAWmtcqfr9mxh
	 pXZJVu7AT800Bd1EyTBztQYEjZijRN+DXyhe0CiHZXFTrR4zh6MWHSKs0s8lf90ruT
	 Kr9DaNbfyO1jlYoIhC/bINa1LdXQA05WzaQq7kX6Xl2g3IfFaVmFx/NFngRUqS5UUZ
	 uUMgBWKRtVQpaET3t7TR9jBoQj+8dqcDHeGAxyOau5gf39I3pe8ydp0hpd9WMhQmRS
	 o2JC84cmD/1pZyvAR+MFuN+clCO9OZmKekkHpRvodyHG0pwoICuqG+SIR/aUBWj/45
	 utXbKeEaXFjtw==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:41 +0800
Subject: [PATCH v4 05/19] fstests: add _require_fanotify_fid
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-f_fsid-v4-5-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3985; i=asj@kernel.org;
 h=from:subject:message-id; bh=f/d1KAwxsShOKOKF9L4ri3hcJLoEjstr2cDRZfug8Ek=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkwPfj+qLGBza4fT5TUdM5gvBXpMmRc6q0lhq+Xzz
 bt0bn9/1FHKwiDGxSArpsgy96Nx/LueGY1W5yfegJnDygQyhIGLUwAmsrSfkeFg8xLX/X/O+HDu
 cLwZsGNWyLzukDrBrsgN1/4tf/dmS3Uiw//IOxP/Cb48Xmj5tbD8tRnLmwNdP+8tXKqVZWKzxNh
 zZicvAA==
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

fanotify fid support may not be compiled into the kernel or older
kernel (<5.1). Add _require_fanotify_fid to skip tests when fanotify
fid is disabled / unsupported.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc     | 16 ++++++++++++++++
 src/Makefile  |  1 +
 src/feature.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
 3 files changed, 60 insertions(+), 3 deletions(-)

diff --git a/common/rc b/common/rc
index 83a371fd7f48..31c4877fc141 100644
--- a/common/rc
+++ b/common/rc
@@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
 	esac
 }
 
+# this test requires that the kernel supports fanotify FID
+_require_fanotify_fid()
+{
+	$here/src/feature -F
+	case $? in
+	0)
+		;;
+	1)
+		_notrun "fanotify FID not supported"
+		;;
+	*)
+		_fail "unexpected error testing for fanotify FID support"
+		;;
+	esac
+}
+
 _require_fanotify_ioerrors()
 {
 	local x
diff --git a/src/Makefile b/src/Makefile
index a1fc38d88b8a..a6cfafd57878 100644
--- a/src/Makefile
+++ b/src/Makefile
@@ -108,6 +108,7 @@ endif
 
 ifeq ($(HAVE_FANOTIFY_FID),yes)
      LINUX_TARGETS += fs-monitor
+     LCFLAGS += -DHAVE_FANOTIFY_FID
 endif
 
 ifeq ($(HAVE_LIBBTRFSUTIL), true)
diff --git a/src/feature.c b/src/feature.c
index 7df36acf4caf..c3864ea4fbf3 100644
--- a/src/feature.c
+++ b/src/feature.c
@@ -19,6 +19,7 @@
  *
  * Test for machine features
  *   -A  test whether AIO syscalls are available
+ *   -F  test whether fanotify FID syscalls are available
  *   -r  test whether mount_setattr syscall is supported
  *   -R  test whether IO_URING syscalls are available
  *   -o  report a number of online cpus
@@ -46,6 +47,10 @@
 #include <liburing.h>
 #endif
 
+#ifdef HAVE_FANOTIFY_FID
+#include <sys/fanotify.h>
+#endif
+
 #include "vfs/missing.h"
 
 #ifndef USRQUOTA
@@ -68,7 +73,7 @@ usage(void)
 	fprintf(stderr, "Usage: feature [-v] -<q|u|g|p|U|G|P> <filesystem>\n");
 	fprintf(stderr, "       feature [-v] -c <file>\n");
 	fprintf(stderr, "       feature [-v] -t <file>\n");
-	fprintf(stderr, "       feature -A | -r | -R | -o | -s | -w\n");
+	fprintf(stderr, "       feature -A | -F | -r | -R | -o | -s | -w\n");
 	exit(1);
 }
 
@@ -224,6 +229,34 @@ check_aio_support(void)
 #endif
 }
 
+static int
+check_fanotify_fid_support(void)
+{
+#ifdef HAVE_FANOTIFY_FID
+	int fd;
+
+	fd = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);
+	if (fd >= 0) {
+		close(fd);
+		return 0;
+	}
+
+	/*
+	 * Catch CONFIG_FANOTIFY=n and older kernel < 5.1 where FAN_REPORT_FID
+	 * is not supported.
+	 */
+	if (errno == ENOSYS || errno == EINVAL)
+		return 1;
+
+	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
+		strerror(errno));
+	return 2;
+#else
+	/* fanotify FID support was unavailable at build time */
+	return 1;
+#endif
+}
+
 static int
 check_uring_support(void)
 {
@@ -279,6 +312,7 @@ main(int argc, char **argv)
 {
 	int	c;
 	int	Aflag = 0;
+	int	Fflag = 0;
 	int	cflag = 0;
 	int	tflag = 0;
 	int	gflag = 0;
@@ -295,11 +329,14 @@ main(int argc, char **argv)
 	int	oflag = 0;
 	char	*fs = NULL;
 
-	while ((c = getopt(argc, argv, "ActgGopPqrRsuUvw")) != EOF) {
+	while ((c = getopt(argc, argv, "AFctgGopPqrRsuUvw")) != EOF) {
 		switch (c) {
 		case 'A':
 			Aflag++;
 			break;
+		case 'F':
+			Fflag++;
+			break;
 		case 'c':
 			cflag++;
 			break;
@@ -355,7 +392,7 @@ main(int argc, char **argv)
 		if (optind != argc-1)	/* need a device */
 			usage();
 		fs = argv[argc-1];
-	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
+	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
 		if (optind != argc)
 			usage();
 	} else
@@ -383,6 +420,9 @@ main(int argc, char **argv)
 	if (Aflag)
 		return(check_aio_support());
 
+	if (Fflag)
+		return(check_fanotify_fid_support());
+
 	if (rflag)
 		return(check_mount_setattr_support());
 

-- 
2.43.0

