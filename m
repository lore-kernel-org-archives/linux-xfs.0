Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927564;
	b=RCv1X9aKh2sfGjovRcOsZFQo4xSPt0loRyZP3E+hXkG1hOzLrOsrEg/YPyFPVjeiING1
	 N/Ngq3i8/f1zqWmdy1QT4kz7bLiuw61/ZnxH2l3c6qpDhkF8KxWAwxjucQeAK8jnG+Av2
	 mWF/r3BWXEYoDznzOX1uWDhwLveQQ2VqZzGPoUcXyLoqioGWvY5si7fJnI5yVEa2jfyka
	 INePOvLW4HoAYb/awLbLsTMTwuxZqBt1ek8a0d8E4ZsHvhQF5KRqpwZmKrjs9XO2EbtNE
	 /Gr+sMcc9Tf3Ze5zr22bItnsAQ7Pg98cEGUeYjMsSFz7543VL6SEIEjlCEFnOjnxtpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927564;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6eRDtpiWLfCo9T1wBovW+X3oAteR4R7eaKb1pv/ib4o=;
	b=rQALGzDSMUAaUnEmS7mcVoZdrI1c6s73g8m7YZEJZFlRLB8S+lDZ+o4dwSuVd/LCWu39
	 QTqq+bZdOjqgFpTK8gJv6VSaS2MaRG5F4C+6Tq3U93FsjRhqmlImFd5V464Xgy4gKvQZB
	 /UGol8SV2Rxc7UQ648LG9yqg62UbexokSIBazcmlLdvWnCgul2bPvGi2RJ/ryP3qjYjac
	 uEbkFdBF6b5r53NyjHUOpyEqDQLCkWtcVgahzqjfGBEbvl3Y7nfr+VjGuSrMgFIrvnyt1
	 w8m0in8nOTDpFpPRHW5GPTGBFWceAPYPjAGESXbVhjsklq8Hbhihv+uOcGQYNjvTWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D23B606A333;
	Tue, 22 Dec 2026 08:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D23B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 71A8768D4E; Tue, 22 Dec 2026 09:19:20 +0100 (CET)
Date: Tue, 22 Dec 2026 09:19:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v23 11/27] xfs: don't read-modify inode flags
Message-ID: <20261222081920.GA12315@lst.de>
References: <20261221174645.47242-1-aalbersh@kernel.org> <20261221174645.47242-12-aalbersh@kernel.org>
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
In-Reply-To: <20261221174645.47242-12-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

I think this should go into the xfs tree ASAP as a bug fix.

