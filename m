Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157899;
	b=j+iPieAZh0SF+2nW6GOMW8SZUdig2elglB0atvYZMDtuGr3+T4HGBSHT86KvIL8TPUdw
	 mHodCzHSVn+q1q7HBNMIPUGHFsRPBXYkAmloRlMwfIohWDoAnILe8iQZC0N0fbmH9Epde
	 fx+AsgRC5Zq8p+5J7m9L+aTmbzZvxGDRjoHjxUdowEvO9qQPXYKuwXijhlLPfQ/0RyhuB
	 NP2ufINVsJF/g62kR+llJdN9BfqoZoEx52kRaEFxmpEAjRZImS/4/MwXWpt22cuO3zZrw
	 jJOY8mKzcrXxndoHtgd/p6Kk49MA5uprV5iD/Ze5LrSpgDxwDn+50mYfcive90lIlOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157899;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PZjHWvaM0Dk/79jWaTduRM/w5SpxKj6gI+4bFcC0azs=;
	b=Y1lwx7Y3Iwm7V79SAlbywQYlDMTB6PIz3O1cUkd5TC9eLWjKvDTdE3zKyLPAVzK0qhoC
	 GpN6qmA2ydIXlrZ7D54cgxGacxVudZLrCuRsAm3MYtjed+CNVm8QkAklC7vLE0QijA6Ja
	 WLZWT1Yqkf4Ilpzp1T6pSv8Q7VGznw8NX8KBjFlmBCFud6/FJBY74F92YVpGczUmtN5qj
	 mlTkfZwICr7goKZHADstObB4uFhH94c6MYHYwC+UtteIzdQtDmWO+n470jtywBKdwuWKi
	 Y6TGE3BvUrltGZ9C2zQitl90OlCZSWs/DUCuU/cF8F5NtZubWH59YVl0v/I03OtoNxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiRW+3Xe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F46C606A31A;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DiRW+3Xe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157899;
	b=Z7iHW1gcWRSvSHN83EBmwj8E1uqV+Hxdf3lh6XT1EB7m3P/LOsk4Mei38cudlUIcCSQB
	 4d4S9UUC8KIPGA33/uiYmIfIsaHlzdYbedMr6qkSRhee/nhaPQTR0CnTCcbPPODWcROF1
	 hZ12g+Nm+EOY+SuRTlJOyuLKTvLxlmjYwLOedWc67pieCc+YyZrkuFNfF9In8WYS2flV3
	 UxigKIb3yTUHAN+B2Smp1VPcZunTCDvbAsZw6fk1uO+dh9+A9MzXT4CeQ18Aktk/xE4XR
	 BpFmeB3jNVCyVYiOctcPwjC4kyvcabQIG9EGNbljJwhKZLBF9pd7YL2emMRS/BWfiLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157899;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PZjHWvaM0Dk/79jWaTduRM/w5SpxKj6gI+4bFcC0azs=;
	b=FjEyXVpERTjL2riwQUNI2+vR4gccofAkE44ETJ92Rglhrvk99vN727VSzN4UKZVCltz3
	 r69qvnsaVGpulcUDfMN9sFERAJDkXniLeA9dnEDRVzmTsuPe0odKzU5oMeWaUUf45Wbey
	 0YTDaAGq/I6H9ZHa4i5j/RvO7Ryn2PtCZxrUyhipTqIBgnzQH9PdV9dzDefTB5PTt79D3
	 nxI3R/+QRFJkPT25w7WS2yClziSTXl8tcB726R3VIVclubGETzGwOxnW2rD+Iomytd0/p
	 O8mO4QTUcR1M6GVwPCLyTEIX/4po2TUrb7y5e3HRcJqr5jhlYTVE/gFBZTPY21irJOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8897D1F000D9;
	Fri, 25 Dec 2026 00:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157899;
	bh=PZjHWvaM0Dk/79jWaTduRM/w5SpxKj6gI+4bFcC0azs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DiRW+3Xew4gFoRCx2xZxVjl1w2WB89gHBEtpF1qcAP1ZmPb5hY3CyJaDJNllvkisC
	 KQLVF+wVvyj4qtZdIRZs39yR+t+Qquma5voMOXqoAwXQdV/1VUoIA3jQ5AV8VRv4KQ
	 J3d6CgfGavCd71p9ul0W4Amb23q4AdNoxvxRlII4rEw8BQP4+rAm6Nam122tl6Z529
	 WC9wblmEm+0xvYp0ZdvbWZmXeyzm38+PzuUpMlBSVR/7+v8n6Rm1MQwsWZW7v3u/kC
	 of+HKHmm8miBIQT/yTRAoxAsOJ9A2FDLM720WnMTl8yYTIywQVc2sfNPyZrjkt2XUu
	 jIddjFdNTneOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 191435774B;
	Fri, 25 Dec 2026 00:18:18 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH fstests 0/6] fstests: test growing the realtime section
Date: Fri, 25 Dec 2026 09:18:17 +0900
Message-Id: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEm2LWsC/x2MOwqAQAwFryKpDWjE71XEQtasplFJFhXEu7taD
 QPz3g3GKmzQJTcoH2KyrVHyNAG3jOvMKFN0oIyqnKjEyxvOup0RGjCwBWwKVzaeWq5dBnG4K3u
 5/tMevH2NwfA8L2Z3c1ptAAAA
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=1911;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=TkGCpCRIBG2MI8xOnnnmNvmmjpoOiBWsEMIN3NT5MS8=;
 b=r1OUDolag8GHMkuAS0cpguQ+BL/OZZq+wiJ9J4oSFRpAxK09qWoQCbmDOwAk5ev6VbGPDv9Sw
 Ctmt0qCwZlmBFL38ZxSYqZ2uK8KawDLk2D0yE8UoJ1ZB2ufgk0w5M23
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

These tests cover bugs that the kernel series "xfs: fix failure and size
handling in realtime growfs" [1] fixes. Patch 1 fixes a bug in xfs/185.
Patch 2 adds helpers for realtime filesystems on loop devices.

The tests cover kernel patches 1, 3, 4, 6, 7, 8 and 10. Kernel patches 2
and 9 need fault injection, and 5 and 11 a race. The size in patch 12
wraps with a realtime bitmap of 4GiB, which takes too long to write.

Each new test passes with the kernel series and fails if one of its
kernel patches is reverted. For kernel patch 3, that needs KASAN.
xfs/848 and xfs/849 can crash an unfixed kernel. All new tests except
xfs/847 need an mkfs.xfs with metadir support. xfs/843 needs
SCRATCH_RTDEV.

[1] https://lore.kernel.org/r/20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com

---
Daejun Park (6):
      xfs/185: fix the device number checks
      common/xfs: add helpers to mount a realtime filesystem on loop devices
      xfs: test the superblocks after a realtime growfs
      xfs: test realtime growfs with realtime groups
      xfs: test shutdown while growfs adds a realtime group
      xfs: test realtime growfs with a too large rt extent size

 common/xfs        | 44 ++++++++++++++++++++++++++++
 tests/xfs/185     | 49 +++++++++++--------------------
 tests/xfs/843     | 44 ++++++++++++++++++++++++++++
 tests/xfs/843.out |  2 ++
 tests/xfs/847     | 53 ++++++++++++++++++++++++++++++++++
 tests/xfs/847.out |  2 ++
 tests/xfs/848     | 67 +++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/848.out |  2 ++
 tests/xfs/849     | 86 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/849.out |  2 ++
 10 files changed, 318 insertions(+), 33 deletions(-)
---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261225-xfs-growfs-rt-test-83c58f29e7c0

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


