Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044428;
	b=0pa5onnohmpOanfy5GD5pHJoduE9W8q9s1Lbz/TGINNeIdzYGUA7f1ElmrzBJjUzQ0DE
	 HRDnP9W5DNvt+lY9gmEUhhxdBPmig/kljKVEsLm1ANzaiDEewLK+36w85y/cLLxIBO8ue
	 BVAAThcr7Ar7ypAPIJK3QYDXssJ90XuAoPXEgqlvJ7WLsw/4oL6JPztjAyq0mQJjtGeJ4
	 gut7Bs2t+JfkWV3vbTXzKLAFaU3NBL4cKMY9qCXQjGakxBsgIExkILNCJZocc0sL0St5Y
	 pJYYDD4UYDTUsYT60kvw26mUYmWxF2THzyUYCRyHWFLDm0/ao6Y2ZI7E3+GClfO4rdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044428;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=N68Ffw1D8GWGOjQ3CL4+1BnXuzJUNMWOzcG1r3s9dveC6tKKSD24RR94iFquX10ql3Up
	 CfwCpYjAyTtGo8zUi340FK8jKPGSPkJPB95VkUh8SR6J9YQFBvXf3qDKEiltrvtFRkDtn
	 umBaQ4blhWY6zcl7mHQN44VNWmLKdGYLWjszjMcSFI1AU5lJHJhCbY2dX9rrVa6PKMCFb
	 g/VVXCaxnTyteJZfxaH8/xfnMIkZk0tYbu0ZdX7IKgQgwocrxZUd7SY1OwJwiD2dxczwg
	 mOwGCAOd2V1VlP0zG4s6NHqvx3PV90GH9S/sQcipKNutkfnwc7zs9Df1+vCxbzsQi0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B64606A32D;
	Mon, 30 Nov 2026 13:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 832B068AFE; Mon, 30 Nov 2026 14:13:44 +0100 (CET)
Date: Mon, 30 Nov 2026 14:13:44 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org, sandeen@sandeen.net, dgc@kernel.org,
	aalbersh@kernel.org, bfoster@redhat.com, stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] xfs: force all shared extent swap to use rmap
 shared path
Message-ID: <20261130131344.GB29203@lst.de>
References: <20261125174607.135959-1-cem@kernel.org> <20261125174607.135959-3-cem@kernel.org>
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
In-Reply-To: <20261125174607.135959-3-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

