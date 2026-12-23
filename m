Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006340;
	b=n8UgkxfU4ojDeZL6dwRvEn1egFc0HmCclkdXY2LFSEIdLYCz/7nRiigTQME6qPA64KGZ
	 fXkwfKNFzRh1zBTIIn660ryXseR8iVE/t04AXixTZhevBakJpX0BxQbon+BEHoEfDVHIo
	 K24b6A54sSKNVvWL8W76qVO8rNDBOKKXy3tJ9PEfUahANeHjuJx0cybzNgdgiCnUYirEc
	 4g6ivn40COTO7MZLBdtpk2yBNocMlCxKSdMCBioQw6NGGOXMXdO6a3AkY0LmyPEsLIzoV
	 axKUvZZ2DTvIGAkLSer98rYVOIDEf+i6YSqHnTRP5XEdH+pBDX+hpzhNb9dq9M8VG7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=IcNT9xUruY8m0ObnaTemi7W+EwP0jXvg1WKRZD6h5i4=;
	b=PAOlO/b8BHRZ9UxVB8Tw0/QjXulh/p9zqpZ9IIDNGJeyOmaBFzcrIoGQuxT0lC/BjvEM
	 8guJJSR3XH1kXZfG5vWoB+grfYeoWzKVAKPystZC474kCIKqXgJ2aNiHQCS5bRRiI6vbB
	 ig1ka2zvBaWCOAoFP0O2ThSXVOzA1TLbozj2Xi7bvA2C4TUgavU0UkYQdBCyr6TDVpuTD
	 dueBYhAgOIAy8XAlD6lx3UtAMzTQG4rVEGTmkrIDNbdDurYjvaGs0QEgdeKhFpO2pNUOd
	 hRLthzIoFwda9B5pMKXx3rKlfbqam+2IPIiRUszw+cjKgiWknt0O0ggr91nAAdXjZuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=0iWMkjts;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C09D606A31A;
	Wed, 23 Dec 2026 06:12:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C09D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=0iWMkjts
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvM8r0PD8z8Xrrn;
	Wed, 23 Dec 2026 14:12:12 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798006332;
	bh=IcNT9xUruY8m0ObnaTemi7W+EwP0jXvg1WKRZD6h5i4=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=0iWMkjtsa0NzVZdzQsVph1KdAE+UTHjbxS9Sis7G98IltLh+gISbQVyImect1ucm5
	 sfOpCIxjT+aDx9f8wXrRq8v7NDwiIkzAUM7KhH89GN9GzOaysmoZ4PX93AXA56W06b
	 jafsiSmCp20rNgQv0X1CAcm7iEAOy72ykbtiFyzV5GySRmO1T7EOf2pk3WFSoRxWJw
	 jUbPVIjw7btoVAQLfAoTiueCjec0eY8uB7EGjp9gOOmTOuOQ1kdCkF04GHKlG5GeDA
	 BZaJjCrPnO8gTAfEw65+uFp2KRi8QdCyxt1iFP8hZTGj2O7mDz96MAeiA9iLDjUGo0
	 237lTuX62T0rQ==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl1.zte.com.cn with SMTP id 6BN6C64w092150;
	Wed, 23 Dec 2026 14:12:06 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 14:12:08 +0800 (CST)
X-Zmail-TransId: 2afb6b2b6638ff9-1415d
X-Mailer: Zmail v1.0
Message-ID: <20261223141208095ahndxFa-a1n7j3NRkyb86@zte.com.cn>
In-Reply-To: <ayqTxza_-Vk5DPEI@infradead.org>
References: 202612221903222716fzZislvUzQS61FY1b0Ze@zte.com.cn,ayqTxza_-Vk5DPEI@infradead.org
Date: Wed, 23 Dec 2026 14:12:08 +0800 (CST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <hch@infradead.org>
Cc: <cem@kernel.org>, <linux-xfs@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2Ml0geGZzOiBjbGFtcCBYRlNfSU9DX0ZTQ09VTlRTIGZyZWVkYXRhIHRvIHplcm8=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BN6C64w092150
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Wed, 23 Dec 2026 14:12:12 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B663C.000/4jvM8r0PD8z8Xrrn

On Tue, Dec 22, 2026 at 07:14:15PM -0800, Christoph Hellwig wrote:
> I think we should move the initial counter read into the helper as well.
> Currently the two path differ in doing a full _sum vs _read_positive,
> but we should probably stick to the more accurate and more expensive
> _sum for both given that statfs is the much more heavily used API
> anyway.

Agreed. I'll move the counter read into xfs_freecounter_available() and
use the exact sum for both statfs() and the FSCOUNTS ioctl in v3.

Thanks,
Shao
