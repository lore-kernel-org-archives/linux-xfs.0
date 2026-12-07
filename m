Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644526;
	b=zbcLXyX0qjvQ/G1iOF9e9FHNqjaI37fQGx5UiPf8HtK+Ne4/Z6h1hQiU8I8VaDsmuOLZ
	 uPXZfvWNn/Gmn6t5/yeqvVu/TjxHcnc8xsxo3DVVnLLr8OBF6CJhXzVyppFUXZYUkVKkf
	 lmbOxk1NcMsYADmzhcNU5id3qaumDLrjwN2+zQxOnYSoh/GYfOhDRLFvb9UpkVKDNT2Gc
	 t3qvq3GKUWbkNUsCfT3xs8oXaWK9AmJ5V7Cj72QbaQlIVeWM+1lGQ/Ow/ANbB3P9i5X0J
	 G/f4f4abKzRjIapQVqrxHo6F8k3L28bTeP7eiN20XJpUliQkLuC0+HgN2Jrx1WRQuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
	b=SzFub2+E+s2Tp7uw1BoQKKnmnUEALY6yzlMD1QmfLzUhMn7heglH+R4x/vWgi7/sPHtW
	 JbwxGFf2au4XR3sUy2j5BmXWunoH6cS3REVu9d0TviJyv8+VxiXoL5za56VHlaEVUemc6
	 IAWn5i9j+hmk6e2an21bZb/NIEIc1YGcYfLz95MVCVHmdqNODlyny41YBZjTUH44H2d36
	 qxF0IK0i5ajJ8iwjkB18zS84vLKVjUU2SATap3VawstRen+V04/5DMWDeS4BrjQq1FJoG
	 IJ1sYXVs6v1Wxj8wEtB/jfIJ/+h89/B1VggNkf2X9CCkgM0CEpC4ik4Q01po1cw8Kjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8113F606A324
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 11:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8113F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZCjJULU
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f06ff94acfso21241925ad.0
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 03:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644526; x=1797249326; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=DZCjJULUJDugU0mZCe0WSOv5o81NddlyUdk3uonWUWzrEBGQiYLmtGYXYxdwaGwYty
         uxYD39ha0zuSyhnL/xwokV/9bmmTBTBXEGldvbTap92Z/u3htSZfpD6K0ge1VzVwVsvs
         QEufuVHe9EPaEDF/ZkRIyjeuqWIC8un8JGQmBj8QMuYbUSjrKHbCJIf72DZoT2ZM/wP9
         hN2Sr1tKXmUL/NGz2/malohnrnRubu0Osq2prXKL0Kq4NhPj+EPJH+Tz8287I46Ezj2b
         zsWUPrjP7PkiUjAFKtnFvvGJKwP+DTKHYfDh08gTaKU6y8rDiAN5s4TOlFmQl/aewiXQ
         O/Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644526; x=1797249326;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e5kWsMISPypO9fQjLjVU4ScBBTx7E8PyIusqL1f65XQ=;
        b=u6pP3mnDgtTASDFTEHmZb7XUgPs6kuZoaT/ZFjnvV1M4Ej/UXbqwcvuAK+6s2F6Knk
         t2o9sxd01tpWmIoRq4zjTPb4NGzpFXi9i/wAq/TXqXlIp6/Sdz89YTJY7IQASDO1l56L
         GWOYPV9Ws2zZSPhdIUG3I8O5p7/I8Hg94knPSikIS+c9K7SQZeALMnjNks2fSUweIwze
         uG2voIfJSEjBxKqp5jz5OFQDQq/X6zj7UrLrEI3Heq+GlLFY+YfS3rlecaK6rxPISx2b
         PVxDxoqnWYOLwaSbmhGH1N2GGIDPItRRt9lj6M9eISZ1cZdFJPOsA4ZV95JfEy/jwrDQ
         hNwA==
X-Forwarded-Encrypted: i=1; AL+hErGPmL67fncxkCc49uKFWoDlJ4W+jIztoB48FptrnuYWS8WaGI2w4LN+tjAFPq+hcp5xDN1mT+W+IAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLU+nb4Bct11pihbvLpREyjHECCHjxC0zJh2DzdNpH9MIRO11h
	2s3wa3xo1I16An9bdCCBom+rAqtxLICZpWkbAb7MRYPvjIc88doXjOKY
X-Gm-Gg: AZFdTZfU2SbjR3NMrJqHyTaFwCFwyCNel9F563Z+ih2OlGqDO8NBQR0impN6038l2Ku
	ZeXz8KogRJu9PGk845bbeuO72QnG6nd5Ml9FLNf936zkM11ZOP3+tl50RHRbZlwZFs5KkhzOduc
	vB6goWEU4IcalAgEYIO9rB5iuf7lHPaNblpL2IAjT0t1wv7gmGP3yWhX1E4QpDdr8WG7yS4dEva
	prrwUk2RKx9SYFmZEHpR7zk4S+e7ojdd7+TzO1uUPO/w2iMHCgAWWF5NfcVD/5NJ1axUVM0auxs
	DINy0Dp9BcUREPyIb/l36OoYVRtml1qs6y2FHsutVTKsUyxiC23B0Q66Ey58ldTRFEzXWAZtdNX
	zwt5H4m7FGHRx1unJwEf+3HHhEUaUJbHuUPEkW/zTWVo2liWK/IpEdV0JwlezsdxCFXVtxiZWWB
	BkFxRfx+Tj/Oj4YACPc9XLQxsQjiZYBlmeowuxOLB8ZkJP3fgKIpvMHZODbIFZ+W/Hv+DkK082c
	+GiVW48yJIxlV8O4jaP3V9MCJ0bg+zdl3uSmeQIqLhGB62qpcpt4Z8A00RttwZuIVCkwcmZqDuc
	XUcsID9RK/hFA6wC+G0Jq90OKE/GTl3KtiCXAYtl6jLIZSLPMAjs8r0acXzBnCtJ
X-Received: by 2002:a17:903:46cd:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f1ba16ba0fmr91828335ad.15.1796644525566;
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa33sm48934385ad.13.2026.12.07.03.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:55:25 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com, Chuck Lever <cel@kernel.org>,
 Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>,
 Tom Talpey <tom@talpey.com>, Carlos Maiolino <cem@kernel.org>,
 Amir Goldstein <amir73il@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>,
 Dave Chinner <dgc@kernel.org>, Sergey Bashirov <sergeybashirov@gmail.com>,
 Christian Brauner <brauner@kernel.org>, linux-nfs@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] exportfs, xfs, nfsd: map a whole pNFS block layout
 in one ->map_blocks call
In-Reply-To: <20261201082114.GC26856@lst.de>
References: <20261126-xfs-nfsd-map-blocks-v2-0-6d85b1388739@samsung.com>
 <20261201082114.GC26856@lst.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 20:55:16 +0900
Message-ID: <179664451664.3.13114189307625651250@gmail.com>

On Tue, Dec 01, 2026 at 09:21:14AM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:52:24AM +0900, Daejun Park via B4 Relay wrote:
[...]
> Can you supply a git tree with all the base patches applied?  Right now
> I have a bit of a hard time getting everything together..

Sure, here it is:

  https://github.com/Daejun7Park/linux.git xfs-nfsd-map-blocks-v2

The tip is db9554c06019. It is nfsd-testing at 6f174a0eca19 with four
patches on top: the two fixes posted separately (nfsd max file size,
xfs delalloc past EOF) and v2 1/2 and 2/2. The other two fixes are
already in that nfsd-testing.

The xfs fix in this tree is the posted v1, without the changes you asked
for. I will answer your comments on 1/2 and 2/2 separately.

Best regards,
Daejun
