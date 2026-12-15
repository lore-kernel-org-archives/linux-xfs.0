Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324568;
	b=QmtEjenugp4Gm11ODwfM2hu6hY5vCRSttVeB0CxFz9buPhfpnTUnd8EEvimXTVxiIvUq
	 tac8e28pZl8b4P6hOm9Hvu3DmUsopVxlbztts2ye+9d5p9dZFdwWXmmaA/5FqdMaXJLt1
	 NyoCZZvNJlHpQClHykRFF+7ABW8Nb0MEd1aOPx+gT4YW2K2HsFg07ZpSYxxpW3n7smJW3
	 46YU1ixZJ4Ujpqa7gVflywr3TvWT1CMbAjaATUsVIGZ8JdudzcsR34d4BfVs61paNlbFd
	 2rZE9zfU+nFnqp+kpMnGj+iDAFPEzjkzORxVU7tdBx8As4Cyw/CL222N0WZGLdVmZDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324568;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=gpVrU6n/YtrIzCqWWDpF1flBINVckhjk673Jq3LE5go=;
	b=aT8WFvzRQBOC0SJHXajft85kQoUi7y5yVqKUJUdo7zOagObdp/Sld5PnurQ+0tBkvRND
	 AwSa9BgVMujHNBA7EQz3bId11reYJCrLB/dGoPAi02FLXLXq+ISFW/UflfzJ/+IfB+shV
	 AjIecGI28o6FIz+Uweq0z9dLXwuggo218dxt2N1FT7sLG/uUnLbikrxvT/p0+BrAp2kL1
	 osUNMc7C2ll4udud8W8C4auwJ+T+d8iVvy6OMdKJZ9qJN3MFyopLSCqQCokHpM1dGeYDI
	 A0MJ7FVWevry/aUdNxdq0bcsti1oMqgXPAvzDkw8PYDkjF6ZakL7NP1wNrbDZkLr/mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="wCTX1/E+";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24B4606A31D;
	Tue, 15 Dec 2026 08:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wCTX1/E+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=gpVrU6n/YtrIzCqWWDpF1flBINVckhjk673Jq3LE5go=; b=wCTX1/E+Uc8VuHYv0DGJWOu+pD
	omPNNSuY2NJNjVcXeBi9ux0odIVnj6Rby1/W2sBE8K71CnWpTTeavtZzYCgbrdKi26jO37PXVl/4E
	EA3tQYSlMxGYZAbK62jkjaftte2fmvA1lskyL5rlV9t2BOIBpc+SBmWoA9pA1MonK1EH83ZEq7rwo
	ZM7qAZa9OHbw2huA5vqFOo1QTi5GRQav62bQ+n/RVh1sllSJ6q1XGY9hiql7j40IJ/D92Gth2PmK8
	M0RSbznOFBDxY0z/fVKy8yZ3t6ZuED4PDIG5Q4KDiZDGITHPVSeAS1xQR5hcJvue8rFbhrh5iClrE
	WKUv5Jaw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdODr-00000009wrO-0v52;
	Tue, 15 Dec 2026 08:49:23 +0000
Date: Tue, 15 Dec 2026 00:49:23 -0800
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
Subject: Re: [PATCH RFC v5 4/4] iomap: don't stop zeroing for a fatal signal
Message-ID: <ayD_E8TZEulKNhdt@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-4-8472d845919d@northecho.dev>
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
In-Reply-To: <20261214-b4-ext4-eintr-v5-4-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

maybe in the subject line you could add a "unless requested" at the end.

Otherwise looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

