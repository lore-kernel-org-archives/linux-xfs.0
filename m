Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234393;
	b=mm0Hva0qp5jQgIX2lNK+WEk45c0Rz2ELgs15Nox4hZRNBIrVDi2qwVMNNK7iAgRt7DQl
	 3RIKHF25tF/h5x5E5JCBsx8G8tWsv/1IAtk5iLHURAxQHDWp91EJw4k6n7RVVRBRg015r
	 pCNRq/omWksk56DQvWhcYFosISR34n2UsqdZV63hmUusQyaLzVvgWMV3MOh1BmmDXwed/
	 MKWJjkCjUPxzlU37MCaLMfy8PcD1wSzTSKwnG7Ss2EGQOrALCXnbixJSPyXHIONwfK40g
	 3Uyxx8fM12Tlyiye2X5MayhgC2eDJM+8ma+RktjMnfb7/Frd9rGfGEA9b0OqIsNtxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234393;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=3jcwkboT8NxhywbT9SJx9t5SVpjYeqzUSvPjIYtG342oBvfwJaBSOnJBMIiOU9iVzpzX
	 RPs51xLLRD6UdRTBWy0/R1L7ClVPWjswdANTgqLt5KNLmMIfsz7MPYe7Q4pTX/dXis5HY
	 PMPcet5h76W5atP/VAfY4H9nDySX6JQZmGmNxh5cZp2U7fXqJqJ9BEMSALuChJo1ZYvq6
	 d50pGhOq4qxIoTLg6WWpZTajnH/E+uTEIP5TFk7/FRtxicFj4kLDquJaBHXuWWwzhfqZ9
	 ERf35uH2NxgN1t6kCtdkfoM/FWrqwXwvqzowzjAHfI+SEJ5kpKabb6uqWneQO3sVMCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B79606A32E;
	Mon, 14 Dec 2026 07:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B79606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 7399B68BEB; Mon, 14 Dec 2026 08:46:29 +0100 (CET)
Date: Mon, 14 Dec 2026 08:46:28 +0100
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
Subject: Re: [PATCH v22 10/26] fsverity: hold shared invalidate_lock over
 metadata reading
Message-ID: <20261214074628.GC8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-11-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-11-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

