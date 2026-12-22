Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962094;
	b=aPYCfyYlW4pBxM/Ml8tnmpRMlky8jeBBouXgLGQtmBORz0MVvFTBhncPWzr1Q9kGhYr+
	 S10byXWbwsRo4OQmzPOosTWYbQyiG7nTQRlt3kEPLj0YE8cQyqxkLk1YO1Cqa4R7fGAhq
	 tvaRhWCLJgnNQBiZFiZCk5PTQld9gWGlfPuNK6vtZJTG6+KVh8ubXUCYUtwm8N2gx6WNM
	 RuRvVuIaRhnLYZ+thZHFsPEhrQ3KH4kmKjS/Ep5yGs24HwS+wPkF/csiX9vjgXFQLuI+f
	 fFUlcyhOXKlkfZQg6MPv5LNaWh73zL6sPmk5ebHeDSmceAwGeqzHaB9zI7/tX7kPzPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
	b=bTU/USElr2n/oi4cenLrOvH/1NcJB8WyfmVwdIS++UoeqXVC3NXFH/IHDfgHzu34nWOv
	 cz4jwzH5HPzNj6exobkY2p5nutaOUU1dt88nf1ezZBYxQUm3MF+x0jGT9Zm/JbI6C0ciD
	 1/VF87LbbTjC0PVlbwkayEzZGMEaz88TegsfbqZBGrZ20nEYGsBI2lO4Y+eNQPzi0hv1V
	 wN4mexr4ZK+umW57fPnbC+HQzNQi64phQGgvnR9Y6OUT1LHtt7FcjYWAJDg89Iskse1s+
	 qfxQEE0/vXB8TyYjHXIobRozMFORLn+hK0p3BAo8KcSjptlUlhboNY3pt6MLq1b3/Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="IU/U5gJw";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6938606A337
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 17:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6938606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IU/U5gJw
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so2027075eec.1
        for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 09:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797962092; x=1798566892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=IU/U5gJwWKnH4jJhqbjT3td3zPTqBCDBGfcgMcQNnm+4x9pL24E6sjIKXsDK9BUO85
         Jazd3kh5NG1DbZzz1Lcv5JLEH+JhOIPcERadjH9om6SZKDW+WEg6PRdc4osWHDl0lM/p
         nCGqBL3gZrk929KxKBwQpebVaK7N2/Tu4we7zUJWjO8kLEargKCbWZdiEdwHCvsqTbpF
         NjG52S1ymsQ5UD3RXw4xZYO4XjMbrNUGSqpKX+wmAnndyhn89DVKp71ooatDHQ21q4Dd
         WaDihB2A21cn8O6LGA3Hr1DU5/YNQXrRI9F0JHB2K3lPfgQIw4pnXlDhRtCbAlB6TGuh
         +Rvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962092; x=1798566892;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awSw/zI3juW36jyBzQbdFouB2oi/GuZRqzUD3LMYJvk=;
        b=P2ifu/9OWcRxtxlHC95eeflyjci3z5XGiJOFz7UFdtqc+5y6rYUwEr3BL61rfHOHjJ
         sPKgfF/FZp7EZKQ4p2RMTZGRy9QF/o3yxWx6fGR2oREWfIo4GT8OTitYtHhewaFzvO1y
         6fmjORLMDOXg6NEKDaScY0EM7A9X7nQ47CPXTBZLan/h2O1tpnjPNYcbKDcTpH8e9XEI
         Q0KhugV0gSOuxYZUouWefU3QBZ9IiZazZTtUu+NbfCzxrnVzA7ICuJcpVPidJ8xMyLTt
         I9jcw6xOdwW4ANmqs3e7BSTfSO0LQhf+fytdKntHiClH6YUTJZZ0qH42F2lbJ34efL6v
         NbPw==
X-Forwarded-Encrypted: i=1; AL+hErHk8AR3QuksaxwjqxUseGVMM1PvVedQg2P3I2K1g+k9d1V5YCMh+LhrHgXUTylnED+Sq4g9T4ph/YA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFynGTNnq2rghElF0K5M/c9lC1Q/nQbPSDjr+tUR9wUG09tGJ6
	lwnm9G4RPnmDquKD5xwxfg+x58QCs3lYukOotxbb2YUrbxJOD4gKJacvbU8PN46f4tE=
X-Gm-Gg: AZFdTZciEMvTtsjUb7P5WZRXCwjIVNVKWl3wgbnYYMHXJ9tGdZ2BRG/5uj2nbvftQNB
	JAz2AZirzJRg7psgSC03MmCVOUtUSMm+O35foKS8FaBBytTO/ywW2T0JyMVpCzpDB0R2YE4804c
	twCYlHPkrvIY8OQh+onJjY9z1zHrS7XJXrDKQtOd/HJHd+KhoFl9RbziYTHBg5W9IF8CLGnQzRf
	KYCOXDZiCl9Ovu8LRuwZzapaj3cSXdEuvNFO/8MOczBgoEn65IHUsH91w7F9T9NME9dI3ObRVXM
	kjqgLhChf2DzQ1YyC7a6QdeTi+l4dWqmcbrs6ksktws/RDfi2lbohBk70SN77ewBHcVDROY6UQK
	4PfdF0PlfeWo96881/AcOIoNML9CBo8lObk9DHS472VgtnXk+glMpNPvdT99EZ/VtqrUdSS3o19
	5OfIpL8s5/JfbZmcX1Vq3XOvKJ/dCYIeAsyl7j6QvvhBOaD5aVcRVBL6dTg2LFqj0Q9su5GjIKb
	H0hQNw6OhRYIAeZRjPk1nupaVK4DOv5TkV2W+3kJzN4N+GfS0hMQJF22KVvK058AlNjlCvq73fe
	U1APtg8poQBoZTS4moEJP4bS2Vh0z/5hOdQg4WfDUmsf+0yEEowBbnEQlWkbCyqlq90OiPtHxCJ
	akFFHGbRbzFITXulj1YanPZj0zHTJtIacUZ8PXqHB68M8ubg/xYx/hR5nzpOn51UINM4PQnyO3n
	axvGZMRFKL
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr3695924eec.21.1797962092436;
        Tue, 22 Dec 2026 09:54:52 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm28867657eec.4.2026.12.22.09.54.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:54:51 -0800 (PST)
Message-ID: <f6de8809-a120-42ca-9859-5fa8557aba3d@kernel.dk>
Date: Tue, 22 Dec 2026 10:54:50 -0700
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v14 00/23] ntfs: delayed allocation accounting and stale
 data fixes
To: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>,
 Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>,
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>,
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Stop spamming with back-to-back revisions, nobody needs to have
multiple versions of this patchset in the same day. Give review
some time, have at least a few days in between.

-- 
Jens Axboe

