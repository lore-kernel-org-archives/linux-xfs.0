Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454152;
	b=fxD1aftiMEWeyYsrrbWCSxG+LADEJBEM/0h7OsmgUDRprlKI7Y0xij//ROOU9jIPSenu
	 ZptXJMjCgEAVVQnafUKgKpmXIIxevPOswCaASFIDBisMAZfO/dImFhaPLHWsuAhA3V4So
	 HxJ+mOsPCfZvOjae/cdkza7uQiLWSFSu9wFm3dKBUHyrNLmFTEuLsbSyxnnZcLgkNm5wX
	 fazyTBWczrnDuBSOXKQjkZ8k8PnVbgSLMJTumlKu3VkJXT/zwaBFfpI1eGuQ0jBRQERGH
	 n4+UP5LQqwrusm/Ykt19UuaQOn7brEM9XWD3b8mrp5Jc8NBp7gE3nY45C8+XsHBe4Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454152;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=gOB3H/3g/OMnqgqDqGy1xLCQsQzFJyIH9il3nKYB9zo=;
	b=Ph0ny3qe1SEZhsRmEcPiNwgtN9Ak8FRacoP0WQPpxVSwo+hAA1CrOsxIdkGh2SCaXCEw
	 uCdsHCP2fYeUxgkIP+M8VRjU3bpnwv8s3Ujg1fftgMaH2wdmOeLrfJ9dl5RbVJKhMlKcH
	 XEfXKS5+QHZE8jP59etzXJ9IJhT9e5WJK4eZuwmyV+adzU5JKaNtQv31yUa8cGsyQybwX
	 7IkBBZrhCxyg3Q8Vtr0Z0hHE8c1Po7lD4FlMdbjhYniyFzIZdJ06YqWV0taJ9HjVgXfiB
	 legDDc7MB1y/IsU2T/H/Tjzf5wWjpRX9QIlCgU/mTBJuegij4+lkcMaMXlnSI2+I50Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvH7r6VC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BFF606A33A
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MvH7r6VC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7617F1F01562;
	Wed, 16 Dec 2026 20:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454151;
	bh=gOB3H/3g/OMnqgqDqGy1xLCQsQzFJyIH9il3nKYB9zo=;
	h=Date:From:To:Cc:Subject;
	b=MvH7r6VCPUfr/KC8EDAG4jd+xPOnZ6fK12pR+Q2oCZdkUJTN22YLW9aRIKGDL6xcQ
	 riOvfmwsXHXF/X0AOz1opvGOtPAc/hSqVQqsOv0d5SvcxYJArpmhsSjCEZ7ojdaxaM
	 1G0iOgVVfFYxaprSG/cSKyZoVnWlYIf4cpgEiwSNrX2hHZlHAY3gtlJ+wrRFqH5Vvt
	 Hpx9B8Sn9RVGqP+MK//0fzmy33NAfjARUljCxeiPBrNIgNtimQ9Y7URWtWzEIfanaz
	 VD+yK4XfDnwYyY73ZPkBmAx0V8GjMOwTuIbAnMQb0DdM6NWrZ9sOJOi10SOaN2emPx
	 /5OzJuE7Zlgvg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id C62C0780043;
	Wed, 16 Dec 2026 15:49:10 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:49:10 -0500
X-ME-Sender: <xms:Rvkia3SG6ovfGhAhh1GrBkcpjd0lxycwMMOFbiiJkYkr3ZBtvxhnjg>
    <xme:RvkiazlLJq6yipGx1VY3Eg7dTzmfa0ZJ2oWFO1lZ4euytVuZSE6jYxsGkXP5xas4D
    g3dW8EJvqi777qTW8sChknTW5-0YIaARpwEV5oaGgAzaRhOYL7MGOc>
X-ME-Proxy-Cause: dmFkZTGcC4RdQiv9cxTfo71+NDV8+RYnhJAfitNKyfliNgUC9Yn5VDySn3iFW0tZrhLNAx
    fTK5jTJHgYqfAD4UyHg4Gfwzvk7++gcJ9TQdQfKOem2d8Cg86qze9FqLo6rG9TQZ4HinD5
    MGYRmMTby3+SSf/JPPq6YmAK/aeGUMzq9eyWvzJMuXHrVhtqM96H4+Uf2aDDbmnPzRyCzF
    0O0RnkSroBwNI5usTqw+CJ2lugSXD6nUW5cEUpJw2WCiwxsxbcZNrVWfFiuQhWb7NSqoj9
    EveLhvo1WVXCCdjS+ivB1cSrDRX5JSoq0cIGyE7iIOMkZ4FJDG4Iff48CFyScYOqvhPMTW
    IJ9OlYMaQKMtxWX4PYD+x3nTpFqWDxWBbcy0bTmdvz8gWU6ERnGWpVsC6HeS87JcJujhnz
    lBVZbaiaAOHsBLp9I+6CUTLKmLB0v6Zp7jBduxTvxJw0w3cYMYcigaDHQ12LoGqG6kQm4p
    qBRDPIvorzrGdCu3/tZiH16eLdHXzNcWSHkoah/rLQFzT4DtLzGcfV9KerMCA6tLn0UB9M
    Wz1T78BbnL/WhlZSDNMQdiHUL7lbcNQUDUoedPcvo/iuQ5y8S+spvAb0RIzcL9ABeIEnzI
    wEw8CEKLiJiCLUl2x4c5vjOyGXPVIz+1nBJSEFn1f9FoDGV7Nh7DMKWp/DDw
X-ME-Proxy: <xmx:Rvkia6T59nStFQIBp0VPGQPWdnqQI2PQE81lFEEibui0aEdwFjvyLQ>
    <xmx:Rvkia7ygWe3XVVFUvoim19twY0speHg2tQ07VlzgjQhDR5D_I_53AQ>
    <xmx:Rvkia6CopU3J5cEEBj4wgf0jRt9IPuUSoWOvyrpr76RHvCu119UoIg>
    <xmx:Rvkia3FsPEsI3Okzm9XaMu1O_NsUCD6JCjM2H1M0oQCstKruz8mbqQ>
    <xmx:RvkiaxOHcc_PR4hq41L2YI3cd4PehK_cjfkPUZFIR9HGV1t_VV2cMlxN>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 695E8F6008E; Wed, 16 Dec 2026 15:49:10 -0500 (EST)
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
Date: Wed, 16 Dec 2026 15:46:41 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Jens Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org
Cc: "Carlos Maiolino" <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
 linux-xfs@vger.kernel.org
Message-Id: <20261216185153.1409-1-mason@kernel.org>
Subject: [PATCH v2 0/3] loop, zloop, ublk: don't return BLK_STS_AGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v2 of the AI generated fix for blocking I/O that ends in
BLK_STS_AGAIN.

The bug first showed up in XFS, which corrupts data when it retries a
direct write after a stray -EAGAIN.  Christoph pointed out that
BLK_STS_AGAIN is only valid with REQ_NOWAIT [1], but loop and ublk
return it without that flag.

v1 caught that in blk-mq, but Christoph (correctly) suggested it would
be better to fix loop/ublk etc [2], so here we are.

Patch 1 drops errno_to_blk_status() from loop.  Everything except
EOPNOTSUPP and EINVAL now becomes EIO.

I added patches 2 and 3 because zloop and ublk have the same bug.  None
of the three drivers passes REQ_NOWAIT on, so unlike v1, the -EAGAIN
becomes -EIO even with that flag.  v1 also covered other drivers, and v2
instead focuses on just the places that create the EAGAIN.  I can add fixes
for code that relays EAGAIN if people want (ex rndb).

The changelogs are reworded, and I dropped v1's note about lost retries.
Christoph is right that -EAGAIN without REQ_NOWAIT is a bug.

Christoph also wanted two more things fixed, GUP's -EAGAIN for a killed
task and XFS's overloading of -EAGAIN [3].  I'm sending those
separately, and this series doesn't depend on them.

This is on top of for-7.5/block, to avoid a conflict with "loop: retry
short writes".  XFS only retries unaligned direct writes on that branch.
My 3779fe1637ab added aligned ones in v7.4-rc6, and the XFS series fixes
that regression.

The bots tested this with reproducers, xfstests and the ublk selftests.

v1: https://lore.kernel.org/all/20261214091556.2677-1-mason@kernel.org/

[1] https://lore.kernel.org/all/20261214065427.GB7743@lst.de/
[2] https://lore.kernel.org/all/20261214150402.GA2911@lst.de/
[3] https://lore.kernel.org/all/20261211065803.GA27134@lst.de/

Chris Mason (3):
      loop: stop using errno_to_blk_status()
      zloop: stop using errno_to_blk_status()
      ublk: don't complete requests with BLK_STS_AGAIN

 drivers/block/loop.c     | 8 +++++++-
 drivers/block/ublk_drv.c | 3 +++
 drivers/block/zloop.c    | 2 +-
 3 files changed, 11 insertions(+), 2 deletions(-)

base-commit: f0d3edf210feb89bd99a8c27e64fb0e1a73ae1de
