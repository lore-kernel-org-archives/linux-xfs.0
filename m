Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715488;
	b=SnvjdaPWxXssYl8ry1eIBgFGp0cg7fmJhuxQOphyrbAY7zf2gVLSUfNQ8xqm8P4KTjKg
	 MC3N06reBOOd8evBEH7RV+sYUFD/bslDlozCBevgKGNL7vfA4yWig2j4JwxIGO1uR2Et/
	 DMaj5loUecgs8A94dHZo0CUDXWxsI64/jvtdArnGOxoTF2GggOO0Im2mqU2DiaI67zQw6
	 JaO5LCURBL0oJHwygAPROhWTqRU5uIwwjQY50cAsdIZ2DWteHfdm8NCta0oJSOj2r4fLS
	 CK8w8yima7KzaX0rmOLeIkNZJpag1wN2NQ3OwXh4Ok6+iZedRBPPhC72qK95PXVxikg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715488;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=KuR0xto6kfAr2UM3okAIWUODFgOeYUt6K1Qj64cShOQoXjsTYwJeOGChF7QyX7tIV2oH
	 aXPP9GUl0nbgPiyV61nQZLnnsTBc4cec2RY4RSSYDatbjuYqU5hCnrJCB0Zw553vn7IM2
	 INunV5SRKf2VRACcUe2CrzyyVsRy1jagvIxPAT6vnkssN5WbctAIny4NK2zyIShQ/E8zX
	 JvppMvd9i9/qxCWvF9BehhW5Fh3yQqiLcvf7XA1YZWhpPQxQQuCJ+hyBdf220uR3FdJ8K
	 tFP7SnruIpXGhwz4Rx+a05SWV1U65/AuczdM4tN7wI4kRFHVz2abA/GVs5NQPo/XsWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2503A606A32F;
	Tue,  8 Dec 2026 07:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2503A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D5F7468CFE; Tue,  8 Dec 2026 08:38:04 +0100 (CET)
Date: Tue, 8 Dec 2026 08:38:04 +0100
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
Subject: Re: [PATCH v21 14/23] xfs: add XFS_BMAPI_UNWRITTEN to unmap
 unwritten extents in __xfs_bunmapi()
Message-ID: <20261208073804.GD29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-15-aalbersh@kernel.org>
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
In-Reply-To: <20261207171031.147822-15-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

