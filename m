Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238485;
	b=Z9KcA+fr8sLBUjB8BIQtcmkx5g7m9HmT4n9vEw3KJhjF++VnsjKzP5fFioesSuRnB/9f
	 IKSnTqfiUblOsTPXFIK8RYFXIMHzOKQNMi1FQr27fnuDuG82GvAgsgMMdqH4wDePgKVZn
	 LYUNkwZvLwM5+V8tytT07rpnieKLSOiPllYbAM4J5MQK108BbwPmGVAw8U0OmUZSTye/V
	 LWIV6t1ZYJzCnnjuCnLH3taHi636hi0zWl6y+t7Kd8hf4bkkkypQfvWBF1rtyZE+/6f3c
	 MRGezG7PyUbr1u/ldmTnW+n0Us8z1hBZ81Z1FVpiltvfzsVhjueKIc8Mgkfjf510x6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238485;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=4RmsYAP39IAH7AXsdPQgvid005kxZVIsMGL1UosRvps=;
	b=L+7HI6PSW+h03QFGa5R3vm6QHh07bN5hG0OlrB/6qptZjyLJ3fWJt8e9Lrr35TEjW7+y
	 58yLBv1wRx1ik8EIDbwy9cG1eUkIY1rOF0WTtXASoMng8sLcooV1ejC1pgbY/RyGjmK8T
	 QxnIRR4xGxiR69vaPODWQ3T3p3EFPfFbN83qCR5lgVzaz3nV6oMhulhKfAVNMBE9jhNvm
	 IK5UA3V2/EAslQoUa4TfABps2uEMNLM4ClVFrix2GLsnoHt/Th6de+tqsvh3yLjShX2EY
	 wJIqVpSOCj8sxY1Osesv88aHXV7NiAiL5KwrgpKofhJQ7rxnuRfx6t+BcXT88gwZOwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=36ZFcAre;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68522606A31D;
	Mon, 14 Dec 2026 08:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68522606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=36ZFcAre
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=4RmsYAP39IAH7AXsdPQgvid005kxZVIsMGL1UosRvps=; b=36ZFcAreBNszNSvNwncBSOqghp
	iem09fLSG+eLHOsrbKToSehgKzCCplOTPfszuTV/TAnet4qBSpCYAMjcylQFOpJJUdK/Wi49Ne6Sx
	Y6nqPjxnziH3NIuT04Y6PILecccW2OLuEcHg31eGrXmMX/owcTSGQHHpzX8xyIvPcQZhdR1erjXsk
	s2Uk2sNJh2qu6lhDQZ4YqVAQobnR2N21Pii2/gaShP7e+JYnkFytFY9FnfaEw+cUCmOBebd8vX5Ou
	Oj6axl/aRJ1xDkcbITRsl93p1TAkzGpNWfy/pTBs4DPICRCy4+H0siEKHmvaDnLHTzV90c5wLcsr3
	JfXOfajA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1pU-00000006m2g-3TTa;
	Mon, 14 Dec 2026 08:54:44 +0000
Date: Mon, 14 Dec 2026 00:54:44 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: Re: [PATCH v4 1/2] iomap: don't rely on bi_vcnt when copying back
 bounced reads
Message-ID: <ax-u1Jj5uPnElfiU@infradead.org>
References: <cover.1796980162.git.wqu@suse.com>
 <9eb539b16166a7d18f4cf1e4bc282a7fa3deb564.1796980162.git.wqu@suse.com>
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
In-Reply-To: <9eb539b16166a7d18f4cf1e4bc282a7fa3deb564.1796980162.git.wqu@suse.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

But you forgot to include the iomap maintainer, and this probably should
be a separate series / individual patch given that noting in your patch
2 relies on it.

