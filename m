Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262070;
	b=TXCk7P38TIFFb2fXE626+EDrre/um6xq1d+k9K+maZNR50bMTRh+DklbFhEWlejp3lg0
	 3nlY8jhj/9rBjZcKu1T3CxzN1wzPfhuo4zoN/n0Yl+ipc4WSqhfLNIoLvKHGSY14O8cBp
	 klW86lwt1wzCm3YWit5rbedTZVHMaWZGo6ZPkiw/rXYkrujA9wMLwTUbBbCjlWG/u4hcd
	 covThuZ8Ekd/U/7KwC4uHF7F2i1m6s3HnCR9wfeD0s14a4Xl3BPzoRkEQF2ExnJT/PR/c
	 OSTbLp6wx/TlWQmNw/YmI+NS0+g9cI20NW9FQMu8gMLdI3qQdUZv87MdO6i74dv6y5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qBPiFwT9eTXOVOMalJejT8aDYo3CgyGbEyeuZZHVge4=;
	b=0Pn4k+TN9VjjvtMA0za+CIohqMJnAaXOZ7slm24fOKGpmXzOnwi0IO3wR6DHlwFY1/+k
	 k6CuwNQVZQTZjVLjW8Ak3WWZVYT+Zsf5Ah6nCRbzvoPNCa3MNJVKHYeUFfrZ9NAH9xU39
	 IeVthQ5PStlBn3jDTL0f+AuzhhyR2Khd8o91b9EuFbPYTd13+w2FvBgT1LwBfhTO0/ouw
	 +rwMw6TmjlQDu9VgFUIeoms6qRxyuH730soS5caEPCfRhEITSGxNBNc9kG1lY7hgRGHDm
	 7mTgbPCcQ3IrmEXaTr6sYvG8oMBVeyeRlNj8NVsxVIoUFBWkutmP7T3cBchj9liWGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwUVZBp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B75B606A32D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 15:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RwUVZBp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045CA1F01564;
	Mon, 14 Dec 2026 15:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797262070;
	bh=qBPiFwT9eTXOVOMalJejT8aDYo3CgyGbEyeuZZHVge4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RwUVZBp6JFnJ+7EDvaDnxidSMNaHkhkh0PorVmaH+L8n16jZfyHCsHbN6Xq2MJZmD
	 dPQPUsSQGa+L7OpeKH+1hLMZMQCMvNoMRU2B65ZsLHdtabjcxyOFP8ics6cdAR4JeJ
	 +xi8atuDSIO1MeI/8NODuTCJmnFScKd8+GJJot00RssIg1HuYrF0HuLtMOwdu+Y1Vc
	 4HqNIaU2WOQa7rfVnaISf/Z/mPpsMKKeErnsJXb38+Cjejthq/2txxmkppIsFRD/O9
	 WnydwS0PBdQ36DMG27AGhZkoROQPAQZZ1dWk/8wTDtFtLgcvShtKn/5zTsXhcEqv+S
	 PuRY13ROlAxdw==
Message-ID: <sashiko-outbox-268868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] xfs: flush device caches in syncfs to avoid data
 loss
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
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
Date: Mon, 14 Dec 2026 15:27:49 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("xfs: flush device caches in syncfs to avoid data loss"): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-xfs-syn=
cfs-flush-v2-0-d7d5dbbddaae@bacik.io
