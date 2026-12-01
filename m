Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125103;
	b=VguNAUBv3mhOswmq/cMPTqY+E7srgqPkoGMPkTgheyVW7OWeD+4UZZNLSb51QqebiMx2
	 eQSo7iH+uOjeqovsxG9NFypR3xQTUHQZ2XYcHYpag6kWevnAeWvApXIdMuspZnHnu2Y/d
	 W7AOuWolZebVeQsBzMdKbeuwIV9HNikwA24xrXRdv8IYE59CgRXTaUkLlHu4aiah6buor
	 +hlbiw+hJeyNFcuYWvs3VjHyOmiF9XgQllNLfCLQgovCRwnwMyLqqgLc0ytkaAdQ+/a+O
	 /0X1gJSH1vQ4J82Cot5ROwvjGQ+RDEiTd2NOIQEGCZ8b7vGsClSMgisbMbDsedaCssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125103;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=e25CyER5y1n8VV67Q8QpmrpvZRH06e9Mcj5aLJ4Mr+Q=;
	b=fOA4IePq5m9WHhTXyIhd6DEWojcbN8oIneazP0zGLuHWXlMQCgaJ3UEz5wgiDlJ0rNBl
	 H+12oi8Zmv/M9rNIRgMZbQy/2TtEtPxiON8E6kAYfOXrsEXx9y0xbcIgGdmNMUtINHJOU
	 Prm6NWjhuPEBTeTZHxjMggUuqRBYiNOVcestZmTbXVWhkmV1Qx4OXT8lOtzk8YPDrZUw3
	 IUye2wl50ZCI9wUF+OtSQ6Jw1atv4SqlUHzzixXhxkrxGEzntdeUpkhirgq8/zaq4Cl2S
	 rBboxZ6J7sL3DeKl1e0LYDnYYqB4JClm268oV6KCJHcfgRFotFk+kM9rxr3OmnK4XJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPq8VzTz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6763606A31A;
	Tue,  1 Dec 2026 11:38:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPq8VzTz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8031F008A0;
	Tue,  1 Dec 2026 11:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125103;
	bh=e25CyER5y1n8VV67Q8QpmrpvZRH06e9Mcj5aLJ4Mr+Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=mPq8VzTzqAqgH3uy/SuOo74xlI/ow6Huc+H7Ss55ButAdB9JkshSdeSMWUkSN+oZq
	 3ig8WPWXc4TbO4b2+N3Zrh4Wn1G6A4WAz0L/oBh2QUJeDOB60/FlGVOK2ZAwS5dFwP
	 Ue/SteRDP47tUWD33TZxJ7DvXxjcy8j8btGefSXoeJy/NcOb92PPwdspyyA/hDvZJt
	 LI0bQVaJV8ZO3YrqIn7l8qUIsizcow7NfyGmlqkpnUUU/XVbnnCCUdvCCrYyQoKQ60
	 pt/p55ARVq5aEIgIBfrf85SuZlDVIxDjA052oNQL11GrQD7vztIQ2tvFTkHquFMe3V
	 cl4ME/grExzPA==
From: Carlos Maiolino <cem@kernel.org>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org, hch@lst.de, sandeen@sandeen.net, 
 dgc@kernel.org, aalbersh@kernel.org, bfoster@redhat.com, 
 stable@vger.kernel.org
In-Reply-To: <20261125174607.135959-1-cem@kernel.org>
References: <20261125174607.135959-1-cem@kernel.org>
Subject: Re: [PATCH v3 0/2] xfs: force all shared extent swap to use rmap
 shared path
Message-Id: <179612510069.60675.14260870814432742090.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 12:38:20 +0100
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

On Wed, 25 Nov 2026 18:45:58 +0100, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> Sorry, yet another new version because I forgot to remove redundand
> code... Hopefully I didn't forget anything this time...
> 
> This is a new version of this series which takes a different approach by
> forcing a log transaction if we need to set reflink flags to inodes.
> This should close any possible gap left by setting the flags in-memory
> only. Will see what Sashiko finds next...
> 
> [...]

Applied to for-next, thanks!

[1/2] xfs: move _right_neighbor_result trace before erroring out
      commit: 90c5a96aa301b1877f8f25b4d1d7244264569fe7
[2/2] xfs: force all shared extent swap to use rmap shared path
      commit: c4f79502c168f1694109ab91afa5e57a678787e1

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

