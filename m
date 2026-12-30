Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634189;
	b=1hrBsLzLWlQcmO5aluog7BOR0lls8a6YSZcYR8xq6diFOT6Hezz2foXAbUW3iZ7N8YVz
	 fUL+JLFRMiwCCtkhwVicURdTcAnzaPF0WKWf6CiwxvBuAO7c9baXr79qJiwMAA20uxIUO
	 P9y2CwBAcXHLwF9i2UnnmP85SFHJhvkXLXKa5qES8HAt14lqPnMBuHmDscjZApIaNIU4U
	 WKFKffo2b+HcV6XzLlzAxULaXjmqAqh6pTnvzEDycZ/+QU0HzgbUGciQWYaDC6J9exC1A
	 TCq/3+ppeH5YZfrZLUdJdgSxVQWMI4PqycvhkY8sAyNxCF91rUDCoVQi2CEOY/SletQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634189;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EahCU1Jjj8euNeCVFG1feQraEsASMrOmYPM+dIrzT3g=;
	b=nQthsvtfNiluw4r2RoPDHSF+xczY8RNsjr5iPv3vcKiuVItkMNqjV8TF8Qqsm84YePY0
	 kBIfXSlPIryBz+VIZa4hEtZJ7TF8Qr14y2bFhkaohMKTGo4hktXvgl58IapnxI9h/GBSf
	 YU8zxvcRPcMXCTs8KoDcsAY8OjT0RT4ovuVPisaULr6F+XkqEOJOUedpdHt+zpCmzvCsC
	 iTU2v6ZN5y173dMPX2M6KsLxfKefJ1ID8Qgk51P4ZjuXVXZEY4lG7l0ZRbR/s2YnsYBrY
	 QEZcsbohgUeHBdZ6rJtggGat2vx5S4khMbVt9AHMisYIhVNE4Tffi3O7ivIAH/h5+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlDiJrnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD17C606A31F
	for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 12:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlDiJrnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787D21F000D9;
	Wed, 30 Dec 2026 12:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798634189;
	bh=EahCU1Jjj8euNeCVFG1feQraEsASMrOmYPM+dIrzT3g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LlDiJrnTLvwWPRFMNEZvo9FdqED2yTuahIfnfQEXeAH/UqBP8+eOlQ2w1KwXpNs0n
	 U6cPgtHUWt6C/iG8731cc115kyNKz+9m5O1oFueeJIT3LTD/56zmVCQFjkSZQcyxa5
	 tC7LpA3PNdxTgcRoJU0w7eIrN+amYpTn3oCv7Az+MIh21jg5irW0jwNCuZe4MM0Z7I
	 kKNbPtKC7if1zeNSzi5Y3uG0UqOBVCH11tW7nOLDlVJw2YsoLXNiLda5unUIalT58/
	 uNetD52TDNpu7MfHOAZeLb7fLJqHVkzrUCt/EWvXa7S6NDaY/yL8XLLZajh4pUqvOj
	 w7s8awKiIKY4Q==
Date: Wed, 30 Dec 2026 13:36:25 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Kunhai Dai <daikunhai@didiglobal.com>
Cc: linux-xfs@vger.kernel.org, Brian Foster <bfoster@redhat.com>,
	Dave Chinner <dchinner@redhat.com>
Subject: Re: [PATCH v2 0/2] xfs: make synchronous blockgc walks killable
Message-ID: <azT6yd8dXfxEtzk7@cronus.toxiclabs.cc>
References: <20261218141248.69851-1-daikunhai@didiglobal.com>
 <20261229021613.78440-1-daikunhai@didiglobal.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229021613.78440-1-daikunhai@didiglobal.com>

On Tue, Dec 29, 2026 at 10:16:05AM +0800, Kunhai Dai wrote:
> Hi all,
> 
> Just a gentle ping on this series.
> 
> In particular, is SHUTDOWN_FORCE_UMOUNT the right flag to use in
> patch 1 if sync or cleanup fails during a forced read-only remount?
> 

Don't expect much during the holidays, people also have some right to
rest for a few days.

> Thanks,
> Kunhai
