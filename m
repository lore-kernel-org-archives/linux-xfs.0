Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324493;
	b=xJmQ5xSrT5vxuJWVawlahV94NlI3RrgCeQOodCs1+nM2opdNN8vTM9TlEI0lWF8MOzqj
	 8oPvlkipD6OGVMVGaVA+vY0z/9pCGNkSlQEQmNHXf8RkZA8T5dNrtJtcVT0l2a/+zRFK8
	 FB5BrebNKoBoMD9e9BOG+14LRNfLyYIPJQP4X0XsClM9U3EQAxwatm0v1xrtmuatNYAVe
	 2cwOeWaPT1jbeq1HMQrFCLCBf0cw3EulQZ2Pl/ppiStL0X4m+16HqE2GgL3uxT3PIhn55
	 u07m3o53m9gUP32cxzuTcByGqsp3lQ2dstpFU+ax+k2B8txaBScxEorauAZ/5No69/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324493;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=wX0c1OutXDPT+FbPXXxcYP1lZb0ho2vWq08Ux7HKAh/Mp2TJK8Fo17Q9jf9FDHw6csmR
	 mtYjqwePA4hptN1/HhoaYlFY4QHMtK9b6V17iTOHj25uiDL9drixMterDdPkAtfSw36xw
	 zmWkLvRMAu3HttUgCCFswkAz+SEocFMlmzmP5legagW1XjKgldYbWUU3i8daUGiOoek/0
	 xy5vy7Q0+vOmRizYo9iaj9M2CLTG0rvo8b1ROW9YKBa3h+rZjCFKUS7FXX14mNTXpoetY
	 YnINDeNa8D4uGOuvoP1BTehkm1DBh/yC/No1YmAgY70jyAobU3RxFo9681OL5ECwQKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b1di8X6T;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46B8606A31D;
	Tue, 15 Dec 2026 08:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b1di8X6T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=b1di8X6TqYWvflQmjKkORCaAUz
	HSB4XBeQ2gXSEsXcswBF5B3DmCf/hkPS0MGjdq+f3hNaen61Pf19RmxweJcADpGr0GP8AjiHPxnAg
	k3xx3aSikZgTWJPGYH6nRubK/hdeH/C+F/Oqh/s5pnG1FK2bJpE6RIk54tmncw12iZxFWhfMZhmt9
	c0/42EDK17vE0i1BVbY4MdC5FIALeuxw7VoewCsQNXqIPsoSRu20aFYqa1Y5ya4x+eJa9tmEmtId+
	HpSdfsljBVgDAglKnIKwI5vGDrqwapnR4WaDBN/JfLmMIrw5be5ET7GE5aY0s0a9lKt3AxizWfGMa
	yXWoll4g==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOCd-00000009wfM-2oFR;
	Tue, 15 Dec 2026 08:48:07 +0000
Date: Tue, 15 Dec 2026 00:48:07 -0800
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
Subject: Re: [PATCH RFC v5 2/4] iomap: add IOMAP_KILLABLE
Message-ID: <ayD-xyFY5GwSjH4C@infradead.org>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
 <20261214-b4-ext4-eintr-v5-2-8472d845919d@northecho.dev>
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
In-Reply-To: <20261214-b4-ext4-eintr-v5-2-8472d845919d@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

