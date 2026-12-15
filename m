Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324147;
	b=hgCNSfEB9NjbvHSxByPl8GlJ3JV7bXs0GY1eiYjjqZtiiLuD7KVTWIKEx8Zy0dwXG8K7
	 J1DjUKXoYSGB4SwvZ23B9YRU8mAmT2ySLcgkT+8Dv8VdjCfTAew+zdJ15K4jskXcGTM8/
	 2qRkv7Fa6IHn5CDRGpS1gIi8iZ5pbt5TlyQAm0EGyV/v642+/8xI0EzmvA3tqyULLwucn
	 SsMEoW4OCX0+6zleoIZkIapvC4bhWqnPpLBUCTAX9I8kNqAzaTGozjOt1hCiBYV9dgPxM
	 U7CUYtHkC1bOcTyNkOGWkt+jjV7vGdoEb6lAAgLbzWCFwKScRKcyS/Cp5C0RvtAg7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324147;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=tEeSzAaVsUfWk9qRNkHL/cIVMt9EaqjGarBDZqrqVS9QyDDLq5BVUhEO0/tytaEaGusq
	 T96KF9lie1XhNfk1U1AsbUdnHOLgUgGHNFrlQlO6if+pQl1CdehT88zvcrXZ6ze4EttWi
	 C0yVUHQHfRB7CFGi0ztrfc+pnl4Hotjm8+P1NCDanGf9WubE4WnDwbuX25iGJP1zuv5iy
	 UkQ9GQXbYyxZP04zMaFJy4sA08LSP/MKIbvISEjldS4RgwZ0hJYcXqM2xdQeLueK7+WWq
	 /U2UmNaflBYdvoCFUD0RrQukbm06bTAHRv13qAWPxcDWoTb7InJbAPWcCcUKAFD/fAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2871606A326;
	Tue, 15 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2871606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9980868D13; Tue, 15 Dec 2026 09:42:23 +0100 (CET)
Date: Tue, 15 Dec 2026 09:42:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] xfs: flush device caches in syncfs to avoid
 data loss
Message-ID: <20261215084223.GD29747@lst.de>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io> <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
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
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

