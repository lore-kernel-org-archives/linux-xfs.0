Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125112;
	b=HLktU+S/QSrnirEoJeWMzru2y8Y3fyhu89mNju/WvfkXg0n7cS2Z/v54MHMO9EK3cV0E
	 duDErzo2pMWWxhBBX7GH0CKXJeZU/dSWJyS3SrGhELOx1jG8LNasPjk/7TUIpuZXcxyuK
	 QegVJ9ib/HBpQC3ojAl4sdxHXkoRI/tOKZL5J15TsnhMV5oOpeB5ZcO8SKl6S2bHnM+Fx
	 lPTKhAfsyVf5wFojgXoc0RdCL1FRT6XU01ScouhjHr3T4fY0hfHcmkHE2AcdBb02nBIcC
	 QmqB76gvkmL36bz72V74g+7jSSYksGLrBGl+LCThSqTe/hz3wwWOODHmyq+j5fJGSiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125112;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=GbbbAIM07YczPD4/On8To7YrVLqzOCW59k45sPBaIp0=;
	b=SScEheu68TGeoyqhl85KSvmICWS0GVYkyjWtY2IxY7iu9wmgXEnwYQGL4cvqVFy2f1Vz
	 e/soqYhgPI+YWOMGTQy4aiu2WiEW+fe8fPHijl+6D5/8D2gmPhDD/vi15J1xhB/ElsfYK
	 w7lsrYeg93GmiksiTyF11S3/2/ylep0NX4KHXtzEcP5kfEsKujipYWMHCp8cg3lkYGhDE
	 Xj8hBGh6R0ro7n2Uq7VlfUss67nO/HKc7piqdDnTrk1RVgX9W0SZyyqfRPE++gfgrzRrB
	 oA1JDm3qi9u6/87FoYPKK3Wi+oyjbCOBSOpmYQax2Jv8/seoizzl3oYN8QlZJOIYGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U/1uTj4i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BB7606A327;
	Tue,  1 Dec 2026 11:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U/1uTj4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419EA1F008A0;
	Tue,  1 Dec 2026 11:38:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125112;
	bh=GbbbAIM07YczPD4/On8To7YrVLqzOCW59k45sPBaIp0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=U/1uTj4ii/8Dw4EqO17+1N37w8JNWz7E3EyFuJUTM6SBbyz5fVixBusng18dyQI6r
	 sH0XX/1LZvn3nJRUUB5TVMVqj1NZEU/N75Qlmk0Pm1mq6Bzce5lgifnAPU31688xBh
	 giTjb96Wc/GhOWs/nIbV/CQD7MnE0GJTeS6nUJSUNXYQKkUlsixJblgixLU9Eytado
	 5J004NMRsqNgmrNni5KFEOV2qBNESll++HIXSPj8J2L4kwKgBc068kg5cRrLvR1YpO
	 TYHFDNUd9UDzc3Dq0BNeEHdYwZzie3GTp7Qaoa4iSecyqcPJb7cuhxuN/AeGe01heZ
	 qSW0X9c1AWnYw==
From: Carlos Maiolino <cem@kernel.org>
To: linux-kernel@vger.kernel.org, jianyungao89@gmail.com
Cc: Alexei Starovoitov <ast@kernel.org>, Kyuwon Cho <kyuwoncho18@gmail.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, 
 Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>, linux-xfs@vger.kernel.org
In-Reply-To: <20261201085747.1855-1-jianyungao89@gmail.com>
References: <20261201085747.1855-1-jianyungao89@gmail.com>
Subject: Re: [PATCH] xfs: fix typo and wrong terminator in
 xfs_attr_remote.c
Message-Id: <179612510986.60675.2545022575393437153.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 12:38:29 +0100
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

On Tue, 01 Dec 2026 16:57:44 +0800, jianyungao89@gmail.com wrote:
> Fix 'Ox%x' typo in alert format string and comma-terminated
> assignment in xfs_attr_rmtval_set_value().
> 
> 

Applied to for-next, thanks!

[1/1] xfs: fix typo and wrong terminator in xfs_attr_remote.c
      commit: 0a6a1596709dbb422c7d7be82c96021c5128edab

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

