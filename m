Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589447;
	b=Jxl+eE7SdQ8ppnSUvP3XJUaEeDkXgh7dSUkuJ5O9C3qM2xaI7nw97ZsajqPMWGBBCbO0
	 P27q26YLerf+kxvOFWHW+k2Zl52XRz7ybga9reUsSJbcwTHhpxg5q/lXHBJtBSgS4EzD4
	 sgMUHKxCu8gIAXBPsskqyPZs+2vv1Ck1Dmo+I2Mmr0XJ+HWvznwXxXklwQjKPYD1zS6Td
	 gyHiA9ImoSYEa/bE5XO77fjk18NA04QZPo2Su4p+Kc6tqMvk7LnfelP03Q9QLnJQ5jJuW
	 ezbMfVo586Qg1S6lX5xAMKtC2CZu9aufDJ6ie69yfYytus85VFyQXhimW7FZZIFnS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
	b=Z44JQVAojlfFzUFyoCimEIygPOcNE6zwMw/mnNJqFSG97ZMpSSiNIEb6oyxT/jzOaqMD
	 UJVLk/ghNiA5CarclhAT5uU422Yu6nm3NeDRa6iY613FWWXUgvTJJaWhpsvAlE3NSOVmZ
	 2R7cGirBd0Nja+pabwkGDgxrZLTb4+Ff8bponZZqp+W0a5fbhmsvS1oPsYrjY/6N7saD9
	 G3nCQv1UqeJNp516XGjxFphUKnQLRSyW2cxA/lToyTpWhw+7kN9n1K7jOES8xinEYJMYY
	 FtP7t1Vpf7IggI1i/TgfyaYLQlIa1mof9dtnai+/DyTt3sWxNXXkjSOz1ASR6aUbf7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GAZWXGVi;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27204606A33E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27204606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GAZWXGVi
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1740361a91.0
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589445; x=1798194245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
        b=GAZWXGViPRMqn9sZ3wjtJbw1omZQaANkVeqzW5S/ibywOvWn65QRpBwcKjvOvvyFwd
         ffUb2y4/HLBnbpgvZEXOyGMMON2yo5JU+NdsR+C5C9hFfGLnCbRn0o0QL+wR06YorAcl
         Nk1tb1lNZCcqkYph9tWDYrUko4Osg/ohifZkTrSWYkOyxXMqRMEGhntfdNbWjS8k0LSx
         fChPf8MXIUOiU5W2ZTPLOZ2ns4VwkVayysBMRbmOCRo+UOCfOpavHLMq36XRnQ/RdKGd
         aBetLtUvFhjHUouEamhiQOHHPUJIQPaOAR6khh4jfP99y6tJZaAOzavCHBe7xjYUvCtR
         vMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589445; x=1798194245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
        b=B0bU88Tc3/w9fBJr7UEH0PbiawDYonjHkQlz/pCG0ewqqnBpLjVk/H9btTmG9Q9Xyk
         Ky/LieJdtVEuYeGA84Ge9fVlxPlm0cDRxpQjnq+K1AAn0F3TjpRbpS9Wq+CYZT7YT6HH
         Mq1XPMu6Tr4nxS4+V/+Q58SGr+X/6CPG+rDGREZ5daca2tVMl+hWsDGjKMmYTybAh3vW
         7wbDGnZCHosbD/yBupHRuqb/5nT/ph4cYL84Cb1VhPkmDdplo6c90EarsNH5MbBbe3FL
         mLq3KsrSMebx4ir9ZQF588A8Y7nOa8NQkGA1vi/VtrXmwxnXHs4q4N72u9TbHMRohBpD
         W4dQ==
X-Forwarded-Encrypted: i=1; AL+hErECKdOQpBz43+teNv2hRr4ssm00Zq4DtWux3Tzs7T7/xHZK+dUDoOSt3D4o7871D1nrRm6ucigzNfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkWN1CvPe6xqYSpS3AcdOREIiGVTA6PP1sNwB6CEXpKsjvvgZT
	aubWHjIbSMkOIa1cL14cGew48+jtHYihn/fSNt5uoUfBlMnUp+eRvpY7PGSlm4Kni9o=
X-Gm-Gg: AZFdTZdJwHGZdHPu5+5mq9A4xlOvd+oUjtIowwjIoiK/ergUqGK4y+bQWCQsx6lrNWL
	OCFtk8w8fNxN/EDhX1OmVrz9PeOr7EZ/5U2qiIWOcZmCpBlgKtTce2ijC/t4SmTibfaILJWYrud
	F+3NoJ2yCXjUGx1S6f7+WrQFGICpcyryRsgaQ9c7u3YqSF7dasbQhNjePBJ5WOxEJFsqUcCD2yk
	ZSmKQ5xa7XEyCRQNM5Uyh7C3/SnY8MMr9pNdCb+ruF4g9h0zyFeW1HcTAmWK1spAb7+fnfjeJjl
	VBm3+9jAU6pehhWrMDN0KcNNhm0j3Bhy1yrtA0mMv4S9mEsO9/3DhDC7gpaH8+MCP181XT9s7IE
	883G0jDhIatvNon/uX5kcOdMndGxBU3ZWD274wke+ESwQ9J9jhAD2mTXnub5vgDkxVowcKgXSAn
	ExwSaFsAfMoaX2oXXr7cyzyw/PM+YuJwpfIssTSOKI3j8kEtkvSVEwywNKwn+lMs/u04lInKPtN
	y85gdts/nF7jrLVJUT+sCxh264r1nSFCjoBo0LepFLSycMr4csLrRJ22jcqxM46AGkps4OnYYmt
	pD/eDy2RB+SA8muO/vBRzOkVHVFZRU/ClGA3JxNsGrxNtUuwXemNkg0=
X-Received: by 2002:a17:90b:52cd:b0:3b5:7d1d:8842 with SMTP id 98e67ed59e1d1-3b96ffa5d5fmr3932662a91.40.1797589444974;
        Fri, 18 Dec 2026 02:24:04 -0800 (PST)
Received: from localhost ([116.132.239.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15223995a91.10.2026.12.18.02.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:04 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 1/3] iomap: check ret < 0 before comparing with rlen in iomap_writeback_range()
Date: Fri, 18 Dec 2026 18:23:51 +0800
Message-Id: <20261218102353.2641547-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

In iomap_writeback_range(), ret has type ssize_t while rlen has type u32.
Currently, WARN_ON_ONCE(ret == 0 || ret > rlen) is evaluated before
checking ret < 0.

On 32-bit architectures where ssize_t is 32-bit signed, a negative error
returned by ->writeback_range() (such as -EIO on filesystem shutdown or
-ENOMEM) is promoted to u32 in ret > rlen, making the comparison true.
This spuriously triggers WARN_ON_ONCE(), renders the subsequent
"if (ret < 0) return ret;" unreachable, and overwrites errors such as
-ENOMEM with -EIO.

Check ret < 0 before validating the positive return length against rlen.

Fixes: fb7399cf2d0b ("iomap: refactor the writeback interface")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9e72ab9d56a1 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1926,10 +1926,10 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 		ssize_t ret;
 
 		ret = wpc->ops->writeback_range(wpc, folio, pos, rlen, end_pos);
-		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
-			return -EIO;
 		if (ret < 0)
 			return ret;
+		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
+			return -EIO;
 		rlen -= ret;
 		pos += ret;
 
-- 
2.39.5

