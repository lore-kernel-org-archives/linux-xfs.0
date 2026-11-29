Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950617;
	b=1a/NjM1Wm2jEN1y1Qj1Vk87IB/yxArInYMpqhyiq57s3/uTbivyRFZcKlHalJFFR1AWY
	 zK3qZRqb7rIQqkV7Dedg2sksakWuO0gkQK0Sb4WrHaOHJDGMxkqk/2wL2kl7zJlLTD6xC
	 zVBkZurhwGh5OsSbWjiqRSC4uKKbU0xpRZjHb/roWKbvTToZTi5GMbi+1BtXLqwoVwTUf
	 I6qQnZT3qUOmsrHxWLRQR4jgozoBi0CXfjHxZ3BYA/Y1PVBX0ZIPkszqDhU7rAqKcCain
	 qkYZXcj2/zmqzoYDQHqxDJikDufehudsin7bI8n3Zewt6DKIU3wQ6ajxtmGNcbJNbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7lW8xUQnUmip37krLXbzsLb+9mdt8ikFmN//pRSXYCI=;
	b=ls/mm4RW6IsIHENiP3DUTO84cG0jthx0ektLyGVKBFyV7iUaoTeNQk/2BRKM0+2MVXi9
	 /EykIFedvmKhDGkdNFCghuRdVL3Mzp7fXKqBaMqVDE3Qd1YfX68SYDJLlfIEDB0/MaoE8
	 cb235jktQtYSe3+6cVcI5/IPXksNKhCJQJ6j8FDPZvIAUy/K3KpGY4axeptiK8zOM8kIs
	 YeshVVP95uJnGpwb01xUF6pqFhKQNUjkIFEi+9WtFRRGtEOkpkJvPlulA5Na8BsYFhHzD
	 md3E+hOiy8heb3TwpgkLO1RiaE+j8Ouzchkdo0096WqPoWNebIcLZRg81L4P+cuJYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMdxYRPC;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEC4606A325
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 11:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECEC4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMdxYRPC
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f01f296937so70283885ad.3
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 03:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950616; x=1796555416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7lW8xUQnUmip37krLXbzsLb+9mdt8ikFmN//pRSXYCI=;
        b=dMdxYRPCG1wP+vX02qXbNJe9/DCEuo9ZWcxWvm3j+u8bVHdhN5u9AwxGXAqLKDowMB
         JqiA++FhpB02+3TJ8bE+j5OX0palxa+ay+hFQ7f1RssnghdoP3E/lZOri0KW7fOjG/Yv
         UTFHKj5g7sl/M0C1j6mRPBeVDsNq5lkmwGaPQL4jY6fxUMlqCKIrBe/xkttOLmirlxE3
         U9YFJGl8Smxvqndm+RuZF4+WZPNwUaVLdK1s5L6/HIZS0rWPsmlfOiXvDJGFraF7n3Mt
         s/p3zqZI8MIUIoNXt5h0H4DH+ujfsbHCSuZ0LZ4MQi2rsU/bP0nXI4Tg/5LRKOhA7d7w
         PKkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950616; x=1796555416;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7lW8xUQnUmip37krLXbzsLb+9mdt8ikFmN//pRSXYCI=;
        b=emsJ8cVaWTVDD1VHjIfJbX8hB3dr0N1habacxQyD/I0x0j36UNQCysW73qMy3Znvwk
         4VbYPr41nOF/PmmgEsLRW0AmAcRzBAJdLV0RDUB73Fwtbp8lf3IFTyzAQvE3HxcWgCI9
         aoPi3jFayU3qWDIoOnnzi3ILw4bZ6PW8Mp0yEdBUAoTjfOellBtW5WtnTrnX9qMcAzxn
         wmyU17xBDfqMZAJ+RCEZb0b6VPf5qj8pWgr3AWfPtYDurRztIHEqvX1OfAV+N3PO+MW6
         MoaruFa0XmivP5iB2glKPZkrz10Sxp/B/M2k2ZLdRD8AzM12oIoNKGxfg0BMQM529CmB
         PYBA==
X-Gm-Message-State: APuU4Z8tCepx+swOGtxzFNfCqOGLe5OfIj065WL9mWiqLh8P+AuB+iIJ
	fqMLr1mXlTzqNm8+I2z8Lj0QiuMES/XTVzv4RlHujqx832ZNB0V+KPF/rlMsSXr8
X-Gm-Gg: AZFdTZf5PS4ThKxJ2YgsCQsHZ4N6ocPR4k97B+aRoH+te3blAODGf8vAnR7jp4C32hA
	xfLur75EuYrQK40UFPFc3ohuOtSyCSQ86rdeQf7R3VASJ4AYXPDA/GB8i0gyPnLTApp4za9PASx
	4XncVuWlEs215RKqOXezuhetpMedHYPTJUeoaGNYHsLf9EPKNn+jFmU4wFkhCLg0raBAB1Oj65f
	4wyo/lqPr6E2wQe84mCt9mLmV8CDyUbdNLSWQVrBf3mdPvy/x0Og9FoMr8EevS23ZuCsyLTUdrY
	9mE7cN4EY8ZSDvy4B6eVgwcToo93bnCIGe5XOgHYE4HXOMLixJ1Bhx1LwdIVnDmuqob5+Mc1dPU
	c0ijw0tp7TFmAwUPlBYfiUROqt62/cDVK/gentbfWS/3WJasgmjNMqTGP7jXWPf6aU/QDx/vYWU
	Sv1jzX6qxXHWHyidTxDZA8/ZHImT2GmAWkuqiF1b9LK4CyFEZnbGdjpJ1L6GPOXgWw2B6h9g4Sk
	TeDjh+1iCGPlBKjmLQRCqtkTD+odRwngE7mM9tkvF3l+V0Cf7yoppudy1/PWT8d82GekeBpvbs0
	xlnM/5xT5g==
X-Received: by 2002:a17:903:228e:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f03f1cfe41mr313953025ad.18.1795950616109;
        Sun, 29 Nov 2026 03:10:16 -0800 (PST)
Received: from [169.254.42.106] ([2602:f919:106::b8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84027sm147760755ad.7.2026.11.29.03.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:10:15 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: fix slab-use-after-free in xrep_newbt_free()
Date: Sun, 29 Nov 2026 19:10:10 +0800
Message-ID: <179595061046.37480.5045016623478814131@gmail.com>
In-Reply-To:
 <CAK5gB1hxOLss3im7bdPrBZxBzPG14fA0yx7_stB2TXR-YX8z8w@mail.gmail.com>
References: <20261016085536.591-1-viennaoffh@gmail.com>
 <atL8bTDPVGlpZ0LB@nidhogg.toxiclabs.cc>
 <1793882752.followup@viennaoffh.gmail.com>
 <auyV6giI3jljW4QX@nidhogg.toxiclabs.cc>
 <CAK5gB1hxOLss3im7bdPrBZxBzPG14fA0yx7_stB2TXR-YX8z8w@mail.gmail.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Carlos,

I was held up by the Gmail app, so please disregard that message. I have just=
 sent the v2 patch.

Thanks,
Zheng
