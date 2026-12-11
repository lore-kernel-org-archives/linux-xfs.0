Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977171;
	b=y1taQdzHtKUUJFeG2+KRG2s1LPKtHGl8JEjnY45fn6WW6y10NpHVdKzrB1SWfywN/Qia
	 F6ZkekLIP57dhslBlfwH6VRl60fTA9PLeM2aiMi4dRoNJ+33wxRAQGdFDvMZnAjanl0/Y
	 sLSCrZq12pyNhmWAHpHl7E2hCXsr/E780KEjTBWBSs+hWql/oGyumcpnivzvToFkzviFr
	 w7USzVzPBaNuTbztGn8y1j49iDSX+i1ixRWdp3jZI246MR1ntYRyF2iyzn7R0pUCm/IZN
	 OPq0Y8yJPxes/wcgq/JPthxqCGPegfntPhDGJUT5wPwoDfx2dX36bW9toecHz43jfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977171;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=kSVWXjywrb/TeEr4e8G3zKnEtCxxzwycsfjIgBT6JiM=;
	b=xOgabos7g8i10UvhsuUf3RV0IJ9WD9H57TsbRGX3JuUdUPjHV8de6BhjDZFhvDSaHHfG
	 z21mUzUkUcsgv8UnDwpdxooGSAwnVX4hs+DtAsP6H0L5enEJzSUJRxUzuo3OEV2ntN1CP
	 3KFxW4vAtxGQ3MRdEoWnkpHQ7cMLfE9n3susrWu+5gHQ5fE4QkZEBJMI5hOs4THovQbWk
	 iaYCCJDxCjyXLHgcxZVW+JEiS3yQZ9tSjBS6nBV51cfsSO/PgZndwXQPoqUXhslMY9kfQ
	 qvdub8i65+eTCa1D3kaRQfVF/7g/XA0ISut3Yka5eJUrm2I4BCC4XxtUmif/rFkSHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5298D606A31A;
	Fri, 11 Dec 2026 08:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5298D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 25CB568C7B; Fri, 11 Dec 2026 09:19:27 +0100 (CET)
Date: Fri, 11 Dec 2026 09:19:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, hch@lst.de,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com, brauner@kernel.org,
	linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>
Subject: Re: [PATCH v6 02/11] iomap: add
 iomap_dio_fallback_buffered_write() helper
Message-ID: <20261211081926.GB28433@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com> <20261211010633.502503-3-slava@dubeyko.com>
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
In-Reply-To: <20261211010633.502503-3-slava@dubeyko.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks sane, although converting an existing open coded copy or two
would strongly increase the appeal.

Can you try to split out the iomap patches and send them as a series
against the iomap tree that convert the existing users?  That way
we can get them going, and you can either pull in the iomap tree in
hfsplus, or if there are more issues have it ready in the next
merge window.
