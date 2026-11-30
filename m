Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044369;
	b=r90a/C5rB5e+L9vxflTeH/3DCRp5IzW54X30eK0J6CJiBbeCOTLH0NPoGsfbk768g6hV
	 /iUI2DGd6Tk/bIJDmxbJ3aL1N9BtZhaWK7YXa13k28WZF3FEGgRLZSmbeEgp5TLEOvYGA
	 yAo0bhApmFM0oGlhP4ZK+Z8QLQrfUSiidLamXWLtob+41rhpj79uMLKBWGyfG3m7JU/ze
	 tiiumTBMP+1FF4kZvOQ6sQI8pWLdV89TY8IpGwn8fOq8mv/23rV6JEq9ZYrxczb+wQoLv
	 PAhMgbrPS6s+y6LzEBXUkjzicM+BwRwXArRs4ijOLgO/knzW1DmzCSXVZ1EwzTsz2yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044369;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=2mnwDkmM9qTaxAIpjY9E5cwF5v4uBsojmfS1x1yekV0NKT3YIe7nTqbS9IF3fue//nlW
	 XHfyBtv5iHfxgs9McrToselMqvrUvvkEEvdvMV1mTnR0QxvKx8EU7g33RXDuqzSlJthnf
	 31WQv75v+yjgEBcqaVyE3z+7GtsNHzzA/CNixzuPCwsiVeTEfnRx9ZjewShChQ3zX/0WS
	 GoJcqXFLaEHL5rbxYGeIyT1VnuJkSX2wM0WBeEtjarf+WUAmVENVGY2AQAqZsNx2sxQEK
	 pwV5ME/h8REylcffXCws6SLAqmZxQjDTMM+kG9nEhj+IY/ME4Nw1FRCInS+GaIluM1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91695606A31C;
	Mon, 30 Nov 2026 13:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91695606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5B86768AFE; Mon, 30 Nov 2026 14:12:44 +0100 (CET)
Date: Mon, 30 Nov 2026 14:12:43 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org, sandeen@sandeen.net, dgc@kernel.org,
	aalbersh@kernel.org, bfoster@redhat.com, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] xfs: move _right_neighbor_result trace before
 erroring out
Message-ID: <20261130131243.GA29203@lst.de>
References: <20261125174607.135959-1-cem@kernel.org> <20261125174607.135959-2-cem@kernel.org>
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
In-Reply-To: <20261125174607.135959-2-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
