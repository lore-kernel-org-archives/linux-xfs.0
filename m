Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096989;
	b=uZx4fOoMQgYTSe1XTLweViQXngzNjvbp1G21mBRFfeArMivX/JqRwlAuiYJRrvd4SfbX
	 RtfvMAdlkD5CVsDbFuVJfNy6/QT11JzvYzcA2wFAJG6tOe8EnLi1kf4ypuZYFGMYtxxYs
	 NEPoicjUESKQjUAG75dT5iMPMb+6S8Sajmd1m8Fr5tWzgSNxl+mHdW41k2QJTnwL+AT+N
	 +1mmZ4IZNrKn0yCD+MJGipvZLSk8PDIq6cC0T0RBa+UwwgAZZXL0MUY4kVEElL57J36TT
	 gEjyjGEQChToUaQSlxolP3F3UgwzUdF52JItNwNvXUAlYBXqAIaxmCewH+TWRtFH1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096989;
	h=DMARC-Filter:DKIM-Signature:Subject:X-Original-From:Content-Type:To:
	 Date:Message-Id:Cc:Content-Transfer-Encoding:X-Lms-Return-Path:From:
	 Mime-Version:X-Mailer;
	bh=H4PuDjTfRj3m5rqcjYhHk9SdHiTAengFnKMKVyludas=;
	b=tkwAef9LH94CIC5+OFFGaS20MebLfG5N8ZoccAToUZd05BdoeMyW9Z1xxYlmlmTPiEzG
	 5gP7NhTz8wFkpbPkOLigSErryORFLNHROihq44aBqG1svv4MSRJ+4gvcR1gD50JHC5bHv
	 ZxKxtSauNeCy7m0IhtmPoPY+jILNhCy3EEjIBTo8WZFkxyoMgEQGqqAcY/EwlfkSevRlV
	 SsNaPKmrFy93ZncA0MIq6RqwLCpmxXkH2wA4EEuZrV5qS/Fx4JL2fx1dBsBKjurC7FyHC
	 qVZUF/fxtSvJnpmKiNSICZWkSYF9JB7mYkt0h5fJy1Fbk0C0C0xKPsupjfATEQg8Syw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=OWR1+7zk;
	arc=none smtp.remote-ip=209.127.231.114
Received: from va-2-114.ptr.blmpb.com (va-2-114.ptr.blmpb.com [209.127.231.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBBA606A32C
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 03:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBBA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=OWR1+7zk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796096982; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=H4PuDjTfRj3m5rqcjYhHk9SdHiTAengFnKMKVyludas=;
 b=OWR1+7zkHUNtwfxGE7hGowP/LTnsqlbdfYZHyT1yyCDyz4BK+hzZIPjpcOCbDYHPUhXOkY
 44rFjw+behSk7Lp0FtvK2dOpZI5ePjeJfo35paHPkektdfDTGVqc/LHKfXaHBRS3cToeHo
 ukaqSHAJgk0hTCwk63BnjcRlw9vo210bu3APdMHRGPkxH0Inwm9SnKdWGzx6eMkjcUeCLP
 ERHg2940q5Pry0wsPKlMcuOYbTUBnuL+52EtTBdjyYEQHJ+o/CcvRwyKL5BeIwwshggIH8
 T5D0I3U2RjAGpjKjFc07KQY27McJq6xZlNY+O3LFlzlpnWV1TWV57fX6Ccy9Aw==
Subject: [PATCH] iomap: disable I/O polling when direct I/O must wait
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Christian Brauner" <brauner@kernel.org>
Date: Tue,  1 Dec 2026 03:49:22 +0000
Message-Id: <20261201034922.203226-1-changfengnan@bytedance.com>
Cc: "Ming Lei" <ming.lei@redhat.com>, "Christoph Hellwig" <hch@lst.de>, 
	"Darrick J . Wong" <djwong@kernel.org>, <linux-xfs@vger.kernel.org>, 
	<linux-fsdevel@vger.kernel.org>, <linux-ext4@vger.kernel.org>, 
	"Fengnan Chang" <changfengnan@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b0e43d5+d20a5e+vger.kernel.org+changfengnan@bytedance.com>
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5

With IOMAP_DIO_FORCE_WAIT, __iomap_dio_rw() waits for the bios of an
asynchronous kiocb in the submission path. That wait does not poll, and
the caller, such as io_uring, cannot poll before __iomap_dio_rw()
returns.

Such writes usually do not poll, because a mapping that needs
completion work clears IOCB_HIPRI. But IOCB_HIPRI is only cleared once
that mapping is reached, and a bio for an earlier mapping may already
have been submitted as polled.

For example, an ext4 unaligned write that covers a written block
followed by an unwritten block needs sub-block zeroing, so ext4 passes
IOMAP_DIO_FORCE_WAIT. The bio for the written block is submitted as
polled, and the task then waits for it without polling. On a poll
queue the write stalls until the request times out; NVMe then reaps
the completion from its timeout handler, after 30 seconds by default.

Like synchronous kiocbs, do not poll the bios if the caller will wait
for them: clear IOCB_HIPRI before submitting any bio.

Reproduced with an io_uring IOPOLL write of 4 KiB at offset 2 KiB to
such an ext4 file on a null_blk device with poll queues: the write
failed with -ETIMEDOUT after the request timeout. With this change it
completes and reads back correctly.

Fixes: 9650b453a3d4 ("block: ignore RWF_HIPRI hint for sync dio")
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
---
 fs/iomap/direct-io.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index f00b0841fdd08..1326cb0af0d32 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -733,6 +733,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
 
+	if (wait_for_completion)
+		iocb->ki_flags &= ~IOCB_HIPRI;
+
 	if (iocb->ki_flags & IOCB_NOWAIT)
 		iomi.flags |= IOMAP_NOWAIT;
 
-- 
2.39.5
