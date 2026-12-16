Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454207;
	b=DzQW2BKKdGy6G6+yrEAuurvygpZ/TdI2sXvJKKE3JOjXoWyLZPNYmZuGND4wgtdukDev
	 HFPCB8+C5GqnfZTUeDEg8xv/LI3dSHzeYJY4vD4egQelKRPY87jKveYsGUQIPJQggjJZx
	 vZjb28d7DAXbnRVg39HN4JDIFm1VSVExsFqb1PXyPwKaVYCOGgW85/FGKezoFPdBiNPqH
	 YgMIUdL1g77cw61geNudi3a/yMrf8yRM8JdhBVIk685eWo8JN/obn9N0iY8VphG310h9q
	 ow0cxOkYI/sXfho7rL3DODTlU2B4Iji8fTjqSyJ9Mq+ooR9DRhRobRPEBriuA6jE2AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454207;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=aD7H12JSWhpfgcbTIlERbkM+RPbiR3e8Hl1BPpE19og=;
	b=gMoAkWDXHdBzxQZL8+UimX6+zXIYyZbDyJgzOObIN6E7yeqN5cka04CXRWUy980YErrB
	 RB4cwPpOtenx6n8LbLTLyQQRis4EQklvcwdiC1MwS0D64REtd5xdV+kOp3I9TdXofKm3y
	 lLTKfbSDEMEyKhJJPYnrbKjAm17cYQHKBlTeSs/I+cBiNdV02qHdflhW/fa0WvsyMgntG
	 97pxY1F8hBJHLi0ZL9htltu5lpzZa2rmc69rUMPyP2oxzJpMzDb0NUi6KDPFYxTd2KzSn
	 4u9bnd4vAnoEa+QUmxojDAuVfZRiK05qXhaUlAtaH2Km3F4qF4T72SKA9jvamLyjHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9x3DOuX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0236B606A33C;
	Wed, 16 Dec 2026 20:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9x3DOuX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577C91F01562;
	Wed, 16 Dec 2026 20:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454206;
	bh=aD7H12JSWhpfgcbTIlERbkM+RPbiR3e8Hl1BPpE19og=;
	h=Date:From:To:Cc:Subject;
	b=P9x3DOuXL9udeu6mZGv/ObRYDWBtb9HW+FLsX6fi70mNC8EGywz/4GW8q9qWF5Xhu
	 f01VhOAknVa0rKcaQsXOrRJIcsjIcr2veZJ9eOrdHJLkWqT/fzPIvpppRZmAYdTx5P
	 05nj7ALrR7VULH7r7QrdTGD5D1z/nx1FUuKPaqrFFoRyP7loIU4cwYX653XTU0U94y
	 4LRBW/3YGKlHX1d73HhHxNmU/Zej8DpYQLCipVOVqb72f0o4u+ePX8dPp106HmMZb3
	 3dHj45B/obM2FDi+xf9FKyL6CWYvQsxZm8Y7tySf3ln1COkXOamvqwVWqYv2GnsEh5
	 xwsLIQRExV+Nw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D9F40780043;
	Wed, 16 Dec 2026 15:50:05 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:50:05 -0500
X-ME-Sender: <xms:ffkia-MAJHEVjWnadt3PRtC7i_uuouNnimwUldmRuki8fIChd1hWDg>
    <xme:ffkia3wm8wsnGlD8I1fnFNvV9OTiov__LP4n8Db7AZUh_34M72WKF587bMkRMxcUM
    j7m7ENAWiklw5WWhxTkqJ5mzXQZE_DQxQ5qGAKfJCqZoe_vY-vbR3s>
X-ME-Proxy-Cause: dmFkZTF8eiOijoU8OWzvaoj1GmNZAas+yAJpw1zFAsOBSRNbijERURLMdrnNWM2YkYiC6f
    zwQaQ85mTTB1gLLSKBB00JPGPbDxobkmK8yhRNGPDAENQjojqvTH3nA4UX3B2dr6v5WO2b
    G6sBRZpmsne3do3Z2XVJWDGtJLbIYR6L1j4oIN92yoDlTUpOEk3oF2F3m4RSYYyALvPOEk
    iT74TVefnPAtsYAB4YbYD70OeEPvfN2HEDUU1AaqfPzd5Egc3MZx2+5d61gQsBsbG+Sz2V
    Y1FpieG4/imMVp7cbn6Z5v1bkNfEnWtJezvNQr9LeIUgvtOrW0FuXhOkpf5rtWFV9NOtKZ
    /tq+zLZFEDIj93VRAayusJw44fn12BQ0hHWqpi+J3tV1CO49qxOLMeQaHcLMY/sN3VibOm
    IxVVqxjNsblP6yhiEvaZLKIJLpmEK75FdG1n3dXVEIbNrVWKMnwYzU2pZ01TnS8AVhM+rg
    jLBV4DUb59kQJoOdygUv4G+w898lqvwcxr5YomwTGbTjCoT/Q9o624siJxlvuh/pJBOqdC
    FcOM2CCgqd67oM/ZqDxXu+zPeWlfbYVSqqChLGva5acyFut5HSDhGgCcYICAghVhvaTEOf
    u7fev+wrewJ0c07LaSzoPYdZcRCk9+PIGsAbx9s62Na25wSQost8zKA3YmRA
X-ME-Proxy: <xmx:ffkia-LLDcpxHYFSuyncJkekLpY4zSTMNwNdxe6rVPQobCuYr4GlKQ>
    <xmx:ffkia8hZz6_aof1GL0uD7BpzhiFm3sH4zNhrsz6s6jfPeEArMt4nBA>
    <xmx:ffkia68LQ9exxwligMEsXgXwbzqatRIhwedFRw5IDDN3vKxbCfOh_g>
    <xmx:ffkiaxPTzNCgDjDTW5i2kaIAQN9x_EFgqk39xy7jkJVbMxMVna6aNQ>
    <xmx:ffkia-D7RpUAtcUPU_oUbqxt7HoxfITxCvvGH_sAKO9ci10oCAcUnoB8>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 93CE6F6008E; Wed, 16 Dec 2026 15:50:05 -0500 (EST)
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
X-ThreadId: A3Rb3oC_hpxV
Date: Wed, 16 Dec 2026 15:49:45 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 linux-xfs@vger.kernel.org
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <david@fromorbit.com>,
 "John Hubbard" <jhubbard@nvidia.com>, "Namjae Jeon" <linkinjeon@kernel.org>,
 "Sungjong Seo" <sj1557.seo@samsung.com>,
 "Yuezhang Mo" <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org
Message-Id: <20261216185153.1450-1-mason@kernel.org>
Subject: [PATCH v2 0/2] xfs: fix direct write retries after -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi everyone,

This is v2 of the AI generated fixes for XFS's direct write retries.  v1
still retried on -EAGAIN, and v2 stops overloading that errno.

Patch 1 is for aligned writes, where my 3779fe1637ab added this bug in
v7.4-rc6.  v1 needed both patches to fix that regression, because it
could still retry those writes on the unaligned path.  v2 doesn't, so
the aligned patch is enough, and it now comes first.

Patch 2 is for the unaligned path, where the retry goes back to v5.12.
Since -rc6, that path also gets writes that O_APPEND or RLIMIT_FSIZE
made unaligned.  This patch changes iomap too.

Here's what came of Christoph's comments on v1:

- XFS's overloading of -EAGAIN needs fixing [1].  That's this series.

- GUP shouldn't return -EAGAIN to a killed task [1].  John wrote the
  fix [2], and Christian has applied the iomap patch that keeps its
  -EINTR out of fserror.

- The real issue is GUP's b2a72dff85fa, and not the commit that v1
  blamed for unaligned writes [1].  So [2] has that Fixes tag, and
  patch 2 has none.

- A driver's BLK_STS_AGAIN is only valid with REQ_NOWAIT [3].  loop,
  zloop and ublk returned it anyway, and [4] fixes them.

- iomap shouldn't return a spurious -EAGAIN, even if GUP can't be
  fixed [5].  [2] and [4] fix that for GUP and those three drivers.
  iomap still passes one on from other drivers, like rnbd, and I can add
  a check if you want one.

Where v1 gave up with -EIO, v2 passes the -EAGAIN back to the caller.
Aligned writes did that before -rc6 too, but it's new for unaligned
ones.  Without [2] and [4], that includes the -EAGAIN from GUP and those
three drivers.

I've cc'd exfat because it sets IOMAP_DIO_OVERWRITE_ONLY in linux-next.
It looks like exfat only gets patch 2's new 0 after a failed truncate
with errors=continue, where that write fails with -EAGAIN today.

This is on top of v7.4-rc7.  The bots tested patch 1 alone and both
together, with reproducers and fstests.

v1: https://lore.kernel.org/all/20261210190441.31702-1-mason@kernel.org/

[1] https://lore.kernel.org/all/20261211065803.GA27134@lst.de/
[2] https://lore.kernel.org/all/20261216185153.1391-1-mason@kernel.org/
[3] https://lore.kernel.org/all/20261214065427.GB7743@lst.de/
[4] https://lore.kernel.org/all/20261216185153.1409-1-mason@kernel.org/
[5] https://lore.kernel.org/all/20261211070000.GB27134@lst.de/

Chris Mason (2):
      xfs: don't retry aligned direct writes on -EAGAIN
      iomap, xfs: don't retry unaligned direct writes on -EAGAIN

 Documentation/filesystems/iomap/operations.rst |  9 ++++++++-
 fs/iomap/direct-io.c                           |  4 ++--
 fs/xfs/xfs_file.c                              | 19 +++++++++----------
 fs/xfs/xfs_iomap.c                             | 16 ++++++++--------
 include/linux/iomap.h                          |  5 +++--
 5 files changed, 30 insertions(+), 23 deletions(-)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
