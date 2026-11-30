Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042388;
	b=3XZ4F5cfoFReWGF/pfo1C5qjUgtNju7oKrTX4+1zVN9Bfuex0rev/dXe4tpPRulPntZC
	 o/jEipH/LmmggxpA77puGWyIpOyPuPDJByoKMB1HylPyzKz6f2xZupe2cpa4aMWkUwS8e
	 u/qVgJO4dy9aQwxOMiA/3DAYaAOIz0cwdJx1eMQTwz2TB9ysRKlRd9NxXlNkwr1gffAi7
	 soUH9wOp0RboKxDw1BGaZlrp37LLGfvoWzwr+5zgOAvHenfDQfBETL6Hc71/bPQiUE7Yc
	 Y7EKD2gwHbVYQClOMOwOT+Zct/2Antgf6gdaNaMhIUAiF4Mjp0qGGVyBi0UJXHFQwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042388;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=OsiJb1EXy8vfKfk5dMJXmGwMgkz1iaTKSCEN8VM3xQFI+mbmw+SqRNtFY96ADiRBrfYz
	 GEMhMHQZcIEJ0z50qhs2TdW4+6WzdhQtmo3MKxB+h7cufR5XXJRNaK9HbfpI8uwvvs8xy
	 OHfVFI9nSg9ujwGvaJb28NC7ET+x/TJPrNNI1J5u0YY0sJMEOM71eVkmZpatXfrMiZqSG
	 KXfPHJDzyA5oWRNJ6V/q9hltPvaW4uZ7O9mWgcLZtvJWqt0Ua9jOH46Xfqkk/GWmSh0i/
	 UMSAntu12MLUQ5F2cF+OOVH9BWYBmkWqWQaLXhSYZpqJ1E083AVwPqEk/FZC6RRRP2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nnHBwWRc;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A18D1606A31C;
	Mon, 30 Nov 2026 12:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A18D1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nnHBwWRc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=; b=nnHBwWRcECK/XAjLQDOe77+gCB
	d11x1aQUk8xtHLyC/kPBK0ZYcRh89OJPGLkN4WTnCZKyVQ/Cc0XJMAfH17DTT4/+8aQ//rRHbWcQN
	tyzB84LmkB8HLt07WBEVNIAtjxWT0zkAqiQUBpZhErtwBUdiOEJ1k+j/0Vr+HJ770LFMdzSiRuR5q
	flnD8pdkCAr7LHDN6MFazVJvUrfnS34bf8KGBIM9Ft0Jknp0yVltGtNeRDJzooR7ZDEi94jBRQNS5
	WpiZjwduuD1ZN5riQ5RB7+vHsvXqEyvUMnbsgYDi3ug5OnF9CFfhxlv15fr5mxIQvy2uOBdB6LnFu
	qAJ3N8aQ==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0fY-00000004W6X-3Mw5;
	Mon, 30 Nov 2026 12:39:44 +0000
Date: Mon, 30 Nov 2026 04:39:44 -0800
From: Christoph Hellwig <hch@infradead.org>
To: zhangshida2026@163.com
Cc: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org, Shida Zhang <zhangshida@kylinos.cn>
Subject: Re: [PATCH v2 1/2] xfs: factor out a xfs_getfsmap_del_cursors helper
Message-ID: <aw1ukE9nW0whLRQW@infradead.org>
References: <20261123075048.3658960-1-zhangshida@kylinos.cn>
 <20261126013009.533557-1-zhangshida2026@163.com>
 <20261126013009.533557-2-zhangshida2026@163.com>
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
In-Reply-To: <20261126013009.533557-2-zhangshida2026@163.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>
