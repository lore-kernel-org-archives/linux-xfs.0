Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430857;
	b=fBACLga/YczFTM1VoMYviFlTg2FnzCgU01skZOioKotlYzhndJ4VK+K9NS/ILzVeYrdX
	 IOIYazuwYju+U/uY5jxnU2IGHXmhWNyjJsV6fQyrnk9o0CydpgbXhr1QnmeKwrRZg7Ofj
	 7TJtFhLq318GDC+IQ13LmzqUXqvyeUa9YfSnVi8PFQ0KVrOz2LAqyzUGEKLiqYobQw/Ih
	 gnGsIvBOEyh6oMcEa4RHy8JKMRfLx7PdnN/JyJ6rIpTZj545ad/+iOX2jehddXOppV0XI
	 guzFaw87cNAHXvkFEgiW2W/+Kcq5zPJp4FPb6MxYteikJiTLpE+FA/7/d2GhcoWpiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430857;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:From:To:Subject:Cc:
	 In-Reply-To:References:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=zrCcKiFS4oaxpZqZ07YHDOPdL6C18aPiZry01eW0nAk=;
	b=wU1bA6F84JCyN/WNxRz7+GmaAgRdfaDr9XpzZYztNnDqWzRSbXYX4VRuYvFQ55DdVViI
	 AYSx2ZKSnV/irY6HJacxyJyznKmK8u6TG+DgCPg9HmwoUBLp22I/ipRaTuQS1ykhMYWj6
	 PKd96rTX/3dtOlW+17Pb5rEzxUsUFNnGK3fb9lpdUPiqYY9/AyKbsIRUzdlE9Tn8Ot4zR
	 9WJF5AtnkpJmxm5KOKCQ/L3uDqIdWfRg0XlODYH9tV9hkb1KmmPE0R0CPa9ioOKVxVudP
	 tOO0ed+6jG+sVmPDzUFEU4exZKSNwrCn7ynDY1trNBEXIxLNyAQ5AplZD9CIseZn8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=e16-tech.com;
	spf=pass smtp.mailfrom=e16-tech.com;
	arc=none smtp.remote-ip=115.124.28.86
Received: from out28-86.mail.aliyun.com (out28-86.mail.aliyun.com [115.124.28.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF48606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 14:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=e16-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e16-tech.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04436271|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00488582-0.000355992-0.994758;FP=572375268198041340|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=wangyugui@e16-tech.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kPO6DC-_1797430843;
Received: from 192.168.2.112(mailfrom:wangyugui@e16-tech.com fp:SMTPD_---.kPO6DC-_1797430843 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 16 Dec 2026 22:20:44 +0800
Date: Wed, 16 Dec 2026 22:20:45 +0800
From: Wang Yugui <wangyugui@e16-tech.com>
To: Christoph Hellwig <hch@infradead.org>
Subject: Re: xfstests generic/323 failed on xfs of 7.4.0-rc7
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <ayKK52lqtKLn3fpt@infradead.org>
References: <20261216130616.7B19.409509F4@e16-tech.com> <ayKK52lqtKLn3fpt@infradead.org>
Message-Id: <20261216222044.E1FA.409509F4@e16-tech.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
X-Mailer: Becky! ver. 2.85.02 [en]

Hi,

> On Wed, Dec 16, 2026 at 01:06:16PM +0800, Wang Yugui wrote:
> >      filename: 'aio-testfile'
> >      All threads spawned
> >     +140508024268352: Failed to open file '/mnt/test/aio-testfile'
> >     +140513277638208: Failed to open file '/mnt/test/aio-testfile'
> >     +140508024268352: Failed to open file '/mnt/test/aio-testfile'
> >     +140513277638208: Failed to open file '/mnt/test/aio-testfile'
> >     ...
> >     (Run 'diff -u /usr/hpc-bio/xfstests/tests/generic/323.out /usr/hpc-bio/xfstests/results//generic/323.out.bad'  to see the entire diff)
> > check: possible mount failures (see /usr/hpc-bio/xfstests/results//generic/323.mountfail)
> > Ran: generic/323
> > Failures: generic/323
> > Failed 1 of 1 tests
> 
> I do not see this with the current mainline kernel, which has a few 
> more commits than -rc7.

Thanks for the reply.

It seems that  the error of '_scsih_ublock_io_device_wait: device_offlined'
happed before xfs error.

[13965.464520] XFS (sdb1): blocksize=4096 blocks=3145472 rtblocks=0 rtextsize=1
[13971.258668] sd 0:0:1:0: device_block, handle(0x000a)
[13972.755799] TEST_UNIT_READY: handle(0x000a) lun(0)
[13972.758665] sd 0:0:1:0: _scsih_ublock_io_device_wait: device_offlined, handle(0x000a)
[13972.761427] sd 0:0:1:0: enclosure logical id (0x5f8b1560bbb82900), slot(3)
[13972.771237] sd 0:0:1:0: rejecting I/O to offline device
[13972.773912] I/O error, dev sdb, sector 3712 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.776634] I/O error, dev sdb, sector 3840 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.779337] I/O error, dev sdb, sector 3968 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.782036] I/O error, dev sdb, sector 4096 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.784726] I/O error, dev sdb, sector 4224 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.787395] I/O error, dev sdb, sector 4480 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.790041] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.792664] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.795245] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.797757] I/O error, dev sdb, sector 2944 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13972.805767] sdb1: writeback error on inode 67, offset 1048576, sector 2560
[13977.775317] blk_print_req_error: 276919 callbacks suppressed
[13977.775319] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775321] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775389] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775408] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775420] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775422] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775431] I/O error, dev sdb, sector 2944 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775430] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775441] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13977.775443] I/O error, dev sdb, sector 3072 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781300] blk_print_req_error: 240550 callbacks suppressed
[13982.781305] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781318] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781339] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781375] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781396] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781415] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781435] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781451] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781467] I/O error, dev sdb, sector 2944 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13982.781485] I/O error, dev sdb, sector 2944 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784314] blk_print_req_error: 268038 callbacks suppressed
[13987.784318] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784371] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784373] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784377] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784378] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784390] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784394] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784405] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784405] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13987.784407] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.785330] blk_print_req_error: 283686 callbacks suppressed
[13992.785334] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.785652] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786281] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786284] I/O error, dev sdb, sector 2560 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786297] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786308] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786309] I/O error, dev sdb, sector 2688 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786320] I/O error, dev sdb, sector 2944 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786327] I/O error, dev sdb, sector 2816 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13992.786329] I/O error, dev sdb, sector 3072 op 0x0:(READ) flags 0x8800 phys_seg 16 prio class 2
[13995.873330] XFS (sdb1): log I/O error -5
[13995.874614] XFS (sdb1): Filesystem has been shut down due to log error (0x2).
[13995.875875] XFS (sdb1): Please unmount the filesystem and rectify the problem(s).
[14025.632137] XFS (sdb1): Unmounting Filesystem 5cda5872-d25f-4f88-8326-51fcd07ad245
[14025.664156] /dev/sdb1: Can't open blockdev
[14025.704162] /dev/sdb1: Can't open blockdev


I will test it with other disk on other server.

Best Regards
Wang Yugui (wangyugui@e16-tech.com)
2026/12/16

