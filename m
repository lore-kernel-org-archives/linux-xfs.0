Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003082;
	b=3uB9EOqlRYTAa3RKRVMNBEx+2BAQBBuKmEWlyY+PSQgfeOm88hs0+eZ1Zh2PT+6oWlyB
	 jSPh1HIMsrWnxiI1S/M6yEWKbI83ESlU6G7HIcW/edjFKcr2RUcAudBamrq+1Zls3HPDc
	 bCgxukB0qO3dCj1ZJN+cwo21wcg2fhtpnWoqzY+Gh2ws6ffnxm7RrKTXpdFi1ou8p/Jxp
	 5cGxpLR+baS0qkgGOZRmeqCOD8iSRuT78vGXtqvgKQs3b7VLr5/07C3Ps+FbdFNzPsbAb
	 /cpVr2ExXh3hV6DlYFaRmAIaKZGiL+kNPBokxOEKRhwd99xdBf6E8zROGZNvOpzfZ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003082;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=fTwepKMPH309zZykxQiNnSx0O3+zxlNR8CiTGp0TZguCVdo2RpcSeij4IGTfFSNYwqdO
	 zmc/cUFyddaXMy2f9G+hokbiVLxy999IcKP97wotobgtfgtr+fPsCGMN1fEuvP6BqZH+4
	 hF28pVa55WRBZaYud4HXwdze+PsNY0sZ1jBDSUEky99N1yvQZtW/k8BkX16MbPlVFth2x
	 d/34Qgh4a8PrA5Fai3P+uy1RGSoXvO82I/GMKZn4YLsGOe0jCBDAdRRa5uhiYXpUImn1G
	 zhKR5uxvunJqLFJqJq2j/ZRt5EfomrtrPTvZhA/nrW2y99tN9mZQkZoOo0D9IqShOkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE1F60A383A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 15:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE1F60A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B953268C7B; Fri, 11 Dec 2026 16:31:18 +0100 (CET)
Date: Fri, 11 Dec 2026 16:31:18 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: hch@lst.de, hans.holmberg@wdc.com, dlemoal@kernel.org,
	linux-xfs@vger.kernel.org
Subject: Re: [PATCH v3 3/3] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <20261211153118.GB23476@lst.de>
References: <20261211132703.430929-1-cem@kernel.org> <20261211132703.430929-4-cem@kernel.org>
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
In-Reply-To: <20261211132703.430929-4-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

