Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258407;
	b=GR3fmtMm0suXqwHtO4Ahl5xmyYlA5LuGCTF5NWLLTvZSMNP2Ag1/n35A8DV8cgenKFFS
	 rutHA0TZrPZuC4YW13e+Ikh3y+ueZWIzoJpMprgv44QI1qchKai2hR2Y4cuewqERxG44y
	 CWNZLl/fKAm5HTeL3SyH8+M3JmVsX1ubtW7YS7JyAm2qrq4WrCzlpB60LDemYEI1KCEn/
	 FEj2I3kzDWl6J+fcZYS6cz8NPSAwMDqwkcTmobVFnSog0gpx6fxnmnyK5ohuE7+yRUOmf
	 KjFqcHKHvi0C40KE/TzsuEP6k1mX+gogm9oTff+2Xygbq+n/O7An2DjCHEGnTykO0VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258407;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=k8gv1l5AnKzshOkvckwf7NdgblG/1ZwgTULKLjqx0mc=;
	b=zqf218hkLijMWol8j8oLg94Bf/p+bZIkLySzFpgd1gZ6ne35W/YH2ghDA7PIq75hD7tL
	 pc+UW5KC4SfaXemcjqHAcKY9OsUDIAET4WRFEJN/uVr5Zdwu4n9A/e4yKEnZBjsop/te/
	 hMhUOD0nOgCwvabghhqfbdYB7p+Ceiz876NI1FO/fg5T3Kh4AubfyU1eRKIP8S4ONM90+
	 /isc+YFHEgqrEvSX2z45qMHbmsX/d4c6YxMlB4m/Pxy7vYYbjso525LzfHKCnIlsKOnMb
	 c3BMY53r5w7Mmz9hP1Zi3VHO18NsZd4+MWZokqGXd3p44wUuUCKewQduwRW/oEqfuug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1qDb2tm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C705A606A33F
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1qDb2tm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4841F01567;
	Mon, 14 Dec 2026 14:26:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258407;
	bh=k8gv1l5AnKzshOkvckwf7NdgblG/1ZwgTULKLjqx0mc=;
	h=Date:From:To:Cc:Subject;
	b=h1qDb2tmLuGv0osHDNjZjLmC7VpuYZ8Alk+T9Q5K+7yvP4A14s6nChn6sXOMY8I0T
	 7fJGXfgcy0l4jIcN7ZWvu5PrXt9Q3MbTcjjAQoWRCLuKgnWlniz3sb17Id5rnMB426
	 jVLzTbMWsA/ntI0LlYDvv8e8uDkay/pQcJMDI1oeTkW4Mt9E8ZClGuDtEE/5aav3yv
	 dXKH5lgirMzDbXXC0ecto/Y7KMXwRI5WLe7fy8depEFZRTi28DqHf7UCjnsv77kmpW
	 LSEN1M7ASIxZU4fZ9R4nBeY77dPLfXhKACffdmQx6k0n7YYhv05cT5v+BuK4mhqjDB
	 4DiAjyNXaq9ew==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 8C61D780043;
	Mon, 14 Dec 2026 09:26:46 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:26:46 -0500
X-ME-Sender: <xms:pvwfa5Pt5ZR8Txuu5I_cdfRBQxzZLTLCSdy26yNGaot0_t7VD2VHqg>
    <xme:pvwfa2wNa1LgQr5Sk9cxUxl2OhM2JEe-N8T0iu5BbcI6g41GiGhFzFY-6WEjGeUX5
    5VFXaG7fw0e1kzWe5uhW5f3QWDuV-_qgVhYbRsj_G5RGzmxfJKfxfQ>
X-ME-Proxy-Cause: dmFkZTGwrhuv7usGRHTaPLNKNu++xefhDGLGE1ZW4HjruDgCABQ7GIygIo/FtRgNlCQWvU
    v5wnFBDGeILhdT+cWgfmidOKHenlJ/r6QCjgmqsa7QXIq1wGBbbYpxaex7fMptvq1LX5no
    Qh6YZTYR/N/qo/3+oCGvRwu1gIfPiLaG42PHHCIc/hQYn6ihrGXIb4ZB6OadNpDa9xWCRq
    qGpo3xKgRJQ1rcu5gkeEBrVMRQDruOA0QiLxS80em/PPkpfZ8jgqI/ewmda8vnsB9iPZ6g
    LWNbsCzq3jCRPurlwZstoL5cSPg4A4MLQ/b3JK47lmpR30z1plkXLPOtkOSTDqT6VvDDFE
    qQToe9Q+zjnMExzRuSTBr0llnOCNKvunpZw4JzjE8PTxwJOqFsHNSS0IXkk56QjH+kBveB
    lJETDnaba3uCBGtrLdznw+XzEeb5seT2tBOVJnAoFSNIMSBC0ZMBjlbJ0845T64eK+owkE
    PaIgJFJ2H0e9MZ5H9Qo+mL83pVi/ZdbdCqbNPl+YOe4+x1ZgN18h94HEkok2OFIgHwAnNv
    BFtNfpqwEz0p9RwovjLfCZoRk/6meRJM7Cqehi4t5JNqCYtyDzw2d0Qocd/5HO6qJ70ihJ
    dFttLJskX5FQQ1iXd5WhFK43TYDAYaw0xMWc9tL+2iIe3stGHzFbpSSUS9Kg
X-ME-Proxy: <xmx:pvwfawtXFPtdaL8KilzxQ27CBr7RxudwszBxYuEMcA6_2CIWLUdeug>
    <xmx:pvwfa5fvuNZqbAlDdSiWmt3KcmCLBnBfNWW5Wt2M-SGMHdPzg_0MCA>
    <xmx:pvwfa9_99ue0S-qDZ1-1jC-iOFJGjQeUzyytImiJuAoyNTzKa7IFCQ>
    <xmx:pvwfa0RSiErDhXASUHkjOiFy5TMPk20oW_evl9kQHM7xD1sfMTSheg>
    <xmx:pvwfa-rzwYsjpuGn6KBNuEyPyJZLxYQ5ROopplGZObMejYoTSyuCjjjR>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 2A2A8F6008B; Mon, 14 Dec 2026 09:26:46 -0500 (EST)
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
X-ThreadId: ADLMOyl7ugJR
Date: Mon, 14 Dec 2026 09:26:25 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christian Brauner" <brauner@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Carlos Maiolino" <cem@kernel.org>,
 "John Hubbard" <jhubbard@nvidia.com>, "David Hildenbrand" <david@kernel.org>
Message-Id: <20261214091555.2643-1-mason@kernel.org>
Subject: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

iomap reports a false I/O error to fanotify if a task is killed during
direct I/O.

GUP returns -EINTR instead of faulting in a killed task's buffer, and
iomap_dio_complete() reports that like a real failure.

The fix used here is to add -EINTR to the errors that direct I/O doesn't
report.

Fixes: a9d573ee88af ("iomap: report file I/O errors to the VFS")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc7.  Christoph asked for it
as a separate patch:
https://lore.kernel.org/all/20261214065427.GB7743@lst.de/

 fs/iomap/direct-io.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1326cb0af0d32..073b599e20937 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -103,8 +103,9 @@ static inline bool should_report_dio_fserror(int error)
 	switch (error) {
 	case 0:
 	case -EAGAIN:
+	case -EINTR:
 	case -ENOTBLK:
-		/* don't send fsnotify for success or magic retry codes */
+		/* don't send fsnotify for success, signals or retry codes */
 		return false;
 	default:
 		return true;

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
