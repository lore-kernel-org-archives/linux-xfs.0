Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373101;
	b=VFQdbb7x1/AVODbzasla7uKol3Dy3C94lSDSetWbl536wPU+ijya8ZpgayVx2QateFmj
	 GWIQuSO796XglVEMTE/6GOuDtF5Ne43dSj8VYm3Vb/Uajad6fapoEAItZbY2MbxcDpr8T
	 qqNDk2RwxlLUGxQr/9V3zoFj7PzIN8IoIa4RXQLpdXa2yqZB8xPIxA243kE5xb3fBhqg3
	 c1JA7l6gM18f/41AT0gWeK7f6/L85ynZU9VGIPg2AH7YHuYtdawzB5Y2apfB9n8euqqNL
	 JSu2KcWH9HMyp/BRXhy76L/xIfmVvWhaVxLqMXuJZd47NHAjTT3osJzgKfwAUjOavVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373101;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=TabTWLtShj8Jqnk0MSWb2J4OsQn51BfD++ZDr89dPn/WFqC+Fe+XXPJtBI7Kix87bezz
	 JptmZprtF5lcTNSddLIrkKnu8fwMNVzZ25dkf8V00W1jvxchmLuMFanOASysB653i++YV
	 d4J3eRnbOC2yn+NZcEBMXSyTpv1sonOebZfyQAjEf/LJ79sBTSFn72w+bi/i2d1bH7rbP
	 giW40lT5HjaDmwKsBhPgMaI6RaFY1ccQqnukEMjxTVnuBLZ0vZvdzXxfvkusxw3mjZEwE
	 E18O8uds+OmBkhTjhyUlmHoW2TM8jWZFftjuzuZa3Z9c/vpobvpRhVIRM/X8+pGAr5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C322B606A32D;
	Fri,  4 Dec 2026 08:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C322B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id DF06168B05; Fri,  4 Dec 2026 09:31:35 +0100 (CET)
Date: Fri, 4 Dec 2026 09:31:35 +0100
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
Subject: Re: [PATCH v20 05/23] iomap: use fsverity_is_building() to check
 for fsverity IO
Message-ID: <20261204083135.GA18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-6-aalbersh@kernel.org>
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
In-Reply-To: <20261202165653.767961-6-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

