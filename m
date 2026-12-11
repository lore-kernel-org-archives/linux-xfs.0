Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028040;
	b=v8GNE3jqDdJXBLWj/91jbkCmeLg5agKoteX1Up6DoiqUiDz+d2qq4vNCglR6HjYOeV84
	 ooM3fo1SU9mALunzwQwpDwMXvwDsm/YgC2x5k2Q6ljA65Hx9AmoWYxwCk9uK9FerGCHKk
	 971PEFbmDFFsooOCyQ32HwBfw6S3FHXfdBa0cJYfVwfHvbyal5nnMLfkWyPRpwSNrLkUG
	 xnHyfZEaWuiP14aPv/UuiTtw+nOTnYEh27MN2rjTrmza6rp4M/tJZowD/k0SNHVyuS3y1
	 Q3waYPHF3kUU15WYoCXcmW6G1H9eF6AsqiqRHqMMLIpm6lgq9BpmAWg+PcA67p84yaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
	b=364Bdi7hLBrsgCRwf8NEiMOe7q7s+wFRkoV0f+D3wNl+goZdjJzPl7CruKd/jixrB3cM
	 jejBx471NPUfB/xOF8CwbCThn2uIUodS1H3g/E1gC9dKvvryvyjJ+kE8RZfNUdO3MI0hB
	 tiS8b+QLfRj+ydagPc9S+xwr4SHvQcXwKMxsrQ/ISqL0cD5aaYrPZixKQeCQMbTiBB4Nw
	 2RhYKF+Ae5ogBmKYhvFcbUPMPjQT/fnLGjGhZfIXQbltrZeTOSK7u1TE3SOxFYkNiwnn+
	 PsDtY7nfUQaIszSxgL4t12S3ZkOxyV2vS2tHnx0VOsF7mA2h49lY3OLxCkub/yOsYOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AsbMpmKz;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167A2606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 22:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 167A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AsbMpmKz
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e2fcc300so15632947b3.2
        for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 14:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797028039; x=1797632839; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
        b=AsbMpmKzqIx3vO640sNGUweVDj8uqnWALwjrAbXw0MjcJsTL4Tp0TetGrQqx7IUbwR
         VhgVjJa2l2QxceZv/zEKcZ2XyGiNG2+zmMDBpGmuEfj6KloLd4iBDIMiRxanR6OJALaq
         iM/FXbOsskQC+nsi9DCo78m6VDmMgnlYCeo9v8qBhDCLdITqqJO2TsKwOA+2HxS4npAZ
         g1AWRgvhq8r+/oACJya/wtoQeXXCWMlrDZLqVk0GwMgCTzhYYyZPMvLWkUj2GjkelDE7
         2uEY7qMLIierSElOQkJ/51L1Rw2cAxe7xzH3WI4gaX5+TOuQ2Gw/YRMVAAhVANauGH05
         MzMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028039; x=1797632839;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cRUnM+bZ/4jH/icWE29Cq822DIRs/EaKcb1hhqVEsvw=;
        b=Ywuy+HqlaoKsvUbAX/zhX32Efj4sQSXaf7Aqa1zGBimDIR7RXvMxW2p4mlKSCi1R4S
         Qu/KV/qZ/XG2PwNad+PnAW5cx8+Fuuneg7XNMNgKKRSdO7bclOgdEhjgOBZr89Ol9JaU
         aKW/hvoaBl0w7f2cOBEwOBCumJj9xvbpokU2rV2lOoFpUbdHyBPHcxT1ivLeo1m4PmxU
         AfSlNckQQqMWJe7bgb9ahAtucRqCq+XkNM+1Ic+pkGIx7qj6JlAVcG3WlD23q0cy0FV7
         wOfipf7h6FJRz7LoBiQzX/Uo5e67V40TGc1J/3UIe9+3RhYDTyFevHL/bpfU5ck1LR2U
         oUOw==
X-Forwarded-Encrypted: i=1; AL+hErEBgm+fDk7gJ2QTSbYal0ha+MYw16VXtHBygPZ09ynxKaYj7QHFEapBqhz0zl5RPRUtESaMvcKXgSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh0Ym6RALm4eG6r9O8YsLtk+cemOIuBLe7tB66dNcksus62vXH
	58sSFxRHDEPLwLoUNC87gauUmEmyeCyVp1iBJT+eseqFyPaAToHhdVgp51okYf/q4ZY=
X-Gm-Gg: AZFdTZeYQe/UipEGscxrPUU7S3k+ar4LUxiVhfHlo1cMweCwFnsrFSl4loczAeIYNtc
	wgl6ScTrzMNjKnFW/xfgu28Zk3mlLbgdNOrHT4mx30i9JO+aKnLg8e+d/EdWA6lKQhgriBmZvyN
	xL9pammeYE8XqeaD+qvSIW0H6LTAlKD0TEjVHACsw45OVISN4qp4kOcsm2f+SB0LcdvcE+7bG0J
	9MAw4Ek9pG7LIiYhdYoWXae+LmoXRMRn+c8yZzUfx31Gem/c2T9Eo4moqJi8Vb1AUvOeOj7v4lG
	IAHrTx1U2SPoSXygNzc9pD7YJah4tNV4VYd9EqvNRNeNYAGnIjUhAHx+pEVyUWx1X/40OkMhbaM
	/WdJGI0k/m7KBkIjmBAJzFw4zwLegJ0Q1mRX6mJnCCCzFUOGAWK6cuTIaQ4YmItimEwEDuAvUbz
	/eaum5+NmT2sof/82IHvWMiZ2+S3dwE+uGL9gknrzAZj6h6SaYH8UcxiaFVG02DreCu2Cf6ywXM
	4Ck5MLH/Fl6qIXcgnevQz0bmhTXDIypbMra73UFV51yeVDRoE9KTH9iwLXnwkJecXAtmeb0xiE6
	2316aJ65WCn/tJCxUTNVrHbCNBcuiG2Ca/g0AgnfvmAr4cOeIXK1eUvE2kQ8kmNogyb+kV8Ny7N
	mDiNrD69NLDYnPq+qceB3oyYs2shBNBIO2/ZSd3TkffEUeMVr9NGlMuS7CMius6IAfcDBXEF0ID
	9cfsdw+2ZuQNNH3GpF
X-Received: by 2002:a05:690c:368c:b0:8ab:41a5:63c with SMTP id 00721157ae682-8b75eb73e13mr16468517b3.108.1797028038976;
        Fri, 11 Dec 2026 14:27:18 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:1d2d:7088:668:af4e? ([2600:1700:6476:1430:1d2d:7088:668:af4e])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ebce54csm16269957b3.28.2026.12.11.14.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:27:18 -0800 (PST)
Message-ID: <c8de37533031916402df59833a93cd772d38a0d1.camel@dubeyko.com>
Subject: Re: [PATCH v6 02/11] iomap: add iomap_dio_fallback_buffered_write()
 helper
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Christoph Hellwig <hch@lst.de>
Cc: glaubitz@physik.fu-berlin.de, frank.li@vivo.com, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	vdubeyko@coreweave.com, brauner@kernel.org, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>
Date: Fri, 11 Dec 2026 14:27:17 -0800
In-Reply-To: <20261211081926.GB28433@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com>
	 <20261211010633.502503-3-slava@dubeyko.com> <20261211081926.GB28433@lst.de>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 09:19 +0100, Christoph Hellwig wrote:
> Looks sane, although converting an existing open coded copy or two
> would strongly increase the appeal.
>=20
> Can you try to split out the iomap patches and send them as a series
> against the iomap tree that convert the existing users?=C2=A0 That way
> we can get them going, and you can either pull in the iomap tree in
> hfsplus, or if there are more issues have it ready in the next
> merge window.

Yeah, you read my mind. :) It was exactly what I was thinking about
during v6 preparation. Let me split it on iomap related and HFS/HFS+
related patch series. Are you OK if I prepare HFS/HFS+ series without
iomap helpers and then modify the HFS/HFS+ code in iomap series?

Thanks,
Slava.
