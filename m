Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519881;
	b=0zI1cqAzN3daSpXAYbLshkI7o2FQLdVy76ze4Y/NfoObJEpxMb+pxUlcjWxzJml0cGZs
	 OH3+JSaDeLY2jOxQfGiNknNl1gtmRwysBvuefdnuHTLfrEQwLoAzKwCUP4/XtNG1Nvn4y
	 V1nHZaa/bDF868aGiffTqQAfUemLJlO6EWgP5X0smlE1GVjg6wEIjQfWtvoRswib+Ne8d
	 /iETrPFO5sc6OtHgr1rd/145wPBGUespmYjH+K2/JyQ/oT7fhLeX+ha2IfHGzgzKSTJQf
	 rivy2EJZ2N63RSr7H8njPykM9K7AY7gd4GY3hM2InbICBET74bmfijdo6VpGwHPYTcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
	b=UaRGGVIdz3Sauga/245uMoPR1IH/DYKYM1dl4esLcIVMsOyIH3Z1mKkblB8fr8kT1NdV
	 ZLkOXYnGqSZ9VVrNjq0U+TTiuSY+R0PnIDSZzyvaOae1+w+1mIsMSNJd5Fp6gO7rM1Ghw
	 /lW20qtcXm2qN957rWjjrfQcTyridGJamzOG1uX/lNcR8ONC+89Ery8Hslp9xq3i94osC
	 lPUq9KvRq/i6uTN9orEdi7AHynOPJ8/HU9iMxcg3aqpriJPQFU6Ji8wiDCaL3z9kkLdVF
	 oYLpIu4iWhKget3PvkyjZKaJuRgLvvE4Dj2XcGuT2cslDyI0H2UTIgqGqrY8gw7JdGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl9T+8UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638C6606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 15:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 638C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jl9T+8UB
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-50c3cd27d2dso13851fac.1
        for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 07:04:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519880; cv=none;
        d=google.com; s=arc-20260327;
        b=YLpTx+ef6w/O98F1cwUmGBrO8rGxaExGdDKhqoi8HH3qzAGseio1iaakJzyIHc/s4L
         0GK4OXF/9O0lZtCeBnaMxOz6/rUSIVgRAcfZtegBOiZoH7n/Pzik6oqyIM0VdZXuoU2I
         zP2UadHODH6RAbge3Ld3zVqaJiufT061HaSBZr/sa4EW4Y1J8XPHQVydwTAzvILNzB75
         XY0OZuSEGuc/HUzLKdvbV/2mc3FdMyxYgceRcxRfSfRFO/n53E9oQMy3GD6ib9q9QR5D
         Mo1IfRIss9hbxQyZe2V6hJJQhzZ/jruXOPAL/88PqvW1+jqb7FFGmZ4D0gD+7hj4cN8y
         SU2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        fh=3qHJD0Eg+Br+wKrmVQuWOFc+4ZtCl7cKAcm7LWIpSoc=;
        b=c4xJ0bnwn5yZI038VD4KsP1pOHHePVxY4OmrSWxNLK/PfoRvCZTDNYn101ZQAkiGlD
         Yy33ZsMQIcgcsbZX22TLDXT/plO8sBhQuIkrXnTPDAJMwcfzA8Rhpsd9kh0Nr6APm6X+
         3xaASbyljrQYttiINzMYY9kWUwx7Ab69X3AGYKYKbt2SE0KFjfsNm8cRQarKM54/7xGl
         MYX6xsJPEMeF7RqGkZ97SJhJmq7Vp+4LU7kJc8dm57RoVPlVmWV8fRZOi+x4SVcs9/2E
         mDtnVo+1Vxq9ANf8xC8U2z5vLPXPvDN/Q7n4+WSPge7HFtgarr4ZbQ3RTEB1qEPWJUlz
         ENMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797519880; x=1798124680; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=jl9T+8UBEc+TNPD3KA2qeEOCcUEdA/0xWVZWCzShP9VToWMl8/Xh9mV/k/McuszfhQ
         5/Spb5jI7IKWmd/8Mc0hhZghiMAhGrHWNVd8kABJ+DFQVdfiKIR73SAjZ87R6wVuRTTG
         X5OYMx5cpYNR0QQOoAvax1ScWYYgNuk+CSJ12t8ryyztwfgEhq4nhEzzREG93f68KBz/
         WLl6ch/ViHs2S54yt2ROgyAPIJkPI2ouPBBe5EIIeYCRoXRrt+SjmtUSpjZrLyutHVRo
         mANhv5q0Vo61eJbVUsQqZs+kfIA9lYsQ4vPmsICsA69ojHK+nwpn96Boqhs+kyZDCeFz
         AvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519880; x=1798124680;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zbOFGCsr2WeC/x9C6jiXMbmGsHf9qH5dB7KxPhP3r3M=;
        b=yRXyKyYKNzhBwGdTuNAnF6R2svJHjKup05MSjbLuVbVQdMz8E2eAiLvMK3FtUrFQzo
         yiSNRsOu+IL+pASKomxxtEmpZCko2bVzz/O1WWkRTyvx2+fWcgqQ1KmORcUVb6e6hp8Y
         oEpyGoihqU+qh10cE6SwJ4sxReE0fX/iwzv0elKgPGf9Xu6Re9fH7xarAhsVNHWD+up4
         hm9k8FgpC8Hku4UW/+aOR4e1PYjm9kvWSyjuQ+1ZL8+CX2n3BXegWs/rpOGcpmJ3wxH+
         uwRCDDXzPR+RxRhaOvQQrUsfeTooxhB2KJc3Xr87InPreitn+AECupqCkoMX4k2TJqgy
         LSJQ==
X-Forwarded-Encrypted: i=1; AL+hErFN9R1X2taP45lcKp9zWESI3yJNHXCtDZ8k+7CzZvaI38KDPNH3ryRNK34DrjdjdRPSAkvKYKETE7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Sh3Fhwjm9oKM5/fcOV1vGVtPNVI3T9G0tYADtgQ2o6Zt6A8/
	PXKQbV+O2NKsgxLCVuPS0DI+ajfTKy5F7DK/ddiAZlYDnMfRHmVPdoyDmG4MCTX27dgYVBkXD/a
	eD010s7vU+h8TzWLihmEQxQ/wpb1u9M/xrXm12L+INixx2JPDgst/g8xrSPM+Hzyv
X-Gm-Gg: AZFdTZedUxoJGT+imMor1+LYvl1jdTvC/rViLuBBlkqb33kEDts16LrboeRsX5biSPI
	wXMc65Pioc/0d3A7zKtqDEHKB51IKnA+4wA31wjkGXG1IDsp5EJa2WVUCYSdUSWHMX/gwMFDJbQ
	cvl0UEwFYofFZk7CSV+qycmvdMt+OXfmIPGTiV/NvxRsRPltKDCuy5v2wRfm+4sCpXncJ0nGoR3
	MQTsN4Hz1uDlyur3oGYWA63sB3ejTyKVkKBlAJkSj/5DikmkA84ipV3M/bWiYaDPbVTIy4Zg3Ok
	FNiXcjKKe3HVOwHba1BEweJACiaFRtRpHbD9z6lQaj/OZYpNRrLGIBtampHtxd6S3dL2DvB9e5e
	Ru5XpRWiHz/YVQqZs13/l4njK7qPYi3WXVJydHrsIw915ftWhQnc/DBR1s5fIBck9sUDZftgdlM
	VWEeM=
X-Received: by 2002:a05:6870:b295:b0:46f:5b3c:90f1 with SMTP id
 586e51a60fabf-50c8d857b27mr2222250fac.3.1797519880145; Thu, 17 Dec 2026
 07:04:40 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev> <sashiko-outbox-275443@kernel.org>
In-Reply-To: <sashiko-outbox-275443@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Thu, 17 Dec 2026 10:04:29 -0500
X-Gm-Features: Aa3M54pi5J5X5IGYmE0pEGir7DCiCYl5L_DvDeaTp5yvFi03BCaBjTjNfQDURNg
Message-ID: <CALgo1C9C-xbC_WpyS-MJpiftJ3R5CYXa5HBrKd6j-mMO-S3fDA@mail.gmail.com>
Subject: Re: [PATCH v2] generic: kill a truncate just before it zeroes the EOF block
To: sashiko-reviews@lists.linux.dev
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, tytso@mit.edu, 
	zlang@kernel.org, fstests@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 2:07 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] fstests: foreground sync_range -w can deadlock on suspended
>   dm-delay
> - [Low] generic/816: missing sync mount option exclusion causes spurious
>   failure
> - [Low] fstests: stale PID kill in _cleanup() and polling timeout in
>   generic/816
> - [Low] fstests: writeback race between pwrite and dmsetup suspend in
>   generic/816
> - [Low] fstests: generic D-state poll and unchecked wait allow false
>   pass

Ack. I'll run sync_range in the background with a timeout, exclude
the sync mount option, kill before resuming in _cleanup(), and check
that the truncate was blocked for two polls and died from SIGKILL. v3
early next week.

Thanks,
Christopher
