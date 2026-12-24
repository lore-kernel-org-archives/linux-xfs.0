Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075125;
	b=KMkcnxAfs2eV7wczKf0k7sgylVpjjikyNn8nXpiMfiqxSwdZq44JBqc9ilEbaPkvcA0K
	 Fq/OpgjOzwH1Q/4WTOwkj17Q3nhT4t1v/zwonN9mug8NUMPEAMBZNfXugilxW/MNhY0KD
	 +6sxmLn2AyKXUNxEqBI+rVa6k8zSL5n2KTbDkS7Zo/I/h3RAez/H+gGwexeNzJ4l9G86F
	 Ka3Ab6yWbJWE/4aPQaZwnzU7vCIamZAKYXPw24SxRPtYCRXFyrK2oZ4Uetzfn6Lx1P/8O
	 GG9UOcrIotmZB4/We79eBVgf3V9WTEVK2/i9HxrMSsq5svFTxQ69FM2CRURdzekF1vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U5qiaiMzT0RFtv2q4IKxd67pAS6xyM8a5M3CJREm74s=;
	b=OmMDoewGt4j6ULMuaq4sLadNT28jnvy6gWDMwYDJ7gs2rQeCWPFlPtSyVUODcbDbPVID
	 mEM24YIKeonRLpyeqyQrVgLa9n2juYlBeKsBErPnZzUFEZUhxN4eQdTJdYRIT7fhdOoTy
	 P1xOx0txwL7yclb04rodzN6hCTAmO+Sq2OnotlOVs+28Rd1vlLyxRc61auCvHmM32ln9v
	 7rVjEueLRaNHZC+WUmUvvyL5eyqVel6QiOm5AcA39JCBmY1DSB6x7hANYSyTT3JMP6/G9
	 lBvgV9eNpm+9EgNtUE5iuggSviAZnB5+LzExvZFO7d/mJulzg8gJYa9DWYJcw6NnWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyTg8kG5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 759AF606A31F
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OyTg8kG5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F319D1F000D9;
	Thu, 24 Dec 2026 01:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075125;
	bh=U5qiaiMzT0RFtv2q4IKxd67pAS6xyM8a5M3CJREm74s=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OyTg8kG5XLGNMfLqZhlTvM0eEt598Zi2ZJ25iDsD5Z8hvLSFTjvfNH5L/feBvCkKH
	 VTuf3eglBMp6eCVE1rHzc40Ph8vIM0y9MSYfaCH/pJFRpPIk3B8aYuHG3gClD/G0ov
	 0GGvLHpoLkw95YmdrNpOYJDebzFnOWfEAUVP7mhyCmgjHfrPAYschCzkfRvr64mwFV
	 spTnfAInvWOy/5I6mBpI4uaPx0jdySpFeE9YzUdONJx9epW+n17XhT4pJicgr5qn53
	 dlSpuh2SHf9HrjjExxqSGaB7ZlShCXQFD7b59Lksre6xKcENgpWlSPHG0yqUQnxKr3
	 B2hgPxDhrR4Pw==
Message-ID: <sashiko-outbox-286692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] xfs: fix incorrect tail lsn tracking when AIL is
 empty
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-log-tail-v1-1-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
 <20261224-xfs-log-tail-v1-1-4d020fec59b8@samsung.com>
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
Date: Thu, 24 Dec 2026 01:18:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] xfs: malformed Fixes trailer with trailing comment in commit
  message
- [Low] xfs: unconditional xfs_ail_update_finish() in
  xlog_cil_ail_insert()
--

commit 01ec8623c4dcd37d52f41efb734ab9134360c82c
Author: Long Li <leo.lilong@huawei.com>

> xfs: fix incorrect tail lsn tracking when AIL is empty
>
> When the AIL is empty, we track ail_head_lsn as the tail LSN, where
> ail_head_lsn records the commit LSN of Checkpoint N, the last checkpoint
> inserted into the AIL. There are two possible scenarios when the AIL is
> empty:
>
> 1. Items from Checkpoint N were previously inserted into the AIL, have
>    been written back, and subsequently removed from the AIL.
> 2. Items from Checkpoint N have not yet been inserted into the AIL, but
>    the preparation for insertion is complete, and ail_head_lsn has already
>    been updated to Checkpoint N's commit LSN.
>
> For scenario 1, the items in Checkpoint N have already been written to the
> metadata area. Even in the event of a crash, Checkpoint N does not require
> recovery, so forwarding the tail LSN to Checkpoint N's commit LSN is
> reasonable.
>
> For scenario 2, the items in Checkpoint N have not been written to the
> metadata area. If new logs (ie., Checkpoint N+1) are flushed to disk with
> the tail LSN recorded as Checkpoint N's commit LSN, a crash would make it
> impossible to recover Checkpoint N.
>
> Checkpoint N    start N       commit N
>                    +-------------+------------+--------------+
> Checkpoint N+1                           start N+1      commit N+1
>
> Scenario 2 is possible. I encountered this issue in the Linux 6.6, where
> l_last_sync_lsn was used to track the tail LSN when the AIL is empty.
> Although the code has been refactored and I have not reproduced this issue
> in the latest mainline kernel, I believe the problem still exists.
>
> In the function xlog_cil_ail_insert(), which inserts items from the ctx
> into the AIL, the update of ail_head_lsn and the actual insertion of items
> into the AIL are not atomic. This process is not protected by `ail_lock`
> or `log->l_icloglock`, leaving a window that could result in the iclog
> being filled with an incorrect tail LSN.
>
> When the AIL is empty, the tail LSN should be set to Checkpoint N's start
> LSN before the items from Checkpoint N are inserted into the AIL. This
> ensures that Checkpoint N can be recovered in case of a crash. After the
> items from Checkpoint N are inserted into the AIL, the tail LSN tracked
> for an empty AIL can then be updated to Checkpoint N's commit LSN. This
> cannot be achieved with ail_head_lsn alone, so a new variable,
> ail_tail_lsn, is introduced specifically to track the tail LSN when the
> AIL is empty.
>
> Fixes: 14e15f1bcd73 ("xfs: push the grant head when the log head moves fo=
rward") # further than this
> Signed-off-by: Long Li <leo.lilong@huawei.com>
> [daejun: call xfs_ail_update_finish() after the insertion. If the AIL is
>  empty by then, nothing else moves the tail and wakes the waiters for log
>  space.]
> Cc: stable@vger.kernel.org # v5.4
> Signed-off-by: Daejun Park <daejun7.park@samsung.com>

[Severity: Low]
The trailing "# further than this" on the Fixes: tag breaks the standard
Fixes: format expected by commit-parsing tools.

Commit 14e15f1bcd73 ("xfs: push the grant head when the log head moves
forward") also only refactored the existing l_last_sync_lsn update, whereas
the ail_head_lsn tracking changed here came from 0dcd5a10d987 ("xfs:
l_last_sync_lsn is really AIL state").

Should the trailing comment be dropped, keeping any version notes in the
commit body or Cc: stable tag?

> diff --git a/fs/xfs/xfs_log_cil.c b/fs/xfs/xfs_log_cil.c
> index b54a421cab636..55a3e6e8fbe9b 100644
> --- a/fs/xfs/xfs_log_cil.c
> +++ b/fs/xfs/xfs_log_cil.c

[ ... ]

> @@ -950,7 +951,9 @@ xlog_cil_ail_insert(
> =20
>  	spin_lock(&ailp->ail_lock);
>  	xfs_trans_ail_cursor_done(&cur);
> -	spin_unlock(&ailp->ail_lock);
> +	ailp->ail_tail_lsn =3D ctx->commit_lsn;
> +	/* xfs_ail_update_finish() drops the ail_lock */
> +	xfs_ail_update_finish(ailp, NULLCOMMITLSN);
>  }

[Severity: Low]
Does this need to call xfs_ail_update_finish(ailp, NULLCOMMITLSN) when the
AIL is non-empty?

Passing NULLCOMMITLSN bypasses the early return in xfs_ail_update_finish().
When the AIL is non-empty, __xfs_ail_assign_tail_lsn() ignores ail_tail_lsn
yet still dirties log->l_tail_space and log->l_tail_lsn, emits a duplicate
trace_xfs_log_assign_tail_lsn() event, and calls xfs_log_space_wake().

Under log-space pressure with waiters queued, xfs_log_space_wake() then tak=
es
l_write_head.lock and l_reserve_head.lock even though no space was freed.
Calling xfs_ail_update_finish(ailp, NULLCOMMITLSN) only when
list_empty(&ailp->ail_head) and unlocking directly otherwise avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-log-ta=
il-v1-0-4d020fec59b8@samsung.com?part=3D1
