Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425903;
	b=wf5BVdSZbPQr5/RMa5oNszLQZnAy3O87nJIsDyDlTYX1+rbpcs8AyDImxc4VEw8ccnkX
	 1fQvW5E4P2eCXyiSY9PeZEWpnJvRAkmGNib6MLxUxFcd6jW4YqyZ5NHX/Y/Z75The9k9N
	 uKKpkQyaWVE8dwbYgeRGXvU8ainG2dPS7TNMOkJ5wIn7t+aPD0Fdb3rpTnMH3mbWdyry3
	 6nnVGAV3vHXdP7JITCY4asq2hvbOxIEiHoiR38iQKtlT1+eTvYTKqFhxh3MeGZpitSygi
	 NCrnKSS1+anN7Psfk8o1j8beBgFB1Zf9qcFs2Ix9pdoHlZseZGU30S9R56UG5QjDe+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425903;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=uzanCmawuSV2QQrcpcNX+NjWRuAdVyHZ2nzFOHRDCQc=;
	b=pIy/+sGmZADKKcqIlGWLahT3+CoCA8MxhqBw0X1F1yiemq7wVudoNO+Vc7uez4QGlOrn
	 ADI7ilnHatLVEvlxslb46bL6boaQQTEdZZJ95eofL5jQDdd2KOdgGzwL7oCdOW9FLJz08
	 E3T60zxHFrS6s0PM66TjSFeXTBpHhsO+zrFsoiEyrcMvUtcOarajB6XWZF8YkBTnJlZBc
	 PTGjFbHiPuYPs0Z9PmCbCa4LoJJupHmbo0P6gWc4WpKsF4ECBX0MDnb42eQzCWFHN8154
	 BT4I2k7MzWrQCh00Gx3qWLiDGuzLrI569K6W/jX5L34I6oc3ckmpMaxJkTsqKcAuKPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fws3zjbj;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7871606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 12:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7871606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fws3zjbj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=uzanCmawuSV2QQrcpcNX+NjWRuAdVyHZ2nzFOHRDCQc=; b=fws3zjbjBEOhFFhIJKLWy1+z5g
	/0oRrf2Ls13xWIRkFawgZ4jiDiQEgZ+9N+ZTDdvGjTo+8nwGlqGehg2GmSDauQMRtot9EJzathSJM
	dSQoQjotc46gld20jA8At2gSGSvtmmvQeB0zMM2cZp6GhB7hcgT6VPiqfTxJD9He4BStO5PnVXEhA
	YFAAqMhQuwubdGRshKJk+5K77FxSaBSEq01Vkab4Yo7f6VlH1slb6skEwmE2/bvm7PnK+LOv9I2Pr
	mXA64L9nyM/sV2X6WAxIBgYOAS8cHj3Lzi9BomrB+qi2dqvbfOTQqPDGW/E2fkEY9ZcEGQvwC+e9s
	oMD+W9Ag==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoaG-0000000DnKf-04Zg;
	Wed, 16 Dec 2026 12:58:16 +0000
Date: Wed, 16 Dec 2026 04:58:15 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Wang Yugui <wangyugui@e16-tech.com>
Cc: linux-xfs@vger.kernel.org
Subject: Re: xfstests generic/323 failed on xfs of 7.4.0-rc7
Message-ID: <ayKK52lqtKLn3fpt@infradead.org>
References: <20261216130616.7B19.409509F4@e16-tech.com>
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
In-Reply-To: <20261216130616.7B19.409509F4@e16-tech.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 16, 2026 at 01:06:16PM +0800, Wang Yugui wrote:
>      filename: 'aio-testfile'
>      All threads spawned
>     +140508024268352: Failed to open file '/mnt/test/aio-testfile'
>     +140513277638208: Failed to open file '/mnt/test/aio-testfile'
>     +140508024268352: Failed to open file '/mnt/test/aio-testfile'
>     +140513277638208: Failed to open file '/mnt/test/aio-testfile'
>     ...
>     (Run 'diff -u /usr/hpc-bio/xfstests/tests/generic/323.out /usr/hpc-bio/xfstests/results//generic/323.out.bad'  to see the entire diff)
> check: possible mount failures (see /usr/hpc-bio/xfstests/results//generic/323.mountfail)
> Ran: generic/323
> Failures: generic/323
> Failed 1 of 1 tests

I do not see this with the current mainline kernel, which has a few 
more commits than -rc7.

