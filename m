Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184252;
	b=1NZKvqKo9wUoog1G0wAY6PVGfgY7Fvyz6451vFRFga3pt2wWDZySAV8S9fIy8ddcTcq8
	 20Bkm/ZwSx5YrtqDWlB/EHDcFhtVVwQGfkpTSocz3P4KWgZ62dYGgJIUvyU5azr0qJT5C
	 4rAliRfBLNEYA4JE6HVNNJzocVpOuP+R6mbi72T05cItptX1+HZlHfd2qVrXmKiRU76hC
	 GLGKkGlXexn+W8foA8xt4+q9K/2H3JI5X1Y2cx1mmztm1a76iIxi3W/zmtqFmcZJNz5cv
	 hXLfFp0IjXW9yg2TZM7wCwx+UTp6ty7jbIC0Tmv7G7uR3vQQtgcaZOiD2VO5Yob2YYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184252;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Rd8SrHx6V1qiSQxCzTMNR68NsxC+bq2x/GwkLlBTCwc=;
	b=Ile/oDN06armFyPzCWp4eVblJpMvxD2Uu5KGZbQtJRj/QpHEkhtPRUn9BAHq3sPPy5VW
	 jw2JhauNRm/ZePJ44GTt+03ieAKhhpLZZjHemffDBdSrbaqOxAn/ZOT66R+Puk37iuHIm
	 Yz9f+I14FzXPfVhoiLKQHdAV9FGk/XBfUNaXsBecUrqGCdW+ReTZ+M19WxpQC2u5143sK
	 mM+28YrPpKwFHcEG/wcaSL0ZBrvjOEk8g5QqwnldtUJe4Ip5ZeBWGhUHL2MVFYsEQnufD
	 pyJ9lQz+8kc3/mt0YDrwK74xqwehd5AR5OJ98wQ2OqSD9yUW7xEPS/eB54oXTtzF0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6uLj4ol;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBF4606A32C;
	Sun, 13 Dec 2026 17:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6uLj4ol
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5871F01572;
	Sun, 13 Dec 2026 17:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184252;
	bh=Rd8SrHx6V1qiSQxCzTMNR68NsxC+bq2x/GwkLlBTCwc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=f6uLj4olcep8jLPYSBf/yC5yD2dblpdWvjdwgeNwj4Dyg0VgTNsMhBkmkz9HPf7SQ
	 XTvqQNZVBCsIFXXxhfwqGntbixnbP8tm/nFCL4EBolKeVxHuZWCql4pY70LAa0+U+s
	 RamZWTlFgwW9z6xrwUycIpPW25YjtQ0LAvFGaSGbuRXZGbXM8tShgUxT+bW5zOnV74
	 j0pFV9+5ULbzWK2VPefjcFvBbs1Ol7EWTUs6MV+BmTj391bz/W4QzGuBxZIqwQ/4BQ
	 x2E2KWVU9P4jftI1csePM1HUsvPOQXTRPey2kdCkMaRSpoU5PQe7xV/c4YGoMz6PXE
	 Nb5JsAjqFRN0Q==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:08 +0530
Subject: [PATCH v3 05/20] fstests: add _require_fanotify_fid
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
Message-Id: <20261213-f_fsid-v3-5-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3965; i=asj@kernel.org;
 h=from:subject:message-id; bh=w3RffZE43ghBoohBOJbKju1Pxb4WSJGMolvzBX9cxAk=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj3v3tsX5FXrFyqe7cF0eo2ys7n9+lYj6xzN4rbYI
 7MONOl1lLIwiHExyIopssz9aBz/rmdGo9X5iTdg5rAygQxh4OIUgInkMTL8T1Qt2/POcIKLtKVi
 /7wltw5ufal6ZJlJk9iRe86JSi+/OTD8z9y558vNRGFVv8ypvpWXl7je7jdJEq6yfm906zxDoaw
 bHwA=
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
index 83a371fd7f48..7380572f4d54 100644
--- a/common/rc
+++ b/common/rc
@@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
 	esac
 }
 
+# this test requires that the kernel supports fanotify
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
+		_fail "unexpected error testing for fanotify support"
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
index 7df36acf4caf..ac546d408cb0 100644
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
+check_fanotify_support(void)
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
+	/* fanotify support was unavailable at build time */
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
+		return(check_fanotify_support());
+
 	if (rflag)
 		return(check_mount_setattr_support());
 

-- 
2.43.0

