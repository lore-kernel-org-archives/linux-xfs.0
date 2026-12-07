Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606651;
	b=gXCc8uU4zw/pb75hhL70hr/JBTJcE8DSu+c3SILPfs5ALc00w+gccmFfVKxmSbTVl3HJ
	 S8Vzko8FidcmnkRiMgxfQsx9cAz3A+Gfk50v8FRUjwLBTHMleXZ++wIM1O0cIgDQSKzql
	 MV2zYpdK363WiUy+m5oYJdLgPrx5MzsjxQ8s7VFwoSEYFabnfyiOFWGcjA24RfBpxRJ1z
	 3IBXKzoPDUAWS7yZi76+6KFg1OaXXNF5DBYeAjXszc/UOuvk65bbCsawv21qUUorO2w2j
	 PO4n0zrVJVXIJJ2FORmamEXOhovESls6Grq/B0RxJrFujUMNokjzr2NPoGu0O+9EbrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=R5dmCs158F3KXfBVw+I0XFlZ1/nTEjh7WmcrxYAXa+8=;
	b=L8gxZltdIkHU+hZomwyTrzxOD/0wSylmleK7EMrxwHmxK1NKRoCqAN5EyU0uWTgIvb2v
	 1OT1u9Cb4uSjItMM6Jp6nOM5rqdCZ6FvRQIQU2A88uzRX2zn5Ab06ez+UJ7BlVcmBMRij
	 YeKRtb4o2XLQHGTYtW6XnfzZ62RpQoAL0o1gKkmst4aLRFjKyzrekoZM9LoblE2m/TqxK
	 ht9rGC7yybttdy+8fXcvYM4tkUbfLS2JsXdUDvuAkjkQuM9C5cDKG2EyJM3Qdwo7I/kQr
	 mbOaRm5n3NAT2YjUu6Y0jZ/0u1wFpFURgU+LGXSi1BvL/F5wZH9oSnn1awKYI5G44dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4lmuurQ;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7FC606A33B
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 01:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7FC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R4lmuurQ
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so601690b3a.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 17:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796606650; x=1797211450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R5dmCs158F3KXfBVw+I0XFlZ1/nTEjh7WmcrxYAXa+8=;
        b=R4lmuurQRX/tCSb111veLLKFY9WGlLvB3tKu+L14JHJ8RaUwFKYvpifEqhVsuattfe
         4Sverx9i2hLbZp7Tf0AruygdD5M8SIPOzmw+G4aWOq6B6LFAdznF2/9cYsnpxXB1LvpO
         0kLwkCBFc+kIGlme19BTbxnfDE28dAEVRQ6B0X6l0irDXbQxFhAacXZt6vRWFINeUi6f
         BE2mBygn1dnL9fph6TeZA8NLugMBzokzfXYXHRFCF5hPnDoJxaiMK7GAMp2H+DvG35AB
         IrYrpktRxkfxLevM/6bp2FUPtwoMAjuYxSUkUdiVD4wyWqFOytqimSsU3D34IGqv6w40
         tm+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606650; x=1797211450;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R5dmCs158F3KXfBVw+I0XFlZ1/nTEjh7WmcrxYAXa+8=;
        b=isYBhxBBX+Ag4omljk2OWBSOLIEEhEjbgRDaDWQO8HZB9zY4IPmpbdIom1ZWAnmUc3
         EFGJO4+d70XgnYT8ordLkQ5dMYbE9TislLliQ2G1DTh0XsieLiZf8pQmt2LAt2y0ZU5Z
         XO2zA/iEe6aOrRUk7ed3j4jBjTpc7RB2QgZ8MTR587T4Cx150PW5pIj1spTDHcNEHwRv
         7mF1MCTDAv4ByRvtyw7S5M/bqKfmjgQxPYaUo5AHI5EbknQLn4rJrY43Zh1zbAP65Txz
         8utr4eG/HssR6u/HLQYvdYZQNj1ka+gTn2H1JUSHAAunBLs4oXirMMw5Y0fH79CZPUEz
         Tn8A==
X-Forwarded-Encrypted: i=1; AL+hErEg3I24FcAVStUgkovW8umH59GBlQ0LWrNTxRLL+KZDjZxG+ZOijdtq4diIHTYYAYZ65gtjWaMrD2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AKr7RoZ+qSW43XH2QlckaajLQwMZKmsW2iwCCe444jgwruG7p
	Nx3jB9DNdZjz/+/KS5FTfOoNKFw3uSevMoIgXg7eBMe/CpgVxKjtAq1w
X-Gm-Gg: AZFdTZcV+RJxeybDy9vKF1WCrNdyX6a/b7BFzFeniMMLEDYD5/rIu2moMEL7DTWv+06
	QQjPbi6OrB4DMSv490jGIWB4RygIrGx2K5vfyxmjjZByqBaStu6HtcJi6VaJmuVHQUjGcD027QP
	57a9hwRuzRzMFimjf368EUwowa2HPrepLLyOdv/Vk2DW/l4Bb578alkM6//GEarcqAvCb+2E1Kx
	8vFeFjWn5jswkNI52/P/pyYqZTl9klisGKwVsjdtnVLmG55H5siOxbvMhCI7OkxXRAUoSN2RMwd
	1dDqfKUzgUsyEY613VOEebeNym9iaMJ4ONdL4CeOM41sh8PP3J4+aSeGpge9UMA/ghXX8FUl+nk
	5o4OV6Eg/Zi5FZfjU/ygygS1ehq8c/OuCVoqbHAxkm4SrzJu0gldUTr4jIemEfBDUGX/TQ9Fn3g
	EaT3yIdZvmsqYMe5xuj7JIA+3EFY/7xfhgLfXCpWxrHjnwCA4ti0wJkz8fTfsGPAZRt0utAGQme
	T6bayDqJ1Qimki5w4ZWLM20kvSkYCoFDDcLNZwbQ9WY7iOwlclJ9HTFciWNBAWUgrz1SvXs5TQb
	6J31PN8VtdNMVGcfdRqIRvJO5/0D9OF9ZmgkLADaQg+ZB2rYX7lc++mHZ+xZexp1
X-Received: by 2002:a05:6a00:3020:b0:8e2:4ef:7196 with SMTP id d2e1a72fcca58-8e204ef73e2mr1236456b3a.13.1796606649976;
        Sun, 06 Dec 2026 17:24:09 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm4890597b3a.31.2026.12.06.17.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:24:09 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org,
 Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
 Pankaj Raghav <pankaj.raghav@linux.dev>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
In-Reply-To: <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
References: <20261112-xfs-hw-atomic-align-v2-1-c90394805e7b@samsung.com>
 <b1fba95d-97c8-44ae-a5be-6d2fba7e7e78@linux.dev>
 <b34aac03-0d43-4ed1-9561-cb6e0e9c582f@linux.dev>
 <20261113025544epcms2p575490538b97c26387515f8b5fc90c321@epcms2p5>
 <20261116073903epcms2p13ca5bac24c591ae487f0b30dc45b87f8@epcms2p1>
 <96330e94-d3c0-447c-aef0-7c56b24e122b@linux.dev>
 <fa86388b-0b47-4454-a7e9-82437d17c43c@linux.dev>
Date: Mon, 07 Dec 2026 10:24:04 +0900
Message-ID: <179660664425.4484.6406670266454183624@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Sat, Dec 05, 2026 at 08:24:58PM +0000, John Garry wrote:
> Hi Daejun,
>
> Were you planning on progressing this? I don't remember seeing anything 
> lately.

Sorry, I should have been clearer. I replied on Nov 16 that I would
keep v2 rather than send v3:

https://lore.kernel.org/r/20261116095448epcms2p7c3d40cf340a05ad81a6c33820c3f1e61@epcms2p7

> I am still thinking that limiting atomic opt max to always be aligned 
> with the AG size would be best. After all, we do recommend to format the 
> FS for the desired atomic write size.

Agreed on the formatting advice. As far as I can see, v2 changes
nothing on such a file system: when the AG size is a multiple of the
atomic write size, the disk address is aligned exactly when the fsbno
is. v2 only makes a difference when the AGs are not aligned. There, on
a device with an atomic write boundary, a HW atomic write in AG 1 or
later can fail with -EINVAL, and v2 sends it to COW instead.

If the HW path were also limited to opt max, aligned extents on such a
file system would go to COW as well, which took about twice as long in
my test on emulated NVMe (35-39 us with HW, 69-78 us with COW). So I'm
planning to keep v2 as it is.

Best regards,
Daejun
