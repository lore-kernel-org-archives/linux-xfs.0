Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373132;
	b=SabR0UaXd1lkxSMd38PWY8xJD2MNqrgO/Xg9NaFTuoNp6jOPhRTq6PWwHtmuL18DH6kw
	 DKixVMuPrOiaLw0N60F4vSrQnlrwZcBO1Yj35MJFrL7cwNZYMKHDLSvktLY7XF1J8nGwE
	 rF1W5c40f4m0hdWOWaVC5uaEwqgdNZiEQF2nqwEUcHI1iPVN2Yb91JIm45cSXp//n3fjZ
	 rUMWq23z4XuVADs0i2NKZrJYHKd0Vy8UL6IsLGCyx+V+RhOMHLgtT9nREXgNA7mWhdMuS
	 S+Jezc0obqL8LbfiX38vuuAuxMXpxIFCQWbkQqxpKV3PccPiKIVD73uhn5m6xe2wFcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373132;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=VHmyxFFttXTNsVUvh1dZh/Cg9jHF2W3Yzsu9/Bx4drqSGTG0uijhioAkDa7XJfQuHVji
	 9jglziVq4JGJU1AOq5JIc8RE9WtsGWVEh/4JOYp/jZw6J253iPlk0xxC34YwNiJccAZ3K
	 nkqc7Bp+9Uz8Zkj4hBXaegHTHgi19Xr7cMjTG2ILWOB1e7deaxiEX/4c1QBs5BBCSBJub
	 3n0sQf/Fc0upMq5k1eW6gZ37BtRgf6vMZb0lhjixoFcLGdTJ+yRi4W9EzpvYIpDizXjLM
	 f4N8mHLHTczWltVqllw3J0HilpHxlXKsJ3sTdgxbwlIkFXTSw46CJ4pAfbVpr2z8rUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FD0606A32C;
	Fri,  4 Dec 2026 08:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FD0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3A66D68B05; Fri,  4 Dec 2026 09:32:08 +0100 (CET)
Date: Fri, 4 Dec 2026 09:32:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v20 08/23] f2fs: use I_VERITY_BUILDING instead of
 private flags
Message-ID: <20261204083207.GB18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-9-aalbersh@kernel.org>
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
In-Reply-To: <20261202165653.767961-9-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
