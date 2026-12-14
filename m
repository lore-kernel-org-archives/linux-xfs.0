Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259556;
	b=Bu4hLFud6r6r07sK2rCmLSfpwuAPDdQNDHO3ROpgxxshcPwOdlXRnI6cgF2Hma/pkp86
	 7O5Y2wNcPjZuW04oN0mAcvHUiyhNzw2l8JXDFhfv05q9ISOt3kEq7FJUfZRLrHqnSSR9/
	 buwq8rDjQFupqZB4r3hMvxI9Tfb3t4KWHzCmF9Qy2SwTrgoAHCVRHvUHa7+Tj9N8/VR7O
	 jTL097NjDb34MWxqSfMEtPVNFlVekv/VpYnb3dlduWzpEZa3F/b7mvW7uLYpmIgLApkVH
	 OZl3k+bEX4jt3jkcBQ0RhQkWe7/dGo12567bjVu+nLLxN6s4Re1SdfuM5ZMUJe33vjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259556;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=uspa/m/b9BfXsIksJz06jZTaFhKRuEr6eIoeBItIdIs=;
	b=RjkrbEsiUDQuZdfL8IE1619pLpu/cFr7yZeb9+aOHZe7Rf6GzbgRDSia2MseQv4mtlHV
	 2ClpD6KRWi5dRx4Z352ECtM83jtA117JPVLRKa0hEAmFPYM6i8QS6kYlKDk3HDiuWclKd
	 fcuv33uRWD/FycCzfkNSU34+E2O01qgV9a++SVPuIMgU0ZCbTed0gFVw4cA/gSrb0LGzC
	 mF3xwSGU5Y3hiQG8Ry+5MUfVRDOCGMLvHm+q2vWrTOVY2BFVst2sx5qeYYo1lo8ihm3D7
	 ZSxjHhI7VQElWxGE9lrKUab/JH37x8QzcQ9tzXiP9YeeNBPGflYExjzvlMTVq78XfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOk2GbjP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8837F60A6F63;
	Mon, 14 Dec 2026 14:45:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOk2GbjP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88D471F01569;
	Mon, 14 Dec 2026 14:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259556;
	bh=uspa/m/b9BfXsIksJz06jZTaFhKRuEr6eIoeBItIdIs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AOk2GbjP4zAZEef4hjqd+M6hBdHzK0dC6KncI8QuZCyLI/R8184I12oTvUJ0Gu/NH
	 pLk12dA3mcArkQP/KaX1EQux/CrStMaSNtmVMwtbUYYLu0zPB5m2XVxU4etfVKfug1
	 Ze8BHUYjNDbBYb5cK7k2u7JzOqsL4+BJkQS8SCSJXCvKUIDIfq3kocrm+6Kdj0Y/WL
	 YDUHEeFqZwXTKXrmxxyMXQ39n5SfVqqam8fmdyrjExqR+wnH/FUpk0a8GeP51TXRvC
	 MvuOFmNTz57jKKlpkQaBtcN9r2vrzvM+Trg7ZmtLJArE289BzsE6w0XFB1osVTm5Rz
	 FD+enbst2kI0g==
From: Carlos Maiolino <cem@kernel.org>
To: linux-xfs@vger.kernel.org, Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-kernel@vger.kernel.org, hch@infradead.org, djwong@kernel.org, 
 hemanth.selam@gmail.com, shinsj4653@gmail.com, 
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com, 
 stable@vger.kernel.org
In-Reply-To: <179725308284.18692.16181336781417994929@gmail.com>
References: <179725308284.18692.16181336781417994929@gmail.com>
Subject: Re: [PATCH v4 RESEND] xfs: fix slab-use-after-free in
 xrep_newbt_free()
Message-Id: <179725955300.531644.15558839368611924165.b4-ty@kernel.org>
Date: Mon, 14 Dec 2026 15:45:53 +0100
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

On Mon, 14 Dec 2026 20:58:02 +0800, Zheng Shuhao wrote:
> A failed deferred operation can shut down the filesystem and free
> deferred items referenced by autoreaps. During repair unwind,
> xrep_newbt_free() can then call xfs_alloc_commit_autoreap() on a stale
> pointer from the junkit cleanup path, causing a slab-use-after-free.
> 
> Transaction teardown cancels any remaining deferred items, so remove the
> autoreap commit from the junkit cleanup path.
> 
> [...]

Applied to for-next, thanks!

[1/1] xfs: fix slab-use-after-free in xrep_newbt_free()
      commit: ec03b3c568859f6418ccdfc19aea5cd3b9e779e7

Best regards,
-- 
Carlos Maiolino <cem@kernel.org>

