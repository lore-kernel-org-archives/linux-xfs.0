Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186516;
	b=roNcyIY7ovS69qPNeuRX8ikheifNVMgpSJRn/CVM7OlE9vgzusecBLZu9tm+0tYxGiOY
	 cp31NQeK46etEMex3mGkZ8Fk66Zkta20Nt5VJyIvqm1nlp0p62XPHBM88yxwxIT6he4pI
	 o+uCYNlPdDhEHFuXcvR50hp3nlfmxedgFF+9shaN5jto0dwQO0cE7ccrL4NjOULqYk308
	 F4buXJqVs3JFEAnfX1GFeAVLngFmVDZ+TBZnpGCRk+JmCijbxakgYYHh1yNcQs1y9hr+c
	 /dbPyX6ojWu9RJsyZZPY2kZtZKMHJlk9SrSMnpUMsqL3lN3xp9Fq/Wve6SwKrQtLWUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ohmSrKrk2gleXKJZ3GAHkMIz78VGYyDkNQg4g2ur4ek=;
	b=LP3DzD+J3pgOgcRU3fUqDnTEPwdzZpb7WDHAPYN+6H/KYp3bC02G1tgZaKtkUe1cHrHr
	 b2ecYMgxNjl6Z2tAy+isqK/cfkl9ImHnyoXRdJxYoBn6U4Hy2g3+C0Fy/CbZnHc9MnV9v
	 JEInT5kXmqRj+TdCh4jgo6kgplqsZaQXOtLOrk+YA3Br8ddINQjCQzZXYl0tmDay2lJyl
	 oBgTXt9ufvQq58izOcZH8u4HWi6549KMyAUKcPLu6MW17wFEqJdCOuyVYpCF/kUtluhpc
	 vOPqR0UJKpXYx2UMRk3RtCBeuj3qDMncN8v5ryokljbv5eEt9+zju7UQvyw10HkdSsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3CEtN40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4070C606A33D
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 08:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3CEtN40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E671F000DA;
	Fri, 25 Dec 2026 08:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186516;
	bh=ohmSrKrk2gleXKJZ3GAHkMIz78VGYyDkNQg4g2ur4ek=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3CEtN403OQFXmLWNzLnNhJndun6+2a9je5sl+2tMpe4oJElWeb2DOcAJE2HUfScE
	 jOKuUZYmIrAk2CYVCuMr9LgtY2FkV40OAMXgFL94qqzoMvzk/k6G2aP6bygGOAgzpu
	 prFmRbtU5CTNmY2kOCBFH2p6MEFPUzA2o5nHcbzrO++XOMNraBnr2kyCKyoLmEku/g
	 991qxqpbP9l4OrRuaVYUV70o8QxZbNVw6NkYnYsa+gtq7lvd2ZZPJ8cCze7jzTg7Cm
	 srPGanuwA8Bag0B6iniSXrUyzBH+t99KgKehZW3x+W/P+o040wTdhFZ1r174WVXKEl
	 WazfSb3ckoUtw==
Message-ID: <sashiko-outbox-288054@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] xfs: fix log recovery when new writes have
 overwritten the tail
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 08:15:15 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1-3, 5, and 6: no issues found.
- Patch 4 ("xfs: fix clearing of an unaligned stale log block"): 2
  potential issues (2 Low)
- Patch 7 ("xfs: recover log records of different sizes"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 8 ("xfs: handle more than eight unflushed iclogs in log..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 9 ("xfs: use cycle numbers to find an overwritten log tail"): 4
  potential issues (3 Medium, 1 Low)
- Patch 10 ("xfs: clear all stale log blocks that recovery finds"): 6
  potential issues (5 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 4 and
7-10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-xfs-log-re=
covery-fixes-v1-0-7845129e2819@samsung.com
