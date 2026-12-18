Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614460;
	b=wl4VD1R8A5X4shF3anWOqwZNU1+g+kUgl4HWvFrq9q3N6XH1rlawZyiRMgHbOkt59+MK
	 atQr6SgUfSgffN4sZqFaiDXhW9894BDcodfpNoCvBTBZsfA0iwVVdCs607JwS5D0lk7T2
	 BdjuQZvJbG7jVj/XuKKnMG3DYYqGZCsNDywH6ligHl+ANeSl/zgT4Va2H6Yp0swp5LT1w
	 7AZ61EuWHW2uhJg7WDBOwxN+KprjKAYvjFKfg0K3S+Mg9zLjhtawzG9ibPMfQVIPC8Rth
	 2fhW22/fIHeIihgYhc1ov/RKDTqaqUendiboBpvV9bs8LI7RSdOQuym58I7dQcBv7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614460;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=dY85fHmMChPl8FUcQfxUdRLZyHOWIHdkkqTEJ9preKI=;
	b=XTIQH+b33pWk6lT7v0eescVQoG4lsWP+2GMNJHt9NFKwR3ZcWB+2UW7KGeIYiQvZsbON
	 P8AxgJP/pfC3eHR1gLqwToJ7shVdSbh00sOdr7W47VAUKy4s90eXrbF08JEOX1JYYz6nh
	 w1mTJYkRquO0k8mmocGu1JgKW2EOupR9IKxyl5Uk/ftFGYyU6zc2id/Qn8ZnTfbU5bqN+
	 qpMvZOUuQ41GdFEqxr6Nv/YQIpyGQ+lEVl9z4m8PxWvL3RCZU6RBa1n7T482e4VQT4tXL
	 lFqYF1rS0L/wBWIbf++23MRGh6lfZI5JpD7v6kU6sJ49utIHyqXQqa0ThndGI9WzXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=fCzODCBe;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1116073A1E;
	Fri, 18 Dec 2026 17:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1116073A1E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=fCzODCBe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797614435;
	bh=dY85fHmMChPl8FUcQfxUdRLZyHOWIHdkkqTEJ9preKI=;
	h=From:Mime-Version:Subject:Message-Id:Date:To;
	b=fCzODCBe5t7NwnFExe+lZUOe7JkUpXEgH/3CzUkYQUn8Z8htfoARzL0dY4MO9tXkO
	 lFRzkcc3C/84/Xb4p5S8jVYjlYf00UdcaedkC5XD0nVIAUV8nZ+9Q2RB4af4au3ON3
	 E5Jzv1bEoDd/6ou/2mIcYBPuVayViHCPY0Q72oKE=
X-QQ-mid: zesmtpsz6t1797614431ta7090471
X-QQ-Originating-IP: Sq8yFkgryOhE30UnYBVsRFaZsntbW/pSov4LDy/+0hs=
Received: from smtpclient.apple ( [114.94.184.153])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 01:20:29 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6354160954011806979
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
Subject: [BUG] xfs: slab-out-of-bounds read in xlog_recover_add_to_trans()
Message-Id: <457C6F4F-7D3A-413E-91F9-A6DD053F4D77@m.fudan.edu.cn>
Date: Sat, 19 Dec 2026 01:20:18 +0800
Cc: linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
To: Carlos Maiolino <cem@kernel.org>
X-Mailer: Apple Mail (2.3864.700.51.1.1)
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OAVDFi9GVPS7zD+DRXVBGwse5x+11jD1TBrlkwEsNPWVJ6dt561u1Svd
	fKq5LhWZDRqTEi8Jt2QIK/fozxd4A+LeeF8mVAiDcsmRPpSIhiDoRo/tjaj4Tp5ylFfLQnv
	PBMxOnvD55BvbtJNg9RO7OeE5I+1e/5ldiAPgxud6VWfyGu/BB6kszwBXf0Sne+LxcoLXfi
	utlQ1KqJlGXP6V7kWQ4R+oC0R7CLONHl9Dac+8JnRQZ6u8I5PDSUNAGBj98gIweIBPM0coa
	G7eV25Tv22Dj0hOUekMdtgyzvKtoYC98I5PYValMQuUNi/eh7xUKRK1KjkYj41hsh+K/EoK
	k0NhmkfGMflN50UoeXI9HpIWjxrZ6NGjy4tOH5aJEgIkqIIwR+Is6DhY0EToRLMOT5KHyD0
	MmmYcqoodByx9K3TqTFe0hfftWyixUXaROyjTtIK7CHmITbbNKlokrBglE8BT2kTKuIexGJ
	/cwnWz343f3Yw88rbUQDpNKWGtbSPXL7YlpqEDpGssxYEW496vRLN0XL7KKQpcmY8f2+NIY
	7gry6EGAex+oB4YdnKOWqQFH/GDkzBozuy4DTh/i1l1bRhcElPHIGAcBQShQchDzhqqAhPj
	vcxVxuNRSUy+s/Mor03YMsbhrf1nVTrG3rznYoz3C3ibd1bqKkpkoryzdlAxpfruZOqERya
	SanSOvye1W+XGV/STXq2tCfXTW+gCrl1EBHzBgGEqc+t2be+ohRHQMyC1HHz0wlseA4jjDS
	zBBB1mE/48Geg/D7wV7H+cD1Tm8LfLzykCM6BjaOLYVCWSIqj1qlmFUtQjdZiva2tN6n9kl
	DXmFkju3DQ0gnyX4ljjGJEBAY/kubsMsMEldSSynDUe+91uM9Scm+hB7Yd75mOHlCUIIH7Z
	yy7P7Qls7b9JZwICbNK217JmKnxBJBToqhPTmYxkK11YnOFacBQop4T+CwgHYlZGj6FSzC1
	t0SompNK636W3x6m8HUIvhUYqUsqxqx8mIGB0lQ6VFh6+4X/6ni+NfgFt
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Hi Carlos,

I ran into a 2-byte slab-out-of-bounds read in =
xlog_recover_add_to_trans()
while mounting a crafted XFS image on next-20261217 (4ec6bc80cce1).

In xlog_recover_add_to_trans(), the region buffer is allocated with
xlog_kvmalloc(len) at fs/xfs/xfs_log_recover.c:2207 and then cast to
struct xfs_inode_log_format *. When item->ri_total =3D=3D 0, line 2223
reads in_f->ilf_size (2 bytes at offset 2) without checking that len
is large enough. With a 1-byte region, KASAN catches a 2-byte read
past the 1-byte allocation.

Tested on:
  linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
  x86_64 QEMU, gcc 11.5.0

Config & reproducer:
  =
https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20261=
217.config
  =
https://raw.githubusercontent.com/pghk13/poc/main/xfs-xlog_recover_add_to_=
trans/repro.c

  gcc -O2 -pthread repro.c -o repro && ./repro

KASAN report:

BUG: KASAN: slab-out-of-bounds in xlog_recover_add_to_trans =
(fs/xfs/xfs_log_recover.c:2223)
Read of size 2 at addr ff1100000b146d82 by task poc/249

CPU: 0 UID: 0 PID: 249 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 =
PREEMPT(lazy)
Call Trace:
<TASK>
dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
print_address_description.constprop.0 (mm/kasan/report.c:378)
print_report (mm/kasan/report.c:482)
kasan_report (mm/kasan/report.c:595)
__asan_report_load2_noabort (mm/kasan/report_generic.c:379)
xlog_recover_add_to_trans (fs/xfs/xfs_log_recover.c:2223)
xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2311)
xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2463)
xlog_recover_process_data (fs/xfs/xfs_log_recover.c:2508)
xlog_recover_process (fs/xfs/xfs_log_recover.c:2957)
xlog_do_recovery_pass (fs/xfs/xfs_log_recover.c:3255)
xlog_do_log_recovery (fs/xfs/xfs_log_recover.c:3342)
xlog_do_recover (fs/xfs/xfs_log_recover.c:3379)
xlog_recover (fs/xfs/xfs_log_recover.c:3504 (discriminator 1))
xfs_log_mount (fs/xfs/xfs_log.c:621)
xfs_mountfs (fs/xfs/xfs_mount.c:1051 (discriminator 4))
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

Allocated by task 249:
 __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
 __kmalloc_noprof (include/linux/kasan.h:268 mm/slub.c:5601 =
mm/slub.c:5626)
 xlog_recover_add_to_trans (include/linux/slab.h:988 =
fs/xfs/xfs_log_priv.h:711 fs/xfs/xfs_log_recover.c:2207)
 xlog_recovery_process_trans (fs/xfs/xfs_log_recover.c:2311)
 xlog_recover_process_ophdr (fs/xfs/xfs_log_recover.c:2463)
 xlog_recover_process_data (fs/xfs/xfs_log_recover.c:2508)
 xlog_recover_process (fs/xfs/xfs_log_recover.c:2957)
 xlog_do_recovery_pass (fs/xfs/xfs_log_recover.c:3255)
 xlog_do_log_recovery (fs/xfs/xfs_log_recover.c:3342)
 xlog_do_recover (fs/xfs/xfs_log_recover.c:3379)
 xlog_recover (fs/xfs/xfs_log_recover.c:3504 (discriminator 1))
 xfs_log_mount (fs/xfs/xfs_log.c:621)
 xfs_mountfs (fs/xfs/xfs_mount.c:1051 (discriminator 4))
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

The buggy address belongs to the object at ff1100000b146d80
which belongs to the cache kmalloc-part-14-8 of size 8
The buggy address is located 1 bytes to the right of
allocated 1-byte region [ff1100000b146d80, ff1100000b146d81)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 =
index:0xff1100000b146a40 pfn:0xb146

Memory state around the buggy address:
 ff1100000b146c80: fc fc fc fc fa fc fc fc fa fc fc fc fa fc fc fc
 ff1100000b146d00: fa fc fc fc fc fc fc fc fa fc fc fc fa fc fc fc
>ff1100000b146d80: 01 fc fc fc fa fc fc fc fc fc fc fc fa fc fc fc
                   ^
 ff1100000b146e00: fa fc fc fc fc fc fc fc fa fc fc fc fa fc fc fc
 ff1100000b146e80: fa fc fc fc fa fc fc fc fa fc fc fc fa fc fc fc

Thanks,
Kun Hu=
