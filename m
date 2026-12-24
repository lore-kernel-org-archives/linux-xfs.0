Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798120964;
	b=z3E8BFFXwWXhWI2L9SUgsWUMUIBQPsFPiLTLtfehPDIHfnoWmuc6oc8eLv6+eMA98yU6
	 z/wNpl2glbw5uCtDl8f7DrNIewxMsxFG7vU48e8IgHKdteBeBEqrj0bEtl9VWxuUmtSON
	 5cLfpZG0SRM8MLjc6Us8SI2ScdGKQTYu4WYjKwMhRg3nTeOTRAcdZay0QoBvjzrAxwU0e
	 KaFus9BUben1FGEk2ZxyJbc5MRZGYefAD1H6ef/4yvg7fa5q79BaDrNdOWgrjLhIrofxX
	 vtdJzq27RvNlw/iAmlC2WIn0l8dOfxHrOm2G/JIo5vDx9D3HKD3Wugo6WrbcRKbpG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=pqvf+D671MlwBCw4wLVxe5etmVkIH/DxeBvAZVcvFow=;
	b=C6b9J5VXcaIUVCbayjSDMDNSMKxXVlejQZjcvbORfnfwd/Z3vbTecKybatiQmuA2rsaq
	 BDnxbWCKTu+uLFeMjJHMv2YyJSSN7IFYT2s9l0EdEYIGQRWw4v4NMkSZQJoc54DGSDKD/
	 Kbmglw9PX2v+0QycHl3+ahVZ5vtUhBpo1hSIfYJvjMQKswFl69mFja6QCgtD4pJQeDn/G
	 sIMtLM0y3kPoVO1wHQVXk4E+82Lln6sGySOKj9PceSPS44X4i4IPsi+LElKOzTgiY5X86
	 HaKj/U8ylzy1WUY5wojNEEg0kaxiz8oQ4PnqLVXl3DtiIxyffxuT2YCPnOO98dV/KqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=wFCGjp5C;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B9F606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 14:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=wFCGjp5C
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jw9YC55Gjz5BNRf;
	Thu, 24 Dec 2026 22:02:39 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798120959;
	bh=ZsGHcrIogwskTnzx1jaL3LFwtC1xLwHPlzlUkVMCx+0=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=wFCGjp5CPpqLcL+u2IU/pzb+Zi8tWtcJcpnyhrrxODkB0Ok2WKsFPcSoaAh08V/V6
	 Bomk3lg5jnKQJSUD3PfTWBUhnsQrUt88hWewmBjgDecgAkhgvJtt3QMk2LxOyOgsGz
	 7YbkXmpo40soiCE2k7Mdobgwljzf9rwts8f++Jq/SBw0riQr/W5SD0Ic/nEH7SZkLW
	 o/Ho7iac2YS/aYWj0diTcT9wOOx4fO5dPyaEjQDDPWN5asD+T9fkD/HM2rLLC6iMlI
	 wCq7GeCKv9mA1KMKyxXChw/gX5aLNPOLS4l3L6OMOCTSIUhaHf5MZTIkRHtuaUmWeD
	 M+jdHXE8ewOHg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BOE2RVR036856;
	Thu, 24 Dec 2026 22:02:27 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 24 Dec 2026 22:02:30 +0800 (CST)
X-Zmail-TransId: 2afb6b2d25f6482-85a7e
X-Mailer: Zmail v1.0
Message-ID: <20261224220230849zDhjc9UM9a72jDhrALaoh@zte.com.cn>
In-Reply-To: <sashiko-outbox-285856@kernel.org>
References: 20261223165852519--obfDowMzvaIg-tK_-7F@zte.com.cn,sashiko-outbox-285856@kernel.org
Date: Thu, 24 Dec 2026 22:02:30 +0800 (CST)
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
To: <sashiko-bot@kernel.org>
Cc: <linux-xfs@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2Ml0geGZzOiB0ZXN0IFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdW5kZXJmbG93?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BOE2RVR036856
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 24 Dec 2026 22:02:39 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2D25FF.000/4jw9YC55Gjz5BNRf

> [Medium] xfs: unset SCRATCH_RTDEV misses internal RT volumes and harness
> checks

Agreed.  I'll replace unset SCRATCH_RTDEV with _require_no_realtime and
require a non-zoned configuration (_require_non_zoned_device and
_require_xfs_scratch_non_zoned), so zoned XFS with an internal realtime
volume is rejected and the post-test harness check cannot run with
SCRATCH_RTDEV against a filesystem formatted without it.

> [Medium] xfs: unchecked _scratch_mkfs_xfs() status in xfs/843 with
> redirected stderr

_scratch_mkfs_xfs() in common/xfs already calls _notrun when mkfs fails
(_try_scratch_mkfs_xfs $* || _notrun ...), so a failure exits the test
instead of falling through to mount a stale filesystem.  No change is needed
for this.

I'll send v3 with the realtime/zoned requirement.

Thanks,
Shao
