Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179349;
	b=pNqxJ9cTsf1n4MitJEGK4aC3kMhMKkhZSwxjPOTeEM6FL38NbafciPOX8iqiVqlyvNQm
	 4teYLL4wOca7FU85migRwb6GDhrSyqxjtc6clh3TItPucuwXYEDG6hb05IK45KGjVYXtj
	 5HR0zBOnZS4eft65MmwXdQoL2Hz2oehD2NVxODD8NHy+rbB/EHVzEt3aCrFYSnIHKrx+x
	 pj6obgpz1nLMI2WPaK1KEN+Jhfx1Ph5GrgLTTh6cTzAFkH5M3EY3ZiAa7QjEcFF0AaBcu
	 GjpkYPRSRdtsqc2yV17wx6sJO3m9prFeC/k/9gph4mC26H4CazRQarKRaNipt+kzwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179349;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Cc:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=g0w4Oitbe8CF3vn29AAib/8JbVYbul2vqoIwQRuY+j8=;
	b=pdr6dqHk70GIQTZiTKlSFGbjiDnIo2N9JdDaoHJlw7ECHmq3sair7eisj2iJMXJjXDOj
	 po8dzFM5/Sdhl8UcY9ZQEeEsyCZSLkTO6zjXL0z3KT+Bnuw72GoUqeHPT6FlfvSdlpwq4
	 MM4PUA7PxRJm5BuUGqHYN4Mr7JyX+6W4itDKos5eRD4DXZ+wm3BjzL17w9qsOYpE1uDZS
	 SOzFwNA78mrSrgjnA5t4wwoEhSTQ7a5eh0J+ucdEM2dEHcOAhDDsOPmVC/q05QeE4kgkl
	 PKuqSbpTREZJGCLikHwMA0PDcaC+cmVYmBDoJuNONPpxnjrD8497xqdHXdV/1GLooPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+R4AdnN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21A0606A31D;
	Sun, 13 Dec 2026 16:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+R4AdnN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE43A1F00936;
	Sun, 13 Dec 2026 16:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179349;
	bh=g0w4Oitbe8CF3vn29AAib/8JbVYbul2vqoIwQRuY+j8=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=R+R4AdnNLEjGB3tpzlPb3ZOYLoO6c6LIilubpxahqIS1UDYyxo2NyCX6x5agq+gkp
	 NVnsgZtCaKkian+1syF5z1InIkpAN1hEfsbFYvRx+tPhhc7E21PqEh+BHvx9VtD2Sc
	 MajRZu/pMWM2T6/eYyJPPMm757f1ntyECtuVhVgDIjGV2Le1mBmkWSAHOpicvjwBB2
	 QtUeVo0AVECYpYkzTMtPPnIwKzNgHM0xNU5k+LFoYg4tA3Ckpz/OhLC/str2bToUM1
	 SNMJP+jh6odPmJKHnw7LWN4lHq73Pwu7Tc/LKHLLThyIx1WFSXaX/7YKcUbzk2+pZy
	 slpOW/u2T3AnA==
Message-ID: <409d1248-0f65-4855-8f78-abe5842013d4@kernel.org>
Date: Sun, 13 Dec 2026 21:59:01 +0530
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 05/20] fstests: add _require_fanotify
To: Zorro Lang <zlang@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-5-c11fd1a5eaeb@kernel.org>
 <axbM16fiAy7QN4Co@zlang-mailbox>
Content-Language: en-US
From: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org,
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
In-Reply-To: <axbM16fiAy7QN4Co@zlang-mailbox>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 7/12/26 21:55, Zorro Lang wrote:
> On Mon, Nov 30, 2026 at 07:03:07PM +0800, Anand Jain wrote:
>> fanotify support may not be compiled into the kernel. Add
>> _require_fanotify to skip tests when fanotify is disabled.
>>
>> Signed-off-by: Anand Jain <asj@kernel.org>
>> ---
>>  common/rc     | 16 ++++++++++++++++
>>  src/Makefile  |  1 +
>>  src/feature.c | 42 +++++++++++++++++++++++++++++++++++++++---
>>  3 files changed, 56 insertions(+), 3 deletions(-)
>>
>> diff --git a/common/rc b/common/rc
>> index 83a371fd7f48..47079bc0c60e 100644
>> --- a/common/rc
>> +++ b/common/rc
>> @@ -6453,6 +6453,22 @@ _require_max_file_range_blocks()
>>  	esac
>>  }
>>  
>> +# this test requires that the kernel supports fanotify
>> +_require_fanotify()
>> +{
>> +	$here/src/feature -F
>> +	case $? in
>> +	0)
>> +		;;
>> +	1)
>> +		_notrun "kernel does not support fanotify"
> 
> When HAVE_FANOTIFY_FID is not defined at build time, feature -F also returns 1,
> so "kernel does not support fanotify" is a bit misleading here. Maybe simply
> "fanotify not supported" (or "fanotify FID not supported")?
> 

Good catch. When HAVE_FANOTIFY_FID is missing at build time,
feature -F also returns 1, so blaming the kernel is misleading.
I'll change it to "fanotify FID not supported".


>> +		;;
>> +	*)
>> +		_fail "unexpected error testing for fanotify support"
>> +		;;
>> +	esac
>> +}
>> +
>>  _require_fanotify_ioerrors()
>>  {
>>  	local x
>> diff --git a/src/Makefile b/src/Makefile
>> index a1fc38d88b8a..a6cfafd57878 100644
>> --- a/src/Makefile
>> +++ b/src/Makefile
>> @@ -108,6 +108,7 @@ endif
>>  
>>  ifeq ($(HAVE_FANOTIFY_FID),yes)
>>       LINUX_TARGETS += fs-monitor
>> +     LCFLAGS += -DHAVE_FANOTIFY_FID
>>  endif
>>  
>>  ifeq ($(HAVE_LIBBTRFSUTIL), true)
>> diff --git a/src/feature.c b/src/feature.c
>> index 7df36acf4caf..8f73499bc799 100644
>> --- a/src/feature.c
>> +++ b/src/feature.c
>> @@ -19,6 +19,7 @@
>>   *
>>   * Test for machine features
>>   *   -A  test whether AIO syscalls are available
>> + *   -F  test whether fanotify syscalls are available
>>   *   -r  test whether mount_setattr syscall is supported
>>   *   -R  test whether IO_URING syscalls are available
>>   *   -o  report a number of online cpus
>> @@ -46,6 +47,10 @@
>>  #include <liburing.h>
>>  #endif
>>  
>> +#ifdef HAVE_FANOTIFY_FID
>> +#include <sys/fanotify.h>
>> +#endif
>> +
>>  #include "vfs/missing.h"
>>  
>>  #ifndef USRQUOTA
>> @@ -68,7 +73,7 @@ usage(void)
>>  	fprintf(stderr, "Usage: feature [-v] -<q|u|g|p|U|G|P> <filesystem>\n");
>>  	fprintf(stderr, "       feature [-v] -c <file>\n");
>>  	fprintf(stderr, "       feature [-v] -t <file>\n");
>> -	fprintf(stderr, "       feature -A | -r | -R | -o | -s | -w\n");
>> +	fprintf(stderr, "       feature -A | -F | -r | -R | -o | -s | -w\n");
>>  	exit(1);
>>  }
>>  
>> @@ -224,6 +229,30 @@ check_aio_support(void)
>>  #endif
>>  }
>>  
>> +static int
>> +check_fanotify_support(void)
>> +{
>> +#ifdef HAVE_FANOTIFY_FID
>> +	int fd;
>> +
>> +	fd = fanotify_init(FAN_CLASS_NOTIF, O_RDONLY);
> 
> You're guarding this with HAVE_FANOTIFY_FID, which checks for FAN_REPORT_FID,
> yet here you only test FAN_CLASS_NOTIF. Since your later test cases actually
> require FAN_REPORT_FID, isn't this a bit inconsistent? Do you need fanotify or
> fanotify FID?
> 

We need fanotify FID, generic/901 uses
 fsnotifywait -F -S -e create and
checks fsid from the FID record, which requires FAN_REPORT_FID.

I'll update check_fanotify_support() to test
fanotify_init(FAN_CLASS_NOTIF | FAN_REPORT_FID, O_RDONLY)
and treat both ENOSYS and EINVAL (pre-5.1 kernels without
FAN_REPORT_FID) as unsupported (return 1), and rename
_require_fanotify() to _require_fanotify_fid()
in the next version.

Thanks, Anand


>> +	if (fd >= 0) {
>> +		close(fd);
>> +		return 0;
>> +	}
>> +
>> +	if (errno == ENOSYS) /* CONFIG_FANOTIFY=n */
>> +		return 1;
>> +
>> +	fprintf(stderr, "unexpected error from fanotify_init(): %s\n",
>> +		strerror(errno));
>> +	return 2;
>> +#else
>> +	/* fanotify support was unavailable at build time */
>> +	return 1;
>> +#endif
>> +}
>> +
>>  static int
>>  check_uring_support(void)
>>  {
>> @@ -279,6 +308,7 @@ main(int argc, char **argv)
>>  {
>>  	int	c;
>>  	int	Aflag = 0;
>> +	int	Fflag = 0;
>>  	int	cflag = 0;
>>  	int	tflag = 0;
>>  	int	gflag = 0;
>> @@ -295,11 +325,14 @@ main(int argc, char **argv)
>>  	int	oflag = 0;
>>  	char	*fs = NULL;
>>  
>> -	while ((c = getopt(argc, argv, "ActgGopPqrRsuUvw")) != EOF) {
>> +	while ((c = getopt(argc, argv, "AFctgGopPqrRsuUvw")) != EOF) {
>>  		switch (c) {
>>  		case 'A':
>>  			Aflag++;
>>  			break;
>> +		case 'F':
>> +			Fflag++;
>> +			break;
>>  		case 'c':
>>  			cflag++;
>>  			break;
>> @@ -355,7 +388,7 @@ main(int argc, char **argv)
>>  		if (optind != argc-1)	/* need a device */
>>  			usage();
>>  		fs = argv[argc-1];
>> -	} else if (Aflag || rflag || Rflag || wflag || sflag || oflag) {
>> +	} else if (Aflag || Fflag || rflag || Rflag || wflag || sflag || oflag) {
>>  		if (optind != argc)
>>  			usage();
>>  	} else
>> @@ -383,6 +416,9 @@ main(int argc, char **argv)
>>  	if (Aflag)
>>  		return(check_aio_support());
>>  
>> +	if (Fflag)
>> +		return(check_fanotify_support());
>> +
>>  	if (rflag)
>>  		return(check_mount_setattr_support());
>>  
>>
>> -- 
>> 2.43.0

