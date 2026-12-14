Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258453;
	b=AyPtMXLbbaEs7G9a/F+MgCCOV62abTGcCSnS301zlzXupoHEyGDoQt2qW1aFIWSMcdjU
	 PDZxwnro3+EVv44U4qfuj/no3MxXE3ZHd2HXgg9KrVwqcoEKp8/Kl2O3PAW1s/duMsilm
	 JOIbi4Z8ikEh4y+hLsX38gPNfJH/sEZdGP2nJOUmn0Jp14u7T/BtS3j2aWQSI/3E/M+fw
	 2HA/u1BYB0P9CsiEpY699It7Svp7iEYb5wNZzGhgP7KZ+Yxz04PK1cI+JcZSJVDz9hVR5
	 uZJYYtyfluOuQdLGWtEXAxuPrU8+n45TZx3VH/iXevVj4oY3ZTXRLKvr8aw/hg8GXdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258453;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=HaBwu2HWo5CPOlmXbMYYD/4o8xjSSE5jqinnAEjlLVA=;
	b=HzWRtdPFmPiGkPlJ1ZvLStJOTOHbMBloQeE+TB8d8YD+SCLyV3keg6oGaZVD4PjLmz33
	 dhEiFOggjWfZAqqDjcGOpdttbgv5ZLXksgZGJ5R8KL/Tg4mzjqhTEiFYfvVm19WFGpo7I
	 nlkW8FlssttdYuMzCeh1s6l+8BpC9MiZIrKqHucA2I6DBnrAt6Yu1Nl/2B1GA/n01DrsN
	 ncw9TU+Y/MJRQa/I1iJ8w4hyLphaH922klp0xdFO+4VXpZcc+w5vOpY49VGc7+UIlJBa/
	 Y2RXu1kc47rQVShggh4IZe5qIaEsIzGEOGUg+iH/V0pUr8WmGJu0RwRBdPdEKhGC6pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ff/kmZQA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C82BA606A31D;
	Mon, 14 Dec 2026 14:27:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ff/kmZQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 148621F01563;
	Mon, 14 Dec 2026 14:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258453;
	bh=HaBwu2HWo5CPOlmXbMYYD/4o8xjSSE5jqinnAEjlLVA=;
	h=Date:From:To:Cc:Subject;
	b=ff/kmZQAo9dCxv2ZxcDLqzKezblhDdRzE77IZvlFIk1bmCF+z5Z47/Q3RlNRkH7ti
	 Zlg7gA5UDhAsfoifJcUx9hfN/nJd/NkXS25ku/U/WQF2Kw4vnpTZ9cSIVZVhJzxP8I
	 c8MWO1zqKGOeVtxNzjKghbCbVXgfUTbe5YBBNSoSXpuFZqCG7I3Baggu0tqhY5U5Fu
	 40DU90s2MJHsdhuzYWqY4tZIVbW37T/58bpnReuJYaxJbmC6Ltfov6kL2YrOOoAXzr
	 V2t6HBYrbbOygkUvp2KnmEyGkwjq7mrcc+7jfFz1Ftv1lmR70JPNFP6z0XAvb45/EI
	 O0diXRoEoh7uw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9FD31780043;
	Mon, 14 Dec 2026 09:27:32 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:27:32 -0500
X-ME-Sender: <xms:1Pwfa3iwpLvOXFWxwqElngCKJ0udYPuPVQJMR-Uxg2l0EQI7-t6aSw>
    <xme:1Pwfa-3G2XWEkAoq-BmjZeanfAyAMZ1mFoIq82B5PZ3rFc43N-kgWGj6_8FD0E-wU
    K_wlIT4m1G2yJ-PW7mPSu2Mrv-HqmLN97DUztBExd2OLiYlz2wtbLfQ>
X-ME-Proxy-Cause: dmFkZTEnE0q5Xd3wdHETPtFZ3SmSGjQIMgvXU8cGzA3YRZsnNGkSY9EdoVUvMuGSgh6HsQ
    l0qFq68vZHBp27i5s3kfTrlo/9CJzLvvenBky5nf7LQSENNKniKGVBTMSeCEsk12OjMz2F
    uPOy9TpgWqI3D8y0qky0+8JVw1slfE4tJf0s6j/8ud0w2ab7TyyLTltr0AYssmDWSBrtvp
    cS0psriRW2eF49OGSuA+qKEH9y97wPxKObpUPdjMnsLJ1P0siF7kKIZzBGhs9aP2BspLOp
    kChLFr7LyiZykMCzGpLrzPtsUU5/lmNdm8npCvb0JCGg2HbVo6eOPUKn5M8M9TUzjGIrMl
    exslb4VAtoSe7cQYxpdmQA9Cq5/0rkO7q9Lima3gIkkrRxTh5Eg1cUhviKrph9VNpYXGdZ
    KqPaWa/kbICcVIZNHIbJYzWZrc2GN1RFjVht5jMJMNfbqe+T0DVXoJB24evmsmIxxNm1G8
    bpIvZswhM66KIrnZefwT/Wj3aevtArLUsM6ejyw98teiYQwru8sf5X/uEAsSUwCM4pKM8S
    tysQUuUk3S+TaDKY64ZYHDpjxO3W6UUp+wR8UhYDclB+5NNHpkpxtoh4f2e0DI5f7RB+G6
    MqBbOioVwsPSHQOqTHIItMw6suSkn89sCuo7gEi6iDODHuCf0cGxNPBOGYiQ
X-ME-Proxy: <xmx:1Pwfa1E8ox-JTosKnLUJTKAWBvzFwD95AxLeFjAZ_IC42Qezvfwy-g>
    <xmx:1Pwfa2NHQvB_RYaQA4ho1CClJtuzOGwUT-i6e9VjfLt3NunnKIQtag>
    <xmx:1Pwfa0JyalFaTHqHwTXxYGgQfOT00BQg7t5hFJP0wG_YqgII41cRXg>
    <xmx:1Pwfa_9cA5tkVbiuTz52efqNN5rBPZmFBoCNi0r8f42EJPFSHfAl2Q>
    <xmx:1PwfawHsYKshhkiyXORv7uldi7GWDkAVIFR50mL0JR0Sj0Z_-jHoo2on>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6B47BF6008B; Mon, 14 Dec 2026 09:27:32 -0500 (EST)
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
X-ThreadId: AvVVN66ni9b3
Date: Mon, 14 Dec 2026 09:27:12 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "John Hubbard" <jhubbard@nvidia.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <20261214091555.2661-1-mason@kernel.org>
Subject: [PATCH] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS writes data to the wrong offset or spins a CPU if a task is killed
while its direct write waits for the mmap_lock.

__get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
its initial wait for the lock. XFS retries a blocking write on -EAGAIN,
so it spins while another task holds the lock. If part of the buffer was
already written and GUP-fast can now pin the rest, the retry puts the
rest at the original file offset.

The fix used here is to return -EINTR, as GUP does elsewhere for a fatal
signal.

Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
reports this -EINTR to fanotify, as it already does with GUP's others.

Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
Suggested-by: Christoph Hellwig <hch@lst.de>
Suggested-by: John Hubbard <jhubbard@nvidia.com>
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc7.  John sketched the same
change here:
https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/

XFS used to only retry unaligned writes like this, but since v7.4-rc6 it
retries aligned ones too.

It looks like no caller needs the -EAGAIN.  For example, KVM handles
both errors the same way, and io_uring now fails the request instead of
queueing it again.

The iomap patch is here:
https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

 mm/gup.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8d..b87bfbd1a634c 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1679,7 +1679,7 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 	 */
 	if (!*locked) {
 		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+			return -EINTR;
 		must_unlock = true;
 		*locked = 1;
 	}
@@ -2013,7 +2013,7 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
 	 */
 	if (!*locked) {
 		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+			return -EINTR;
 		must_unlock = true;
 		*locked = 1;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
