Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112551;
	b=ZL0QoCzyOcODxl5n1suJtKo3y9iGWuvnKcZlB/8IXyIy8T+vsJ6GfTjJqS9Z4vMDC2Ds
	 8lPg+gqaNbBfkuz6hq35oUsI3VoX0jyqqOiystF5BerGXTPipbPa6+oddYDLP5KP+e0+C
	 OyJsEtcYd34hVjksC4NSgb33JfI9HXpXcPOPfuW2uMYqQfLSYSFybR6UUsyMiNqurnDnC
	 utEqe2R1Z0/AxbF4pZnJd5Gffn1ZNxvPo6oFU/UIninf1z/qpU3xgCQWoaTj2CZ+rtffE
	 T7mN5JLnbyKcYzhs/jzh9Ii8RizaMxYUuJQjdP6k+R5RmyPjoTLawrQ5ExWfs6464+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112551;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=W7XEHAxkSy/r9Mhec0acYpQWbCxJZrVZEDbJDIndUZSto2HF9izPyxG3bysttzYjttc9
	 BbyROfIe2vC97pnmPjvEvhx0OLM5IociLYa4BXuj0Kr5Lm0NsWyNB3IpRCZQ77Zuy6Lc5
	 0+uPwI/tm9Gs0f5y5WoL2B6CZyCPl1W0SHk0zth81BMMWMYGu1ciJ3fVYuPalftrVNnnm
	 71C2i6tBGCmBfPdo6C0UYtYIHnsxNYa1h4hH7RhKMdn1XT/z/6CtBOua36JY7q/rBWb1J
	 14pJL4nPw1GJ0BDlMKRXhWkb5OfpY5Ndn7s36x3ig9oIldpJ/lWlOBy+njSHP27iz+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5E6606A320;
	Tue,  1 Dec 2026 08:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5E6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 76A0B68C4E; Tue,  1 Dec 2026 09:09:07 +0100 (CET)
Date: Tue, 1 Dec 2026 09:09:07 +0100
From: Christoph Hellwig <hch@lst.de>
To: Zizhi Wo <wozizhi@huaweicloud.com>
Cc: cem@kernel.org, dgc@kernel.org, djwong@kernel.org, hch@lst.de,
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	yangerkun@huawei.com, chengzhihao1@huawei.com, wozizhi@huawei.com
Subject: Re: [PATCH v3 1/2] xfs: remove duplicated xfs_attrlist size check
Message-ID: <20261201080907.GA26816@lst.de>
References: <20261130140058.2600810-1-wozizhi@huaweicloud.com> <20261130140058.2600810-2-wozizhi@huaweicloud.com>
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
In-Reply-To: <20261130140058.2600810-2-wozizhi@huaweicloud.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

