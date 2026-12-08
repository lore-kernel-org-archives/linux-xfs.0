Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719176;
	b=SwLFtmj6W8lqcPJLg+hdOaXbmTuys9gPrezsRm5Gdj7uGzk0bR3I51DjrvvUHCPOXXiD
	 9KBO2L/zwYT1v3N/zWoDVn1RtWFcPWEqmbl1DF2ECaC5aTMwdBcJybSJohHtZZOTnnbAq
	 G4dwCQwaZU4gY8mgeZqhhIm53a67DelWZyMWexFNo/kbG7N9M1E05hC+fZxU8umw8wXT/
	 BplxhwRuClnsfU8DrUfgc3hmRJWcHQJUhlX9WAQfSVdtS0VjxX4BofULrHuSWcBPxQV2L
	 vG5kjnzqat4KFyr7VrflTOYKP/V3xUzJJXd35Sa4zktotH9oMNLBfjQUANTitfDS2zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719176;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=Sosj5tA/o/BccRiBWopNERqbA18c8WVubBtPlAMuME00MOd67QvFpcvrNlpbefqX9Z9i
	 ikKKgva82+EdGHqIm2OkLauX73lPvypXl3Upn+mjIBsO4/NZg7E/gfQOT17zTSzY6f/CL
	 vdfHCINW9yz6mvXyHvcqLy4BnHuTuAyUoJy/nXoRW1aAHiJcgLGtRmmNelGhOnggBZCOf
	 lp4Lv/FwIbRvWmiHjZq48HwE3SJtyknz9Oi+/4HYgHGDQf4BZK0N8B241lbctCaTlk1oo
	 cpi5EBfm5eAz2MHsmgyhvKVXW/oaOamllB4JD9B9Sprl8L0vK573HC68WbiHweGwf5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F88606A33E;
	Tue,  8 Dec 2026 08:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F88606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3772068CFE; Tue,  8 Dec 2026 09:39:30 +0100 (CET)
Date: Tue, 8 Dec 2026 09:39:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: brauner@kernel.org, cem@kernel.org, dgc@kernel.org, jack@suse.com,
	djwong@kernel.org, hch@lst.de, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	yangerkun@huawei.com, chengzhihao1@huawei.com, houtao1@huawei.com,
	yi.zhang@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH] iomap: cap DIO reads at the last block of the file
Message-ID: <20261208083930.GA31302@lst.de>
References: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261205011151.3117141-1-wozizhi@huaweicloud.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

