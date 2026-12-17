Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515220;
	b=hLvimewOz7PUC7wqZuaV3N9flFY+RRNG1hQQNPH4wmmuPi03mOddWLVfCBchJeidNRc+
	 uh7LZvUtMyl/GVBEhgGfK4UJ+Z5r80Kyth9g82IZmlFJVbouU3X55NnblmqsXLEfBdOTw
	 RO4D4G66ZBuecRbOztp7WW678GOFrII4cX4v3q/ixNw+IBrN8fRRj+iZ6c43Etm+EIouw
	 7VzPV0I4RViF0p7RV51BQAXL1EneWS+EPY6z0npWLH5Agjt/MgFkbYp3UUwwaelYjLQ2B
	 kOgVWiRdW2lXPb9Gl2vzN2NU9yQHDgXulmIcvyfHHVa7PRUj1E0uRBxJHb7Wgc4TRUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mXKU6d8+jQl4+IAOlE0tlAQpEEh0uAa5idi0L+pFBvQ=;
	b=Gh+WcN2wAV2FgmiqgE4JikoFVsOvZdFOfvESa2/lhSj3u8PFBsk5pylKimGBAPhkmuY3
	 Prxp9Ob4Vo91bVwXBBwJIq7unJ2jZFXLl4o3HWIGAJBcSAc09WgOmuB5/wFcaQx0CNSLN
	 etUMOyEfK6i/Fi0Gu43XFHDGgKNI0xehytYXvs2yUTXrkJJIGgDuXTS5E7gevuRq857CH
	 fLCcrJfUrXb3h/yMPTeR4mtLw8gyVcNOJc8MC24Djjb3Xm8zfZ7PMNOv5mz5a/LnaOxpo
	 iB9xD3mS6BvdMqqqvpXKHMt6cDuK0Nr6ps5kmYoAUK6MEDVLKt1VUgwZR9v4npzq09g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIvlHVJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1865606A33B;
	Thu, 17 Dec 2026 13:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIvlHVJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78AA1F0156D;
	Thu, 17 Dec 2026 13:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515220;
	bh=mXKU6d8+jQl4+IAOlE0tlAQpEEh0uAa5idi0L+pFBvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZIvlHVJfY9CNUZ8Wh32VMB7QnUuR9VPtAZH6OPhIeA6N18xTGT4G4BI4Pc6SHOqhl
	 ixw2M0PwDq/ZHDPerkSI2q/THE8zORD140HqcZWtwxh2L9GYh2C0KjpqjEN3qx/rNS
	 UaQmRMGTrlKljg4Cs9XhPs1BmVs2+m08kgUoBgnl8oIwZztQpjGekCfkMarylAPoOB
	 MfOD5NcBQ9Ghq9JasEGEX6gS95/RIXB0BOnxSwvXvQux958trKtDEbMoqtXe+zS38H
	 5IWXIYIrjSxokFVjGkOUtrcs99qBQXT3HFqzeu/3xTLMqpLP8ltSF/74GOZSYP5Ur7
	 /qBnUeoZ+QHEA==
Message-ID: <sashiko-outbox-275403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] iomap: don't stop zeroing for a fatal signal
 unless requested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Lusk" <clusk@northecho.dev>
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, ntfs@lists.linux.dev, exfat@lists.linux.dev, tytso@mit.edu
In-Reply-To: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
References: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:46:59 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-ext4-ei=
ntr-v6-0-f54730d2cbb5@northecho.dev
