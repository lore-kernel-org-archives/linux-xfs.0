Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231927;
	b=t2Z6XVbjrbH0AS1/0RPaXu+bwI8tJxelZsF/+CroCwy36csIxUJO1Tbm8ZoL9aRSusOc
	 yB4azOgEKSH1piK2pLvE0FMDAJfdpbRXvXX2HN+Bzx3gCfVNnHn1RgMzJnhsV+xNrcL6o
	 r/gvJsUc8jgqj4vK8mKAirEl42Q2dI/TAbHvB6qHCaqN51tGCp6X09Jw2+R7gHAa5DCmd
	 Qjxd1WlwbAxDkQ5ydH4NupNvFUfsQ4kZIibfA2PzvsxMaVzq9mxIS1fZHEAKbG+HOGdG4
	 yKbGVLsd273VMtVaWwLsPf6xU9DChSnIwWPSQvbtTNWUJuuSbToQa2nWgOzmJzx8SJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231927;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=vRItz1L7AuY6Crzjl2klkw5lSkhwPhM8E38U2ji/ehFlNiV8/A2ZYW2++hYgiw4YSnN1
	 iEKzHLzTxUIBlNVBBpJCF+mz8B+rNI0GRb8scaJsuo/1WFuQAnMlLzXOGtKuOs0aC69wR
	 c7d7dF+bm+XHdPiVhD2tdAsnINWMrSvIoDdkJwx36etQSapI/DOeH+o0sMTptvXYYx5Kh
	 YgBxmspj6SPatFR0G7kM/SeMuXYcJcxaqF7kuL07KtwS7axZIK1o3axyypJU0eVRIKH89
	 JC+dJ9BeiIaArM4ImU8B6MpYUwHz6cm2pMhdSVv5kpgDgRZpGZJJOuiXC/ucmz72WFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D00606A31D;
	Mon, 14 Dec 2026 07:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66D00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C8A1268CFE; Mon, 14 Dec 2026 08:05:21 +0100 (CET)
Date: Mon, 14 Dec 2026 08:05:21 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>, Jan Kara <jack@suse.cz>,
	Amir Goldstein <amir73il@gmail.com>,
	Daejun Park <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
Message-ID: <20261214070521.GA7781@lst.de>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io> <20261210-b4-xfs-fadvise-v1-1-2386dc16f74f@bacik.io>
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
In-Reply-To: <20261210-b4-xfs-fadvise-v1-1-2386dc16f74f@bacik.io>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
