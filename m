Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781782;
	b=jlM4ATScrx4a8VxqzyAOHeofcYjotb9U/8wwh0B+Xa1uf0Tec7Hf4kIfiU/EGB743zgG
	 FiFS/mSUdfUWS2yQGqVoN+44BwuPgCGYYSdMvxmFZjotEVSdz7z1E2rI30us6oU5/icQz
	 pnmQcietDTQxOhC9SR586u7VMapI6FwfuRQQc9MQccKyM3XBkKFGz8dpfuY/jb+pTIYPm
	 tfQh1svV2RPm4sdIANwJVuSIgMkhyeN8b4JRT5synEhtX1FZ+/GcW3Ip01U2W5x1JpY6Y
	 Gch2POHA72uMQRj26XAamhwQPuLuT+60aoBJ+X2YCw5mNOZCfOsNnyYGoP5nVZ3HPaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oXLSLWXe50SjGUs4BPoGAjo2ulHYtKzRwyjxS9xd2K0=;
	b=fd2QS2S3hB6L+gWKI3xnL8f00teMuPXkby1ixAP66a66ELzn76aC5pQHvcuNHcPtohb+
	 vjiIb3bxzT7q4ekwINgLO1VjZjoZ5QwW26i4YeGo/Tv/94YH9kvdHBANCisFkj05EVTmK
	 XH2gMq7pkTl8CRhlTdkt2NaB3XTthtoqMx2IDekdcBg0vAZiU6BWzcghi8zJENpSF40gN
	 J5vI1k9fXxsOw8lweFO/07IidkUoNU/C4ZjC6ZbP8Z8BNDoubKI/PxKGpeqj7i6CZnyo9
	 WWvySIKAPDPfdq+9yhOEhmLuKLGZ4zNMclEwdAWeq5Lu7tqfN5qV/LrluC5zYmrsK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rr0I/gFW";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37ADA606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 02:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37ADA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rr0I/gFW
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f1d18fbb98so2079985ad.3
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 18:03:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796781781; x=1797386581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXLSLWXe50SjGUs4BPoGAjo2ulHYtKzRwyjxS9xd2K0=;
        b=Rr0I/gFWZvuAHeInGiFFGeQn+vIzUVtgqJ7jnD1no9dn27WaL6lqkMXUhSuctHL9R5
         7ARbkO/mJLsdD7nQTiX32Nt2t/gY6TLrn1u9qRFpBXP2WfTcifAlIDsot/Bgxhk6prlT
         /9xjctcUSUqzgj169k4F9pzFM/FYBZ9y+3au9OwH0qCN0dcBppmz/yNLCFYUg9tAqnnu
         y/QE+1N+I7GE46EayDwilZCHOjpfFmD8lsU/XCl9G1bg3ARD0NPOhsAa/oUrWSvAneUE
         Kaq3Gel8zT7wIyZbIpOoz7C5a9XmHW4pyL8DqzcmU3j9p0G8od9v7zwDeH1Rsai1EBtC
         SNdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781781; x=1797386581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oXLSLWXe50SjGUs4BPoGAjo2ulHYtKzRwyjxS9xd2K0=;
        b=TPc+0VDdYD2kZwtscnckGVQTTgt/zzdb8KUsQ6qlYVpapCO4mZi7u2HmBogYtbY5ja
         PYJNk+i1Sy+6WTRvzLoBJEKGD5WbqLsp75tMjyyB5zraFzuOsA//SwvuusKcfzxTobx2
         GPXxYTktGPtlKarYPbGLBp1N39ADvnpCOLddsFfBIXtSxHebEpKx1/lB84ZzcDeCfG9f
         Bcs3oDXoxI/GN4wQhEcxjQaNxoeo/fc/SMKGHA6CW6OZ3sM3RYqwIjuySk3wWgVB4BRI
         fOvkx5EgMnGCwq2u/9I7otAiClMda56ibhTCYnFDAWulf1EkM/Js9FI6l9MpiOIE9qoq
         iF4w==
X-Forwarded-Encrypted: i=1; AL+hErGDsOMGMhKaVYRaekZzD2KJYzO/GgAhEW6Wa+CDWZXUpiWEDCAqkrda9KRvZpJpdslaF9Fz5OhrgkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIzNV0+H4fja4I5dTPM/S5u6IdKsPwpHHHgnhDboNWs5YdP/fI
	oK40jlPeLlxP1B40vhyKT+lBTs5gSSxfWt4i14HMIuksyKOUG4pULeFY
X-Gm-Gg: AZFdTZe8Guz1tC5byx+JNk57VUcNr7V2y1cyIKthahKm4Gm4M6D1dmu4mIhDhlTyiTd
	JZH56ZisuHTfGmmeAtVH+1mtdh3KQsPevwDjoEhgaX/Tgnvfqi3VXN54ibtiupKbVnpHd1yd6un
	0YNpdwjk+1EYSC9eZEKrtFgu/DcBuvKO3H/pLABaK9ul/KjU41Pk+7yt1SovSx5a2GsSD6TIv8D
	9s+OTXZSNniGX8WFwqLmoi9ctoLLLqjMQKOYgeuMxRx+I55h60vdHNdNqZUDLcLvVK7pxqHArkC
	MAj7JqlUWSHsTrQxv0C11gDdT1PZI4u2qc1eIXqVQJT+Ggurtw2jff+upf0kFK5XB+6OUzpsBGM
	0oqk2NFm3woStDuvwBYKSPF2tsDNREDchH5S1XBU2Cu2AQaVvlgpEjQzLIwYYJbVQdcWJsDlpmT
	dTD4GvdLqEHbL5JZeiQ/MDkma9wJ5Yi/c/nvUiGfDjjTx4cmFhBWD0df/h0P3NTT6PeOg73K4E2
	bSWTZkIY56iApXWDNSV62HkGxCkEkslA11cW+PWJ3V1NlG8dx5IZFQjhLYWsv1hR3t6jR6jDqFa
	RGzOhlGj2gJxdeZPZBS/gWY7a8Y6ntV6vzOqHrLtKOfG05DVWLrX0LC6hsuU
X-Received: by 2002:a17:902:fc84:b0:2ef:d54b:fb64 with SMTP id d9443c01a7336-2f42c42cb84mr12053685ad.47.1796781781522;
        Tue, 08 Dec 2026 18:03:01 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm5054335ad.29.2026.12.08.18.02.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:02:59 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: daejun7.park@samsung.com,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	Pankaj Raghav Partha Sarathy <p.raghav@samsung.com>,
	Pankaj Raghav <pankaj.raghav@linux.dev>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Dave Chinner <david@fromorbit.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xfs: check the disk address for hardware atomic writes
Date: Wed,  9 Dec 2026 11:02:50 +0900
Message-ID: <20261209020250.7-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
References: <CAGMCw4w8E23k91P1yT1n6j2NS4WGeDfe57AtuTVRe80WHJphYQ@mail.gmail.com> <89b558c8-2159-421a-a1a0-1a64c1e1cf67@linux.dev>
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

On Tue, Dec 08, 2026 at 02:08:46PM +0000, John Garry wrote:
> I think so, as if the write is aligned wrt the fdisk block and we only 
> support boundaries which are a power-of-2, then we should never issue a 
> HW atomic write which straddles an atomic HW boundary.

Yes, that matches my understanding too. As far as I can see,
blk_validate_atomic_write_limits() also requires the boundary to be at
least the HW atomic write max, so an aligned write should not cross it.

Thanks for checking this.

Best regards,
Daejun
