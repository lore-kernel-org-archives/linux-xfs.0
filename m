Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825585;
	b=ySNu/Q9r8Cap9W6vVKHXudW0qiU7uLtqzRvGx1edjOPiHmERRUT7LyYYaRxAUf0dhKUe
	 TpI2yn7dnljrq65hxGv4b6d+STwFFeCzMYJ94bgr57W5k/8/om8tQxBBjPJ/0+n0qpvtW
	 PLM1A8haX1Am+kBEKzorBLqxYf1t+0TNAd3pj+7p33okE8ZUaVoxTd8kwcjyLuxBk7izK
	 8SiWBfNSabSOYODryf2vr1K7mmOqcpCDUrZVKJjFRKaQDMGuJ4V8i22uHD1vuUP3NoE6A
	 +GN9BfGG+NLnuHeyJAbad7njGmhAHmiQ4Bx1ANXoXsctvZkx0HWRvRWgyF80GJlFicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/IHRmMQYrHuEGKzo7ciGN0gU4OsSapiORRR49F2FNZ4=;
	b=y5U49dTCIMLOIWlHfHfaVRQifyzzmbo0eCW6uONSNmOKxQLpRyT54jktImpyBo9Vt4Kw
	 JBCkNmSpF6YLIV3WfLT2Q2NzfzmxOuH9FRASpykHp/ABDuv727/CfunKhjMkBi23iAQaq
	 bKLQz5Ai9wLEAydV9JLcTu81dlsWDFDn6xQfZ+EiH0rvG8qEYOnvcy1GghfYBIJis3yFG
	 igz0qgG+qxC9DqCpZqpLyw94yx6Hdo220mLCDetyu5o0ou4n0FioWcSM/4BHtGT2C6MUE
	 eIc3d1f77dUaxHrqMQdC26tB/GItF5Mt79AVbnLLcILYVyN8zLwsCpoudLFYgFseRYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b7/9YK60";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B683606A32F
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7/9YK60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A1F1F00936;
	Wed,  9 Dec 2026 14:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825585;
	bh=/IHRmMQYrHuEGKzo7ciGN0gU4OsSapiORRR49F2FNZ4=;
	h=From:To:Cc:Subject:Date;
	b=b7/9YK60Y5UNKOJ8MiLcI/QlmayORuy4lENhTOWUuMiEjuGPxfZ7k94EWqAXWhg4o
	 a4AOtKDLkRZJ2lKUCo9C31+KRr7wRr9faaGNZGzE/7cpM0kommcRIsOfsvGoq3PZ/i
	 OpvnECpy2ElbYpW8REIL3XGZ9lUQ4CifxR9McMQ3eVgmtHqMP7/ogS7FWZtBFN85ZQ
	 BZJFBk4gAltYrKZTzd/+u5rMlfi/oP3NuB5Rq0m33Gija+81rShcIErpZA2Ch2m1VZ
	 Ic93qSTbtEwkGAjvE9iiIgPBj5FWJR9nCGZA9870U0VCOziLXqSi4oM9jUeG0H1f4E
	 PLGwU31XY+aXQ==
From: cem@kernel.org
To: cem@kernel.org
Cc: hch@lst.de,
	linux-xfs@vger.kernel.org
Subject: [PATCH 0/3] xfs: a few tracepoint updates
Date: Wed,  9 Dec 2026 15:08:57 +0100
Message-ID: <20261209141256.327679-1-cem@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Carlos Maiolino <cem@kernel.org>

Hi,

this is a small collection of tracepoint updates I have queued up and
Christoph suggested might be useful to send earlier.

The last patch I included here mostly because this is also in my
tracepoint change queue, it has no immediate use right now, so I do
understand if this is not material for inclusion right now.

Carlos Maiolino (3):
  xfs: add a tracepoint to track records in a zoned GC victim
  xfs: define a new xfs_zone_gc_chunk_class
  xfs: constify xfs_refcount_extent_class record argument

 fs/xfs/xfs_trace.h   | 46 ++++++++++++++++++++++++++++++++++++++++++--
 fs/xfs/xfs_zone_gc.c |  9 +++++++++
 2 files changed, 53 insertions(+), 2 deletions(-)

-- 
2.56.1

