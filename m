Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454709;
	b=zDzxJqSOGSpkJmcM+65vTWOVUn7tSj4NQ//oAWJUwIkfYZpadeIX74SxqSeXVPO2iR5o
	 EUR1W/uv9bnZeMyMK04h72FMPLfHUky2mC7wKj0DlJgQLPDGgOrSJMk5WdL5aH9ZYzUVT
	 H92vJU8gE2FtKV1bloVsWoZIXIe84uhL3SEUwuSmj+v5TUGUL0ihO8NvMoxq9eT+UXYq6
	 B1Gwv0SLZ+58F0dXN+lFaOXk42WG/I1vcPvyDoqQAz6yNco8qV9OeMHKla2XyxsDwTmaq
	 c7SFUjI804LHFSLr9ILK/UVcRVxRGuWzeel19nuq0tMCuCwImnX1tKJqYNDv6eqMJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oP4dHKLAn2waY3S29xeufRyOKimQZ/bl+OhAxzjgX1c=;
	b=GD2lwLWNXB9Nqf6n1yN59ybG68npeFAfRx561rsH+Y6bFTKredsn8Fb83eQGSK1wvnfS
	 iKg50eK4KcgLpDj26aa96dbUIu87VvE1NdVMek+jOpb/ZaL97ecse9o+CcjlnVd3fVMhI
	 wRiNxxQ5HZd0HwpNsLD+iw+LHs30cmeJMZezCKilJXmOpfFgh8bbHlW+WNJlhOLwI1KF1
	 xFzT78d7c6eWraeycKM1pHHFlHv6S3+hX7y2YOQUB9FSmP0p5KygtctnOWrezuecldDgt
	 ZIaw9peN8lqpFCiwqmLx2K8Oz6VhNOCf4QuOdKT1TLBf1O/2Jh8hGD49emdynHHHzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyVrP5rf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BF4606A33B
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyVrP5rf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B97641F00936;
	Wed, 16 Dec 2026 20:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454708;
	bh=oP4dHKLAn2waY3S29xeufRyOKimQZ/bl+OhAxzjgX1c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eyVrP5rfjTlyKuk8ummY2K76MmXdP4WrY/Hm7KRdq3pez+JB4VFHvx/Q2n1SIDoLP
	 w34va/Wt969gTmuslvyDL2OkwQKmPNL7iCSCCQoOBSMECeiXNkHfmBDYPIFu+CcYdO
	 9WpulcU8oRVBTxU2PLR9FYx9skI6NLtxEhB98jJ/a/o1H1F0ps5U9svbb43KWOY+03
	 a+t9M1ZvHys+9jNObf/oXvalImHpB77hgo/2CMbWhd8UJftZQRSdxULYHbu+w0zprA
	 vIQe//vn+G3bTqRG9oH522DSuzbr7cpUYX+2kT8u0z0nfyF0+Rb5RSm+F8CBbE0V1N
	 XN3XQJA+c5cGQ==
Message-ID: <sashiko-outbox-273872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] loop, zloop, ublk: don't return BLK_STS_AGAIN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261216185153.1409-1-mason@kernel.org>
References: <20261216185153.1409-1-mason@kernel.org>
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
Date: Wed, 16 Dec 2026 20:58:27 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185153.1409=
-1-mason@kernel.org
