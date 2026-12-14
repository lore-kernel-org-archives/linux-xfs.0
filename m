Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259438;
	b=bFJ7am+EnP6p2qjW79j0PsR8eUBugUTx6OUGYOG7f/s6Fy46+ty3qJg6XdQnrLKeZuv7
	 xXCRdNcSSqHuLfZLknQGKH9NYdRUDOQDylJIFy1mcNz3e06qZzgC+VrVKhG6fJD0gvwab
	 xHUVA6ke9WTK67EYqgI1Bon8g+JuAoScjV0XARkwS5RL+TDHskuQ2ftrusI0PGbOiWhDM
	 IvH1NhILcHGmiS1wIeA0KwMTYNV+urNGV/HqW1eJoVCG9ETXzlcXKd/ExVxyC5Cx3O+vf
	 Wvvni0+zb5BnMnvbD4kVocJjMBD8d5+szPFiXDrWoaoi3BzME7C9VsY8F9EBVjyAxJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259438;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w++4a+89Y4SZSnHjkTzF7y+dT9xnwPmJu9rvEa3KMk0=;
	b=WQg4pQquBUt4oKil70mSRihDYE6X6d6aI6sIcGLHim7vFogzu+6SCIrcTCandtcI1gL3
	 OAqp4ADLBZQSW/HKPkdEhEF6/0gvM6eAg1CJAEo3uL8rb0IRCjJ+dN2SHxa4XglRLiBQA
	 6E8YhEuZYDmLsavADsBToZwgFITaipxFyiIbLeZXPaLQNmlLaBRkQlQtMbeHF8Fe7w4U8
	 FF9bwanGzZWG+vNy7R1AlwJgAmnx7UitR87IjrHHULJloKc4qHVWA26r0DT62Krw87LX/
	 rRuO9kp16TjK3bWSUCN0nwwVBj/oeFlSqhMdS81h5kLPvZ2EtM6XVMcpaQ9Lk4iuZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cf7w+4i+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3648C606A32E
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cf7w+4i+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0BFE1F01564;
	Mon, 14 Dec 2026 14:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259438;
	bh=w++4a+89Y4SZSnHjkTzF7y+dT9xnwPmJu9rvEa3KMk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cf7w+4i+WfZq3RuFCr5RPGUx6yNIoklOeNVF/VaN41XRnMTQaQezLLX/9o0O/yfR+
	 nePUi3APE9QCgLEer0W1FoZFifnA3ougm6JvyQAUzsQFfvkKGW0TU+7Elon5wPe+0e
	 su6+7IyIChfm/F+S06xqqXTIGLFhYLGFjkEhP2ZH9ZRChR9jG86CIZ9y+Yld1kne+G
	 E9xlIuBSkC2w5hJtvzLGIwFh+VPkWOcJkwf/I7ufqe3kJNA6HeW8Wq34UISyNlTiSF
	 iamq4FYaktPPtiV5HggQ9+HRWCZuhrvml5uPLdTSbJLYxNsHMD8UD/7R5yUnzOo3sQ
	 rUUr5utUFjDTw==
Message-ID: <sashiko-outbox-268739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] blk-mq: only pass BLK_STS_AGAIN to REQ_NOWAIT bios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>
Cc: linux-xfs@vger.kernel.org
In-Reply-To: <20261214091556.2677-1-mason@kernel.org>
References: <20261214091556.2677-1-mason@kernel.org>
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
Date: Mon, 14 Dec 2026 14:43:57 +0000

> If a ublk or loop device fails a blocking direct write with -EAGAIN,
> XFS corrupts file data or loses the error.
>=20
> ublk and loop turn an -EAGAIN from their server or backing file into
> BLK_STS_AGAIN. That status is only valid with REQ_NOWAIT, but
> blk_update_request() also passes it to bios without the flag.
>=20
> XFS itself uses -EAGAIN to retry a direct write, so it restarts this one
> at the same offset, with whatever is left in the iov_iter. If the write
> needs two bios, A and B, and A fails:
>=20
>     before B is built:  B's data is written at A's offset
>     after B is built:   nothing is left, and write() returns 0
>=20
> The fix used here is to turn a request's BLK_STS_AGAIN into an I/O error
> for each bio without REQ_NOWAIT.
>=20
> Callers that retried after a driver's -EAGAIN, such as io_uring, can now
> get -EIO instead.
>=20
> Fixes: 8cd55087dc45 ("loop: Report EOPNOTSUPP properly")
> Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver=
")
> Signed-off-by: Chris Mason <mason@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214091556.2677=
-1-mason@kernel.org?part=3D1
