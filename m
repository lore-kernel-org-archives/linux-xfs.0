Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313025;
	b=3Zd/hWvBWnshzmRpaIVuGuBdI+CK9GO2OJe+SxrFZkum0Sx9H2IzqXdrBYXOwYQCZQis
	 NBO9xH81u5caqJtGjqxfp+oAKmrZMYVD7gEypwJcQl2BlyhbMskW4biBU2lT6SmR9FmzM
	 07oUsh6oZxmjXLIxGnikPivcJ5xeVL35/6ewtzOHEhyGXV50ifB4emhfe4PopMovFzTXd
	 YsEFVhtmSUxR9QKT0gsuxfixTLm3F69jjGOkCOXUiGfMxn6TEQFlLi1NMYWrZaJMP3pmB
	 DJ5qlk51Od20bDpkslv5CXYlNcOSk664uivJX8nlfbzNjIV49fVq8FVwFkhKDKDVS8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313025;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=nvsZnYhYSlhbp361qFuvnufdM2QtKpCVhlZqYv8Vbx4=;
	b=Vdb6OhvV3N0fyx8IoAgcEOJddfHUjLGYIZCkva2vN2Q1ciE7ImpvbKvlknVJwl4mlH+d
	 GIlEl7uOpVnmABIEaGhFv9O5YW+EbA14BWm154Odk0oB3KisWLauNK8V6V55i/HPBBFom
	 2xpI4wahSO5YkvMUxmgAIX/Jt/FzuV5j0Gm/mw+NUGVkWHeXKnaEz1Yqt5u33j4bMAcdf
	 bZEOS/GZmKqMoMJo/JmvCykVNxZfRhVX/6PhsqIfT28HqfiwFnA/FSH5t/cXLwntKQZLS
	 zEZOlMuz5XU7zbCVnuoK0tb6pyg6iyUJq3+q0bouy+KdG3t26mPKyVLfXCsMDrhstRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=nNLw+UiB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=K7rNmbYn;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BBE606A32C
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 15:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BBE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=nNLw+UiB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=K7rNmbYn
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 8462D138036A
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 10:50:23 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:50:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796313023; x=1796316623; bh=nv
	sZnYhYSlhbp361qFuvnufdM2QtKpCVhlZqYv8Vbx4=; b=nNLw+UiB1tsrzWdkR5
	Am18ZtUy95aVzmWFBFhJrOdy8/xyTFUN4wMWyv5Kda4nOvILpi7YDfGIIEWnFCki
	vsUZfmIUmRhroo7jaTKYv7QyK46m44wtfUBOtgZ/iBZQiuri3gY8B0CY3iza381K
	7WvjPd0BMbnO7KHw/P587hOVoAiB+mGA6jeW/taYSCqO/kYddIYhYFAkTo25WOoJ
	OcITgTSPkIRVJpYlAQyefkBHpCZioySr730qB8bOi9aRvGJqr9tTcBnZTTQ5caIu
	pgJgQf1grGm/y5mBs3TnWAehekwa31r89bF2JfHuePNmYGjaoeAJJnjuBGUttyNn
	1NRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796313023; x=1796316623; bh=nvsZnYhYSlhbp361qFuvnufdM2Qt
	KpCVhlZqYv8Vbx4=; b=K7rNmbYnx/BNGO5oOm2a5aSAoGdDudTuRCH2DScXstxm
	logEq3VcdSNcxOFDXEXvEFY2wCMjB9o0HUFKvbm6Q/3t/sEbivQxS2XTOs9fzfeA
	iJQhXO5xpoEX55LTEVp2rpfJ5SXY6xG4qHJBzQC/37r0mCCO/9dj881o4iZVrXVP
	8XHk3Q8GDju0AMRSX7k3lEvFDfRshBTHuv0lN1uWuQYXJxJfLvUimAA8StXuDwI8
	mpr/nx70GBZ/Ee1bZktzIAPU/YxUXzH1EZf+3PoSl/MCB9VIzY1KwH4U79WsqMaH
	0XBwmn3h481PN7WC6SE+pAPIqgiUXPFaJgI5Tjzk7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796313023; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LkOh8a/FQMm/+caTbttytWuf5BPnY3345atp8scMcDWrKi8
	dTST4fFUG5N67AfRbibob+MRcXPkb6yWZLyM6fib4qMn06NxPOpLcHh9xGf0fEF3
	9JrDcIPwlyKbEb3rhi3DGucumBjhB/4byLbrsSdVK0YO8OqhWkn93UdC18yiv71x
	J4/TzP93HLRQqOUSoI+y5TKBj5jeuXNtukQ9M6GjQIgFlH4RBNO9N+a98n9ke6vF
	ypoquks6TCfXlcn5a8pWiWPWNxxCUAJfkqm4Dp/y8B8t6I1/RKWFuy5g7AH0s3gI
	ux2Rvx61MR8rAkpfGhhVQOvs5Qm0YqFq9DEegIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:uvNUOv8x2Oo6I+IeXMDJq/un0hwq7k+8KByCYyQNrN8=:8DsyXQvkzjqb5mudqRtMFYTYLXHT/U9DlJpMxe0EnRw=;
X-ME-Sender: <xms:v48Ra8DylHHwtHXhSqQpNO8xlf6u7aTK8_V2V_3NOadcwFLZ81VaEA>
    <xme:v48Ra5WvElMx_JpB-Fn0NDyND0FEMNBeeDEMKYAy_fTPjdNvcByOyKUjK47gC17bi
    dGoSX6JIQMaK6VARbaECItDozSdUy3cTyCZ7anLHMWo_KfbXPkNOgnh>
X-ME-Proxy-Cause: dmFkZTEo9KyEmy68SkVAn0NEmuLrgsoWNyRJ6ZWrTAuVmUgUc8wrpYffwQBgrjOaptbkQt
    soTRcOf8PmMposlCGVIrLczOvjrQtxWQNvbD6oek8vLfp8VaUgQmHOiBLDzc60iAngUnLm
    CWOBE7hzHag50SdS0aDWYMd4Cy5bBygQpg9CkYgQR+MRZQos0MoGQco1gqw6+RHtJNDmeO
    7rO+ka4x9sH0vxcqFtSfsYTfkWjqnFnYhazxuDWuYFBa70u14kFo0VcDSU8vMZdv3NkZEL
    oy6/P1tu1tHz1wHxgf/G/c1hRrsD3BivZnoDDF0jYfpPDQtKDE1qo2K5XT8S1VWsTsEXNq
    NQeSkWq+t3a4Rozr9w1ElvCaBemTefxXOW6IamOk6gsJ4ztCFsMdeGTN9QCmYTsolQx9Il
    xxd0b+PlJy0pJd8pV4c94K5KA1/6aoGw2mZsY97ga9RJpwjqcPqRoavXRW4nfb0/bHdKJ5
    iEwWMBDXdbvNbqM45XcWT92r33ygusZ60ouYydwkitta7Rrjv2jPbonFHDnEQEubReCkok
    jjbziNBvv1uebRlcNVVkEI7sZd+/3WUIfZNkf2VgKufRDdM2U63en441hME76hQcguBjNS
    W4yq35DoK5KA5k0xAFwoZWKAI8P3moSqIO/vSlmIVFQbYUk6sbzzmTxLR3DA
X-ME-Proxy: <xmx:v48Ra1rXfxpANp57QIlfgYjFn28VkmfnZ1bsqvaoUT95ksh-K9JUJQ>
    <xmx:v48RazHbdwVDeWasqWPCezfsw8jMFMlHIe3rV_osj3J1c-LMypcgIw>
    <xmx:v48Ra1ttDRoeKRKf3FqQdtF3Hto409ste9oBr9qc8gca0eXZdUSO0A>
    <xmx:v48Ra1U4CP1QW7RSpBGa7J9LJYthAhn7rLTeJHUH2t8sn35yimzCSQ>
    <xmx:v48RaxsIbaLEpCSWbpzjwlgjo56USj3st2rVcb_ZcmFwCCinCoT1i1l3>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 333BCB6006F; Thu,  3 Dec 2026 10:50:23 -0500 (EST)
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
X-ThreadId: A05rhjwbiNdB
Date: Thu, 03 Dec 2026 10:50:02 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Zorro Lang" <zlang@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, fstests@vger.kernel.org,
 linux-xfs@vger.kernel.org
Message-Id: <20261203-b4-xfs177-bulkstat-reclaim-v1-1-8cf1191a97e4@bacik.io>
Subject: [PATCH] xfs/177: let bulkstat finish before reclaim runs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

xfs/177 fails on a kernel built with KASAN and lockdep, because the
inodes that bulkstat loads are reclaimed before the test counts them.

The test sets xfssyncd_centisecs to 100, and xfs_reclaim_work_queue()
then queues inode reclaim 160 ms after the first inode is tagged:

    xfs_syncd_centisecs / 6 * 10 = 100 / 6 * 10 = 160 ms

On such a kernel in a KVM guest one bulkstat of the 1024 files takes
about as long, so reclaim runs before the test reads the counter:

    bulkstat of the junk directory       134 to 173 ms
    counter read added after bulkstat    1028
    counter read by the test             4

The "inodes after bulkstat" check then fails, since it expects the
test's read to be within 5 of the count taken once the files exist.

Fix by setting xfssyncd_centisecs to 600, which queues reclaim one
second after the first inode is tagged. The sleep that the test derives
from the value stays at two seconds.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
The test with this change passed 10 of 10 runs in KVM guests with KASAN
and lockdep: 5 on v7.3-rc7 and 5 on a development branch based on it.
No run without the change was made alongside, and the test was not run
on a kernel without KASAN and lockdep.
---
 tests/xfs/177 | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/tests/xfs/177 b/tests/xfs/177
index 33030f420bc5a..4694cbba75503 100755
--- a/tests/xfs/177
+++ b/tests/xfs/177
@@ -66,10 +66,13 @@ dump_debug_info() {
 xfs_centisecs_file=/proc/sys/fs/xfs/xfssyncd_centisecs
 test -w "$xfs_centisecs_file" || _notrun "Cannot find xfssyncd_centisecs?"
 
-# Set the syncd knob to the minimum value 100cs (aka 1s) so that we don't have
-# to wait forever.
+# Set the syncd knob to a low value so that we don't have to wait forever, but
+# not to the minimum of 100cs: reclaim would then run 160ms after the first
+# inode is tagged, and on a kernel with KASAN and lockdep one bulkstat of the
+# junk directory takes about that long, so the inodes are gone before the test
+# can count them.  600cs gives one second.
 old_centisecs="$(cat "$xfs_centisecs_file")"
-echo 100 > "$xfs_centisecs_file" || _notrun "Cannot adjust xfssyncd_centisecs?"
+echo 600 > "$xfs_centisecs_file" || _notrun "Cannot adjust xfssyncd_centisecs?"
 delay_centisecs="$(cat "$xfs_centisecs_file")"
 
 # Sleep one second more than the xfssyncd delay to give background inode
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261203-b4-xfs177-bulkstat-reclaim-8cf1191a97e4
