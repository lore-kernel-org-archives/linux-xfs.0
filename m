Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074275;
	b=nREyLM28xfNkizjix5Wt/Jp+uH3/uqs6JWw7urzvywFwIS5yuI23mRkoyliMBcF1Ze3W
	 xmDzOyd+jAHmoqcme8IrM3oSohHTUHZByNIeDSd46R5keZWB5CXZetUPDpcd4dWuJzOJg
	 AJtLgaCFrP8/SuLlKRoVffFMsH5Tflx5eeayUyNoS8/YPZZ4dYkMHMlg+kwzzxBoO+m0x
	 2576OC6KfCyqESlM1VJysgmNPjdHFpFipZ9qIzHJftDW2OEHjlhRtG3LvDkiQE9y5Vkyg
	 zSLitQ6WzCEdZKIuPJw19Im5SsDXKcjpVRiD59+xfTsRvR9SqVgGYx89OuZrh9JANsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074275;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qABFi3peS6zwEW+ozADaWB20+bDy5B9+I15CGM3BA4I=;
	b=ds5yzrSYBZm+oUa7qs4xen2Y2r4pFfkbwb0AgWVIPWJvFXlhJw2Xf8L0kOA9ov3XlxVb
	 /4Fi9zCvP9MOqzeh1H6KnRH3lq1C/oTAHo0L8J0RI35tsg8lHCnnMMijVlI1WusTWtnG2
	 PGJck5lT/ctmg/jO/tDt7Kz6tnb2ferZnW3sfS8m0XLYOzI3VrmNJlnGT+BXnkVmm6Hop
	 /BTcCe0+IN6lBTBblGFylZHSSsp048D7ZPmFwql+9Y+n4DY0o/ni+ZtLFrzwcVL9vyOuE
	 uloiMVSO+nM+HItPQEYhznfK04suNbLlzknjMpUanbWgv7RxX66brWGb5THMzX3M8Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZRtcgPl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F547606A31A;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZRtcgPl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074274;
	b=POs0gu4V3LffWWdFRdn7IyHOToV3+fI9SW3wbbxnZwGgul39nkBFaCwmux64jawG10UP
	 ZQLlwjdT3flG2dXCGCvrs9asdz7i2dE/93jBihRIYMBG26W+flCtHJ16vfl406qZRHh3C
	 dIFIJ/JndPVMjMXkipoYUj+jtpnn99KSsgMBj6Udqjnw5OJ7UZzH7kB1YGkfOL9IFNM9e
	 ag7WhmiBN7hVF63m2xCQWpxVQDCSxXKF/pP9b2e2MzKOChCdtfqY0BTBW09wuh8HM3SH6
	 QPKkXN6n8aM7SPbKfZohhVCEa6iWJLP6+7fxQExjrHxopih2cFK2iqAiNvQQtESH+8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074274;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qABFi3peS6zwEW+ozADaWB20+bDy5B9+I15CGM3BA4I=;
	b=s2MnvjMyTvZ/j/O7jI1znU1xZYH7kZ8KqhUwVsYkmqL8V8ELTWfQbY08wLnOWE7fzp/n
	 A3QO3Yks14cnlt5UATawlaaowXy2r8n8oNEWZBU8lBQ2BJ2pGlzYom5etrgUafUL9V+3s
	 jdV6CAQgI71Pg8akHzEST9Ts4U8f1niid6OUufG6dClEsUlmEDbvD+eRulmO4p+Wp2NBq
	 eu4F9BagZ5G+NNnWmBoJ6uukdusIB++dXf64Ux4lUyiZ6eh6zKBtTrla7kWIhLDMin5gE
	 ShTP1fYNnoaFkYpl5y/o46UGssBQQz/RkeZ9XEyoIVyV56Z94/Fk7S7fEXEYZHTE3cA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3ADE51F000D9;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074274;
	bh=qABFi3peS6zwEW+ozADaWB20+bDy5B9+I15CGM3BA4I=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YZRtcgPllW6llCb+dpbFgJBEG0DQkB/AShJHIep66gB7gp2WKf6lXaUd1rCzi7EaO
	 8NJQMP9yDlhGfGpsuyanwfErLcC987DNO4Uo6TGZhccaoRPZJ9h5Je7hQTLbuWBNAr
	 PvnfQ647iKf1jVyj3U2U4aUpZIT/DcRvDgge+4TyQq1glJfzPNIPSB/hHWdG5H0owK
	 BsiAJTn8T4PiUyT+RmZKDvqZ63yvLx35XX3wZe/SjTOCdaEhfFMgrNmQpF4Z9Fwt4p
	 70gxhJlDMIk1/nRi4SJBhtRZvmJjiVoeIXWZO/EUFpDcDdbuo9/lKKS5JrfEp691Sf
	 XIhOTC4JQp+8A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C26795725E;
	Thu, 24 Dec 2026 01:04:33 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/4] xfs: keep the log tail behind everything that recovery
 needs
Date: Thu, 24 Dec 2026 10:04:33 +0900
Message-Id: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIAKFvLGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3Yq0Yt2c/HTdksTMHF1L02RTU0NDQ+PkJAMloJaCotS0zAqwcdG
 xtbUAptmpzl4AAAA=
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Dave Chinner <dgc@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Long Li <leo.lilong@huawei.com>, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074273; l=1879;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=QQiwMX73i05ahJvdmmlkV02ftbeNczAL1d87y07CyMA=;
 b=LBHwyUQ+IKb09U3OU0IHw18owjhWJg3zGqIEE8xcW4wNkeYzn6nlurspWZbpzg8uDW/195yFX
 PKQyKs5InW7D1bKp2tNG1i9NrYb/iAx1zaKGa7mvEulzQRRnPHpxvK/
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

After a crash, recovery can start from a log tail that is too new and lose
fsynced changes or metadata. The space behind the tail can also be
overwritten too early, and the mount fails.

Patch 1 is from Long Li [1]. Patches 3 and 4 need the first two, and a
backport for kernels before 7.4. Before 6.11 all four need one.

Simulated power cuts that lose unflushed metadata writes damaged 54 of 234
states before and 0 of 124 after. Crashes on an idle log lost fsynced changes
in 22 of 90 runs before and 0 of 60 after. The fstests log group shows no new
failures with an internal log, an external log and a realtime device.

With a 16 MiB log, metadata workloads without fsync send 9 to 15% more cache
flushes and run about 1.5% slower on a 990 PRO (95% interval -3.6% to +0.6%).

Lost log writes 2 MiB or more behind the head, an iclog that overwrites its
own tail, and older bugs in skipping an overwritten tail can still fail a
mount. They need their own fixes.

[1] https://lore.kernel.org/20250523063046.564170-1-leo.lilong@huawei.com

---
Daejun Park (3):
      xfs: don't move the log tail past a checkpoint that is still being written
      xfs: flush before overwriting a log tail that recovery can still find
      xfs: don't log a tail lsn before its metadata is stable

Long Li (1):
      xfs: fix incorrect tail lsn tracking when AIL is empty

 fs/xfs/xfs_log.c         | 99 ++++++++++++++++++++++++++++++++++++++++++++++--
 fs/xfs/xfs_log_cil.c     | 31 ++++++++++++++-
 fs/xfs/xfs_log_priv.h    |  7 ++++
 fs/xfs/xfs_log_recover.c |  3 ++
 fs/xfs/xfs_trans_ail.c   |  2 +-
 fs/xfs/xfs_trans_priv.h  |  1 +
 6 files changed, 138 insertions(+), 5 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261224-xfs-log-tail-95c551113cb0

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


