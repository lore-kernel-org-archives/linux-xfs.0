Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112564;
	b=W6SJyaoZTPvS3JUwW+99smavjl0qi4K883iBARtfnlSwqRlzzujSuySxK+58HZyKYA50
	 n45l3YcqbxgMSosnQw1j5BloiT7bfmmoaPLYyecx1IWBw6dT4nRDcwM1G3uNzXbc3gd78
	 MDutxjHX9x7LV3vAvfofwjdOQwz+I84a31qW4UrjS+srPfMWbqFBD47p7TlS/t8sKoQ1N
	 QLkAwP9ikX/CtzXZfjsl6Dc4L2amxSdxxUutaLF+oWZzFaY1jzgzLS0WMz18wRhdCjb0N
	 lJKZCjqGdntxqNokwuKaLuARCciwhD530jud6pPouZOZdvnzt6YS8u2JAsbO+tyBSKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112564;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=bnDUvwzABELnE8JGrjZedZn5TyfR/Uc57kaprdT7u2O+RDEkrQEYMwRoaKoPVXsVCCIv
	 gLQnFAd2laaAHOa5acEbFFcSN6jOKJfwgRZbgpeudSBDaYnhvnqkY4lkVXw4VVyVW6EAR
	 65uCzOSzdfHl9WJLlVibmsgZBM2Jcw5eGaEJfL/RpNRR5RBsna39vmed+F+94T/6Mo8rU
	 cRWMgwlp9OFf74xqOWQ1vsScuJf54LXZJ+ROm+OfNwwzDm3eiDFtPMnPIRY7Qv5bboSZo
	 pxa09YHow/NladpPV7fjqoBrzmNK5LFKJPk6sJx7SdM8Z36d81OqRpAOQ+h+pqz4q7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E492F606A31A;
	Tue,  1 Dec 2026 08:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E492F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C895C68BFE; Tue,  1 Dec 2026 09:09:20 +0100 (CET)
Date: Tue, 1 Dec 2026 09:09:20 +0100
From: Christoph Hellwig <hch@lst.de>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: cem@kernel.org, dgc@kernel.org, djwong@kernel.org, hch@lst.de,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	yangerkun@huawei.com, chengzhihao1@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH v3 2/2] xfs: remove duplicated xfs_rtginode_irele
 declaration
Message-ID: <20261201080920.GB26816@lst.de>
References: <20261130140058.2600810-1-wozizhi@huaweicloud.com> <20261130140058.2600810-3-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261130140058.2600810-3-wozizhi@huaweicloud.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

