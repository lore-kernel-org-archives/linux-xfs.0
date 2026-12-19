Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.22.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685252;
	b=iyWkFhbL4KJoFbT3e3BLscWrr3hEYHDaNsGxDnYudLY0zKsdyybSX58ubWmRpcrM54LS
	 fupy2NrWW192jD4x0J9wNnx5mMrxDieDIjChiZ3vH0xwhlyJVGtJdk1MOGQSzFwG8fJ/V
	 p+NbDlJ0R3h0If7h/WVJUlRIz0CpIcjrDRP/BmmF95yr7OXs+aqFFOpD5n0oyJIfX6mVL
	 vo9ZZ4YqCD2gSch73LiZFYuIsrRiOnnrKnUEMIwINLXfjIvguIHyBDLp2gsoTh71na34B
	 egZ4BR5dKq1s54gPzgUFlffzT+WWFv3QeQrPjmGAR+VjCSD9t6i9jZTMl/CTxnKgP2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685252;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=qlnB0HyG40o8HkxbS36sUefFaxh+OwuezYEZ7hrMOrM=;
	b=Y0AbSayYTImcbbJgCY9RknLI7voD502jn5Rvf9Q+9vIA8IUsPS+lDwkRn5km1Nh7UXmM
	 NU/fRNhmwqAmXDx4Q7NKby9WumAKq/vY1TWV9hA9SzvattcoHEeNOR+X6uqVSUCF68xer
	 0KCgfS2YqhEkmx8Iq0Nn7IS1zy0n0GNfI1gYzawr4a98UyeZgOVUafKDqp4K1go/Q0SSj
	 zr9HBx/rWBeS8DWocs/ni7ePwQlFovNjwV/m5RKKdTkTTwbMHpxvhWYSwxSfCLDmjK3i7
	 ecK0cx/1upJJlp8blnUjCzGdaMPL82MuQZ1VxQZS/L4W+TSVRxJabZivSwU6/blCfNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=VFby8aih;
	arc=none smtp.remote-ip=54.207.22.56
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E25C606A32F;
	Sat, 19 Dec 2026 13:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E25C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=VFby8aih
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797685219;
	bh=qlnB0HyG40o8HkxbS36sUefFaxh+OwuezYEZ7hrMOrM=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=VFby8aih4hOvGSAQMkyBiroeejIvCvMrJK18uqOuMHp5rWwk1pUxwdQKM9ZLXMgZ4
	 +KB6gm9Lyp9jcVZZ26Z8wVQJACoVfvRqeFiNKz54UTM6CqiyeYgFpRWXKVxpSQ+qSh
	 vDgegzYxSVPDC361NbZK7eWwtmNBTi9d/0IJ//bo=
X-QQ-mid: zesmtpgz7t1797685215t0740bb5b
X-QQ-Originating-IP: RWT/tE+gMVqZOnqN7VLdrIyVim+lGcUnGwuhazxIgNU=
Received: from smtpclient.apple ( [114.94.184.153])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 21:00:13 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2822924532284824928
From: =?utf-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.1\))
Subject: [BUG] xfs: slab-out-of-bounds read in xfs_btree_lookup_get_block()
Message-Id: <41033B0C-C61B-424C-837D-03CC3D12D178@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 21:00:02 +0800
Cc: linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Carlos Maiolino <cem@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: NBjdfkqVynM24mYMYJpEoGEqwGfdlhp8bU7MckmveRW4yQognVfsixmt
	pUkV3Ku4Uamu8qEhMOCS+ICAPRJ3v0HjwKLc23zOcawUdRtvbDdruu4rvw5+ddrnjYLdX0Z
	/SmPeZz8mKlIICYzRXvHR7IxBrzYjHj9mMnQCLU3cbFgd82P5ixHScz1l+DOE4gmqblVokf
	9C9PcyBVaxrgwWsOGzJG8RvFWN5VS2LiZC1+Cj9WbQrRZ3VIxJ2zgDmK6dtqiwxwOIlMqSp
	tsbfpYmGaWMMIaepJlrTYSPezUcZaQSbbv83p0Vo6KsTmRTm47vi90I+6QKjvBBVHMVnqq5
	mDf3ltqJYgIPAyJ/gyBD8tnAyy7+4kO9tSTs5Mb97ZdVA2AGKWmThu/AUBOS9U0On1XjDOJ
	f/6nlP+YNqElmDBzQdhwvwK+Rb/hYOMEkjluhLFPAgIL+D4+TZkDpAdwUb+IMyPO1OzPThg
	P77v62B0xh5ZV4a2pw3zlKdf7C+vp25r19k1JPWW/NdnH9UaPmRabttmTPfebAGRNKCmzs6
	L6WZXJAe0/0BOIV2BW7bXkEGodorgV9rcv4quFEHNnf7Jb2IHf6OY0Y3JJrO6YOMHu4XD12
	vt2TUnnFa4Edzstbc+Zi4PP5Z+uqu+aRseq8YaQumMI1vRXk9c3SkPrv4ZQQsg8T4sDAnR7
	IGE2fEN3TSzPRajEdXcB4p5DCJ+Diz8CsVcABlBhIizy3LjAOkOGcrhowte6JLsitvH+w57
	Yi3+KeEqZX+3tFZgM43FB9JSDrIRsxygQbG18OyFfBhWekt/+FVW/K5xQhoUQjxl/LNNULX
	q/0k4akaBmXtMdw6P/kONVUB39rxJh8pdDDI50mmTLAJEwStDczaRY2GU7eaqkLlw8nsDJ5
	XAwcOPRoumcmf7x5auUO/HMIPINhdb2yUToGNjJzwOQA6Ky/GDquLbs4X/XLlLwuf3HsW9E
	Zkqo9NNVeE5eX6a+fZ9iW2rexwMlVNspPFosYjE/LDPDse5fr4T/eIYbcCnxAzswvyA3LQz
	ouXii+jVoZmPLPZ7HD
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Hi Carlos,

Mounting a crafted XFS image triggers an 8-byte slab-out-of-bounds read
in xfs_btree_lookup_get_block() during mount-time CoW leftover recovery
on next-20261217 (4ec6bc80cce1).

During xfs_mountfs -> xfs_log_mount_finish -> xlog_recover_finish ->
xfs_reflink_recover_cow -> xfs_refcount_recover_cow_leftovers,
xfs_refcountbt_init_cursor() allocates a 216-byte cursor from
xfs_refcbt_cur. When xfs_btree_lookup() descends via
xfs_btree_lookup_get_block(), reading cur->bc_levels[level].bp at
fs/xfs/libxfs/xfs_btree.c:1898 accesses 8 bytes right past the end of
the allocated cursor object.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/xfs-xfs_btree_lookup_get=
_block/repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-out-of-bounds in xfs_btree_lookup_get_block.part.0 =
(fs/xfs/libxfs/xfs_btree.c:1898)
Read of size 8 at addr ffff888101f2adf8 by task poc/255

CPU: 0 UID: 0 PID: 255 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load8_noabort (mm/kasan/report_generic.c:381)
xfs_btree_lookup_get_block.part.0 (fs/xfs/libxfs/xfs_btree.c:1898)
xfs_btree_lookup (fs/xfs/libxfs/xfs_btree.c:2058 =
fs/xfs/libxfs/xfs_btree.c:2018)
xfs_btree_simple_query_range (fs/xfs/libxfs/xfs_btree.c:5056)
xfs_btree_query_range (fs/xfs/libxfs/xfs_btree.c:5296)
xfs_refcount_recover_cow_leftovers (fs/xfs/libxfs/xfs_refcount.c:2049)
xfs_reflink_recover_cow (fs/xfs/xfs_reflink.c:1118)
xlog_recover_finish (fs/xfs/xfs_log_recover.c:3562)
xfs_log_mount_finish (fs/xfs/xfs_log.c:700)
xfs_mountfs (fs/xfs/xfs_mount.c:1178)
xfs_fs_fill_super (fs/xfs/xfs_super.c:1999)
get_tree_bdev_flags (fs/super.c:2111)
get_tree_bdev (fs/super.c:2134)
xfs_fs_get_tree (fs/xfs/xfs_super.c:2046)
vfs_get_tree (fs/super.c:2171)
fc_mount (fs/namespace.c:1295)
do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
path_mount (fs/namespace.c:4508)
__x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 =
fs/namespace.c:4725 fs/namespace.c:4725)
</TASK>

Allocated by task 255:
 __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
 kmem_cache_alloc_noprof (include/linux/kasan.h:258 mm/slub.c:4769 =
mm/slub.c:5093 mm/slub.c:5107)
 xfs_refcountbt_init_cursor (fs/xfs/libxfs/xfs_btree.h:688 =
fs/xfs/libxfs/xfs_refcount_btree.c:366)
 xfs_refcount_recover_cow_leftovers (fs/xfs/libxfs/xfs_refcount.c:2045)
 xfs_reflink_recover_cow (fs/xfs/xfs_reflink.c:1118)
 xlog_recover_finish (fs/xfs/xfs_log_recover.c:3562)
 xfs_log_mount_finish (fs/xfs/xfs_log.c:700)
 xfs_mountfs (fs/xfs/xfs_mount.c:1178)
 xfs_fs_fill_super (fs/xfs/xfs_super.c:1999)
 get_tree_bdev_flags (fs/super.c:2111)
 get_tree_bdev (fs/super.c:2134)
 xfs_fs_get_tree (fs/xfs/xfs_super.c:2046)
 vfs_get_tree (fs/super.c:2171)
 fc_mount (fs/namespace.c:1295)
 do_new_mount (fs/namespace.c:4081 fs/namespace.c:4157)
 path_mount (fs/namespace.c:4508)
 __x64_sys_mount (fs/namespace.c:4521 fs/namespace.c:4748 =
fs/namespace.c:4725 fs/namespace.c:4725)

The buggy address belongs to the object at ffff888101f2ad20
which belongs to the cache xfs_refcbt_cur of size 216
The buggy address is located 0 bytes to the right of
allocated 216-byte region [ffff888101f2ad20, ffff888101f2adf8)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 =
pfn:0x101f2a

Memory state around the buggy address:
 ffff888101f2ac80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888101f2ad00: fc fc fc fc 00 00 00 00 00 00 00 00 00 00 00 00
>ffff888101f2ad80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
                                                                ^
 ffff888101f2ae00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
 ffff888101f2ae80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc

Thanks,
Kun=
