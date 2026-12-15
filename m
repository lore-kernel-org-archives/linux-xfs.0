Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322322;
	b=egrEZab+3JYGK4jZZvz6NWwdoSItWL+Nc/L0Wz7PEFNxviurJu2cLX6i0LcWwPyaH34a
	 vjQ4UaooSJxo131suDzwEp0NGbuCu78YmyvvE1sKDOS+x1AOrX2iPrNInmkziA3fNsJv+
	 W3PsAkjXumrvIgrP0CcpSxcQ6Nj6MYh7aciB8pbK4OsgZQEf/eQA+Lp7o+XcLklpY/Fv5
	 hs3WoKkppsOtVGtc00t7th/DWbSPkkfqioZsGEl3O3I1mTfOosA/I9YV4WR+GBWgJJ29e
	 0Kvp0fGE0pLHZCVC1d95eg/nFXIh3WzI4ZTI0F+zeat6XfDijdWgjKMgbefv8xLrkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322322;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-SRS-Rewrite;
	bh=6VBZBo+xgYIVGTb8nHHTtkKeGK1ED7RCkkjogsKzyAQ=;
	b=RYD0sWucId26svxz76tPtQg1dx2skoqOH56/dxLRjTTeohnePnaSp6AJXD3obtVCSZIg
	 p4bLJODwQWpCm9GhJbQafcs9PQ/2YxKzkmWfiIL84CJZ04jto5C/+19eToAUjDcZr895P
	 4efEM20PVGJXf6LiBpl3IWDaqkZ9ZgusM0Wf1Ndfhirnev8BI0K49RFZ9FN2CiQd6lihV
	 S+xSJAEr/TEnTkgiJE/A0DXyiucUZGhodQFlHRzt6Vk7EeCSZTAtPhOHQ1ZOBzfMolnkA
	 agb8Wjkr3nK6C6TZS2WuB4r0e++ceSGavf6FJf0HUNMr6Ch9lo+XsWXGAt1QJG/DstQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CiasHp0+;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D351B606A324;
	Tue, 15 Dec 2026 08:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D351B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CiasHp0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Transfer-Encoding
	:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=6VBZBo+xgYIVGTb8nHHTtkKeGK1ED7RCkkjogsKzyAQ=; b=CiasHp0+1s5gwKmV0S2j4d277W
	Jtdkwj72yX2m7mX110VqiMVWk4EW9pYVDdohip+K4HTQlObOFZT9df5OWEzcVd4cW/hiSM82bBapR
	EhF3sRuCeX0qeIrYr7Nwhg0NaNKDFQe6miu4beXFg9hfJPo0xGTNYfRY2U/PWYBUmG7jG20d4vuEX
	oy2qpaJdDh+GSWBA/eGj0u089TIeqtV8L/u5MsZM6LFBInV8sOtbvMVRCCgpuAc/fGie8U3vzCpSQ
	il0YioPYv3OWGvPAdnk0RUAQgYVwhmYKcgAg7bkxWYTow5V2e0JhOpUzwOq0xezeatLtS09sHzMKC
	Oxm+4Qyw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNdY-00000009rcp-2i0u;
	Tue, 15 Dec 2026 08:11:52 +0000
Date: Tue, 15 Dec 2026 00:11:52 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Shida Zhang <zhangshida@kylinos.cn>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>, zhangshida2026@163.com
Subject: Re: [PATCH] xfs: optimize getbmap shared-extent lookups with a
 cached refcount cursor
Message-ID: <ayD2SI2Y4LanVIU7@infradead.org>
References: <20261208084307.33860-1-zhangshida@kylinos.cn>
 <20261215080553.1009712-1-zhangshida@kylinos.cn>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215080553.1009712-1-zhangshida@kylinos.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

I sent you comments privately based on the Sashіko feedback, please look
into it.
