Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367994;
	b=kpcvNbZJuqKctTYUxeJTPadGR646IOgbKXiYdpE5iUlxlRKw1WiS4dPFvDHmUI18RJjn
	 bXW/kNkX6JvT0V9V1tWpxN7LBEPWYvio03P9wlL/8yqdGUSTxgCZFgD6WRUDFtb04B/em
	 V/y01NgUatVGcXZQQxskZalNAxu7Tiscgph2fLM2u75wt24nvsxuOBkrDupd/qklwTl83
	 N0GOmtdg2qbXbdZn7AA4xg50V8QWr/dhPpjvleQ+uZPwF8BGseAPt8bpME6hQdqWDptlI
	 szG2BtPndX5HLG3ocZrMe9+NoO0V9ecytthOCZrRV9w8qzRjPHrZQqP+HnL3mMMbHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367994;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ib/fSCGgeqHcsPXBLHB/gwBAGUaT9AEtwdqfajr8+O8=;
	b=cmjdOCUHWJbAkhb92qJkP9oBvNwps+FLWZOTrvVGFrTdbd1bZSZWCLsdbytZJH79zYwu
	 ZpEJDn8M2aYDbv7c7wTsp90G60DMLHdMbdipfshv7JTA5LEpb6IrmgPfbKpOpn22VF28l
	 VFkrS9YlaCNSvGRk/h+Do0A5lEfNBFYxKWePk0jZem9kezs9cFnAN7XCzmIIZJ6c86YoD
	 io0lmAuPLAWdDTjGaM/lZB9XHG9YjO8y33szSfu6AZsjJyXnNJW9I+rKswrvQTOGUXOMl
	 9PNHyVSWqqwKXY89lmQL+wc8JI9xrnwNCA0qSjbX17G3nqOjZizkXs1/iWAaZtUu3Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZECpvcX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52388606A680
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 20:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZECpvcX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F79B1F00936;
	Tue, 15 Dec 2026 20:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367993;
	bh=ib/fSCGgeqHcsPXBLHB/gwBAGUaT9AEtwdqfajr8+O8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HZECpvcXdo64L9qy03widfPIrBa9m9D0Y2vu097Z4P8UmbjBUdNjPJldaOKzR29Ev
	 sa54cI10UKo2mVnztm/3RuEyS7rbAqa20T9aCygZXHtQ++UpNjiBK+Eo+0KukpgSEy
	 jNal9u2ak/DVSUQ7ZZ6pyDX2djluMy23jDoEEHRbZ9yvgZFVpooAbsJuhgjHvztYqi
	 Bis0aq0QWZUJ9EMvCbsqym/smKLB5R4Pfao+PJSJGA6kYvtmKl2QXT1GAYXF0MGnB1
	 x7Bj0kq04hpyYSoYvg85bh5TvpEj0WmYO1dtHB4uk53PWI+XOsMdiEok3LrFT5Yx1R
	 b5yZR9v0T7Vvw==
Date: Wed, 16 Dec 2026 07:53:04 +1100
From: Dave Chinner <dgc@kernel.org>
To: Yifan Deng <cucdylandeng@gmail.com>
Cc: Carlos Maiolino <cem@kernel.org>, Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dchinner@redhat.com>, linux-xfs@vger.kernel.org,
	Yi Lai <yi1.lai@intel.com>, aisec@cuc.edu.cn
Subject: Re: [BUG] xfs: single-task b_sema self-deadlock in xfs_qm_dqflush()
 -> xfs_log_force() on synchronous log shutdown
Message-ID: <ayGosJK44xCPLMzX@dread>
References: <20261215122947.1588943-1-cucdylandeng@gmail.com>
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
In-Reply-To: <20261215122947.1588943-1-cucdylandeng@gmail.com>

On Tue, Dec 15, 2026 at 08:29:47PM +0800, Yifan Deng wrote:
> Hi Carlos, Christoph, Darrick, Dave, and linux-xfs developers,
> 
> We found a deterministic single-task semaphore self-deadlock in XFS quota
> flushing where xfs_qm_dqflush() calls xfs_log_force(mp, 0) while holding
> bp->b_sema. When xlog_write_iclog() encounters a synchronous pre-submit
> error (such as xlog_flush_data_caches() failing on an rtdev), shutdown
> callbacks run synchronously in the same thread and call xfs_buf_item_unpin()
> -> xfs_buf_lock(bp) (down(&bp->b_sema)), permanently deadlocking the task
> against itself.

Forcing the log to expedite unpinning of items is a function of the
AIL infrastructure, not the individual item push methods.

Hence if a buffer is pinned when we attempt to push it, we should
abort the push and return XFS_ITEM_PINNED so that the AIL knows it
has attempted to push a pinned item that cannot be flushed
immediately.

i.e. The fix is to check xfs_buf_ispinned() immediately after it
being obtained in xfs_qm_dquot_logitem_push() before calling
xfs_qm_dqflush(). We hold the buffer locked at this point, so the
pin status of the buffer cannot change until we drop the buffer
lock. Hence we return XFS_ITEM_PINNED instead of flushing the dquot
to the buffer and then issuing a log force whilst holding a locked
buffer.

-Dave.
-- 
Dave Chinner
dgc@kernel.org
