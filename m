Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096089;
	b=FgND5njPwUQHC5hDzcQm5Xp6GZ+MgAVM7zbe2uAB1Iwqr3qWXJoF9wdw1KF0PAuid3GS
	 UFdT6mII8jPBkEjKu85Bd2zp42JipB2GR54VMJD99TIDtVRBbcwh8ZkTEdmHISZHFnfj6
	 koqweTa7nZcbtxZZJr9+sNOxH8w4su4mjw3sr1ePBzBJ6jQ0XIy0o6pVnRnx9dsWowzwy
	 NyUBrLuU3IvU9rCyrQDSXw6RnQHz58chtmujnINGvlcN2toBDdPZ9ovARm7dO/gOfxrVL
	 6hfJwkJ/zQsoPY9W8yfzE+bCNXMoKv97t9l6z3E4KJjQqQmHK9PvOfOvLEUq13GZjvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=biBIJIMJi22Ic/Oh/N2lSC3/VYM9HEMzPEl88yXW0E0=;
	b=A5fyf7iKKcBbI2z8qzsX9f9CGgEN/jd4VdYi91UE3qMAvgi2s6iG34VaeeFAh9D9ujyr
	 amTTda4pNh5bZk1sg7Bv5DT6cqgrUjiErunskWOT27WvpedYbJw3p6IEKoxhZLEi4kO9d
	 MTgbCb36fss7/Bm1dnrmglg4cwU9RDgRquRn/ZukhzwdUmjB2zm0vVgr7zZMwIf0ubmIe
	 c3cqfLxH0Umd1vzxEiGig1C4EzTrQrQqQjAaCZx50xyA2i4yCt7k9Eu945XOv+/oBIPOo
	 PnOXyjSfDNMJk8Fsg07zY+qK4ck1d5zXAILvg1NHp9S4QGw9qaZ/IU9KUMQFL38c65w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp3IctSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE5C606A31D
	for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 17:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tp3IctSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A0431F00936;
	Sat, 12 Dec 2026 17:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096089;
	bh=biBIJIMJi22Ic/Oh/N2lSC3/VYM9HEMzPEl88yXW0E0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tp3IctSWdvp0OQq1kA/W5q1+tq7c+elVLUKdn0BRCEH/XeH0ipEdpu/ASG7jDAIjQ
	 Elzn4M9tYVmVoBHTCUvrBN/jbs+0IR8t+0t5izHePgaprxHgBsscZMeHBZcIeHpHYF
	 J6ANFhnb2sggc2olw0dHpTyWYgoQ0R8iuJwKyOTBDFKG2GwXFxZ2Qb5XcmrQJIpah9
	 XdtIs+yox4sGmW10LlPAtNOsUA8iGC0F/+NbfWx2wbypXQ9TPjSM+MR/GsH3gNONeR
	 2BHrV7il4kOST9yqOofqXSCdNIhSYXuAHuYlXzAaYeGzJ09ASNcJe1fLZg6QcPJSAF
	 RTMxU5BYmkS2g==
Message-ID: <sashiko-outbox-265833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] fs/dax: fix PMD downgrade on PTE CoW and shared
 read fault replacement
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261212-dax-shared-read-v2-v3-0-16e3fcd7d492@echophase.com>
References: <20261212-dax-shared-read-v2-v3-0-16e3fcd7d492@echophase.com>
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
Date: Sat, 12 Dec 2026 17:21:28 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("fs/dax: downgrade PMD entry on PTE CoW write fault"): 3
  potential issues (1 Critical, 1 High, 1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dax-shared=
-read-v2-v3-0-16e3fcd7d492@echophase.com
