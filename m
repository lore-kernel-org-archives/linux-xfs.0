Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234538;
	b=ruXifRScveYdswvitOAfcUwhlVNTIqbqiUcjWqm7qzAmYcqXm0Lp7QWfNQqSPf3is2Ms
	 SqiXljS1X/L1PRJD3eCnodddUYmNMSOqV6XiEiWVrJg4hquSldTOpqmIJTINjULDyW2F4
	 5ck79mAXXj/L3DxMCroDX9sU41i0HfWJjzOxarCMkze0qChMK5ooLzCF1RmyPIr+M+j0W
	 E/KulYTRH0IC5ILBpG7n44V5Qbz/CnKP6CkX69lDSOOn5hrTw4kuAAK/MzDCUhoN1V/lR
	 2duaR+syTo6IgyhT+E/3xzYxbzSmIrBLYYC8wqLafdAxjITd9MpzA5eZb8A35PTgbhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234538;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=IUn9qdZIW7cBT1yApsGe1/3bXEy+jj1v033FrnCt0RfbLSgRWDncbkNy6Em3dAq0f1Lc
	 KnZp1dBmnHd7w9VfFCpiWs/fwbmfQQdarIMIp+uDlBIlCRy4CRrX204z7H+Skqm6lNrki
	 l5dAb/Fl7WDGY0/BEcSYcDe9BuiJPUE+qmCtOGkfffeB1fcyRH8zjY9JvAtoGzZwpMzCz
	 yrqEn7Qc1cHnaqq3E17P3XE8Uy6UQG+AlyX9LD1qcFx3lTRrPUQ7diyalf5VsQI06ASfa
	 AS1Eht4K62XMUYObMTGSCmi3A46CRG19mztznJjp3KgpiUZTrZkVSXQBAKoTSH3jFBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2302F606A31D;
	Mon, 14 Dec 2026 07:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2302F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E75F868BEB; Mon, 14 Dec 2026 08:48:54 +0100 (CET)
Date: Mon, 14 Dec 2026 08:48:54 +0100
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
Subject: Re: [PATCH v22 16/26] xfs: handle fsverity I/O in write/read path
Message-ID: <20261214074854.GG8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-17-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-17-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

