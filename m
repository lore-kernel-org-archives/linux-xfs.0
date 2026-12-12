Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097210;
	b=QFxhIMVfizOlZ9+V+mXa/9eKEGJHuU0PAsQjm/6Fck1pGTVTql62+dKgrXIK16LrCyeE
	 myw83cIeXdcEavSeMr8YsFWX6SlNjWPWcr+WmI5ChiUzYpwRaiS4Ij+b6Ie0WaCIQ0f4/
	 l9wwDgpuJ7e7ZXvoe2UYH65GZRnuy+70SIWzbcZIEF7cLke2JS7IyTYJRbBcww/Q6kpD5
	 8bQOoDGWAtjz6rIzDYw24mLUYy38aLOk1FYI/J/PgqbyZRiUqiOdJIdTVl63cP3V64SPC
	 6VX1PT67l4ITUz/fF8I8z1ipDa009QMfbfceqIj7tNQIdTQl9+yWpXdU8K1yBcMXZJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097210;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=2/etqHdZPyxHD1jU+zmfqKtRajqhUgNEVFyugSq1RGE=;
	b=P0xOIwxgXUaUVJ+2yJEqhAnzyBK8KsleJYOtzSuZ9fQAYYNKgUs5+sYCMicbgb+v/nSk
	 I524xxcs7N45Uuii2vY+hAHudtarmH12layWZ41qFXjLOBVGs8iJNvW+YGlqoo5F3THCw
	 csKLCROsO+mzaWijB3NltDHipho1MfaCQwHpy/TvQ5iGryfoeICHP6CBkoVjj1b/gtnJx
	 gQYSyAQXGSAk3/K0sHpQEM/NMtY7B+q53OapIXWV0OmTeoU5odrmi8YLrH/aOrhQv+bu6
	 O852qvUuXeHLQYXl2OVNq3rv01xDrRevBQPDOfQbDo5JIlVci/jaEK4a0tyz7MUrKzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=K7jFIbVO;
	arc=none smtp.remote-ip=198.177.127.220
Received: from out-utut-a220.jellyfish.systems (out-utut-a220.jellyfish.systems [198.177.127.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F6F1606A31D
	for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 17:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F6F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=K7jFIbVO
Received: from [10.18.116.108] (unknown [151.145.76.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmtxK6zqpz8sWP;
	Sat, 12 Dec 2026 17:39:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797097192;
	bh=2/etqHdZPyxHD1jU+zmfqKtRajqhUgNEVFyugSq1RGE=;
	h=From:To:Cc:Subject:Date:From;
	b=K7jFIbVONVXAIExl0uWFW3osWWMDkeu5CT+3dUJun94OpUodo7C880nWhYAnYF49f
	 lzxgLZ9q7pVtu5jCneAhAegFZ1hJVE80PKPS8XPCbZjETr8lAEIyF6aACsK5uGE7RO
	 jYtCE/mAf7tohafLSEGxoAyRP1lVp+L+DoVw2kDLZNGYOpwns0ZFaV4yYWrA29wjCh
	 Dgh9CNvqpJQtfS/FEqLDwJ6e6+/KVCCdHKaU3EolTSTVhxWSiTjq4oqfOziOAqhwX3
	 Y9YvJwEx0VyWzBBn1N3t1WpOCAsc0wJd0bX3UrFQpaJsSAyIJWEegh1EBIllt4m7vc
	 8f3Wx7P4Hm3rQ==
From: Tianyi Chen <hi@tychen.cc>
To: Kiryl Shutsemau <kas@kernel.org>
Cc: Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>,
    linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
    linux-mm@kvack.org, hi@tychen.cc
Subject: iomap: testing XFS writeback with one mapped page per folio
Date: Sun, 13 Dec 2026 02:39:31 +0900
Message-ID: <179709717144.803298.3583276321057894681@tychen.cc>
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
X-Envelope-From: hi@tychen.cc

Hi Kiryl,

I tried a variation on your XFS test [1]. Even when I mapped just
the 4 KiB page I was going to touch, a one-byte store still led to
256 KiB of writeback per folio.

On v7.4-rc6 (x86-64, 4 KiB XFS blocks), I overwrote one byte in
each of 224 folios and called fdatasync(). The file data written
was the same across three boots:

    pwrite()                         896 KiB
    MAP_SHARED, one 56 MiB VMA        56 MiB
    MAP_SHARED, 224 x 4 KiB VMAs      56 MiB

I warmed each file with sequential reads (256 KiB readahead) and
checked that all 224 folios were order 6. Both mmap cases used
MADV_NOHUGEPAGE. I matched block_rq_complete events to the file's
extents with FIEMAP.

With per-page ->page_mkwrite() [2], would you expect both mmap
cases to get down to 896 KiB, or only the one where the adjacent
pages can't be mapped writable?

Thanks,
Tianyi

[1] https://lore.kernel.org/r/20260903182943.662461-1-kirill@shutemov.name/
[2] https://lore.kernel.org/r/auCqlqe97AMeqKHY@thinkstation/
