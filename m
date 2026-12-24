Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115441;
	b=jZB0kk5vNfxspcOqAi9Kd8ctNBgj6zSRdBwfY4YJkPyKE7X/EXb26JQLKKwjW6zt6Yt4
	 dKK0h9u2dzVGSrXrwb6hnBwiQGh88N0dR2dKmO2dmiCZxJloALab7u1dCvC7BftGh7sqa
	 jj2EG+6X/lSXVdslguYGhw6EB182cWarrV/q6iOlIgCBaXQ8qHigFlYUmGU8NKeO83DlM
	 SypbN+tqJNvBWsHFXPLH48IcJxHTFH7t4ziXlJkZpNyo6i3Y8MOlenEB0843V/1yI2k0E
	 V692wA7t2juPp8VmTzrKMH3+Ny/gDlyrLdWfaOvFje66L5KqbeKQBoosMFLdKD64DFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=20znmDBjYApPG6fk+HFJnVBxaI8dU9WUlfL67fRLM8g=;
	b=suulGJmQATtNCAVjnaBoPkOUGrdY2QMjB6Ud2t85CSATpIq4qSCpQJkzfhPCkEIv+HyK
	 TplKbBf0uQyJNiHyIhp8vUWXzwv7keC23INjZ3B3DVbEaecbU+h3MptY/EeefVKReRJnN
	 EK6i8KsMYkHyfeH3GnqDxyUvczsy+6RlV+AyLgfFNKUVz4zA6/z0kDH4RgHV23l9pVxIU
	 SdCHjfr5IVszv+RKnUvGiDvfUOrcidTtubgBF0hwLamIRudiM6h1tFQgI5HJIH4aDu1B0
	 g0lQUpzy34pa8yCUF2R1zQzMU22AqvaChusFu41u/ut72YBDMgGMIel0IjluycQfA6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUCa6sdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B8E606A322
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 12:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IUCa6sdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90DC1F000D9;
	Thu, 24 Dec 2026 12:30:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115441;
	bh=20znmDBjYApPG6fk+HFJnVBxaI8dU9WUlfL67fRLM8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IUCa6sdEoQ+aBargx5Z22Pq20ZHNsabKnhBb1PxLLECB89C6ooLRPPeUqKC+8turc
	 q8GiLUKTPZnaz58YYoZAYx9UAtAjU9XzCOIPxEgKk0si4WbFF1gY3mT+7khsqMijbF
	 xNrepRWST6pRrWKvGCcIB0rnmUkpU2HVTDxs0ldLNl0hbVf5Ety9GFnnZqKuq7oyoK
	 GG7atq3MXDNVHBLNfanxgHNylkK8U5mcuoOFmVsp2QLMBE2ugujcQ+v1RKr+czv5lh
	 nYQznWYFm+6t+Ot3U4dXQD8G3775GxyAuAIC5LbxO5CaWdFM7yGBi5tnUSD2COTHIk
	 Vh1S+O74nUFHQ==
Message-ID: <sashiko-outbox-287312@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] xfs: fix log recovery of exchanges that set the
 file sizes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
References: <20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com>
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
Date: Thu, 24 Dec 2026 12:30:40 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("xfs: accept exchange intents that start beyond the n..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-exchma=
ps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com
