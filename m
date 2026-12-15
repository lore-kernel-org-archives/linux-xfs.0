Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297486;
	b=lFMzMT+Ue5ATb8gtHTtMh0OoQLR2+kCp4DjDsbV9Yry71RB15SkJ/tbMMR+TEPLdgNWQ
	 LbsKSmrKzIOOJkzQRiMjT3GFPUXNjLVL8hAxn64mpeFJeFTncsFXp/wgLXeZVp2/4gbYt
	 CgIe/1OaGbluddnlSKmN0/S2AsFC7hhzyccpRTxELnBmW7ej6so681G5lWFEieGo/g+nO
	 AnAMWCEbzT1oBlt9WS00IlkeLEmASf7HB2o3pykvWJKn9YceiDmBq6ddQWnyp08EQbkDi
	 wxzqxFw/CWXp9QBHDk9MDNe4hfhkBRTZCjeJTLXWVkMKukp0JkrDSMIY9WHvsv7WGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297486;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iwkCOS6Tlh9iNNOg/RYfNn0/oAN5RrvxazcADRDFY4c=;
	b=mMXeLa1JWjNBO3mCEzi1W8V3kFIb/lGetrOJv2UlLLuO5hZs663I8RTZz1R6Eja8R/l8
	 0yP7sBM/Pkjf1XoAShn9qUdgvR5QVmU2O/fGK4+d+B4EnXCymHTdxli+tPUf7bPYzlsUy
	 JST76bbCzJDOl3qfxKKlFwzrXJDjTOAT2cWvqwCj3wlL9AgMx4VGgzJ6/q/AwukdU9WHZ
	 pepklxwsfIgZllvVVwj2LS+K5hJ7oKpQHSxr7ANn/a6T7OXx6ysw0GMUeCr56JfVFh3zU
	 GhIjP/xyKkb0llT/ROEqRrZnUg7TknbDKLEQLtoggzf1U5y1RZQMg7H8Gi7zy6SgkGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=nnix56md6zh4jjavubu4q34jam.protonmail2 header.b=FCYuuaL8;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67722606A337;
	Tue, 15 Dec 2026 01:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67722606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=nnix56md6zh4jjavubu4q34jam.protonmail2 header.b=FCYuuaL8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=nnix56md6zh4jjavubu4q34jam.protonmail2; t=1797297484;
	x=1797556684; bh=iwkCOS6Tlh9iNNOg/RYfNn0/oAN5RrvxazcADRDFY4c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FCYuuaL8Ul6SdxG/vEIL9KMqUdRgIWxNS2jtTU2bepzjeWwkQZhiJwA14xwb33H3Z
	 Zp78LeDv5O5TGtBm7yxOAOKpI6VuSp2zku3V4/QVHLOYbLh4U1d+kn2g69hzGHJTu7
	 bug9ua/sAKG/irBN2P/6i10+Cp27VK3uyzGvMxdaXpGOhtJ6aznz3A6QJuOHicckW7
	 XqN0InoMhIQltq8Gump0G52M/oW1PwywROw/wutQPHyWnn5LhJAID5FY3/AeL6fsjE
	 DMPEoqftDD9hyFwqVtw/t9Jv1Km/dGcvdW+zz6zxK5DkJ2TL2nMLR+E/kAslvpvgLz
	 q3YogTb9dlU0A==
Date: Tue, 15 Dec 2026 01:18:00 +0000
To: liubaolin <liubaolin12138@163.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v9 16/18] ntfs: write through the page cache when direct I/O hits a hole
Message-ID: <179729747704.1294763.6544279161872705338.b4-reply@b4>
In-Reply-To: <fe5dbec7-e870-4da8-93a2-7078ee17cc00@163.com>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me> <20261211-b4-ntfs-delalloc-fixes-v9-16-989a44664d2d@proton.me> <fe5dbec7-e870-4da8-93a2-7078ee17cc00@163.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 954200b0c2843fb7553dc4cbc96ec0b6ab2b3d2b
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
Content-Transfer-Encoding: quoted-printable

Hi Baolin,

You are right, the check above returns -EAGAIN for such a write under
the same hold of the lock. v10 returns -ENOTBLK there and has a new
comment.

Thanks,
Ernest

