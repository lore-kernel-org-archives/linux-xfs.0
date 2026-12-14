Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234048;
	b=rSJ9J8TLH3XtzhJcxv1FJBiXtp9Y2xDsGpEOwjo+MwVayAhhKTqyI0jIY5JTbAk5hsLj
	 Os5vdanvX72PkolEKTM6/tIEAk2FdfeZwLX48dy7B9g54P/mqLLaWGYCVfRtlGQRSs5Mt
	 qCl1mzC2kh4H9v5atq0mxCvCFHtiaq+91gEuejgcjvpLjaedPr3dcO5lJ6OVhWpXZ0xtp
	 ZbMC6MunUYDQ/5C5aE5A5+lv9RAouWXzNE/2PV3Kbl1tIxCV6yryAXbFZ4Gikr977tsrt
	 WQBaB3AkeJ4vnb09VDDTRQTSm9CQjqBDRInMlMHy2EIALSo2pFFcMDYzPec9cYaWP/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234048;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=gAHYxHiOY7H7MXKKLpCOYjckJ+vM9MVJDvsPlSmdfx4=;
	b=N2Xi9/vmPIaoDx5aefvCcrgdREZNF0GvYBJBCWydBtYuuUzgcr++KojDFu3o2MNsP07D
	 tnCcLNOuvhG9HXPYDha3roRJL3Sqkhg+tyh+Ugbv+p6XOLSq81vepdAemrL7ZZsisPzF0
	 rxok718sXzjKFpx7ZWzY5OTOE1jIuDzD4Olk/24hLxo8ObJmzrRkyZHqA8A+w/yRwi7/t
	 6trFWdz0hOeMJYvJEjlTcQO39hD0avejf8r9hpd3mIMb7zyXCZnisJKv4fvIv4ASCTxUH
	 UrYR8F2yRXV2HNiJNGZuvSYph4cCeqAtlyDFcR2KGdr5l3M1vYZ8dND9WuN3QWT/CDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GqFXBqPb;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF9D606A31D;
	Mon, 14 Dec 2026 07:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AF9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GqFXBqPb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=gAHYxHiOY7H7MXKKLpCOYjckJ+vM9MVJDvsPlSmdfx4=; b=GqFXBqPbsv53pDApNwvJS3QB/Y
	48p0Euuof3UqQ6h7U3j7WN8Xmyn9pOPHM2JkKx/KyaDzt+/7cXSopdykzCKeaKK4AD42Ns6TeoEq3
	NP5wRXiVorZaY07UpT9PAupewXr8fbc66H8dNUQwZr6ONxTJoDKF3G3WvpADO+tSMXkGj0DLQIxZq
	Wg1NwOWDAW15OREla+dltM23Ta0Wm034wa861pvTLYXiE9hR8a/9jRSM5ZQW42hD5Yc3mNTu+Jk+a
	fmvwXiOPGS1j5mZe7sK8JRR9AjaopflNyKaGDTnJj0sxMMYIsCxb1cGMn7UFKBzph4q+B/C3M7ir3
	oTfmmh4g==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0fv-00000006WpT-3yv8;
	Mon, 14 Dec 2026 07:40:47 +0000
Date: Sun, 13 Dec 2026 23:40:47 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Zhang Yi <yi.zhang@huawei.com>
Subject: Re: [PATCH] generic: kill a truncate just before it zeroes the EOF
 block
Message-ID: <ax-dfyQpJSoXOJGA@infradead.org>
References: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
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
In-Reply-To: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Looks good modulo the sashiko nitpicks.

