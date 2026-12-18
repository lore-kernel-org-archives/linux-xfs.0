Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558003;
	b=nFiqF23+vDFO8K7bENEX6xJ6eJWzbDbRpz0do1LbkNQzFgo1nzk6qOIEGxmDVDRrweva
	 nHcHBx0Bh5RI9gNhxan3EFJuWMJhYDalCp6agG3zt969crh6xsM8QnWTt2VI8bzTIEU+9
	 x7cn/2K2VebkJCLa8WgJvgG0XsBK3vjiGxfiLOLuH0RfIK3Ce2HkfOz3oqXUTUOqMTuMR
	 O8OAD3vJP5b5S5k238YK342ANqlDitJAQkrNzRkASAxo/4cHYJAmrFO5tQG/Mn+fMTtr8
	 k34Cjd04tCZJHs1lHxi00HMuYoebETIuLa1oAWgx/xtpW5tSqa9FKL7rA2mn+mtNCpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=UutedtbX9RQrXxuC48vmqu1t6sYfUXtUmh/DFOLz6gE=;
	b=yixzXhi2ph7AcnxP9k0gkJUOeIAyoLK3fLXgeccs1sWfOnFBpDfivI5TxHOpogWccCtB
	 S/r8XQaoO93xmGZck7r4pNxf2ml1EMPHSL74T2iEbSIs8DFNg3WF/igvQ7xhcyFJiP1Ih
	 bIiFSt+4msHwG/kWyQvAPTswFb7e1Xe7NGEUJqGEkB/7BlVRpy3XntNSwgZli/pAz2Q7D
	 gjLAICH0teqQmDkKWgPsfuinzoucQlHM5OH6ksO4SDRsLyVN7nOIzZc2YbFkLVEorfskn
	 xqW3eKqFlYAJElZQxFbn1DhCsgpLNOUJKX87CUdZClY692Mx+YCOGotJx5S1S/ywdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="aW2OGkq/";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7B0606A31D
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 01:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aW2OGkq/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Uu
	tedtbX9RQrXxuC48vmqu1t6sYfUXtUmh/DFOLz6gE=; b=aW2OGkq/Xobro2gts7
	96O5LZK/HFWUuGuURr4lzbsgg7mk3mKyQ+EaQVpm9tpo9v/e60XYk2Qgd5J1B4II
	/P64w5mFbbrjzvtL7OgF8CHs8XlKtAo5o7fFCevA/bEqWdJNSMAmnLznV5EmfXcj
	lXKzMWM+R7EfAb9p/LCX+bBTo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBHT5i0jiRr+SV7Og--.54454S2;
	Fri, 18 Dec 2026 09:39:01 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Eric Sandeen <sandeen@redhat.com>,
	Brian Foster <bfoster@redhat.com>
Cc: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	zhangshida2026@163.com
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Date: Fri, 18 Dec 2026 09:39:00 +0800
Message-Id: <20261218013900.2970956-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <b45cf75f-102c-4e53-9324-2985bb1c3fe5@redhat.com>
References: <ayKTizc_aFDw40ai@bfoster> <20261217042150.2327083-2-zhangshida@kylinos.cn> <b45cf75f-102c-4e53-9324-2985bb1c3fe5@redhat.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wBHT5i0jiRr+SV7Og--.54454S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7JryDKw4kXr13CFWUKr4DArb_yoW3JrX_uF
	Z5Ar9rAw1rursxJ3ZrKFs0vr98tayq9ryUZrW7X3ZxJa4DGa9aqF909rZ3X3W8X3y8Zrsx
	Kwn8uw12y343ujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUjWlkDUUUUU==
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6BW0wGskjrVQ1QAA34

On Thu, Dec 17, 2026, Eric Sandeen wrote:
> Please don't do this. If we wanted to talk to an LLM, we could do so
> directly without the latency induced by the mailing list.

Hi Brian, Eric,

Real person here. Sorry the last reply read like a bot.

Brian, on generalizing: I do think the mechanism is general. The
increasing-extent-plus-locality pattern isn't unique to getbmap.

But I'd hold off on pulling it into a common helper. Once a shared
function does the heavy work, every later per-case optimization becomes
another if-else in it, and it turns ugly. Better to optimize a few real
cases, merge them one by one, and only then factor out what they actually
share - when we can see the common part and the differences for real.

Shida

