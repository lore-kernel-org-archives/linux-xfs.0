Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914937;
	b=XW2BnF/8KWS+mIAhvbXYzLTdm9aHNeClZlwFByxVEqQuPpbLAAIumDSlXn2C80JTURCB
	 f81GcmTPUwAjn31eDcwsP7GINuIxLvJpJher+7nzYRr7fGh1BfmfCNSA8JsQ6diczbwwA
	 ZjgOrDGhnj1C010ZbXbQiJMQ4pLY45y+7k+qR1lhklHFdB8siylINZhOrkzf248Ah7O1p
	 zIyEZsx7svyowQxQ/6LsWZx2AG0NfudRe6Qo27L39U3Oqfr2yMNVsbKCXJfHZzcT5hUIW
	 s2YMjj0UrIVmIvzphdF3cYAhjzqH1CR6k+VVbuvDKybAqaMtflFBxqPgvqwcs/x8noA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914937;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=UV+vRAynIB/BTEIOY7XVQUc6GLBbO2oOJQZgqhZQ5iX4yLvW4uqlZ6mQJ28Zu8IH0gnY
	 3JqdHDMaqXLQ3vYoR9BO+/0eI8oGGu/y2nlvVxEl+jjyq/BK+wG8sfU4pdbd2ZqlGmGPB
	 /bl8tj3yZ0bYtr3mXu/+tqbnYC1U4J4v7lqfULNrp4J/Ad3Hm/cw9tJWkekb1Shj1Y9RS
	 muxhU2+THHoVeid/wagck8UoWIaMc4rfTwLMas5Qh+U4cpdoPpa78ngYbBgvGZTV2BTwx
	 K/dFnhowoZsODLQJEWIhStuT+6UExUqT8PNuf5eBhUPZFghedOewJPKdMseYOFSUt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA239606A33F;
	Thu, 10 Dec 2026 15:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA239606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 4BB0168D15; Thu, 10 Dec 2026 16:02:13 +0100 (CET)
Date: Thu, 10 Dec 2026 16:02:12 +0100
From: Christoph Hellwig <hch@lst.de>
To: Eric Biggers <ebiggers@kernel.org>
Cc: fsverity@lists.linux.dev, linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net, linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Christoph Hellwig <hch@lst.de>, stable@vger.kernel.org
Subject: Re: [PATCH] fsverity: Hold inode lock while building the Merkle
 tree
Message-ID: <20261210150211.GB7297@lst.de>
References: <20261209231745.53819-1-ebiggers@kernel.org>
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
In-Reply-To: <20261209231745.53819-1-ebiggers@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

