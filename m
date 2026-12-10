Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930378;
	b=zj6/zGOCfptysuG7s8HUKtL411psjpnpRXurw9y0LJyHs8PGNQfveLrfExQtFla6T95v
	 ewqFFo4uFNSOTw7ncbLWjtWTU6C0M1t3Zw7it2TMfgORiOR4e6/cPbsGezzrD0Cd2GyYE
	 xgfwiBNXlTPZN2dxSkjZngSt2rhgXMG+uk9JX9Y1y0KMMWVMArTaP6QpgUPHZ+5LokVNC
	 z5NrJ0CXbP8QQO+SmwtgiXIqdVox3/8FFaS+CronagF8Ao/HwzYQu8Ny56rqfu2va6nCQ
	 d4f820AJ0GKsavgIik+RxXeSqG/cCKANp4aU/UwfvDYDpXzSD510Z73mRKgzEQRMmIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930378;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=Oh6699Lth+lC9ocwYMI4bHBB6xQCXFYKZgICir6bPvg=;
	b=JFDE/lBWHmd+68dnO8itHivLobhhvrFSnV3xlQEInKzdo3y2G3TLqiuA5mhGrU4HBHtD
	 j4D9mpG0q+oyRYhYBz3XUfK2d0jixDh7ud1SM/XDyMLFxO5kuUGvEKHhDeJjs2NuNgYn9
	 W/r5nZyIdKTgIW1Qg2U4hkVTEXZ9f7RhUoklUp2AbwDc01OAvJh4N0GBdmUauRdklC4gw
	 qg2sh1ZbHYJ/A5F5L/yvm8ZJs7BfjLpfKxr4BMMKPBNwztDmpcee4SWMeWEUwiLK6Q82+
	 3SAINnkJnQT21mFQTd6wpggiZEARFULk27Fgtmlqjb6mMXaTt0EZDF6GJdbl1L6XZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g63eicyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0979D606A327
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 19:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g63eicyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABEC21F00936;
	Thu, 10 Dec 2026 19:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930377;
	bh=Oh6699Lth+lC9ocwYMI4bHBB6xQCXFYKZgICir6bPvg=;
	h=Date:From:To:Cc:Subject;
	b=g63eicyA+6rhTZq118QWfxlSKa5ya/mqTP+xnMyoA3mu19QTVCmLxbIJUk7SpZCs7
	 JzlOII1Fq8BYQqqvoqepdarTzWHiD02oPplDO/XaKgdDGwr8iSC51vzoz9mGhZcFaS
	 H7NrpEGivlifEDnk6F5QsI3vQUTv39La+t2TO/qDwCuOsB6QqQrHWXOhwDl6HgHMzq
	 2UlqRgyXEMqYX6TZDS8X6VYwGgf5JaDYbRKbN5bngMH1vJW/mAHfyMRGzbsuv9dli8
	 Xt4zRmCt00MtPMq1EK9fe6INcSOo6b3Yj8c6WPcFt6Jq3d6JTZm1QkVpRCks8JtNe4
	 bQossPGk8SJcA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 1782D780069;
	Thu, 10 Dec 2026 14:19:37 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:19:37 -0500
X-ME-Sender: <xms:SPsaazkDbvEBobRHafWXfnItz6RTcM4T4-OvlltVYbHRpzbcOODUiw>
    <xme:SPsaaxpp1-QdpjzJea9jQdrAFQH1IY3p5RfD8Y_MasK7gXQZwAjdC7t_hf6MxXT0R
    sber_g8bWsclYmO0908FpBh86jFFKB_OykFzn1C1QIoTLBhepHKYT08>
X-ME-Proxy-Cause: dmFkZTFiTrSqr4CCtQVLTN9nxUzfM/l7aoLyXlaV64+7I9oCQYr32maXvEv5+bHHUC1ssA
    Ij+7Qd6I4M8Op0wdDqmop1A/kzd3fKS/vaCMoX0Lq68kyaxyMel3ejXNNAXRBwFF2urghK
    04kyeHGiqCT5A9S6cFgtfhn5KeZQDilrMtZ4m17VGXt8rv4nGqHjFMAgU/dzDt9ZJ/0wKf
    lO3HsXjlBH3QXq0V4RpzpOW0Rl1S/mWBu/TTJUU5XN4Gph2w8jb2I3G5K4XoSqJ2fWjpSb
    tYZ80UkNp+Z3WxlnxJ+/rc3LRI201QCdP+Kvk9VoHLl0hwpyBzobxvR+QM+Jr1P7oBNqTl
    of+6pzX2OK4A1bAwMB55DGtbqkbeo+LYTurVQHP/j01Nwh6s2nu342y/VeOvMpFqqUTpJv
    FMjHe1OW1EqnS0B5fEhUayqkNMYgwXQdvlbxgoyCd2Q7aQuSkTv1rtoIRnYxZ3kyhjvDqt
    5yj2ya6vLGFK5mXyVcavJmzoytARSlLujK71lTliv3lExYolnQJuS4xmUTN9nI3xpLVkDV
    EZeqabrPyb1ApxbmKONOCA5xM6IlB13h4jLWTLD1fTo7oGgcLsJc5tNncYXPmpYhyg/cZa
    qhOVHSqlgiqDrGFntkpQKqqn+8hzCvrxJ4GLBzs/W9/+bA7CtCpx73RV5+dw
X-ME-Proxy: <xmx:Sfsaa2E7SR691nQ5s7uskDN0NWoQyD4LF03gASdzOOj7ZdRpsiYo8A>
    <xmx:SfsaaySNIxsNJtEq2qgvoniGjIvvL7AKHO7kVyNkmpF2Jub2ijACig>
    <xmx:Sfsaa_LmKeJPnFJHtyG7PXyW_K-jfSil6yKHuJhsk2K0EwqXz8d7ow>
    <xmx:Sfsaa1bFOrP_7lkdH2zXabenidl6b2ppp3wPx8zIzDcsfKvm9pR-qg>
    <xmx:Sfsaa58l3YfRUhB8DHSMECAbI-DHJVtxYUK-34zuZcuOeJ0jEwIKuQSq>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A3413F60088; Thu, 10 Dec 2026 14:19:36 -0500 (EST)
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
X-ThreadId: AhByru_Zg9jV
Date: Thu, 10 Dec 2026 14:19:16 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Christoph Hellwig" <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org
Message-Id: <20261210190441.31702-1-mason@kernel.org>
Subject: [PATCH 0/2] xfs: fix direct write retries after -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

These are AI generated fixes for two places where XFS starts a direct
write over after -EAGAIN, even though iomap has already submitted part
of it.  The retry puts the rest of the data at the wrong offset.

Patch 1 is for unaligned writes, and that bug goes back to v5.12.

Patch 2 is for a regression in v7.4-rc6, where my commit 3779fe1637ab
("xfs: recheck direct write alignment after write checks") added the
same bug to aligned writes.  Those are retried on the unaligned path, so
it takes both patches to fix the regression.

The bots tested these with reproducers, and with the direct I/O tests
from fstests on regular and zoned XFS.

Chris Mason (2):
  xfs: don't retry unaligned dio on every -EAGAIN
  xfs: don't retry aligned dio after submitting data

 fs/xfs/xfs_file.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)


base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287
