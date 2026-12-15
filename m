Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321989;
	b=UgOl8gKsP9HQKJPO3Va4wh//gAkYGeEjywEG6RD8byQaKa2THTSHU/CyNQAqwpA8wXxm
	 3ga/S1ezGqcneyGugnffo0eS+MvyRSTmvv2+ea7nhV1azdkd9EQriH+5jZ5tGCpbA1k3P
	 Gjn2rNAWgtlnpc8yjRdrxGMenxyrC0DCzZtSGjLXQQZ6FQxFWnS9HWlLnkVJz/ywYsjz5
	 DvsWoTIQDvLRuSDmxXZmjj6HuiwKSFBtj6NQJKbX9Xjfwsx1klRdJN2Fa9ajvJtYoG4L+
	 k+4Y/s1ReCf61ch+A4bv8iiz/+0FDoiodrQiAuTyGN1p9eSWiywbB0gJXF1j3krITjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321989;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=9ZgTMebE7wnmItMzeRDXUJDO4+UMcaTdelQ4/1a+4ww=;
	b=B2IffuDk/attRzFV6mHRFiBjCvoAMrwbiq6s3RxWVWtX6fyCxFG/q3yBpo2NVmo8O7sm
	 JDDi1W/bt/EllDrKF7ZbAoDGn9QA2jHNlEPQ0cpN9Oz1D7oRxlylml1LiGUV3JHyk23Ve
	 tqZAxO5Aurm9NKATPtdt92CmeFZRGR8TnS77wUNPg6E1X/nUB00w6xu05TuCMe5B6O5rD
	 d0BnSBg7PbSSOGSe7kp52TgRqj+zMupCX2H9GsoJJc3in71WfnLK4y1GWzycyAxI9b2qT
	 5T/jrVW7XmBk+XKxW5CC39Cr2GAVOI6mW/mTrrSM/BhKwg54kXQm10mJ6OzBh/MbBUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iCe5xI7J;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD73606A31D;
	Tue, 15 Dec 2026 08:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iCe5xI7J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=9ZgTMebE7wnmItMzeRDXUJDO4+UMcaTdelQ4/1a+4ww=;
	b=iCe5xI7JScX+2UkyQxDVl6zksILVMvPivCTcPJynx41QmyhWJtu5nwS35MFQfe
	ivoUXlhqCEyyebyCoGiXIgm6xEQNZNO5ZOiYpM9JR6A6toAheYng2CftZOHAaGAh
	sFwa3JTwFQkZJLfaVPZydkKK2PJnPzRQMP06LDr2ZTtbI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wBXNCHh9CBrigOjOw--.24629S2;
	Tue, 15 Dec 2026 16:05:53 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Carlos Maiolino <cem@kernel.org>
Cc: Shida Zhang <zhangshida@kylinos.cn>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	zhangshida2026@163.com
Subject: Re: [PATCH] xfs: optimize getbmap shared-extent lookups with a cached refcount cursor
Date: Tue, 15 Dec 2026 16:05:53 +0800
Message-Id: <20261215080553.1009712-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261208084307.33860-1-zhangshida@kylinos.cn>
References: <20261208084307.33860-1-zhangshida@kylinos.cn>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBXNCHh9CBrigOjOw--.24629S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUY38nDUUUU
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5wFYZGsg9OFU4gAA3y

Gentle ping on this one. Sashiko flagged a few issues on its dashboard;
I have a v2 ready that addresses them (bounded AGF/cursor hold, advance
bound measured from the record end, the consumed_end re-query, and the
corrupt-btree cursor reuse via an empty transaction), rebased onto
v7.4-rc6. Happy to send it, or to fold in review feedback first.

Thanks,
Shida Zhang

