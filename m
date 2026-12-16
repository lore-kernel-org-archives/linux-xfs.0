Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454165;
	b=1AFXWR4xaeYPDLPCL9iqh3dr+5vQkKm8JUaT+ReFL2m/eB/uqTC3NHmfDMuJQ4SZZNAY
	 AYnkcJ173yhQ+CXr6DzEUVIHVSo7TxEdFTwGCKyLwhghbU3cUzwcfHBVAm3BWsyo6/rPl
	 +dTY/bPMAXkJaAuztOZM+c2b8bQauh7ZwveZQc9Ytm6GCOZgWl+GVn+t1Lxd0v2p6A8fI
	 rT59TN5o1lJlNrOgKVW6Nj31wMpvIMCcLfg2O20xccLgzYj99H1UV0bIso9lekF4LFQct
	 yb6ZbJ/syhX0TprE7jsLDWlHrDpAT8vXw8qz+1m/74gQr1bF6iuB0b5oaNXk7zrX2YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454165;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=BeU0comOFTuqlmkHGyRgh6sCdi0ZWHwxBVo84AAJXhY=;
	b=dfpzXB+nMuldsMW50u6IsFdgmd+StPoHlVWs4i1B4hZ7t1JsPgnU55RC97OJOn1vtqrH
	 x009kCqLnd+5+MZ355b7Zursf5ib+48MSOVc966ANlOwP/Qpe3VwlqWSdoRTzTMetmV8L
	 TpKNp+WJHJTwKGMHas2GbspZg3KkYKcToX7ZEKzEKFEmwmbeW/PUkcBBp7me0kTEO+VB8
	 cq7+zqqj34uZVpSV5ZBo9YbRum76lIDEEyAb7Xxym9FBmBkyH3YJXz2chx338hTGq/pWn
	 N1sFBNo9f2v4SnRZmwASEkn3B90pdCTqjfTCgQ5bb4XRvanx9QD93QXs2BusIgeSXXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV5EVb4l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F105606A339;
	Wed, 16 Dec 2026 20:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JV5EVb4l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B02811F01567;
	Wed, 16 Dec 2026 20:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454164;
	bh=BeU0comOFTuqlmkHGyRgh6sCdi0ZWHwxBVo84AAJXhY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=JV5EVb4lnmdYJIsd6g8LMkmzUXV2ICp62fJU1+ojcNF15TI0mnUlZqZY8DjG56FOf
	 H9GtBwdvlPm0K/BMJXpGElPkrIzxEe4k29w+8vtq5+C8pHeHum+OX6msTWihvX9/Kn
	 7nZxphz4fRl+T+dqp5sI1xCW15uerFopwVvULWeSimJM3Wq7PaFprFwDUQ06qTsA2H
	 STNg6ZvJDxHy+dCqpiIOX36nr0OdsNq+GeH2LqMxV4BjboQQhecYUI31sFSa0GbwyY
	 nSDscBE8PrCyI/qHswdDugdysOBdzj6PizK+vNO6XxOa3RfdivD3/jQa+dvjA0qS4H
	 kTwBojtwndqsA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 4BC10780043;
	Wed, 16 Dec 2026 15:49:24 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:49:24 -0500
X-ME-Sender: <xms:VPkia7t5mKbcTkN0pOt3YVbl7FAuDRBHRQ8qZpKwQJ7cMSQqKdWHKw>
    <xme:VPkia3SqPCqNTIculqodRqlhzxs57KdCFX45u84PVkYHf0ZyvwgMQyqosXsVEU0A0
    KEE9CiQsRokI9IENs21Ov6O84-Uw9bKnZa8hs6c1GpvKW22ZdYWXcw>
X-ME-Proxy-Cause: dmFkZTExD7J2Do4rc5i3U5F9g0he8Ma0mxGETuDVfIFrKOGylWlnokUWS7mMn9s9kh+xW3
    dvMx4+AnNkqpLcLwNBmEvZzrcv314lRLgvdJw8vrfEYKYdQf8JZShseYaai+92oXsQMVAz
    Ln8Bp0g5U0n8GryT5q+a+rcLjpg/EAhQ+9rCZCU+ClmpETUy9lDBlTBofcix45wUFjfl+1
    V6j2b4vad3gYejGOQMnW5/R8Ey6DB7mWEmTK12aLQhdVLOnleDHwHer64vYfjIx4e4afIO
    9XdGyRIk3rUvVuBtLtc811x81dNLxSOVuPzFxofoXu9R+DRfGe/UWS9aLlNTWvH69CR7An
    yHyK+ND3kSqMvPCYPdKb1vsev9novcCqV/ZcGtsMKYz3IGwhX8/AAGm7Qs+90MXPh57/NX
    FMAjE7cpcEZanmqq2EsWnFu4BQCA7z9lb4OeANUvWtKuNCWAwQ/MjBKAUniH5L3zVpbD7O
    viAG9RkWuM0IIQydGs2AkmsZEAh5aVg+L+rotDFG/LrN5MDWtXBPUG6hyIjXKL+UhX3JE6
    0faYeUXFbS/wuT/fWWdyGkJE0lnVbe0g7H4txBl7ZaXfO0lNRJTMk0bSXrRhpFwcmWob/n
    8Y4vY+jLAUwwjJp/UsMkAEYIivjD1MrlirEANKl1tLOQbnhMSLDASzCXtebQ
X-ME-Proxy: <xmx:VPkia_PfCXNGgF_blwTdXG9kIjnky3l72ntFPAORnAz7kYcuXx2spw>
    <xmx:VPkia1-qJOm77_BmrT0pEW55-TGCN_SPDZnqp0aF0dKcETZwq29AnA>
    <xmx:VPkiawc1BSotPAh9h7tkFp2CZI2_VONy0kTEH8TcPNZg9V_TZMORhQ>
    <xmx:VPkia0y-A7ljfeRbxvggZwOPJdxFRjIU2kJEc3Jn-a1W3AfLyY4zOg>
    <xmx:VPkia1IjvgCeBp2boVmphd2HsIJMg1OpBCVd2wD3S0EX_fFWTB9UTfpf>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2022EF6008E; Wed, 16 Dec 2026 15:49:24 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ADl4otzht0SN
Date: Wed, 16 Dec 2026 15:49:03 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org
Cc: "Carlos Maiolino" <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
 linux-xfs@vger.kernel.org
Message-Id: <20261216195940.1409-2-mason@kernel.org>
In-Reply-To: <20261216185153.1409-1-mason@kernel.org>
References: <20261216185153.1409-1-mason@kernel.org>
Subject: [PATCH v2 1/3] loop: stop using errno_to_blk_status()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A blocking direct write to XFS on a loop device corrupts file data or
loses the error if the backing file fails it with -EAGAIN.

lo_complete_rq() passes the file's errno to errno_to_blk_status(), which
turns -EAGAIN into BLK_STS_AGAIN. That status is only valid with
REQ_NOWAIT. XFS itself uses -EAGAIN to retry a direct write, so it
restarts this one at the same offset, with whatever is left in the
iov_iter. If that's nothing, write() returns 0.

The fix used here is to report every error except -EOPNOTSUPP and
-EINVAL as an I/O error. Discard needs the first, and the second keeps
raid1 and dm-mirror from failing a healthy leg over a misaligned read.
The layers above no longer see statuses like BLK_STS_NOSPC or
BLK_STS_MEDIUM.

Fixes: 8cd55087dc45 ("loop: Report EOPNOTSUPP properly")
Suggested-by: Christoph Hellwig <hch@lst.de>
Link: https://lore.kernel.org/all/20261214150402.GA2911@lst.de/
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/block/loop.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index c491104e655a0..549b2610b7db2 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -389,7 +389,13 @@ static void lo_complete_rq(struct request *rq)
 	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
 
 	if (cmd->ret < 0) {
-		blk_mq_end_request(rq, errno_to_blk_status(cmd->ret));
+		blk_status_t sts = BLK_STS_IOERR;
+
+		if (cmd->ret == -EOPNOTSUPP)
+			sts = BLK_STS_NOTSUPP;
+		else if (cmd->ret == -EINVAL)
+			sts = BLK_STS_INVAL;
+		blk_mq_end_request(rq, sts);
 		return;
 	}
 

