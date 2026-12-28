Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446707;
	b=DOtkzlx5XvkBPTzo+uMV89x9OOS3eRaTQF5nxP1kKcLUrKuCQwuU+7XkfnQaI+N/lMVl
	 WPwPqX0STY6VFBFF09rZl4wqVSXA/aZvI5gHyG8H7S0h0V535doDDiLBeU3P4dyUHqdLT
	 Qm1TY4DwjBOo8Gorc7uN7tf2dh+96I5vneD7kPKSEcTo3MMYM9ZLx26qBZg2RQSPfZNHl
	 dyiYKhdd0AjZYRv+k9Gd+Z2AdpSPM/Z/drg7VvR1wDPDhTBkgWNRJQWpgwtlUSQBUB8OY
	 6dZowYiGybQihefUzNX6nQgG6y+KkMdiU3vwMNHTWXMAGx+upEaCbsFEVmvXB4Ky5Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446707;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qawL7LBI8yW1rrx69qre9Uvt9eAz0HJyYSxppMINk6Y=;
	b=OeMILsi2VUDBtSTipEMFTeWiZSQRLhR3lsQmeZ2tAY1DuWnWYeV3YylsOqGm5NgtPEdH
	 TGqMr9TqNRzVkWctgp0by/fR3UmvuB3K2fRI6dlXvOOwUl0fWQLpA8R0EBVLAtXtu/xkD
	 wyttIMAbeu3JDDzRdSM2ykzowzIhL6YszXCsScHSegsv49KuLseQzYbagjTXjv91BjvFJ
	 5Egto5ELyAD2vJ99ugkcSPyj0XL9jZ/eovfPq/wewSz85hUgHrAsWy02+OcI37F2fS7zE
	 hBDeKPssCno3Qx9oI4oyz3r6f5v2FNWa5fIF5AokDeOlLj70Noz4PXsGCczWmk8S0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ghi4CWAz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F88606A31F;
	Mon, 28 Dec 2026 08:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ghi4CWAz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F901F000D9;
	Mon, 28 Dec 2026 08:31:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798446706;
	bh=qawL7LBI8yW1rrx69qre9Uvt9eAz0HJyYSxppMINk6Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ghi4CWAzUaKNfcgFDWwZZgzJMF4xkl5T6TsqYLDNYiPkGZCSPAyU4W6MjOUbHS+Ov
	 izdjn8+DKUrZ7aWK8deqKMvtmpw3tYzxlpp09AJhGw5raH1wefRI4KKvyAGmmXULnh
	 nlzwp6oLxhghOidcL3h9NFUVnIDwx18Ok+jJpAaSKZJlAK53g4Es/vSpiWMFHDNSLZ
	 SF+B0zSp5sXZ6lIfC5cb6SCgZfcSoZGs4mBPwYqXIW0akyTLVr2rtNapNm8lJ51NNJ
	 iorJx3DQfKwhQhMR4Y4p+YwDb5JvSObc/W1IMxP0P9ZWewYRy54VOK2v6pLcHNaucX
	 LqjOT8JY06kzQ==
Date: Mon, 28 Dec 2026 09:31:42 +0100
From: Carlos Maiolino <cem@kernel.org>
To: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] xfs: slab-out-of-bounds read in
 xfs_btree_lookup_get_block()
Message-ID: <azIebjOYOZAJtHpq@cronus.toxiclabs.cc>
References: <41033B0C-C61B-424C-837D-03CC3D12D178@m.fudan.edu.cn>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <41033B0C-C61B-424C-837D-03CC3D12D178@m.fudan.edu.cn>

On Sat, Dec 19, 2026 at 09:00:02PM +0800, 胡焜 wrote:
> Hi Carlos,
> 
> Mounting a crafted XFS image triggers an 8-byte slab-out-of-bounds read
> in xfs_btree_lookup_get_block() during mount-time CoW leftover recovery
> on next-20261217 (4ec6bc80cce1).
> 
> During xfs_mountfs -> xfs_log_mount_finish -> xlog_recover_finish ->
> xfs_reflink_recover_cow -> xfs_refcount_recover_cow_leftovers,
> xfs_refcountbt_init_cursor() allocates a 216-byte cursor from
> xfs_refcbt_cur. When xfs_btree_lookup() descends via
> xfs_btree_lookup_get_block(), reading cur->bc_levels[level].bp at
> fs/xfs/libxfs/xfs_btree.c:1898 accesses 8 bytes right past the end of
> the allocated cursor object.
> 
> Tested on:
>   linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
>   x86_64 QEMU, gcc 11.5.0

Did you try older versions?

> 
> Config & reproducer:
>   https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261217.config
>   https://raw.githubusercontent.com/pghk13/poc/main/xfs-xfs_btree_lookup_get_block/repro.c
> 
>   gcc -O2 -pthread repro.c -o repro && ./repro
> 
> KASAN report:
> 
> BUG: KASAN: slab-out-of-bounds in xfs_btree_lookup_get_block.part.0 (fs/xfs/libxfs/xfs_btree.c:1898)
> Read of size 8 at addr ffff888101f2adf8 by task poc/255
> 
> CPU: 0 UID: 0 PID: 255 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 PREEMPT(lazy)
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> __asan_report_load8_noabort (mm/kasan/report_generic.c:381)
> xfs_btree_lookup_get_block.part.0 (fs/xfs/libxfs/xfs_btree.c:1898)
> xfs_btree_lookup (fs/xfs/libxfs/xfs_btree.c:2058 fs/xfs/libxfs/xfs_btree.c:2018)
> xfs_btree_simple_query_range (fs/xfs/libxfs/xfs_btree.c:5056)
> xfs_btree_query_range (fs/xfs/libxfs/xfs_btree.c:5296)
> xfs_refcount_recover_cow_leftovers (fs/xfs/libxfs/xfs_refcount.c:2049)
> xfs_reflink_recover_cow (fs/xfs/xfs_reflink.c:1118)
> xlog_recover_finish (fs/xfs/xfs_log_recover.c:3562)
> xfs_log_mount_finish (fs/xfs/xfs_log.c:700)
> xfs_mountfs (fs/xfs/xfs_mount.c:1178)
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
> Allocated by task 255:
>  __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
>  kmem_cache_alloc_noprof (include/linux/kasan.h:258 mm/slub.c:4769 mm/slub.c:5093 mm/slub.c:5107)
>  xfs_refcountbt_init_cursor (fs/xfs/libxfs/xfs_btree.h:688 fs/xfs/libxfs/xfs_refcount_btree.c:366)
>  xfs_refcount_recover_cow_leftovers (fs/xfs/libxfs/xfs_refcount.c:2045)
>  xfs_reflink_recover_cow (fs/xfs/xfs_reflink.c:1118)
>  xlog_recover_finish (fs/xfs/xfs_log_recover.c:3562)
>  xfs_log_mount_finish (fs/xfs/xfs_log.c:700)
>  xfs_mountfs (fs/xfs/xfs_mount.c:1178)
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
> The buggy address belongs to the object at ffff888101f2ad20
> which belongs to the cache xfs_refcbt_cur of size 216
> The buggy address is located 0 bytes to the right of
> allocated 216-byte region [ffff888101f2ad20, ffff888101f2adf8)
> 
> The buggy address belongs to the physical page:
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x101f2a
> 
> Memory state around the buggy address:
>  ffff888101f2ac80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>  ffff888101f2ad00: fc fc fc fc 00 00 00 00 00 00 00 00 00 00 00 00
> >ffff888101f2ad80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
>                                                                 ^
>  ffff888101f2ae00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>  ffff888101f2ae80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> 
> Thanks,
> Kun
