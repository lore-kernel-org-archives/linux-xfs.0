Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660723;
	b=S2Mk6+drFOI96d+oWh0LXhUcdA8Av8PM6cZm6VMy893aLJ4M2UqWNH1OY+eCKffpAwq9
	 +gVscHCTra+kqIdnQMUCcX53BGJlyjMLKe8puFtaWMIdcN0O0IFCwl1sGmVA380PkT2SW
	 SUyXhwz0coH0bA/fDPCEKRkCgmekwJgbAVntGJLagRfhv1A6dB79wPzPUUnVPT16v7Zr7
	 SJQ2NkAayLpY+hERUkO9yDWz1MCQ36eluww4wF2AR4rmKk6R/DQXpu3pwDjP1r+PohDQB
	 SCB1uRFldor00+GxEAFoZMcU9wcs7EtEpMhdlb1Ar1pkPjq5yBylXXfjuA5mK/+am7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660723;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=A8QBGY9e0WfEnc1d8VDYwYbBoZmwb2UhJe/dvNQqCfU=;
	b=O63xUuJQBVq5D2jqu3CL4ZyxirP1TsmQbWHFgtOqq78Rtix5DxCSYKe9xjWuzwygRu+y
	 HcoydNu5VvSJyxjHpW4kDLbNti8YDQWYEYR9lEoHtadmFw5J8TpSurasZYqZWPu68HSQm
	 c0yRHE1EvW2cfO1gMkVcBs7XvOfdTk9lCwbt0WTytaDtiwcpSHdCW6oCqVq8ChH/OI1gg
	 aRREGTvZIxEFIJArDYHPqFlXl+FddqwooUXk2HVsn2RNrzPuSq5NKl45FrjaKX40Zqiqv
	 dTj81AnpnAP5pUy+mqpjcDI2bvOB4zTbseR8vFkdJIqiX+tQxQOLy+ip7ZgeAOTZJdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXBixet9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17DA606A33D;
	Mon,  7 Dec 2026 16:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXBixet9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08A651F00A12;
	Mon,  7 Dec 2026 16:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660722;
	bh=A8QBGY9e0WfEnc1d8VDYwYbBoZmwb2UhJe/dvNQqCfU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kXBixet9ZtO/9gpp8GdNzfUiduFBE+44nYjtBZtYNNim3+7gZyxQgWP7t+4Wq6dsU
	 MwtZcJDTP9Hp0U9Y8qcoafTfZDSmeLdQK+9VyJPOk1L9+VwIB6vUywndfs+Nv3G2GI
	 phWqiQlIcIru7X+uXDSTHy0YWHhKi9ekZgfK3jGQheY8P2i5OikW8ClglzqlfvNasq
	 V3Yb3DA9Uc+/Sd02Oko4Glz8BDc1MTLY6R7mKpOKv4CBWbqEYwJ5orja1vnNyKtCLs
	 s8LaAjddj60mL/cmUMy1/u62wb5I3F9aZFIcLtyrP0yJTe9ryfvT66+Sf8V3S7TAnL
	 S3g/s3MxYCIGg==
Date: Tue, 8 Dec 2026 00:25:08 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v2 05/20] fstests: add _require_fanotify
Message-ID: <axbM16fiAy7QN4Co@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>

On Mon, Nov 30, 2026 at 07:03:07PM +0800, Anand Jain wrote:
> fanotify support may not be compiled into the kernel. Add
> _require_fanotify to skip tests when fanotify is disabled.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---
>  common/rc     | 16 ++++++++++++++++
>  src/Makefile  |  1 +
>  src/feature.c | 42 +++++++++++++++++++++++++++++++++++++++---
>  3 files changed, 56 insertions(+), 3 deletions(-)
> 
> diff --git a/common/rc b/common/rc
> index 83a371fd7f48..47079bc0c60e 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>  	esac
>  }
>  
> +# this test requires that the kernel supports fanotify
> +_require_fanotify()
> +{
> +	$here/src/feature -F
> +	case $? in
> +	0)
> +		;;
> +	1)
> +		_notrun "kernel does not support fanotify"

When HAVE_FANOTIFY_FID is not defined at build time, feature -F also returns 1,
so "kernel does not support fanotify" is a bit misleading here. Maybe simply
"fanotify not supported" (or "fanotify FID not supported")?

> +		;;
> +	*)
> +		_fail "unexpected error testing for fanotify support"
> +		;;
> +	esac
> +}
> +
>  _require_fanotify_ioerrors()
>  {
>  	local x
> diff --git a/src/Makefile b/src/Makefile
> index a1fc38d88b8a..a6cfafd57878 100644
> --- a/src/Makefile
> +++ b/src/Makefile
> @@ -108,6 +108,7 @@ endif
>  
>  ifeq ($(HAVE_FANOTIFY_FID),yes)
>       LINUX_TARGETS += fs-monitor
> +     LCFLAGS += -DHAVE_FANOTIFY_FID
>  endif
>  
>  ifeq ($(HAVE_LIBBTRFSUTIL), true)
> diff --git a/src/feature.c b/src/feature.c
> index 7df36acf4caf..8f73499bc799 100644
> --- a/src/feature.c
> +++ b/src/feature.c
> @@ -19,6 +19,7 @@
>   *
>   * Test for machine features
>   *   -A  test whether AIO syscalls are available
> + *   -F  test whether fanotify syscalls are available
>   *   -r  test whether mount_setattr syscall is supported
>   *   -R  test whether IO_URING syscalls are available
>   *   -o  report a number of online cpus
> @@ -46,6 +47,10 @@
>  #include <liburing.h>
>  #endif
>  
> +#ifdef HAVE_FANOTIFY_FID
> +#include <sys/fanotify.h>
> +#endif
> +
>  #include "vfs/missing.h"
>  
>  #ifndef USRQUOTA
> @@ -68,7 +73,7 @@ usage(void)
>  	fprintf(stderr, "Usage: feature [-v] -<q|u|g|p|U|G|P> <filesystem>\n");
>  	fprintf(stderr, "       feature [-v] -c <file>\n");
>  	fprintf(stderr, "       feature [-v] -t <file>\n");
> -	fprintf(stderr, "       feature -A | -r | -R | -o | -s | -w\n");
> +	fprintf(stderr, "       feature -A | -F | -r | -R | -o | -s | -w\n");
>  	exit(1);
>  }
>  
> @@ -224,6 +229,30 @@ check_aio_support(void)
>  #endif
>  }
>  
> +static int
> +check_fanotify_support(void)
> +{
> +#ifdef HAVE_FANOTIFY_FID
> +	int fd;
> +
> +	fd = fanotify_init(FAN_CLASS_NOTIF, O_RDONLY);

You're guarding this with HAVE_FANOTIFY_FID, which checks for FAN_REPORT_FID,
yet here you only test FAN_CLASS_NOTIF. Since your later test cases actually
require FAN_REPORT_FID, isn't this a bit inconsistent? Do you need fanotify or
fanotify FID?

> +	if (fd >= 0) {
> +		close(fd);
> +		return 0;
> +	}
> +
> +	if (errno == ENOSYS) /* CONFIG_FANOTIFY=n */
> +		return 1;
> +
> +	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
> +		strerror(errno));
> +	return 2;
> +#else
> +	/* fanotify support was unavailable at build time */
> +	return 1;
> +#endif
> +}
> +
>  static int
>  check_uring_support(void)
>  {
> @@ -279,6 +308,7 @@ main(int argc, char **argv)
>  {
>  	int	c;
>  	int	Aflag = 0;
> +	int	Fflag = 0;
>  	int	cflag = 0;
>  	int	tflag = 0;
>  	int	gflag = 0;
> @@ -295,11 +325,14 @@ main(int argc, char **argv)
>  	int	oflag = 0;
>  	char	*fs = NULL;
>  
> -	while ((c = getopt(argc, argv, "ActgGopPqrRsuUvw")) != EOF) {
> +	while ((c = getopt(argc, argv, "AFctgGopPqrRsuUvw")) != EOF) {
>  		switch (c) {
>  		case 'A':
>  			Aflag++;
>  			break;
> +		case 'F':
> +			Fflag++;
> +			break;
>  		case 'c':
>  			cflag++;
>  			break;
> @@ -355,7 +388,7 @@ main(int argc, char **argv)
>  		if (optind != argc-1)	/* need a device */
>  			usage();
>  		fs = argv[argc-1];
> -	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
> +	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
>  		if (optind != argc)
>  			usage();
>  	} else
> @@ -383,6 +416,9 @@ main(int argc, char **argv)
>  	if (Aflag)
>  		return(check_aio_support());
>  
> +	if (Fflag)
> +		return(check_fanotify_support());
> +
>  	if (rflag)
>  		return(check_mount_setattr_support());
>  
> 
> -- 
> 2.43.0
