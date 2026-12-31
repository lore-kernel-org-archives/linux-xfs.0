Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709160;
	b=IKMYECGMd87SrHNjZ76PpyQYaeG3LCPEXnZWopZuZHRKVzcR6U02SzYca3NWsuXIslxu
	 Cjq9fUVnJiV5ejI6L1exd/AZx76slf1B6jKcbRxfD0DtA4Asa85YgP3LXG17yGMhAweGL
	 E2GzntWlg2Pjn2MNKVtl6D1CX8gtEq7l0btxrTdfOo4N9Mk3EbhC5PN6Og37aRu4YNe1G
	 6qa7s/qOyobqtsWs3ZTHz08LEMKdsw/11m/3jQB3YF0uCnbErdPRQeIN67O20EivTu4ax
	 kGBPbhujdspUTjVCvCMZ0LFNrScoplv5fu/okGRUxFFtSYQsSOzG+g8b7pgjqrWzYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=volf9L6RRbkAC5yT9T7Z0tmtrH+uJDSyKTeLn7j/Rxg=;
	b=IRdzp0W4+tF8kHBG0ZmzvhgITlIQM5I6jL+o+anqjyfaf5DFAaMCJwNmTphJpTXdDogo
	 oQOG+gQlm9uH6yjBSNNDZIuXXArjJzFl65o1c18qej6KV7CqXx89WAXrJzzEtPNLPMLby
	 HZlHx6FpnqB9Dkb6iRyiGk1qadEAu0xkORYx5bf6aPY/beYEtdsnzcb9nE5wWnAyC3Mgh
	 3VZW2TisK2wEBTfDYE1tPR0zDCWNGM/jx7qnYL5Y8PQlEZCTRxhYPWPBd59FHyjZwh7Xp
	 DPegw+MG97y7Pp+p9rH+Rue/GcvoQ0/VcSIV6pWygTpTZXD9lh9RewllQjBhZTOPFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0WZyFZm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DA8606A31F
	for <linux-xfs@vger.kernel.org>; Thu, 31 Dec 2026 09:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0WZyFZm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E769C1F000DA;
	Thu, 31 Dec 2026 09:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798709160;
	bh=volf9L6RRbkAC5yT9T7Z0tmtrH+uJDSyKTeLn7j/Rxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n0WZyFZmn9JzeiimZCWmrTcSgZgmHxgO3Q5dWD3FtcrjxUpClcSXn4j/HhDvNDswI
	 TjlBU+mpwDW5DXjI74D3EkPU5Y7VQwLwF8rUe1jUm76/0Y5yqT+EBbugexy5JJlBkJ
	 krK0tQiZ2Vci7gXRj4P5A4iBzW1RQgLjMkbuJg9lRMgBqsNThtHPpAdgaqg3zgUUv5
	 RIJw1xcxV6jWAYviPVUTm9HfS0Vqyl6SL+pthDEDpNIkCV2fLvdgcfUUQwaQPW06K1
	 eWImYjY/iqQx0lIwENr5sEurYiOfDf01Jf8imuqKMmdigY5mCl8eA62UJBSIpIzfSA
	 216KXE5XYiTrg==
Message-ID: <sashiko-outbox-293776@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: bounce direct reads up front if XFS can't verify
 the data
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Sawyer" <james@jamessawyer.co.uk>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261231-xfs-dio-stable-read-v1-1-fea62373059d@jamessawyer.co.uk>
References: <20261231-xfs-dio-stable-read-v1-1-fea62373059d@jamessawyer.co.uk>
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
Date: Thu, 31 Dec 2026 09:25:59 +0000

> From: James Sawyer <james@jamessawyer.co.uk>
>=20
> Lazy read bounce buffering reads straight into the user buffer and
> retries through a bounce buffer if the checksum doesn't match.  That only
> works if XFS verifies the checksum itself.  Other devices that require
> stable pages verify it below the file system, so XFS only sees an I/O
> error and never retries.
>=20
> Software iSCSI with data digests is one of them: it calculates the digest
> over the destination pages after the copy.  If the application modifies
> the buffer in the meantime, the digest doesn't match, and the initiator
> drops the connection and logs in again.  An unprivileged user who can
> read a file on the file system can keep doing that and stall I/O for
> everybody else on the disk.  The csum/read_bounce attribute can't be used
> to work around it, as it is refused for these devices.
> [ ... ]
>=20
> Fixes: a9a7b9e8686d ("xfs: add support for lazy direct read bounce buffer=
ing")
> Cc: stable@vger.kernel.org # v7.4
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-xfs-dio-st=
able-read-v1-1-fea62373059d@jamessawyer.co.uk?part=3D1
