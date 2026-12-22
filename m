Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917735;
	b=J6Dzsvs0rN11qIH+crN1R3Z+luypXVg8VvfrYoImNP67pSi123A/JKipJQJ7kPc9xgxs
	 DeQHwEMUDTUQhyLJwUHiq4keiULurhvSVqG9V3ErUJ3gs6HwEo1JyM0Lr0pBkzwxFFRYj
	 bwhZbFqzuGbABUWnD0HIi+pVHJQeHESSO1ApWSGUOFwB88SM/Qv0EFgpnzbu5bI/NTH2V
	 aaGNSbN8LxmW5GF4jKmojgU30rILCsFfN9C/yRi/KVXf1sqOVgaNrwli3A9WW/usJ2LUa
	 FYxYerdnGUAeMF/BsAWROmYwbVJTG+tGlzPFMWIMLHLHXd6JM3BQjyPuTnYftslK7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hf3+M22MSyDNUY8+4F7zRRmEPUO/KQsAHbo8qQCjxSM=;
	b=Jgq+hCQZBy62ejDH/P+uhgW+GK+Z86vbtdWV3Zbjjl4iQTknVQK4Msr1lN8iDyIx6BRv
	 R9PpLJ2O0lN3kcsP1hI+svqvzso1cgh9Tf0yIAFxdjBg6ykvryTSdPdaU/FCEIVJSVBRZ
	 wC9Cjmj6NR7YJDW0BETaZgvAolmhUj6oBAun1T9fxuGOpOy+NwCNVi7LbfuuqPWtnCv5G
	 owjVTVZS1I1aCBbDegUHs28lHpCAhA/OyC/Azr5EnQ4JT6xS9zup5mOyCNWPuQwLbUMiX
	 MwkA0u5HdDrEJJctQ+PrkyS519gD+VInVGI9rD+/doLpxB4oNVKNlm4DGXwfTy6X71g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYnYk+xu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAD6606A333
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYnYk+xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3636B1F000DA;
	Tue, 22 Dec 2026 05:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797917735;
	bh=hf3+M22MSyDNUY8+4F7zRRmEPUO/KQsAHbo8qQCjxSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYnYk+xurgt6HeAin2OVysAG8b2kHKLF6b3QmT3/4/elCFeNWw9sTgARZVXpztqJ2
	 r1zCvqlCnFbDR6CWjJe34yMs/IYjHNF88cfKM8KQOOIvVxjIHVxtc0OnJ47QxaTe7u
	 T2xsnbh9rrUHl8d376NPe1l+cwqdHt6wPGuGOWhCpp2UaJ7WiawjU24bmgyC2VIspr
	 YCkJio71TqRZCCNyz1iZ/LG02oNF7r4qwgqRZrNRwnTuAG9Yb4nR6I5IfVlPxTRGOR
	 2PMy8Bux4iTAHGVVq2kibezvbGksG/4dR3VR05oD7U1UfLbv6uPS31+HDRQoy8YJgf
	 O8c4aagHKV5zQ==
Message-ID: <sashiko-outbox-283810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] xfs: bound trylock retry loops in online
 scrub/repair
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Zhang" <zyhengzhang@gmail.com>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261222051413.1429075-1-zyhengzhang@gmail.com>
References: <20261222051413.1429075-1-zyhengzhang@gmail.com>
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
Date: Tue, 22 Dec 2026 05:35:34 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("xfs: bound trylock retries in xrep_orphanage_iolock_..."): 3
  potential issues (1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222051413.1429=
075-1-zyhengzhang@gmail.com
