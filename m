Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125109;
	b=ebr8EsCfudC9BB64xQR0S5H8O5AEAyKndXP757QU0PINUJkOXLZeHW7LF5PtpBe1jEil
	 rJpIh+JcnvBaDQ/zE7IjWodaeXTAz/0CCPrAKl/W0iSs8+yrn2YMAbAbdVgas3SYAhntK
	 rnAp7iG067StkIKzZPNqXFRzxMx6dyn1xWpYzyLOzB6tZrFdDrPbq2WTRhc8SrLtVXJsQ
	 hNN1EFtaOgoORvq1PKYCYIpV7et1hp284nlqq/OHdHVDdBHyFWjH7FCMkHmP30TJNV3p6
	 JDCgeG1NUxbUmreMCWvOhQKvS4f3US1K1mHedLcy0vfVViGU5IhkAs9Ety0olkFZ1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125109;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=U+lV2SC37q3EeWTLWwCWXwd/5Cq4P97mPqfcRBhxfNY=;
	b=igWbYjLmh4mAVNm3j+D/Vqtq4Fs1nUKTVGhR/diI4vZySKFz2sIYg0xHLapyrfjv2ey0
	 sWsmJh0vKtHukGZMnwCtVCQ1dAstppouru9TEw/Kf9kEw82BkXmBRw5DBdjO1jZRfBwKn
	 lh9VwOrGg7fa4ibW9JtDIgiwTLQF61XI2+Xz7AyAnK9njNfihdRa0iza04aW4YeeYC/vf
	 OP1U0TjM4qJWiUOJP1GxLQtVKwJnVgu4UI5EAK2Jcm9SvTBWOSU9Ywn6X4IdOv8CvFMYo
	 FhKox90oqimxCMVKOj5Z2jIUq2ynRbFED878AcDCvMGI3KhfT2ZJZiQV2m+KB4Iv/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9V80vWW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C43606A32E;
	Tue,  1 Dec 2026 11:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9V80vWW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620CD1F00899;
	Tue,  1 Dec 2026 11:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796125109;
	bh=U+lV2SC37q3EeWTLWwCWXwd/5Cq4P97mPqfcRBhxfNY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=g9V80vWWjfygZcPGPv9lI5ETbijHZbrXbD+wTQbuvir0rnrZF6z/rcCPaDIDNyH4q
	 5ddrtK23h3J4urTWDfa2zMiLameuW6/RT8KBCR828XCWaeAlmKIKQ5mn8ec57wsG1S
	 gtDefCZmLnm9H0pXfHO4MEjr8+0akM0IHK3Fq5bS+3YLlkCY3piSdaWzG0toEhRVjO
	 etYsgZPKeW1+ZqlaXayp8x4dA3XxkhkSmEIlHWtlfbbzTUAtYDhcTg17XT/m4Jvevq
	 vf/suFJomWBBzeleBxMwnyZ3Kh/pTVKWQ4AsICXtoe+pofhXHzuL5+tQxWbJiGHXzr
	 FVM3mY/0Le91Q==
From: Carlos Maiolino <cem@kernel.org>
To: hch@infradead.org, jianyungao89@gmail.com
Cc: linux-xfs@vger.kernel.org, djwong@kernel.org, sandeen@redhat.com, 
 bfoster@redhat.com, ast@kernel.org, ishiyama@hpc.is.uec.ac.jp, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201015907.9782-1-jianyungao89@gmail.com>
References: <20261201015907.9782-1-jianyungao89@gmail.com>
Subject: Re: [PATCH v2] xfs: remove redundant ASSERT in __xfs_bunmapi
Message-Id: <179612510702.60675.15152418967894632620.b4-ty@kernel.org>
Date: Tue, 01 Dec 2026 12:38:27 +0100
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

On Tue, 01 Dec 2026 09:59:07 +0800, jianyungao89@gmail.com wrote:
> The ASSERT right after checking if_format == XFS_DINODE_FMT_BTREE is
> tautological.  Remove it.
> 
> 

Applied to for-next, thanks!

[1/1] xfs: remove redundant ASSERT in __xfs_bunmapi
      commit: 9abc9fcdaa81e20677c15210f128870fdc574d78

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

