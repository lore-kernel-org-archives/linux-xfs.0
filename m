Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036630;
	b=jV+wL/SmNBpFZ0qLOl6CNRT9oA2nu3RM0sGHcL+bonlFwV1O1egoPeGEO2GwaZRc5ZgA
	 cxlh3TJREEtVdyH7bhOe4/HahmP3wOsHay0M3qDP2pfJwEJugnAX1AXOs7dan5IVUjPRM
	 QjNUagDjhWTBS1QWg0a4iGxyxsNARa29LcbidPqKoqiG8/bUR8AqS5fN2+2meuMAZQsfi
	 KWNQrCl4izCvY1q8gU2x/EJ7slAhT4aclLOLAP578StbCRDj2E0nExijqmap+3thw1v0h
	 +YEmC8QnTgN/CnSlMckJBgtmbxA1UOIiZwd7rvpin7iKUpDIrZ2AqxrFcaB5WSsEK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036630;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oOy2JWmv3HKTuBVZyMgF3O7K+qh+dmNE9FTxGOFTOWI=;
	b=gybocR2SRPkhuj3L3c4/FpdenOyoM47z4P0bi8BtIThwbL2m5OJtd/onLZvp2e5gCUkR
	 nC1m2MqPNYKxIZ7yQeLogaAamvOlzxlI67gm1d4f0hrESSY/tgnb5ZkWwF2iFq/BETIEI
	 zuA46W8d0Z35eJI2JLXmg7BLEzOkF/9fT0n3/WO2Rq2Db77jbzehsPJqnViPwxH14HZc8
	 SAOvhLpaNaZtZqTGM0GX4q1G5IO642Ilwm5SJ89rM921k96yFXal/RRO1GoFPw+mTv7n6
	 wlycd/2z2PHtNBVJq172PS6uWmouE7QORRo3yr5mtlp5bT9wAUilnfSppZcFrfJYx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJaGcKqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B6D606A336;
	Mon, 30 Nov 2026 11:03:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJaGcKqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854041F0089F;
	Mon, 30 Nov 2026 11:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036630;
	bh=oOy2JWmv3HKTuBVZyMgF3O7K+qh+dmNE9FTxGOFTOWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CJaGcKqNRbzWOwv/9znRRbDFreIhYMlp8gTOP2jBjSR8LxsR0/pvqNEb2ner8czHz
	 CbCV3T1F/sVHhs0ll3zmJs7fqDOGiUvrl2lJhW7vZXUWsjqmBYzOjtJNn05Ddxex3A
	 JqUEIs586WFObImVEnVsNiOUSfpQS2qQ5HOMYfeaseRbmXrIirAXUz5G5PnOL7lF3C
	 rkyb1LWzj+quOziTBGxXYkmrErSthaRYSy63Bb7WPtQM5k4CkSmxzbPV0+xYvZlYpR
	 +A3f1t+jELBgeNdbaVV6xRRHX2+tOj69bKESIFR14OKEQimhx8jhsLrAW4dhc1ozcq
	 8bGu4UkLgU7oA==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 05/20] fstests: add _require_fanotify
Date: Mon, 30 Nov 2026 19:03:07 +0800
Message-ID: <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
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
Content-Transfer-Encoding: 8bit

fanotify support may not be compiled into the kernel. Add
_require_fanotify to skip tests when fanotify is disabled.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc     | 16 ++++++++++++++++
 src/Makefile  |  1 +
 src/feature.c | 42 +++++++++++++++++++++++++++++++++++++++---
 3 files changed, 56 insertions(+), 3 deletions(-)

diff --git a/common/rc b/common/rc
index 83a371fd7f48..47079bc0c60e 100644
--- a/common/rc
+++ b/common/rc
@@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
 	esac
 }
 
+# this test requires that the kernel supports fanotify
+_require_fanotify()
+{
+	$here/src/feature -F
+	case $? in
+	0)
+		;;
+	1)
+		_notrun "kernel does not support fanotify"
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
index 7df36acf4caf..8f73499bc799 100644
--- a/src/feature.c
+++ b/src/feature.c
@@ -19,6 +19,7 @@
  *
  * Test for machine features
  *   -A  test whether AIO syscalls are available
+ *   -F  test whether fanotify syscalls are available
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
 
@@ -224,6 +229,30 @@ check_aio_support(void)
 #endif
 }
 
+static int
+check_fanotify_support(void)
+{
+#ifdef HAVE_FANOTIFY_FID
+	int fd;
+
+	fd = fanotify_init(FAN_CLASS_NOTIF, O_RDONLY);
+	if (fd >= 0) {
+		close(fd);
+		return 0;
+	}
+
+	if (errno == ENOSYS) /* CONFIG_FANOTIFY=n */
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
@@ -279,6 +308,7 @@ main(int argc, char **argv)
 {
 	int	c;
 	int	Aflag = 0;
+	int	Fflag = 0;
 	int	cflag = 0;
 	int	tflag = 0;
 	int	gflag = 0;
@@ -295,11 +325,14 @@ main(int argc, char **argv)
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
@@ -355,7 +388,7 @@ main(int argc, char **argv)
 		if (optind != argc-1)	/* need a device */
 			usage();
 		fs = argv[argc-1];
-	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
+	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
 		if (optind != argc)
 			usage();
 	} else
@@ -383,6 +416,9 @@ main(int argc, char **argv)
 	if (Aflag)
 		return(check_aio_support());
 
+	if (Fflag)
+		return(check_fanotify_support());
+
 	if (rflag)
 		return(check_mount_setattr_support());
 

-- 
2.43.0
