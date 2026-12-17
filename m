Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507040;
	b=IETJEjc+54kJN4RjiHK9f8pGAORSdKiTOVGNk/9gWP56/EeJCzhfm9cVepSfa5UacYHY
	 1/GDqz79X1yBtaK3Ssz2Ii8v/cZ3PeqGUX2j6shaEvkNzgcDSc8FpmAOtwU7lW2YXcGow
	 mJZodXind9ugKN2VJpB0bHVGaCbcClCfSghnedYLu27zmJOfzEFhrXUx5NuivRhA6Wn2T
	 Z6R8jxOSeLu/6IITOku+zmkWCZ9Y9bjmVRBFRScRwh1305wPxKikxNc3PDg1PmFIqalPK
	 dOOucuNR2C0J3J3pH/tNTu+4gZhe6nVaZXwSO3QQgL3ojCnAZ5noPssn+7KMvkkbSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507040;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:From:To:Subject:
	 In-Reply-To:References:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=iVvtX/Av8n6F9VHNk/BfhfhacQv1FfXv8JMCKcBsOWk=;
	b=3ruPSMuqxYoes0uXhy9ePgs7F4daRvgjZbuE12rFMKbetyh4i+UR2c0suk0Q6xzFByYj
	 roptUmdoRhnS00/ndurjnX7PmnHiSh7wwNVZhAflSEbYvGoVAJyy105c3HWdtAsuBTp+W
	 cG2vP+/VOLuvf0CrnNGFHOt0Zqst8X9z+KuXnd5k0WcdBQQzVL2T8IwjVbT7MNg1ythhu
	 ZMs7qFcHK3ayKsP6iXMgNdCUi8fxHwc2ALlCTxPB5SKYcPF+WLY6bMuGVBfAQIqOhayCI
	 kSdHs3XsthjjU+96vAiwZQ/v4ShSBBzFR+AxVh2yhScvoS8uhqw53XwBeKj4BRWgiHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=e16-tech.com;
	spf=pass smtp.mailfrom=e16-tech.com;
	arc=none smtp.remote-ip=115.124.28.56
Received: from out28-56.mail.aliyun.com (out28-56.mail.aliyun.com [115.124.28.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBDF606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 11:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=e16-tech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e16-tech.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.05138238|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00309601-0.000161731-0.996742;FP=572037376678422204|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=wangyugui@e16-tech.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kQ3z13V_1797507025;
Received: from 192.168.2.112(mailfrom:wangyugui@e16-tech.com fp:SMTPD_---.kQ3z13V_1797507025 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 19:30:25 +0800
Date: Thu, 17 Dec 2026 19:30:26 +0800
From: Wang Yugui <wangyugui@e16-tech.com>
To: Christoph Hellwig <hch@infradead.org>,
 linux-xfs@vger.kernel.org
Subject: Re: xfstests generic/323 failed on xfs of 7.4.0-rc7
In-Reply-To: <20261216222044.E1FA.409509F4@e16-tech.com>
References: <ayKK52lqtKLn3fpt@infradead.org> <20261216222044.E1FA.409509F4@e16-tech.com>
Message-Id: <20261217193025.5279.409509F4@e16-tech.com>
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

> Hi,
> 
> > On Wed, Dec 16, 2026 at 01:06:16PM +0800, Wang Yugui wrote:
> > >      filename: 'aio-testfile'
> > >      All threads spawned
> > >     +140508024268352: Failed to open file '/mnt/test/aio-testfile'
> > >     +140513277638208: Failed to open file '/mnt/test/aio-testfile'
> > >     +140508024268352: Failed to open file '/mnt/test/aio-testfile'
> > >     +140513277638208: Failed to open file '/mnt/test/aio-testfile'
> > >     ...
> > >     (Run 'diff -u /usr/hpc-bio/xfstests/tests/generic/323.out /usr/hpc-bio/xfstests/results//generic/323.out.bad'  to see the entire diff)
> > > check: possible mount failures (see /usr/hpc-bio/xfstests/results//generic/323.mountfail)
> > > Ran: generic/323
> > > Failures: generic/323
> > > Failed 1 of 1 tests
> > 
> > I do not see this with the current mainline kernel, which has a few 
> > more commits than -rc7.
> 
> Thanks for the reply.
> 
> It seems that  the error of '_scsih_ublock_io_device_wait: device_offlined'
> happed before xfs error.

After a ssd firmware upgrade, this issue does not happen again.

so let's close this issue as a ssd firmware bug.

Best Regards
Wang Yugui (wangyugui@e16-tech.com)
2026/12/17

