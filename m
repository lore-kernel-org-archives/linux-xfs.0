Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536455;
	b=n+vB3tAklJqmqahGdoFqgvPyt2J3hsLEF48JZFZxK9YQkBdBxerUZSLzmBXemxy0nuQC
	 x70gOC0Qh9Xs9cuktQjupWOzWyGN4TxLru7VhcSMcTV8FFUGmxRYbG2cDdYWeutAg/EVV
	 1PLn3Aqgk2pYyYZLphY8ICH58qqEh/4tZj/sUGakaAKrtJ+ot4rWmFTP9+MfYnNBcdKXL
	 CIHCkgHZQODKs5UbcPvLV9gFIAyweLNxWRTN4FSzJ4NwWbKuz8Q7ucHcDnnjlmZ8KDuGQ
	 SEkEO9WHOxUGa8xvFcOUuv0K0EK4xTu02gdhLvO5N1LA6G1YYtU5L4lu0Y6v71hPgkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=v28WsYkesqA03Qb6U1r96Ihkyb9TgOpVHe+MN2/Vc7c=;
	b=lO+78Fve3y5QuK+pReAGu/lWTfOAmV6Zazojaby54HZ4TIhHv0G+F+optHv1GFivhlBg
	 z+U9K8KtQ2a1xqVu73cg21AGEpO+n0cEEpjzsAwON7QMxp7jJOjgoEq9eaWP4lD0Q9Vba
	 jHLqq4cgvdmEmDFKMzv3ai3Z2/eC7+0Miz3ClAu/dUv35VzeKMot8TpDb6He1nqBz7ZDj
	 sXTOxJFY1dT7UmiPcrE1lSyV6b5ZvYitEKeIynC5S6OqhmuE8RhyI6RiNiBFVdhYBj59t
	 Gt5Q5RCUb6lyEFcotev/un0mP8yihhznbieNoU6OmL3a4bLVyPhnn/PU6hD15MyIHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRQVIPSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76510606A31F;
	Tue, 29 Dec 2026 09:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WRQVIPSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FCBF1F000D9;
	Tue, 29 Dec 2026 09:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536455;
	bh=v28WsYkesqA03Qb6U1r96Ihkyb9TgOpVHe+MN2/Vc7c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WRQVIPSv7zVam06HEnSlS9CznqLH9obz56bZyBnzB+jgUPP0DnKqVDiJFRNSBkLNk
	 ulGXEhQeVCh0J1pTrywXLdPpnB74YLD3AOc1DNZDbjN1DaMvm/qGKvQj1Q65wY/YXu
	 NCypFbtHbez3vsJxbbb47W5xRUqAeYG1GUCQz3PXvBvMdeX5W9kVJJlgcKnh9xA1aZ
	 aRu3RrYjFxZVeCMQEaKq/w3urQ5+PqdAeKmeC4MwsMdCzpNPNPUbzIrz9hCnCpax1M
	 Gb2DOF7E98GgoFwuz/W6q9zXpHHia3DhDBnCaYOvJBsXKBrHkIqt0wh1tMx8Nj/B9R
	 ZZX4HI4eJjxBQ==
Date: Tue, 29 Dec 2026 17:27:29 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-xfs@vger.kernel.org
Subject: Re: [PATCH v4 05/19] fstests: add _require_fanotify_fid
Message-ID: <azN84llDlPwapbhz@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net, linux-xfs@vger.kernel.org
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
 <20261228-f_fsid-v4-5-91121a707594@kernel.org>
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
In-Reply-To: <20261228-f_fsid-v4-5-91121a707594@kernel.org>

On Mon, Dec 28, 2026 at 10:54:41PM +0800, Anand Jain wrote:
> fanotify fid support may not be compiled into the kernel or older
> kernel (<5.1). Add _require_fanotify_fid to skip tests when fanotify
> fid is disabled / unsupported.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

This version is good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  common/rc     | 16 ++++++++++++++++
>  src/Makefile  |  1 +
>  src/feature.c | 46 +++++++++++++++++++++++++++++++++++++++++++---
>  3 files changed, 60 insertions(+), 3 deletions(-)
> 
> diff --git a/common/rc b/common/rc
> index 83a371fd7f48..31c4877fc141 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>  	esac
>  }
>  
> +# this test requires that the kernel supports fanotify FID
> +_require_fanotify_fid()
> +{
> +	$here/src/feature -F
> +	case $? in
> +	0)
> +		;;
> +	1)
> +		_notrun "fanotify FID not supported"
> +		;;
> +	*)
> +		_fail "unexpected error testing for fanotify FID support"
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
> index 7df36acf4caf..c3864ea4fbf3 100644
> --- a/src/feature.c
> +++ b/src/feature.c
> @@ -19,6 +19,7 @@
>   *
>   * Test for machine features
>   *   -A  test whether AIO syscalls are available
> + *   -F  test whether fanotify FID syscalls are available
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
> +check_fanotify_fid_support(void)
> +{
> +#ifdef HAVE_FANOTIFY_FID
> +	int fd;
> +
> +	fd = fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY);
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
> +	/* fanotify FID support was unavailable at build time */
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
> +		return(check_fanotify_fid_support());
> +
>  	if (rflag)
>  		return(check_mount_setattr_support());
>  
> 
> -- 
> 2.43.0
> 
