Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324515;
	b=tLcvGJy9LMJFNcB2NzUCLN4HasZb6de7wtrovHZEF7rvlVWlY4KGP2H/ZJl7lmIjOQcF
	 0/KpFDOtz6dHv0nx9WBA/4iHoX2zUDOqGiECi4T3VJUKM8vJJNBx0LtrmgPUZ7JTG0GqV
	 H/W/KgZEf08RFnra5SBRfeHipQ9Izlsxcj92P9ociyRkmAWVYuc3KVm4z2zq1rhyvWkH8
	 yVpjVxbgYMvfLr90muXxb3VnQ1ejkOlFudy6yxkwmuwn79ONdmrbKN5wBMf86L6fdpLwK
	 C8vnBE2KEturxlKA57+7zma9iWy/yqhXAPL5YCs2pl91iecljrHZm5L2mqk3r1u7Puw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324515;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=QkYIZBNJrN8iQzFBP96IRiNfVy+Fc93Q8wHYgpf13XgAwcCPd5hmYqu7HOAfiXt4NcVO
	 aRiffGH0SPCTW1QuVmZ4KtzvJGT38dPffWayYv3CRc75JS+ngws70/4rqQGwe+6Xtaaqk
	 cdK567S/rM8Qo5Qmz5JFnhsZ4CMmeQQpbllusqtWsOcQ+mkZjJxWkeDFFsUh9GxSXD362
	 SrzBYgcK3aN8aCPwadZa0y44sI29+84Z7dvtZFgVP/5ZV72UnWP8Uxu4HzPkLKA/SqETX
	 MRENaVdN1r+dHLVyaQGFNkVI+aDQOcfzWpDDyZhpv4HzMoVV++RODkrJamVRUmX9g4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GMVFLKGW;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B48E606A31D;
	Tue, 15 Dec 2026 08:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B48E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GMVFLKGW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=GMVFLKGWI6ozkGY2GVgExgWWq7
	Y69MpFuhi2MTS8JvIzPZk93zbrj7SJKL3/oLH78Ll+pDHa5JN1AyDWtaVYwkOc3DJs2r/RQUpNMSo
	+fFLNksw6LszY9caNVugKopQk4ECRqcOiufNUGM7haGYQStxD8IQndxbgwk1h0/phvMQNBz+WE/ua
	fOdXXozHngQzzG6AXQT6KViwY6KmrXmJ1tuPD6+hjnfCeS6NPQXQiFOKF54YvzKQmob6MEC8dcGHT
	sWDeBds1dHhfEBIEID2MlqwN3r9Kn1fjEpFC4pHkcB/5tC4bQL8sWZUdKyzKUjJKMRnUJ4H5Buou9
	MgMEZrrQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOD1-00000009wji-1Fav;
	Tue, 15 Dec 2026 08:48:31 +0000
Date: Tue, 15 Dec 2026 00:48:31 -0800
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
Subject: Re: [PATCH RFC v5 3/4] ntfs3, ntfs: pass IOMAP_KILLABLE when zeroing
 from the initialized size
Message-ID: <ayD-38p2XA8bmFCM@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-3-8472d845919d@northecho.dev>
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
In-Reply-To: <20261214-b4-ext4-eintr-v5-3-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

