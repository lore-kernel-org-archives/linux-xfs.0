Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259546;
	b=ot8fZnjOMdi4d2o8CduG5/wC4Q65kTydDFvbB5YgqaGWDo7pMdAtpJJ/M5+7XIj+qtKe
	 kjo4Uc2fXGLn8NYPFdqaM5Zs+HzHUxTUKnurBH52HdONGHiCQAxNt5rx9L9ubmZWTYlHk
	 j8wLTqinswMQgIafit8ogtcphBXn8HIBUig+3e9xHXg/u2SS8VNv7qJ4yHTl+lR4ILR3H
	 gNiyFqoIQnhhpxVGImAQS07Ql1XGeTlbiUuqN+cU/wnD9hn6Z5+9hda0QWC1eLPhjyFeh
	 5OD6u2Vr2s/r7d1jdcYnhsn6utcZgbljWk32LgDHDf/96MllbGmR3u+GUIgIoaZcZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259546;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=4RxhYdJ4u2g/NiWzxe2J1nz2sjgFrXgIhOLAEGSC0cU=;
	b=zEDY+OfIweZfpgpg5K6sMXVIMZeme44hMZhCHcCunZ+oxRrwAXZDZgDEWQK9EkqJ9D6a
	 WKUGq5z7AVM6CzwGGNZUln+SLrnLRV1KuJc7LKCh0NsqLXlMRdVoTcw1Lfbvhj09jkvbM
	 ZbxrJXfa6ND3U9k4we0x1S+oXb1ug6P+gKkn4Ee4B6r7abBgd31GCZZgNWrY7zt1FbGOm
	 WhCdHVYarh27hqWv9d0Og/M6hqzRVSPnVP0VSXb4H9duJIbsxzYLvWiHB/9zdfxZv4zke
	 Sle+1+u+mtDTkCQb4CR2oY8ePWz/TXlIdNDDjCPmtYwh/hASZDIKPZPtW1DIIbBuTyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwGa3xn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD1E60A5BC3
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwGa3xn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 384591F01565;
	Mon, 14 Dec 2026 14:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259545;
	bh=4RxhYdJ4u2g/NiWzxe2J1nz2sjgFrXgIhOLAEGSC0cU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=HwGa3xn8EevJ8J9ymt3bqiYo3wqn3ZEeVxfiUHspN7HpVrT8gzgi8PzsyMQxN9/Ro
	 1CjRgAKFSyNedcpKZQzKDflGYSJrjchOTZ3YpiAKl5fSDksb5ervhKyKHVzxHbbZcD
	 e/ZxIkF/Uo1xhrbk3gXaXCybog13ZEh28YdTnDXlTfhd60LwaZg/Q4qmDv4WzF/nXn
	 L/0DHjTj+kPjDSyFhsHxHNs3Ec8Clb2xyZfjnHc6909f6wULF9lEHoE4kiLzUafRA9
	 5QPMQ868d1ZsUVJxfYn9XCsuse9c0tDtUjueK7Glz7PMOgQAze5O3GpymI4dYArWnl
	 X2mlzcoDSSyTw==
From: Carlos Maiolino <cem@kernel.org>
To: cem@kernel.org
Cc: hch@lst.de, hans.holmberg@wdc.com, dlemoal@kernel.org, 
 linux-xfs@vger.kernel.org
In-Reply-To: <20261211132703.430929-1-cem@kernel.org>
References: <20261211132703.430929-1-cem@kernel.org>
Subject: Re: [PATCH v3 0/3] xfs: a few tracepoint updates
Message-Id: <179725954383.531644.4915576973481751233.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:43 +0100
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

On Fri, 11 Dec 2026 14:25:10 +0100, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> Hi,
> 
> This is a new version of this series, changes are only applied to the
> patch implementing the xfs_zone_gc_chunk_class. The other two patches
> are exactly the same.
> 
> [...]

Applied to for-next, thanks!

[1/3] xfs: add a tracepoint to track records in a zoned GC victim
      commit: 37f0d291dce5837bce6ea903ffb0e2b0ececf114
[2/3] xfs: constify xfs_refcount_extent_class record argument
      commit: 6ae31f64989db7e970dc3888bc4b71a529e296d5
[3/3] xfs: define a new xfs_zone_gc_chunk_class
      commit: 0c166619219b7b28b169b18f7bcad96d9f9f4d64

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

