Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797827721;
	b=Nd8eRJk9O92ZBvCvwvYBMtYEpXcOMuCay8mzMf4KVnGoWLOtrtfDi9+aVC7HfnTgi1je
	 R4Gh9DOkQT5AAVcg7XAm4yXBsB+NeLwpXDPfMoMf8Da3nzOXK5P6tN6Q7JI6kEKggz6vF
	 Jsnj3GEJBBmq+6KLMxf+9tFy12yFDxXPoxhNa2DXVQUbJn4ltr5CKadiCzBy5OO1Iuswk
	 BTkgc8JhNd1PpOXPgQzBp1RE/Ig8Qw5XKVd+OSVCrI4BD7tT6t6+Ko5goxggnGJGu4+Mb
	 Vwkk+5/2tW1gJLoYP+nFtTASKkWXDpvVrWizNw6wzrLLYqogU70mcE7C3BeCHjLUseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797827721;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xWTBMoSlT7t5i98VPxQOcrk7rtkgsGii1o8uf8X1HHw=;
	b=a8i3cjyk0XpcYS6RyeNuQ+WvcpMwNtfdOXnRwxBFz8voKaio7S0quO0UPmDWR+oTlp4Q
	 /L8/XUvbLZXe9/Kwgg0nTo2vPpSE9DBoMHV6B4m3TtdOnC/mpiOT4uU3XQ+2z++OR7R1R
	 HFrjUJF5FMVaTMDOX4UZGaY9bvHzLq/TpK9Jl7WfsqlgKWCNwS3ZGoB2AMgRl4fY9SKN8
	 dXlVWQy3mnSWBxeJR9/zBwvlYoti6jQncMDD+9uhy6gWcz5RkeDxrj2vDj3mRXoUhFTgk
	 Px/uUHv+0UvZcGLg8wWgPBVBvpIT3xS/6C6Uk4TthCSEM7PFoF4AtZKQ3/jgTRAwM/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=RXeuY0U1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ca+tMPa1;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3C7606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 04:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=RXeuY0U1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ca+tMPa1
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6E72914004AA
	for <linux-xfs@vger.kernel.org>; Sun, 20 Dec 2026 23:35:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 23:35:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797827719;
	 x=1797914119; bh=xWTBMoSlT7t5i98VPxQOcrk7rtkgsGii1o8uf8X1HHw=; b=
	RXeuY0U1uxWhGXgkx7xYf2weg4sueN1AM42IsBmMqdcvn7SVBrxS9r0lJH5Yr8cq
	+nGk56OqciLJJOxE0k7ZF9E/DftjnzITruLtLHXvHlb8aOi89ygnYoThcP9vJkZ5
	G7jPzMXrntYT40gViUYuvvcAoocLYytlWmnHmS3phsw05C4Cy3ACuKlRsWIkgzwG
	QFbyrSuVN+khHmNjvkX+FtJr8fkznVva3ZY6Z8LABHpZ7wv/Jw45WAOoT29pMR+J
	9n7h9FNXy4ThS+HhOCExSg/SoslgIKwzSyNBL1Ni428CqKD/GfPZUnpUlRnC6Q6A
	QKs/7XYQhlMwZ2EmIlI7UQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797827719; x=1797914119; bh=x
	WTBMoSlT7t5i98VPxQOcrk7rtkgsGii1o8uf8X1HHw=; b=Ca+tMPa1ofzZSeEAM
	Q3/+o/GukskWm6qKjxa0I8QFxzwZyfRRvG8aN2xwizu5yTLHuh2uHuTr4W5JhcDv
	y49mpZrbAvpvxfCNv3BR1yKpmsc/NJb/PUD3n+j1OuQpSHqFa6vvU13+TsPkB9QZ
	/2qRrjnfGJ0ihgFQZlLc+KXXj4T9Dro93J0e2PUhtqwSww43Y37228jHRQz6mfOY
	4+jCDDATp3q+gecGndCVHv+a2vstojtPKEOlxFEUaTIKJ5QbUTJDPC0zT6PpegB4
	brMudUK/NZFBn3bAZA6MIF9D1nosSFEhGUQP5whhK9D4di2jtteLLERoE8er2sM5
	Hg7mQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797827719; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:pTtL8AKZqgWwgCfK6k3yK4qzIz9JsU1EqVILNx3n+j8Sl3G
	D3zZKsS+UaarlO6JWxFjWLYz7y4jovpHlbeOtF2Srq9txT+0T6+1DpMvasEk+FmL
	A+7N2QN+VsA9E8SJkPrzdP0p/Vu//rxG+4aabVsGcHf2ole00aHjWaTwW5D6xQzz
	S7vSEAUTmrczhzJ7uSOAV4yYT8+ds+G0A8QJ9pkIohlOVTZP8DxyCjZy2PLt+lmc
	UOXWF98O7cT5st6GzyGAc5cBYfBZo91on4lWw8mtP+YV3SlBDYrDdX3OyZNf6Usj
	4ySlMpMcPBLxu21Kh7RX0IJA+cxhoPJ1uZT+eaQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:IdvJQP9i/lQgtPg01TZgxOI8Vkn42asmckZtn5AQwaE=:O1RpVMY+GA3V7dPQPZpDYDd1ir7Wes0jFlyNC/9QoTY=;
X-ME-Sender: <xms:h6woa9j6VZ5UJnXCDEIMbHDi2FiscTFj4HY6RkP5PfGgloSXAjilEg>
    <xme:h6woa4_yud8-kfSGq8iRqv8_NzXg-9udNBjlAkDm0VcBhnbMJva9a_x0RgQXO1EA_
    cL-kX5bjyztwgHAl3jzqUDDaaPlPMtWTZTD44NiFtYlNTvCE73W9EO->
X-ME-Received: <xmr:h6woayssD2ybLrEfNg6C9q0VKwyn_os6MxSsN-HcEgQgpEHUPD1myMmuS-H-ppm56mrcAND_a0hlnesJ7Evq3SlK>
X-ME-Proxy-Cause: dmFkZTFUWZRMjGorFEKpeyLV3UmRbv516D894+NQbNA3sMQ7t3tzVL+k0eIZyG9+Yaz5GP
    qYwRptAdPsBoty3JiWak0Q3jaVtG6kaj7e2lg6HQyoafhdkKTVspvYh8fIvNuj9ToPU2dP
    XQwP/JmTy6CgffLP1v/yv0BtKaLjGoUw4Hnw23nWybtqOIR7DqH0ruc8uNrlz2LSfzZ8h/
    +s+Rr99JLa6LNatN5Wpw5ovsdTSSarfKlw66s1WP7Dtiov+9dCK14pr0P+q+FmhXE4Z0wN
    iSi52CqONrLaN7ricT+3ih5aBMx+Hsh6UAxL/4d8hey4DT26b6V+TynO2Z3SAAGQ0rykdW
    Hc945JE2BRdryyCZwfRgarORAqCzl5RHI3icQPYE/fOWDQ18J/vRaafftZYogFhA/ptYRW
    va2ZsK6x6XoNH9vOHPjAi1Xqna4v31gekLL+V1/L7YeSUthPtvZShFFJnxIlhFzOQwemUn
    QCEv3orLBH9KI54r/dLX+x8hHnxCoGCrYHRAC+NVMmcPyHyIRf+CEn6uLWkLnY8f72w4ng
    s8nQnY3B+1iNOk5rSgF1brkzZdW9NZEGh8uREO+GRen8j3sGxm4tAUqjo3L+O6svj5Ctw0
    3K7eAx212+sLmbPd/lzhoa9ZFp7h4urmR5oc45Loc1mMtipsCSWzRwx5w/mw
X-ME-Proxy: <xmx:h6woa3bxPQ70ohdsQ3Bp69pQJ3AK0rhzRVOxHd2P56V6P4RBRx_FHQ>
    <xmx:h6woa6rIPEUyXj7jHnADkgv5XzWT1p_GI8vXNEnKldiKbo1JlGQX6Q>
    <xmx:h6woa08ZjUHG8mJTMXc5D4NcomqXMysxebgpXc9qUkebkdqg3x7GpQ>
    <xmx:h6woax_Ko5Or4yk4E5yMBx9KRqk3LL6jGLocXxYtykVugNy1ty-zRA>
    <xmx:h6woa2iKCSWfBWM3fzvSCXKiU8ZVhmrjMspreu2a48zfKIYB8t25kA2T>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Sun, 20 Dec 2026 23:35:19 -0500 (EST)
Message-ID: <2a56ead6-ec72-4156-9a96-9e8054d71ed5@sandeen.net>
Date: Sun, 20 Dec 2026 22:35:18 -0600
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
Subject: Re: [BUG] xfs: slab-out-of-bounds read in xlog_recover_add_to_trans()
To: linux-xfs@vger.kernel.org
References: <457C6F4F-7D3A-413E-91F9-A6DD053F4D77@m.fudan.edu.cn>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <457C6F4F-7D3A-413E-91F9-A6DD053F4D77@m.fudan.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/18/26 11:20 AM, 胡焜 wrote:
> Hi Carlos,
> 
> I ran into a 2-byte slab-out-of-bounds read in xlog_recover_add_to_trans()
> while mounting a crafted XFS image on next-20261217 (4ec6bc80cce1).

I believe this problem has been fixed in Dave's log validation work, i.e.

https://git.kernel.org/pub/scm/linux/kernel/git/dgc/linux-xfs.git/log/?h=log-verification-2

If you have time to run your reproducer against that work, that'd
be great (and if you are looking for other similar issues with log replay,
it might be better to evaluate that codebase instead of current xfs-linux.)

thanks for the report!
-Eric

> In xlog_recover_add_to_trans(), the region buffer is allocated with
> xlog_kvmalloc(len) at fs/xfs/xfs_log_recover.c:2207 and then cast to
> struct xfs_inode_log_format *. When item->ri_total == 0, line 2223
> reads in_f->ilf_size (2 bytes at offset 2) without checking that len
> is large enough. With a 1-byte region, KASAN catches a 2-byte read
> past the 1-byte allocation.
> 
> Tested on:
>   linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
>   x86_64 QEMU, gcc 11.5.0
> 
> Config & reproducer:
>   https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261217.config
>   https://raw.githubusercontent.com/pghk13/poc/main/xfs-xlog_recover_add_to_trans/repro.c
> 
>   gcc -O2 -pthread repro.c -o repro && ./repro
> 
> KASAN report:
> 
> BUG: KASAN: slab-out-of-bounds in xlog_recover_add_to_trans (fs/xfs/xfs_log_recover.c:2223)
> Read of size 2 at addr ff1100000b146d82 by task poc/249
> 
> CPU: 0 UID: 0 PID: 249 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 PREEMPT(lazy)
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> __asan_report_load2_noabort (mm/kasan/report_generic.c:379)
> xlog_recover_add_to_trans (fs/xfs/xfs_log_recover.c:2223)
> xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2311)
> xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2463)
> xlog_recover_process_data (fs/xfs/xfs_log_recover.c:2508)
> xlog_recover_process (fs/xfs/xfs_log_recover.c:2957)
> xlog_do_recovery_pass (fs/xfs/xfs_log_recover.c:3255)
> xlog_do_log_recovery (fs/xfs/xfs_log_recover.c:3342)
> xlog_do_recover (fs/xfs/xfs_log_recover.c:3379)
> xlog_recover (fs/xfs/xfs_log_recover.c:3504 (discriminator 1))
> xfs_log_mount (fs/xfs/xfs_log.c:621)
> xfs_mountfs (fs/xfs/xfs_mount.c:1051 (discriminator 4))
> xfs_fs_fill_super (fs/xfs/xfs_super.c:1999)
> get_tree_bdev_flags (fs/super.c:2111)
> get_tree_bdev (fs/super.c:2134)
> xfs_fs_get_tree (fs/xfs/xfs_super.c:2046)
> vfs_get_tree (fs/super.c:2171)
> fc_mount (fs/namespace.c:1295)
> do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
> path_mount (fs/namespace.c:4508)
> __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 fs/namespace.c:4725 fs/namespace.c:4725)
> </TASK>
> 
> Allocated by task 249:
>  __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
>  __kmalloc_noprof (include/linux/kasan.h:268 mm/slub.c:5601 mm/slub.c:5626)
>  xlog_recover_add_to_trans (include/linux/slab.h:988 fs/xfs/xfs_log_priv.h:711 fs/xfs/xfs_log_recover.c:2207)
>  xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2311)
>  xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2463)
>  xlog_recover_process_data (fs/xfs/xfs_log_recover.c:2508)
>  xlog_recover_process (fs/xfs/xfs_log_recover.c:2957)
>  xlog_do_recovery_pass (fs/xfs/xfs_log_recover.c:3255)
>  xlog_do_log_recovery (fs/xfs/xfs_log_recover.c:3342)
>  xlog_do_recover (fs/xfs/xfs_log_recover.c:3379)
>  xlog_recover (fs/xfs/xfs_log_recover.c:3504 (discriminator 1))
>  xfs_log_mount (fs/xfs/xfs_log.c:621)
>  xfs_mountfs (fs/xfs/xfs_mount.c:1051 (discriminator 4))
>  xfs_fs_fill_super (fs/xfs/xfs_super.c:1999)
>  get_tree_bdev_flags (fs/super.c:2111)
>  get_tree_bdev (fs/super.c:2134)
>  xfs_fs_get_tree (fs/xfs/xfs_super.c:2046)
>  vfs_get_tree (fs/super.c:2171)
>  fc_mount (fs/namespace.c:1295)
>  do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
>  path_mount (fs/namespace.c:4508)
>  __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 fs/namespace.c:4725 fs/namespace.c:4725)
> 
> The buggy address belongs to the object at ff1100000b146d80
> which belongs to the cache kmalloc-part-14-8 of size 8
> The buggy address is located 1 bytes to the right of
> allocated 1-byte region [ff1100000b146d80, ff1100000b146d81)
> 
> The buggy address belongs to the physical page:
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xff1100000b146a40 pfn:0xb146
> 
> Memory state around the buggy address:
>  ff1100000b146c80: fc fc fc fc fa fc fc fc fa fc fc fc fa fc fc fc
>  ff1100000b146d00: fa fc fc fc fc fc fc fc fa fc fc fc fa fc fc fc
>> ff1100000b146d80: 01 fc fc fc fa fc fc fc fc fc fc fc fa fc fc fc
>                    ^
>  ff1100000b146e00: fa fc fc fc fc fc fc fc fa fc fc fc fa fc fc fc
>  ff1100000b146e80: fa fc fc fc fa fc fc fc fa fc fc fc fa fc fc fc
> 
> Thanks,
> Kun Hu

