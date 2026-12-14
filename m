Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259539;
	b=W4Tp8MF31DwlxqllNu/vVvnFKl5wZloVb9XfVU1CjkelZwIa7PyD1qPHdeCUzCHvp9/K
	 xdMK1UvYT3ARKyk4JukfaIDLfulu1e2EvP7hre85T3iwWjHh1DpJKbhjHLSOPFOskDUga
	 pu2tUmmA42JP1CqI92jjtE2IrCaflX+zHpGZKUMK709ywp2I1OstqUzWLyWMpMfL8r89c
	 g4VEmVACYJZl0XE4TggWU1P9oKt//dQfV/xQQz9uJtAPACpCgENZ0OGvEKgaOsvgUKAgL
	 ToeSCqcVf/7rKfA2un3AgEDdbknXAbKMNpd/Wemkq4gsAX0yOTqRW70RdLs0V29uZww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259539;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=u6IHeW7+DFSOU6HnmBgbnGv4EAgVPTmC54IaQol3cqo=;
	b=erBDOJAtdxObtht+vQbCqYFWOo7aW/O8vp85nda8cutYeCkNLfa4DdgBIgewXS9UBMQH
	 S6qb+xacNNs5UWRUIx0M/vV4kXfjJ7DS3QjssAXXeK66Tuh3xZ1Gd0aLGv1S+mZ/QV0Zs
	 7ejv0iw4RtK7I3KVLzAywyhzHcROuSrV3hyOCYg2fwrmKu0KUflk/jPf5zEYuw4EsRKcR
	 KQtA79sU+I4aFS6aSg15WN9/sRpoJ3hWNh6pH5qmyyD7k6lXW43vQb4eTbEd9HXcjH1Vu
	 JmeOBzZP8okslWtPFIrr64FDFk/xTiezsFzekQMeUxMXeK/dtOks62pAOkBSPluPSOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlEY+q+E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA55606AA2D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jlEY+q+E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EABE21F01577;
	Mon, 14 Dec 2026 14:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259539;
	bh=u6IHeW7+DFSOU6HnmBgbnGv4EAgVPTmC54IaQol3cqo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jlEY+q+E6oIbePCKUepFxmjq7BWSB0h6hZrGNRT3AhWs0qqaMPGyM0vWeC1lAkdKn
	 8+/kauW4ycYrnN0KYGugj2IMPLCRjQ9xqGf/uE9LlzAj4MGlo9AadJmNVKEQV4WcXB
	 Cptq2gX29s9ot3R2SiEMIl2IKPx8oJCXrPDK2yjeNKEsfoYEtCysCQUJIvb5ChKTWl
	 YYdarnC2bBnv7RtrTYBqlccbiCC0aU8v9bc+hRB9dDf96UaH1/aQuFF+bbl3TBAp/T
	 hr2ANKjYbVJ+/zvSW2wjejKqNdfnr3dPyUseuzyZv65WEHTC+PGE9TGbOm8Yy3yuKc
	 KKtrzCHjKK0ew==
From: Carlos Maiolino <cem@kernel.org>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Dave Chinner <dchinner@redhat.com>, Dave Chinner <dgc@kernel.org>, 
 Eric Sandeen <sandeen@redhat.com>, Eric Sandeen <sandeen@sandeen.net>, 
 "Darrick J . Wong" <djwong@kernel.org>, 
 Chandan Babu R <chandanbabu@kernel.org>, linux-xfs@vger.kernel.org
In-Reply-To: <179653694340.214440.11811679133529038009@skku.edu>
References: <179653694340.214440.11811679133529038009@skku.edu>
Subject: Re: [PATCH v3] xfs: reject totally zeroed logs as corrupt
Message-Id: <179725953660.531644.14435625271904329973.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:36 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Sun, 06 Dec 2026 17:02:19 +0900, Kyuwon Cho wrote:
> xlog_find_head() accepts a totally zeroed log and xlog_find_tail()
> returns without a valid record header to pass to xlog_set_state(). This
> leaves the in-core log state incomplete. Since grant heads started
> tracking byte counts, the stale AIL head can make returned log space
> underflow and cause later reservations to hang.
> 
> Linux mkfs.xfs writes an unmount record containing the filesystem UUID
> to every new log. A totally zeroed log is an ancient IRIX format, and
> there is no valid record header from which to reconstruct the current
> log state. Alert the user that the log is corrupt, recommend xfs_repair,
> and reject it with -EFSCORRUPTED.
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: reject totally zeroed logs as corrupt
      commit: ba19233e0a15a4dec4a7b54f36673fb274d3da96

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

