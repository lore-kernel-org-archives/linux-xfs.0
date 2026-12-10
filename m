Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930380;
	b=euyyVNtcaum/Ym7i42sR149rf4HCiCc+ykoKkcPE2hnT6ZK51hWWozRE0ZUPURLG8avD
	 zEMbOiLK9tKuFEOLDJtO1a48Qm6EIqW24UujY6VmGEAOM5KV9Idyk+6JS2S5iclXi3WqR
	 9wI/YRPC2PWUZGbTcFqIJZcNh8fzjOy2XKJy8wwrDTCx1Xo3GAFNfJM/Tb1zDLFo2m2Gq
	 dTmsp+m4F9OVISacQsQBba6PMOeuyxbe2VMmn9NZrYuszQWCO3ABNY5gEei/p+YU9WIFa
	 mi6QU+2slbnenAlkUu+ckF/qkLdiRWYy1iGyKVEoZI//U6kCBF1FXcRoBToE/8P0xMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930380;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=yDgvdpnDEGYDCk/MOyXkV5g/ON3v8A4qfo/TPX3BVdQ=;
	b=ySZG/VbrThsOnl6IR0DdptIkv+iOeunlaUvJdyikMAXOkcCHCphXtHxyOgfHYXioCWWm
	 aOL6IbUFOL47iVb0g49qgTkJCErzPgOihXCYz2C8r84t1BMyMmmd//W8x5hU+gnumH0IS
	 dOaI0D3dmFrNqH6lITDHXFEQvzgFF0SUu/ZBV9sxPIdzOtgIp0TDcfvqdqB28YcnaeXME
	 K4RgSvxeJJbbyoI73P5aEj+OcN07PT2q+5ropUdOGayDyr0MHV308S0W0KL/hTMj9ZqRE
	 TiCE2kXWenggkNGbkBpXjDIxazbtNgiBFe4o1ymNm7MquQU+SmHUdvOHf3syh1nh+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f48wE34O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BC3606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 19:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f48wE34O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94EA11F00936;
	Thu, 10 Dec 2026 19:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930380;
	bh=yDgvdpnDEGYDCk/MOyXkV5g/ON3v8A4qfo/TPX3BVdQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=f48wE34O9S4TE1LoPo9Mf8JprD/X3mNuM5EqsnHLoFEEoMjT5F3bd+bq0+Lmyc7yK
	 2Jiu4V/e6YdvSM1cR2eDTRGlyxtldoMXRUa2ZQ7D0s9ITJYO0qzUJAzUgTNdWEG8O6
	 4m0Hz06ijfwF4pqPjJhmJNZpD/k1R2cRWMgu5YHAtVzCJxxAhS85eBa0ktTcCpoEYL
	 nc9EPrRP1hBlYfdgUJkP/SWsKuaop2B8FNWrPSmUwgwB3QIG3jRM+7imXUDQ33AOSV
	 o6kk97Knhfc67iXELLdScI3SeFkUWj2q90t+dpeU9WM3KxYtYCdhXPvcj9W2OxgbKY
	 LCNN4L7ZYB8Hw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 303E0780069;
	Thu, 10 Dec 2026 14:19:40 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:19:40 -0500
X-ME-Sender: <xms:S_saa1QwGCWn8Ac61_hdzJNsiMZ0oRw6VjPF-zeccGR2L48Fr48j-A>
    <xme:S_saa5nftscVPo3chFUmYBVymRHr35R4Yasxn0qik5ILwYBHkQ_We0tfGIQWBHNQa
    VFU0UrqeLATAqAIjzRkPDqPkEGiP98vCFxug8BDKd8rZWnsBYrfFfiL>
X-ME-Proxy-Cause: dmFkZTEq58LwJrFBhC5Qu+gGVPaZvTGOJ+kBmsDBCv4aCSEMyew0JCTvkwMoUxCrlBS9NX
    rBgKpECWNxHz3pCLWKdaVwMAnAE8dAnLFoLrttxqfbBw9gTFvOt4Ua+N7OthdUVWzv6sN8
    rzchOK4Vuvld7e9+7xF4g8rhPh3Wrm1MGpFNkq6zQnl5QiiEIxdDyTWkzeQGce+nQS9OZh
    ZBx5+MfPNe/JKAAPhNdSU+e+oGGdHPHbOYJGekNyorR9ICXGq0dZ2MbLBmCQLGNGL/115L
    cs1/9A0d8MD/d89pX1RfT4OqfxUJn+LhdDibYFWOcMxMYqDgkIC3m4ddbasa7B/rJpo7MQ
    VwVifop2omiTB+sDvho8FusiTbYAOVOmf38S9WcahBC8zwhZil48lkv/hZ6SLtmwMgZu8I
    uNGQKMw/hv+O3x9c9dRc6HPEt6m2XofQ7+7Jv07z+Ns62NVsK+L3gB/wErE18HcNJ42QX3
    /M16Iia3XztKsgRPUttDP3uw3kyPB/dBrnIVTg4iFq44u3sBulQ9yLXlBl7m+SuZbiQCeJ
    RXmziEG3TEgGWmrPHYFRp5VRaRc02rcgEcXU+1G9aF0VBIBumZo03QL6snOZP7RLqCekpT
    u97nr4zDxig25GOMtrxx1eOOkX+TG1eQH0KBKKVrfjux9aPScfsgLePwq8Tg
X-ME-Proxy: <xmx:TPsaa1QOuvo4tUCWvpyzu8SMKwXeMyPEM5uHphsc35rfmMeJzGy6Ag>
    <xmx:TPsaa5uwt4aAlURyH4IPfRXlQmFOGo_5pYYDIIqyEuxms2aKMj3Oog>
    <xmx:TPsaa53qzavzaKDeHEbifqXvf8e8uU5Ryaw9DP12AKyXLkv4gPJPcw>
    <xmx:TPsaayX3_5Rmg0kACbfPn5fhqSgXEJv87NjqOJIV5wHc0QZba1MZOw>
    <xmx:TPsaa8JUZ0DxxFX2Um1nBm8onrTzBuX7itgTp7rB2Ykw3jvcGwGzZbjx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D76ACF60088; Thu, 10 Dec 2026 14:19:39 -0500 (EST)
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
X-ThreadId: AhByru_Zg9jV
Date: Thu, 10 Dec 2026 14:19:19 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: "Christoph Hellwig" <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org
Message-Id: <20261210190441.31702-2-mason@kernel.org>
In-Reply-To: <20261210190441.31702-1-mason@kernel.org>
References: <20261210190441.31702-1-mason@kernel.org>
Subject: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS writes data to the wrong offset if iomap returns -EAGAIN part way
through an unaligned direct write.

xfs_file_dio_write_unaligned() retries a blocking write on every
-EAGAIN, as if iomap had rejected an IOMAP_DIO_OVERWRITE_ONLY write. But
-EAGAIN can also come from a driver like ublk, or from GUP if the writer
is killed while waiting for the mmap_lock:

    xfs_file_dio_write_unaligned()
      iomap_dio_rw()
        submits part of the data
        returns -EAGAIN
      goto retry_exclusive            /* iov_iter isn't reverted */
      iomap_dio_rw()
        submits the rest at the same ki_pos

If all data was submitted, the retry returns 0. If none was, it loops.

The fix used here is to treat -EAGAIN as an I/O error if any data was
submitted, and to retry at most once otherwise.

Backports need commit 2bc057692599 ("block: don't make REQ_POLLED imply
REQ_NOWAIT") first, or unaligned polled writes can fail with -EIO.

Fixes: ed1128c2d0c8 ("xfs: reduce exclusive locking on unaligned dio")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 fs/xfs/xfs_file.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f7e474161c224..1f30aa923d4a4 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -920,19 +920,31 @@ xfs_file_dio_write_unaligned(
 	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
 		flags |= IOMAP_DIO_BOUNCE;
 
+	/* xfs_file_write_checks() can shorten the write. */
+	count = iov_iter_count(from);
+
 	trace_xfs_file_direct_write(iocb, from);
 	ret = iomap_dio_rw(iocb, from, xfs_direct_write_iomap_next,
 			   &xfs_dio_write_ops, flags, NULL, 0);
 
 	/*
 	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
-	 * layer rejected it for mapping or locking reasons. If we are doing
+	 * layer rejected it for mapping or locking reasons.  It only rejects
+	 * IOMAP_DIO_OVERWRITE_ONLY I/O, and that can only start over if it has
+	 * not used any data yet.
+	 *
+	 * Any other -EAGAIN is an error.  For example, GUP can return it if the
+	 * task is being killed.  Return -EIO instead, because io_uring can
+	 * repeat a write for as long as it gets -EAGAIN.  If we are doing
 	 * nonblocking user I/O, propagate the error.
 	 */
 	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT)) {
-		ASSERT(flags & IOMAP_DIO_OVERWRITE_ONLY);
-		xfs_iunlock(ip, iolock);
-		goto retry_exclusive;
+		if ((flags & IOMAP_DIO_OVERWRITE_ONLY) &&
+		    iov_iter_count(from) == count) {
+			xfs_iunlock(ip, iolock);
+			goto retry_exclusive;
+		}
+		ret = -EIO;
 	}
 
 out_unlock:

