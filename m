Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952521;
	b=1mgdwEIhPEsQuMiyo/1RqJIqY+adFGbZ+/BM0k6UZ+QV509HqrsYb1Jd4yoEcmiO3Hlc
	 z2fKzivAsNtfZ4Pi2lxMeT5eFmc+yBXpi3yPsHx3tPm2HUISbslI/9DfvOd2G5iP1f86q
	 ivhzeY35pcEung14NPjaNKSpzwdHBk7388NF05WMokLpGIrG5Fg8sa7uGso2J4e8LwXjU
	 fflsVU9sWcFghcvAwqKtSZdhTpqNKIBx6QHOg2ZiwsaXTCSRuyOx20hS4OEPlCUizVErd
	 Oto1XUhy5Nk/okTgBKR+QNwqR5j5ZW8AweGkjoOV06nGmpJZd6jDydWDw96p9kNsMgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952521;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sb3OrDxwtsm4i4/N0RokPRUvpg/fwTtKO4ILtWJf9gw=;
	b=htKtkPJzQ3c9wzx/m1FXMK2Do+OwNPsortvFhTenbZqdVOYrDWhVKOixcWu20eTvfV55
	 /pIJi9DWVHaVZozV5Y5V3nLfWkwLgYHvUr13u4OsKl/iUmf1ur6gkBt0APvSEB78Y0FGa
	 d6+b8FfkbvXuFU7j+o4ThzZnCwsDmi0nqzh3QJAf/G9pqlLRZBDuuKhW3m2aiRDaGM/t2
	 0SCfxeYegU+TKcvMrGIgS3JUWgnrbiGGhJ4mb6rnN/qUApsU0J6q2mHMmlCghVL2R+ku0
	 NEBZUGtfold1Wg4lwNuicWSwnmQIZjowZLu7vl1iye6E+Gtv25LGMcIB3xXKP7G1FVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUzukBpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40338606A681;
	Tue, 22 Dec 2026 15:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CUzukBpQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE511F000D9;
	Tue, 22 Dec 2026 15:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952521;
	bh=sb3OrDxwtsm4i4/N0RokPRUvpg/fwTtKO4ILtWJf9gw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CUzukBpQcMvH7NoeSriIZIwEXtgxOPofmy8B4UySpo5PbIjSCBnkNj06iVuPGluEA
	 c8w1Kp0nOOb94JKVoJ0n7OdVIH4V4TF2srYuIUL3ehv9fli67Fm/1FpgobZR4+FgHQ
	 rMCEq5pizSN8kou2z4BK9VwCACsbmvvLJ9uPCyc0cj6fSpsSlAYcy/LzXUSh8Ecnax
	 lm2Br8gD2g98l3ig1eKI3gzzO3b7l0vs4w44xMEXVE77PqvskalPZmb6v7IBJOIaOG
	 xyrxDHAj1lLrnASmGzlwFfDwbDBpGrmTkWg35TsaazA+q6bxYt4jA0F8VX9nT1ANrr
	 0PobxjCx+NRNA==
Date: Tue, 22 Dec 2026 23:15:15 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v3 05/20] fstests: add _require_fanotify_fid
Message-ID: <ayqPSjDrKj8nIzvB@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
 <20261213-f_fsid-v3-5-528f214bf54b@kernel.org>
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
In-Reply-To: <20261213-f_fsid-v3-5-528f214bf54b@kernel.org>

On Sun, Dec 13, 2026 at 11:20:08PM +0530, Anand Jain wrote:
> fanotify fid support may not be compiled into the kernel or older
> kernel (<5.1). Add _require_fanotify_fid to skip tests when fanotify
> fid is disabled / unsupported.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

I think this patch should unify its semantics, is the series ultimately
aiming to require "fanotify" or "fanotify fid" ? For example ...

>  common/rc     | 16 ++++++++++++++++
>  src/Makefile  |  1 +
>  src/feature.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
>  3 files changed, 60 insertions(+), 3 deletions(-)
> 
> diff --git a/common/rc b/common/rc
> index 83a371fd7f48..7380572f4d54 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>  	esac
>  }
>  
> +# this test requires that the kernel supports fanotify

This comment ^^ require fanotify


> +_require_fanotify_fid()

then this function name require fanotify fid

> +{
> +	$here/src/feature -F
> +	case $? in
> +	0)
> +		;;
> +	1)
> +		_notrun "fanotify FID not supported"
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

This definition is "fanotify fid" related

>  endif
>  
>  ifeq ($(HAVE_LIBBTRFSUTIL), true)
> diff --git a/src/feature.c b/src/feature.c
> index 7df36acf4caf..ac546d408cb0 100644
> --- a/src/feature.c
> +++ b/src/feature.c
> @@ -19,6 +19,7 @@
>   *
>   * Test for machine features
>   *   -A  test whether AIO syscalls are available
> + *   -F  test whether fanotify FID syscalls are available

this option is "fanotify fid" related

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
> @@ -224,6 +229,34 @@ check_aio_support(void)
>  #endif
>  }
>  
> +static int
> +check_fanotify_support(void)

this function calls "fanotify" support

> +{
> +#ifdef HAVE_FANOTIFY_FID
> +	int fd;
> +
> +	fd = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);

but it checks "FAN_REPORT_FID".

So overall, this patch mixes fanotify with the narrower fanotify_fid
concept, I think it should be unified in one direction.

Thanks,
Zorro

> +	if (fd >= 0) {
> +		close(fd);
> +		return 0;
> +	}
> +
> +	/*
> +	 * Catch CONFIG_FANOTIFY=n and older kernel < 5.1 where FAN_REPORT_FID
> +	 * is not supported.
> +	 */
> +	if (errno == ENOSYS || errno == EINVAL)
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
> @@ -279,6 +312,7 @@ main(int argc, char **argv)
>  {
>  	int	c;
>  	int	Aflag = 0;
> +	int	Fflag = 0;
>  	int	cflag = 0;
>  	int	tflag = 0;
>  	int	gflag = 0;
> @@ -295,11 +329,14 @@ main(int argc, char **argv)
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
> @@ -355,7 +392,7 @@ main(int argc, char **argv)
>  		if (optind != argc-1)	/* need a device */
>  			usage();
>  		fs = argv[argc-1];
> -	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
> +	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
>  		if (optind != argc)
>  			usage();
>  	} else
> @@ -383,6 +420,9 @@ main(int argc, char **argv)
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
> 
