Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324124;
	b=I7YoLvFzaCoxFV6YYcj/2xL4P49L4MtCJQ0545bwIxv4dmcQp897n7yk4amxhXf3ELJ/
	 rC7PQXIXNSUZtSbiqMuGY8Onuan8HxIfZDyEnYbtbAkdhsyO7ymdOCznjynQq7g0HC4on
	 cibrz8Pi53vlpvl+bA+4Ho6JZRzLc6HGypWKwa+8jxZNzaLv8MHHQhei3SJDYMtXNvpk8
	 UMU7cB6K7xPzwNzpJ2aSSjHhF60M+T0e5BMJOsJRmeDQKoBlDWnQHMd5JiDiXi5Ij+fuG
	 qJ+CSiGU8DcI5v2d7jrocwbTDlrggT8XFHhnXSIn8bUcs20tFQD/X5djbaGEGW/sS9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324124;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=MlpD/HcTUQNLG7qTqpyOSp129GHtTINvxA/oOPdVQ0B+QMx18HUPksrO5fRinNnCoW9l
	 57MBPufr0hPtlRBhkhC0zKODhcSVaqXkw9BcR0KsLX6O6o5ZZWSHjaaBMQwhIisryyD6d
	 /0+R14Ru+7BSIwr5P1MhfDh4DrXtdJd03hXz/lEJ47Omh6dle5QgFAAIb5sNLOytrpyyZ
	 BB6NoTDjDQh3Wl58FtmhuhT3gVz62qSMxsC06zTXEkFhktwkRh59K4lPDmMSN0Sh5Dhj1
	 dMR3R5RncbgTzsz/6XabCtkx+qDp8Czh6RYMqO+3FcAyWN2oCnYAGxMW1DLeNfbXyDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72106606A31F;
	Tue, 15 Dec 2026 08:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72106606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 90E9368D13; Tue, 15 Dec 2026 09:42:00 +0100 (CET)
Date: Tue, 15 Dec 2026 09:42:00 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] xfs: report if a log force flushed the device
 caches
Message-ID: <20261215084200.GC29747@lst.de>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io> <20261214-b4-xfs-syncfs-flush-v2-1-d7d5dbbddaae@bacik.io>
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
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-1-d7d5dbbddaae@bacik.io>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

