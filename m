Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448405;
	b=1H4DcaMOQsanwrhcRTjZsNu8R17NwSBipy9zluafyYw+rYltvD033Vv7zZhIqc4mtTqK
	 JjizVlAMRaK6fx5ak/akiiRl9e10yFVB9xc9pFMppZsAgxZTxWpIuZ6KPDGQlKrqBE6/0
	 GWFKo/oD4+N3K6ozgv2z2ZrXcOFN7IIuyzRqfuCtImLXHID5ySKGFBsvqfCoOLRgTEKbM
	 JFIcJ0CnCGOfAhRCppjyfWZqYBPxiVl/oglsrfRYJgW7x2KWEeOoE39gj+iM8ojLfz91t
	 ZC1pYvLzkoZUPaQjhCuHjCGTrwT1u98OG5Gz08T52yVHGAJ8BXhiqW4lvyYNKIz1GJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448405;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=O+d+3WGvFykzzJcL4mvMFbOMhw3z45sYuP+e0kP5j7s=;
	b=5kp9U9OVRVFviHrvtKxd5GckBU4NfZ+xw3HYt2EiAWYFwWu/h61MCzycEbm57qGdUClh
	 BZ800UgPTopRHx7ADb9QcPBfo+emiancPwvkG5FAThih+drF0X9QbeYPxP7GPa5YSDNj6
	 RTbTjBFmLxp/r/NFpfVAVRvciY3NSl/RMAbsjOcHS50WysAGETgXSsg6B7mJXrXWN3zBK
	 VhhYSOHPJALvEGOBStq86OPSkXldV0bSENSXEbHfjcJHXlnx8N7qPugHh62ijZkIBpFUo
	 GIKQlpgM4nOn1h87zl11c3YhrUosvYhaiT/kctZyfRk8fx5CQhP1sDXeCtI1Cn2YQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiWSQRYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9C5606A31D;
	Wed, 16 Dec 2026 19:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiWSQRYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D5D1F00936;
	Wed, 16 Dec 2026 19:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797448405;
	bh=O+d+3WGvFykzzJcL4mvMFbOMhw3z45sYuP+e0kP5j7s=;
	h=Date:From:To:Cc:Subject;
	b=NiWSQRYyaL09IzQEaDrHAXN5Ls94GrihfBdUxHuLujwlikhS8cif3ZV2CZzMqJCGo
	 NK3rUIKG6PoNuZSpQeQK+OWLWPiDJW6A1mJvbnAmyv5JCpQeyjlQy4mfQxuRDBkrXS
	 HKmlyz1Z83/lJd5Xd8cBfJWVJBOq8qMfS+204TsXz+VZ6elb+5cXJjaTFDQiWL+fd9
	 gojqHNvnDvdvKlQpZoKvHAGKVxitkc2Gx3p9UAjynq1cV04kGNoy9LxFPAevBCFBqe
	 25ryaanbqEc7DIYn0mAcYlO3J5MRrMnaKMJVeCE3joHRfIu1LQdd36EvZps0ETX7po
	 dUsKpazX5H+cw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 88F18780043;
	Wed, 16 Dec 2026 14:13:24 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 14:13:24 -0500
X-ME-Sender: <xms:1OIiayCiD01THtt_4LyNXRmY14FeQJIBihgRuhLWGBaZCTFIUi8FkQ>
    <xme:1OIia3WbX-zX2-46xkHXVLDj61C-0Nnx3XhK_ErlGemw4hiIX6sAdckognnBRK9JS
    4M_3fy3ewTCTKbrkFpQJRZNaQoP-vnPxEumUqoVuJdIZhAJBJiEDi8>
X-ME-Proxy-Cause: dmFkZTF1ofUeTWkPREwbJkIgGjhtYU9NVZmobmZUzRMd9Rrw3Xrw8fW4PR3qTS9SoaqQ0F
    iN3z3XseNiu6hh5+kPcn0nYWq5BKLEyPiHJw2J4UWoAJN12NyO+BsYrtv2sr1b89HIKNnl
    wpGLXOrAA1llfIAoYrtQ/q9jVC1F2geuoAwaqLzNksdk/yXPdyudBizRHttH3+nzJCNWDI
    pvSDZr+a+pD69wObjR7RnC3oG0Bzek8j/Xxp5/sOhK44EkyEwFN89sCpWUYZvMxw0BUkk/
    S6Cpi4XnXxGebyCBATkYl5MTNnXhXHq31DIsz+lvD0krocWgBIdiIE67lkjpgG+X1J87Fg
    /AQFTzzo470omYYPgRUSEWnXQxx8B2f9LkLUOlKHpumAsa3cNrY+DJj1f+otilSwcY8v3P
    8ZvLuKwlC2c7AKMIAvgxl+fG+FseMFvxNtfzG95SkkW+kjFdA2qaxjdVvdWonNca8IoyTA
    JiJFJlYecousryjP8u35o/SeWt1cFBLmOVNXQwgDLF+SIlysES7idUFOe8bVooaXlW6upM
    Us8HM+pX7odTGVi0ab4E57IRGssGSvRaaQFgw3EqoY5jSXtckx62+j8fAYOIFDN4gfcAJC
    YhpdUDSfPlad1QiJhMdJXhmb4Hs8ZQqMRBm4beoOc74bcbClUNguCXe6AjLg
X-ME-Proxy: <xmx:1OIia_5YvolHCer1I2ade-k5-AvqCB7EDj41ezHmJ4MsKl65YC-JXg>
    <xmx:1OIia9DpJiNvkA-zEYnhqnsqhc3ZyO1WuemXbtA0dsjJBV21TRUcdA>
    <xmx:1OIia197-6KihDI_fagvnGetg8U4HcQb2cAP4BbWxXbKJpjr0jsvNA>
    <xmx:1OIiawFg6cWvUe_Sz1r9_5RQnl18Qah1vfyzZ00W5JbODYdo35w7QA>
    <xmx:1OIia_TnesyNSthHRaydxhxMN24s6QvCHPuIqbagy8CE0zW1PKLQfhX3>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2FEAAF6008E; Wed, 16 Dec 2026 14:13:24 -0500 (EST)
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
X-ThreadId: ASwDAVbeNHj7
Date: Wed, 16 Dec 2026 14:13:03 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand" <david@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, linux-mm@kvack.org
Cc: "Andrew Morton" <akpm@linux-foundation.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <20261216185153.1391-1-mason@kernel.org>
Subject: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS writes data to the wrong offset or spins a CPU if a task is killed
while its direct write waits for the mmap_lock.

__get_user_pages_locked() returns -EAGAIN if a fatal signal interrupts
its initial wait for the lock. XFS retries a blocking write on -EAGAIN, and
if part of the buffer was already written, the retry may land the rest in the
wrong place (the original file offset).

The fix used here is to pass on the lock's own error. Today that's
always -EINTR, which GUP already returns elsewhere for a fatal signal.

Without "iomap: don't report -EINTR from direct I/O to fserror", iomap
reports this -EINTR to fanotify, as it already does with GUP's others.

Fixes: b2a72dff85fa ("mm/gup: have internal functions get the mmap_read_lock()")
Suggested-by: John Hubbard <jhubbard@nvidia.com>
Link: https://lore.kernel.org/all/9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com/
Signed-off-by: Chris Mason <mason@kernel.org>
---
Thanks John, here's the v2 with your diff, retested this on v7.4-rc7.

Changes since v1:
- Use John's diff, which forwards the error instead of hardcoding
  -EINTR.  Matthew suggested the same, and David agreed.

v1: https://lore.kernel.org/all/20261214091555.2661-1-mason@kernel.org/

David wanted the other callers checked, and it looks like none of them
needs the -EAGAIN.  For example, KVM handles both errors the same way,
and io_uring now fails the request instead of queueing it again.

XFS used to only retry unaligned writes like this, but my 3779fe1637ab
added aligned ones in v7.4-rc6.  Christoph also wanted XFS to stop
overloading -EAGAIN.  I'm sending that separately, and this patch
doesn't depend on it.

Christian has applied the iomap patch:
https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

 mm/gup.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/mm/gup.c b/mm/gup.c
index 7605da0e06d8d..76dcef484597f 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -1678,8 +1678,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
 	 * lock must be released when this returns.
 	 */
 	if (!*locked) {
-		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+		ret = mmap_read_lock_killable(mm);
+		if (ret)
+			return ret;
 		must_unlock = true;
 		*locked = 1;
 	}
@@ -2012,8 +2013,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
 	 * lock must be released when this returns.
 	 */
 	if (!*locked) {
-		if (mmap_read_lock_killable(mm))
-			return -EAGAIN;
+		ret = mmap_read_lock_killable(mm);
+		if (ret)
+			return ret;
 		must_unlock = true;
 		*locked = 1;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
