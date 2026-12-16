Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452227;
	b=MdMoZNuBwMsDQRQyHVypiwc6DsHjydqPlaDFyfM/tThp/CW+iRDSJUcqRnczVM9xy83G
	 b9TxTiRg9/gGeE/F+guLndvRYijFiSMJQWT1kzhAjX984tTAQRozxwe0QSjFghVaTWMDr
	 VtCpSTAa2S7Qy5BQ/eJaX43q2EnFDWQ3krXTrD4cs9zURVcDH/baBf2RRmgQSJc6vgRMI
	 duu6BD5BRsKOmts36k231Rhzf2Gxd3sW96qoes57pWqqHjV9R5TPUz9c5AHN6m3Ih2m9/
	 akysKtu6wl1iUspT1SeiKEbcV6Q/6kdGBY7Js8jP92m5pH3xAoCSaEcB/MEi4Jm3MPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452227;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=FxjvwiBFpo/W7JnoekSLSP8TZmXwzMvy9p8L1THFFNo=;
	b=WT8HNvnHoJagBSnC6Vt/mpvRRNX1XBV4UyRUrHPZWbk458tiMqNggMZcUzqa8AOTsX61
	 5QV7MTDoQlZg8Q59W5w3iAXp1BGLtPI2PfEFbu36JuReH+jluBrB3QRym/jJ0v15PJEfS
	 w0XxdBIzfr/FcNlyHj5vJElOUOFB79JyXxpVWHTVT+HspHF4co8TZEn0WmtmUcKB3CAPe
	 9TqGXgZ79nU0jxYP1UAd7g9vLcFSCtLvSDgLaO73sziKGJEbz1eonz21QIoilDO+rj+wS
	 SVz0sQOr8+kzT/Ta8o+ctAO9HhQnQ3GY+XjIk4Nj5rzYv+QYcLHuFpcopHnJ71sVp/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BTR6o5jW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H2Cu1FNC;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31C9606A69C
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31C9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BTR6o5jW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=H2Cu1FNC
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 3400E1300189
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 15:17:03 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452222; x=1797455822; bh=Fx
	jvwiBFpo/W7JnoekSLSP8TZmXwzMvy9p8L1THFFNo=; b=BTR6o5jWJsPePnwhsa
	u6efzhIQQ+HzXya+UdnzFCCi1KRT72KAUZbTWfKEqWCvpJnehlDYDpnomf6+if6d
	yiZ3vgTc3CM6Luk9rm7a8/HNmriQ8xc/H8nrepPbxq+yQ0jULWLTqjMFYgxJuAUD
	BN8O27IAOMlWZLPJQUYyasIjKDj3B/xe/2SyYGm/T3pcenEByMYLMfqqyYwUJuvJ
	7XAFErV3bhtH+7izrhr3jle/qNQtpftUuNBdJvZNmyhbz2WSDUfz+EpPDL1mH58R
	imBNmn/l1+dmIraIee6DlxftpYswcDq7x8Rrp4KbqC/lUIney/Cs5mvaVwUBqKIw
	aB3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452222; x=1797455822; bh=FxjvwiBFpo/W7JnoekSLSP8TZmXw
	zMvy9p8L1THFFNo=; b=H2Cu1FNCKEtL4CrvBqA269gO45xrtWxIKH1gAGgR439w
	45//ScmLlm6/JS+1S2HpAOWQ3eIdxor6ciU6GNt0CcJKBNu6ek7A8nl1cuklS858
	BnquKfBnEiP3XS/RzaQsdI1KalzfZSWhqnZKryrdkQmMwRj+WczzjyHBG1zTrAY2
	mC5y5hkNpOgney7qGlOfWQvKWFwtjQva/VBdtwUlzK2j2WumCe5UmZQ1b4qyvCng
	IJo2XdhY7MJ28PPifXCuixOIVWASHoHcg5rfALp7u1Q9/CqWqzlqUJrXIYpQBxUB
	7lvFgVQJexQUZ/4R+rQ82D2KCddRUe64NBpJ/R/n9w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452222; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UTdMIkyy80TtKMp9q25trd4rreUJcD0t5yN0zjQJBIfKvtY
	ATfixCY+6k3o02kVicfah0s45/CXncGQxixyfqGYShPr152FnRqhhFPxIKgqFGg+
	bzdtFxjcN1D/0NtS6DRxAs+hEZP0TAk402IhZW9Xb+FcrLMBOM1UzaVAS6Udn0hu
	vETot5QEsT0JbEJiMEtk8viRMSx9aB5i1/Xvy4F5E9BRmXkRp8RHkMWu/HLqKn8Y
	wPxCm5j1ivUyd7bdmM+iypLWd5uyB7FcRHz99c7onnqVrMQFifIfDoQYI/sf+W/K
	96gFjFDXY9cLepDuKs3TdO3EVMHrg4PhloOvFRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:iTmzt/UZESYQxBecL1IVX8UN8juN9vINwi+iBdWOOxE=:fnNM7GYrMSNUAsikUJI+ILvvl2uzpPoP2iPhG5KciX8=;
X-ME-Sender: <xms:vfEia4pf74NXPUBVMpkbzOEuLkZuzU8B3_DAyiva8Qn-cR_CovtWiw>
    <xme:vfEia5d9iNedDLDwmb_tU8ENMvgHkq1tMZbT5kDahiOeosbLvWaTBvbmtv0T6Tj2m
    do6jIC__qce8VOS-leEgPCX6HhIyBgLD7T7FifdCflFk0hlfDO71w>
X-ME-Proxy-Cause: dmFkZTFwJ7trf3fW1GTcsbladRCnI5NpDBU6gohWl84FKnboqHw+W+35Gi1eLKD3Fr1uJv
    xX2cqQYdNZlW1u/hY4SxQsBAFFu0AI3wGJ/P568QDwMOxIVZwHBzA4SYWccB/rd5bkEY+p
    43uyVOGrPkVRFz0BDYpghIgke7QLeDhsGxDpvI2BOFPFnr34OTyU2nnVDEO5FingvtDiu4
    8SHVMMTlRBUhGnZR3sfsEj8oe7A8OIJuZO15L1mcHpBjzq3RJ59mE0SoxF/cEK/xbD/mGU
    3BLQP/A2Pk/NJmCw+HD4qfhRc3FwpDcHWvb7X4c56v++hJjxj+UF7vc3mJ9N0/s95HBtFL
    3/V1OyotcvJvZH0ezh4ky63JiqCQE8J/l7OKV9W5e73E6j2sGpGyGgzFMH/6T/V/j9lBMM
    z6/EjE+7qoYZk4/zyHdQiPQOOhEX0HHVrrilSTfOIWuXWD0JSVr0NlrUw6M3+Jc22rBEZV
    VJx5IlyZP4p/ocWy4veI2qVaemE2+6bTxk9gRZ5BGLnHUFH5X+IxFiSKPA5E0k5GCjpYYf
    sxJStTT1LDlBTe/Ni2Ra7cm0C5Bmhq+ZCq5E/ObiqmSIryDv7MZYw2QjvB3cGTKmDJTL4X
    +UteptuoVgHUy0Mdea5X8dhkKP15CpKoUAlo6mIpUW08P84rpoKQ598LgzSA
X-ME-Proxy: <xmx:vfEiazoxiHk89SP7daAmfEtFhKcws9IMQHB-wk2deghrW0Oz-_xbQQ>
    <xmx:vfEia4kw31f9TcVyo8aQDsX3xfAL_nnTrqc3SMYpLU5hHuDIS_kGCg>
    <xmx:vfEia_M294lkghnpBKWup50GLzxgrmUhX3qfNeg6MTyI6Sg-yLdgTw>
    <xmx:vfEia8O7cjqY94Md99VdCaHczyMnTFlxH2z3LA8qJczRNUVCsOLc8g>
    <xmx:vfEia06xtMlJM9aOLW6RuygxUouw35eBiRTooYK5mH9KvFEw6CKeG6V5>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 53D44B60070; Wed, 16 Dec 2026 15:17:01 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AIjx2vDhBIFk
Date: Wed, 16 Dec 2026 15:16:40 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
Subject: [PATCH v3 0/2] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

v1: https://lore.kernel.org/all/20261211-b4-xfs-syncfs-flush-v1-1-39928fd6a012@bacik.io/
v2: https://lore.kernel.org/all/20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io/

v2->v3:
- Shut down if a flush fails, because v2 could lose metadata there.  I dropped
  Christoph's Reviewed-by from patch 2 for that.

v1->v2:
- Don't flush again if the log force already did, as Christoph suggested.
  That's the new patch 1.

Hello,

syncfs() on xfs leaves it to the log force to flush the device caches, but
that does nothing if there's nothing to log.  A power failure can then lose
what syncfs() has just written.  Patch 2 fixes that, and patch 1 keeps us
from flushing twice.

These are the flushes that one syncfs() does on an emulated NVMe disk:

                        for-next    v1    v2 and v3
    something to log           1     2            1
    nothing to log             0     1            1

If the log force only waited for an iclog that somebody else wrote, we
still flush again.  If it was already on its way to the disk we have to,
since for-next loses the data there as well.

The downside of the shutdown is that a sync() during a short disk outage takes
down a file system even if it's idle.  fsync() doesn't shut down if its flush
fails, so it can lose metadata like v2.  I left that alone, but I can change
it too if you want.

This doesn't flush the data and RT devices in parallel yet, we can do that
on top.

generic/816, which I sent to fstests, fails on for-next and passes with
this.  There were no new failures in the auto group with v2.

This is against for-next.  Thanks,

Josef

---
Josef Bacik (2):
      xfs: report if a log force flushed the device caches
      xfs: flush device caches in syncfs to avoid data loss

 fs/xfs/xfs_log.c   | 11 +++++++++--
 fs/xfs/xfs_log.h   | 10 +++++++++-
 fs/xfs/xfs_super.c | 38 +++++++++++++++++++++++++++++++++++++-
 3 files changed, 55 insertions(+), 4 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261214-b4-xfs-syncfs-flush-a8cafebf373b
