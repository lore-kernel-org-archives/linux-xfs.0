Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756620;
	b=Hf+VpToWF+PnFo7eoFhKnsc6527GCA9CnYtLk5PoiXI9Sfh33uwAO3NFuGDQ/qqN7S7L
	 9psgy5X+0Cv8bHIQ1SbyRAL5s5ErFioUlMXSWhuQbvTj1Iu/olRyDAmT69IXK2UIbPv3K
	 4S9JUsoUf/X2TrZEqg5T0xIygOhQyJ7LkoOC8jwziaTCGc0nKHxS4LhMkZlbgep0rBsOt
	 Ky2CWpBpFt+YdF96MC+f6r7MBpdLjNZ9roE2OwEupvsy1Fc2Pr1fpxidyUf6nixVG9pNa
	 1dLELMqL04yUF43geV8XT5eg8nBSx1ChC5IYSSoH/aRz/tDIFZsKAoqV1axb/iP9Mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756620;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=QeP7DGBsYkYxftETuFrwwi30z9FMKoCGurrL7n27Blg=;
	b=13qaD6caSfd//wEjl7GEA6qU8Z/xx+vnHj9tvyVVQzwN5fcme9vWB8EgfxyRwtvBFQNj
	 nQW5jY0ZrIeLn/0mAgZ7Zh+oFTcwAadfoasUZhNldb5FvfAXiEnQYVOPDzTypNBqTwzeE
	 sm0HGdo0qiLBG8wd06uAjhZThIeM0US0f/riOzR3hHL9TiiD2tr/UPoXT6P7eg8BTWbrY
	 KKwE42fIR+3OuPHuXzhiAb+DGojc15vE+4kvcUlwZoIpsWI+nwmPmvu4yO+hXdDI3FDvB
	 ayBrAN6K4Rc9S0Czg/7WzR8Utb2cahDWLpyd/pZ0Rv5a4dfChMz9PS9ykCQlbHBHJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Z0bVaHan;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAC8606A32F
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 19:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Z0bVaHan
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796756607; x=1797015807;
	bh=QeP7DGBsYkYxftETuFrwwi30z9FMKoCGurrL7n27Blg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Z0bVaHanYuokkq5PjiZZT6V21PhewPNwbr7cJE9w5v4KdLRN1X2WcqpD+GSDstXuS
	 8eDYufqb9Y8GjzZPuenORnoNZ1wWEG57nVBS+Lj0nMyeuDU2P1RnEoYYEmk1lSrg12
	 w7/XtHnWd3maWzxKFll0O6qJ63V47aDnhUq8FvbXfsokHUXVsgMT1IiBt8cJbxVPIa
	 YGif1jtNGMuAjJDVgeqVwSQZ5196vA4GjEsbIF8tk0Nza1g/JZIP9X2gGZjloneG0w
	 Td4/YQIV8Rumz9LTOHtorOQYw2BGbeY7X2D6LKT4tqD7WDyWzPqLPx/TsDsJABAHoa
	 v99p5a01AwUPQ==
Date: Tue, 08 Dec 2026 19:03:22 +0000
To: Christoph Hellwig <hch@lst.de>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v6 01/16] iomap: punch out a run of clean blocks in one call
Message-ID: <179675659037.3224893.17829924763624289399.b4-reply@b4>
In-Reply-To: <20261208102849.GB3525@lst.de>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me> <20261208-b4-ntfs-delalloc-fixes-v6-1-90dd30989711@proton.me> <20261208102849.GB3525@lst.de>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: c3b6b2faef1981d67cea3b3d47c16e6a4de2a7cd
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
Content-Transfer-Encoding: quoted-printable

Hi Christoph,

v7 uses your version of iomap_write_delalloc_ifs_punch() unchanged.
It also drops the sentence about the later patch from the commit
messages of this patch and patch 2. The cover letter now says which ntfs
patches need these two patches in stable.

Thanks,
Ernest

