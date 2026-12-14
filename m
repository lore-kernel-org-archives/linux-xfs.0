Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231189;
	b=4ds3KFz/v8+bVbSIC08g+rfaBSU8DPVd8HYcN/Kc7s4Yfs/eytAfjR77pa7SQ562KcvG
	 h54ZHBkxdPMnU0ILiVmL1ZEW/TqghSR6TNbwuMxc7rgL2uwfB8ZYd+gQ8+/JzEN+3oU/L
	 TwwB741NncJwbnp5qKNhSvqxuHp0meOrI6k057mqahP1RxbXWcJTcN2Ojg1ODMSka+Pkp
	 xXoL8xPtyobTT6hwTLGI64AkLxBtpHECL4DrOePcjJKozKCcAXq5HIWeZcvCe2/4ebPnn
	 7RiRLQNgpNFlTBFQGoZoqExvFKT6SNrSlb7oS4gsx9Tu7zfEuvnjpb82k4p0/Y7fxww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231189;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=HDydUSV5fjnp6JeYdQUV77nx9yaPSuRmPl8OGE0wd6fvO3BYjmqiY4DYghI+WuJZ4jhQ
	 BXTZGUxDoFIgL+EcxGIHVXgj3uhgl/D2hh1wbYP48SLevsPDZOx83OuwQ3WVXltqioWTZ
	 sbPwh+0/9v9JPTh3pknLkq/iVvxwWUK7OIZLORPTigjK10SrnzoqmJHHO5qXYAJjeXsJd
	 9vg6D5o7RWNnPaj50UhKlpjZg7yK6w7bXiZbUrX4UnJoM1Hpop4NC3gVs7YnW36oUswAR
	 b9LdW0v1XoGbhAAVsa/Mn8oHjfPtmpx5Hrs3SLG1OAjBDMNbpJtgrIlP1S0ni5L5jIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DEE606A31D;
	Mon, 14 Dec 2026 06:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5DEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 71B1F68BEB; Mon, 14 Dec 2026 07:53:05 +0100 (CET)
Date: Mon, 14 Dec 2026 07:53:05 +0100
From: Christoph Hellwig <hch@lst.de>
To: Zizhen Liu <pointerliu@126.com>
Cc: Christian Brauner <brauner@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iomap: don't read iocb->ki_pos after queueing a simple
 direct read
Message-ID: <20261214065305.GA7743@lst.de>
References: <20261212125131.1483327-1-pointerliu@126.com>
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
In-Reply-To: <20261212125131.1483327-1-pointerliu@126.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
