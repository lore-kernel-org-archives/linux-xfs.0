Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234501;
	b=exmoVJsF3BaY8sd1bCyqgVbwI0/IzDShs748y4B5auww2qwwFwyJsIK3oKJzT7FqilT0
	 ufVDteD+tb162UmU6TeFOCzMuJcHcvu3TaU7I/yDeBeTcbTtBwXRqIDeVare6asxqu1Q1
	 Q9QNsDl8xC4Jji7DZV3wTGOnqgObfKbfd9F3IClWirjW3q29PQTvkC+W/u7P7eJ5d84zq
	 z1WI69zINfpyjqjphvRfqr0c12TmbwHJHSRPXn/9KzU6g/6eAWWt/UKt2JiS9v6dbpMvz
	 duuA0AXnqMPq+9P0A+BgXMyZDow/21v7uQKmyhE0kSlUkSWTqNFRnpMGwLtGIAbkMsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234501;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Xdud7xseYG55zN0Pw9Z8vwi2uClVrKlxx1vLxUZCEBw=;
	b=siYioR6C4gXWZUFbDke8c5yDwBrFUrthIvkXoAaK4tqRVrohGwO16vYKorDyCfylMSuM
	 v4ibdIT+1CD56boe2iQDWMl54ZCUc7D9F0vZQJqd7fo8DyKBsfydYfWaJpq4OTF+fFqK8
	 odaGlFSNkWeQkrGdBvrzLS8KTfTPz9NPPDb0gMIU6cqXMKJ5QK5AYa8sZhIu138FKA4zT
	 CPzktwVavl9XysOQS86ZkTzOYZ3KVtHSvMOKbHADiDCATHyjNb43wPDvTh/ywvzFcOLR6
	 KtxeueTJfmVoaQGxWtUmL6bGdZ/O6zk79PIAGVuH9c0uqDi09Fefl0wY4lVUfHoQ0aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0FF606A33C;
	Mon, 14 Dec 2026 07:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E0FF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 1BAD168BEB; Mon, 14 Dec 2026 08:48:18 +0100 (CET)
Date: Mon, 14 Dec 2026 08:48:17 +0100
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
Subject: Re: [PATCH v22 12/26] xfs: introduce fsverity on-disk changes
Message-ID: <20261214074817.GF8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-13-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-13-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good modulo the max size bit:

Reviewed-by: Christoph Hellwig <hch@lst.de>

