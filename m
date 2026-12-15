Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324464;
	b=CC6IzZtEVUmZp9unNF3uWHIfYRpepUtRv8UJ38vwbF1OQ/9bgX6CguVza6PAHQHu75QY
	 JbcRC58IEP1/J0zmEUrcAg63q5xUC/uQ8sliTtWITrM8Uapjlbe2k1F+sg+e5tucv5ecP
	 sz4c0EzUgb3fa8rOm2kTWmk+Z2Wq/0mRmp+dNh5MFzvDfWfis7o5nlLZjtXAyroy9ZT6H
	 SE0lJL0T9LUwMgvaesXHvhUoN5W28ikoxpuua7kCVkezSoxQ6MAOw2q7PFzOyuCFAonZi
	 FCPPLvoHcml9ttlbW/A2rHydAoWPwNxxadEW8dgsgLawx6190sbcMj/PJxRE3fmDBSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324464;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=yVeLGUKaoXSrUNym0rhmVl5jq+MyLBLBzO1BsHvANRd7M1yww6lu40YfliKKGY9oqApZ
	 WN9n45CpdzruO7eWEUuDQ7Q3OZtbxjlWknCBogeDOOfFcERsqL5w/AATetwfRqQy4dp8m
	 ubbI2p1J5A1Zb6ZOrnTausTW/r/fT5PhSnRHYAT5K3xoSCao16mUV35mMASuQw7MGWZ6Z
	 fhlmh0fT+MmzYbdOm/EF++zHiqqd12Ef/2FzNiyeSq3l12mBmgTz6DICvrSM1u1C8Nd3d
	 XgYithqTa5S4AsVg0oNfK5omXDDoSbNfO1L+I3yb1O0AgRklvv+JIohBYTFrpfHX5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vk6Ikykv;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15368606A31D;
	Tue, 15 Dec 2026 08:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15368606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vk6Ikykv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=vk6Ikykv1uCk3BhXuYoNrngCFR
	OOlfNsC3iBbAbnxy7aqjzeopKH25Et2siOpMyUTzyhD54ykm/a40aGPI1F8S377a6H/QtoCqv02Mm
	lyCpgu5obSz4tnU0HlPTVoFWTnleYFe6pFH20HmfsgRoQsPgB2nWQKVyGXu1FZ7oE3s2l1RPJid/U
	zNSG7kf8G50IUB9qXKrhLBUKwoe1RTaokJTAIR6gdI+hIXCEhYTvwfxa6WUAI0109OriwkxQVdz7P
	NJAxx11fH0KkBeZEc/zJt4nNecZfP4rsmH2wKsp6yDYJu+Qetxvyo4Kyatxai+Q21NByBvOZFHk5s
	tnKVrScA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOC9-00000009wbF-0cBt;
	Tue, 15 Dec 2026 08:47:37 +0000
Date: Tue, 15 Dec 2026 00:47:37 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org, linux-doc@vger.kernel.org, gfs2@lists.linux.dev,
	ntfs3@lists.linux.dev, ntfs@lists.linux.dev, exfat@lists.linux.dev
Subject: Re: [PATCH RFC v5 1/4] iomap: add a flags argument to
 iomap_zero_range()
Message-ID: <ayD-qbt_E3SO9ejv@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-1-8472d845919d@northecho.dev>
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
In-Reply-To: <20261214-b4-ext4-eintr-v5-1-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

