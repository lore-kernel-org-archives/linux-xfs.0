Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745226;
	b=akLjV5/vd/gwXYQpv0DoaritliMHxEqDwkkZO8GaLjJQEXq8H/QA5lP4j18s90H6VX4K
	 XsY0ZrK7PQ7BIhntUSXDBUeVYpMJ1wXXsYpJQO3349uiyjQnfGOaerRgJfvO81xVJsKvo
	 neybxPzLZW0Qh27PJMW+7TIrCs9f8MkK5rHK1rj3m/JxsdufTwjszeCPKeJAWwRqD2htD
	 +L+F7zBtx8E/jrmkyET0D++FSvYdMhZVqxDKZnH6by6vUXt10MEzHHu/ye/go9QaoRRVF
	 IdfmSrdlUq05zTalHsllvyRRmwcq7TopPBi796qsqj8EbHK5KXvsiG7ZnEdY6hsBYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID;
	bh=zL7snln4EIvCwoDATH/PXfDLQzr+hRU5VAdHGp0ObOE=;
	b=2N4dBcDIx93J62ZsT1STRPI+WENmGCeK6ukPwYyL/J12fvlXfnxozoOhjpm37BFbHlfE
	 Df7eHVuInC5GsjqhV6bUTfiN+cz5aR0bmlKYe1qJGdBydXqJze4WdTlGJZQdLayzB/4VN
	 E79h+FP5rdIpPKR6k4s3DEPw1V2kFZKP5zR5m880PFAfyovyxSYmbwYLtKTGRXD2FXBlr
	 4GMRF0hyk5aCzUJNVV+7cVmr6qEfqwJ4VpIjBFfkWv6nCB9eA9hfxALYySDAtLU0Rmhwp
	 AZJUpSnBb/zUBA7ialKp2xCn+URQWMJAQo8657kPO687t0yEPoaCDUsEKTkLZ8akOFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mSZ/HSmG";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0107E606A32F
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 15:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0107E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mSZ/HSmG
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so449009b3a.2
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 07:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745225; x=1797350025; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zL7snln4EIvCwoDATH/PXfDLQzr+hRU5VAdHGp0ObOE=;
        b=mSZ/HSmG4A/KXmWDzsSJHtWmAME9kCDx5L0FebOWJIpuBMZPwIgfJmXKfZSpwheJmD
         mFyv/5R2A7pOmbk8RufYcXNGUsLe6O7EdbZs9rhDr4WHs/kCSi/y6jcbvo3UEuXdGO0n
         zsFfJqJE0fzuxSVz9Mtc7TVlYwrSHXlIeWoWaQ3D0KRvXHSGwN2UMqRJQ3rRyR77QzdH
         tVjgb+XKfsAIyW3BWc4hJf8fGIGDNZrY2OVXYKuBZA3zT57Hwc3UN0wp8G04x87d1uDQ
         UpY8Va8QMuEkrU9ofVY13u3ieXGy6ck2yvxXwl4UT1NBcj+LuyoGFr/H9sZpMkU6XK1x
         Dwbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745225; x=1797350025;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL7snln4EIvCwoDATH/PXfDLQzr+hRU5VAdHGp0ObOE=;
        b=go1BK0VGGayzYVTywG32srbTSxwDbZgN8qqCs8z8GgEaYBP0ZExq7M1aFsk80chjRn
         NaHo26GXn6o6IoBDRKfmYkcYpfJB4iHsExkWBLD+Q1/ZERgnA3OAQokS1lBu5mKFbqDk
         rtzL3FfTAJaZaBoerZ92zuLxAHbRbYoNZXm7Ny5Byi/4wgQCfUxnLFugi1ZnlqK3jISD
         0uZeFg3Mvg6OhXWCY0FkFAAp+Dabw3nPBXO8CWqQPkFaREhfJmURrcPJUgz4rZoEwsUa
         CPhHaaJ7p2yTX65dPXM+lCk9rr1My6tR6f9ONpj9bKGzotPX0e0ppJvoxaJShEbN+Xb5
         mbZA==
X-Gm-Message-State: AB4q+uENYNfz4j1x61VHQXfriXKR0tBVHamCOdqU+P3sAXm4qz9XDCbO
	ylbhISZ5l7KdRGbP/xRHO2jC3BxlWAqnyJMI4fuqTCsYvtHUNVfkhSAB
X-Gm-Gg: AZFdTZc7xkh9XNn9Vcwe9AUnw/EBrdlCniNLNtfn+92a+LUZwcpqKrilqlvixF8WPQh
	VaK39sIHUyICofvxzwgJuE8tEd794y7X26FbJxKjElTUDPrDFl5xljefQfooGLVv+oHR/IfGNwE
	pqeGeB8V0X+uXKZYCxd8uBDSBR3jnWvATACRfSikpRt6z8YgzcE5E4XKUtycbG8g0xpnTAYLdYa
	XwBDDdQSNhAl0EvDjCdjbl6fbRZvVNHph82jzxhxMfrJ0qwQS8WnWoO67BvxTlJai14Rr8nMaxn
	qR2T3zQnbeH3fVWEf1auAJW2SDl5nzGTXSn8ZHDRs2Om1fSoah5tCo9e8sTkwQNdieq3u71G8O5
	dN1brgaqOGuUcYdAZVE5b+eJpu5BLOjOBF/3RlYrQpw94oNVWM2GbKOJb7JDjRiOij/VzCEKwp5
	XcHytTbfmVSVavY6dymUtyoRSFHJmBj1M39jDs9+DWlozyZhffd9Fp5mHU/AWzYEutNZOuzmSa/
	loHOdGV0+H2UpVuaCFeW9Euf/8Auf6nAcVVHv6cHgixjHnJ/b8WuRac/83jFRX0cq6whAxxDElT
	Q6FeNI6SAEfaf2KNKrHa+5t0SotT0ZIE0PSxeq+w+pNrM10a
X-Received: by 2002:a17:90b:448f:b0:3b3:ab8c:c7e5 with SMTP id 98e67ed59e1d1-3b5e06ea3a1mr14087311a91.56.1796745225275;
        Tue, 08 Dec 2026 07:53:45 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.37])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm5063117a91.11.2026.12.08.07.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:53:44 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 cem@kernel.org,
 djwong@kernel.org,
 hemanth.selam@gmail.com,
 shinsj4653@gmail.com,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
Subject: Re: [PATCH v3] xfs: fix slab-use-after-free in xrep_newbt_free()
In-Reply-To: <axfHHBJd5TmT2HTP@infradead.org>
References: <179630412330.565.9260762935217160800@gmail.com>
 <axKAfM1uEnYL5x_n@infradead.org>
 <179644866020.268.4885883217145755379@gmail.com>
 <axfHHBJd5TmT2HTP@infradead.org>
Date: Tue, 08 Dec 2026 23:53:38 +0800
Message-ID: <179674521887.31172.14210264653519710701@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list

> I think it is the correct thing, that's why I suggested it.

Hmm... then I'll send v4 with a Suggested-by tag for you.

Thanks,
Zheng
