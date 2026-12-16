Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448734;
	b=oB7fdu7W1py/RdLNVvdFPy12ghfb+8HFpqt7aHPmXPCPVeu4Oyr4BiwWpHHS5k5nZ28T
	 rOvMyMckLR7tGdWLMhUtsiXLVWZRRudnS6akHpi0Gb9rTD/L8IbcBK78+xkQEkzH7WBW8
	 ZCqOsH4sJ07picSk7SBKL1NloL/hlIYQIOun2+fI7YFIpajJ0vfP6qFH2RZVrBwj6o1Tg
	 y7U/bVUGEoBzmvDfK0evJ3kas81sk9R0yF7mprc3TS/4z8hcixYBGXfEkIvzEvJY5PvwR
	 dV/USkL/M2nd8cWoDVC8EV+C09pXqWK8zqhlmK8eOdxlpBAMTOquYSJvwws2+HeEnyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448734;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZxRmNJ/JYZN8Q61LT3+95uJaBjnlvhoy0dbWOu8cXhE=;
	b=H+upPG0Bc5s4mBvue+SArUBvxsPKj/mFd0Q4xD6/nyvlQpeKlMu/+bZ9cW4N94zGpo6e
	 WWbP5y435pu+gdMv47/2Fl87De4w5t9a0zCGgbka1zt7VtWzMciErSN7QtBiSoDC1JgWa
	 2aR+r185vsmohEynq/c1P7shJkuoMYoPp7Dd3UODrDDbmzQ0tbjZNNlFkdfwpnho/11YY
	 wWde4+hmv85nuj7eKWN384030FBgVmWqdXONfImUqCuytC2Kui2W4v1sdhJDtsFz0DxyV
	 VenqezBf9L3HyXxRUtOH4UES+aKX48jsPDqc7EH5pn0qLWWxi+q5QEAKf8QtdXYjCEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVSzrQJZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820BE606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 19:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVSzrQJZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17BD61F00936;
	Wed, 16 Dec 2026 19:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448734;
	bh=ZxRmNJ/JYZN8Q61LT3+95uJaBjnlvhoy0dbWOu8cXhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JVSzrQJZlJjGjSFPw2YZlz9hhrhjJGgBuG6kDnDhQ5m0sMSUrMUcl0moyefGN43tV
	 CrllSfDesPxNYaobzcO+lHC7O+wx5Io2MfAEIXszdsda33KWkh5+XDUQO368agAWOx
	 TfZyasPdYTkt+ap/RXhTVm+AZdC0eHOssoV0v5d4D+vaC25S1NM25AVtb6+DoWW1UC
	 hnlKvnPqhSzIkFgFhrQ1rEmu9+eiE/pb3JLi7XhRuZmPCOrOaNLyHQh6KuNO/Rd+N2
	 DxMe69VNqJhqmeygVvFewMQ5m4dWZm5f1a/Ozjf0ieHLb+my9wj76dqvoKwdNGSd6c
	 JDNC/xlHcEeKA==
Message-ID: <sashiko-outbox-273731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261216185153.1391-1-mason@kernel.org>
References: <20261216185153.1391-1-mason@kernel.org>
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
Date: Wed, 16 Dec 2026 19:18:53 +0000

> XFS writes data to the wrong offset or spins a CPU if a task is killed
> while its direct write waits for the mmap_lock.
>=20
> __get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
> its initial wait for the lock. XFS retries a blocking write on -EAGAIN, a=
nd
> if part of the buffer was already written, the retry may land the rest in=
 the
> wrong place (the original file offset).
>=20
> The fix used here is to pass on the lock's own error. Today that's
> always -EINTR, which GUP already returns elsewhere for a fatal signal.
>=20
> Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
> reports this -EINTR to fanotify, as it already does with GUP's others.
>=20
> Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_l=
ock()")
> Suggested-by: John Hubbard <jhubbard@nvidia.com>
> Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nv=
idia.com/
> Signed-off-by: Chris Mason <mason@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216185153.1391=
-1-mason@kernel.org?part=3D1
