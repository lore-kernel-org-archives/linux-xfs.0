Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797083895;
	b=vDorYbmk9Buv5FA1gFRUHRAZignDIXFw45flgVnYBSeathwPWfzirk+nBBDfgW7f/ZiR
	 Z/Djk/GWelOsll2TspoYIVkvK6PJmr1OlfOsIpYWeBD+bTRZfPs4dK+QLFFMscVyMnGAV
	 PYw8lzxUglzxokyEIpf8+iFKqrgHzS47w+LLcYeRKN8U0QXBwI6RW9m/4RESGdvdSLpDg
	 q/lkrW8zEQca9x09YXL/0lwVgB6RknrxKYWawiB7sJUb0xaL1mV9ga3i8igX/jk8aPc/S
	 5xT5gh9CtSlCRUFtZr5moQ64ZMDfg4Vik5y/zUShko9H7Hkag1RnRBIEloU6k7wiWsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083895;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eCba3MNtvk8y3e40+Qi7wMdBYfL5ualzF7zCnuaM48k=;
	b=lJo2Dwrj4NH85v8slBIyWB+xP8Y8V8byBOwZ+hbJ2SAsX9SB1IbSxMsxs9MvMto/uIr0
	 42Qu6eIGGYdyhZ4KETBMLnxDOmPp4Uhwzz7jY1dh8HrxRFBR12Dk/kO+pSTVCFd3SJf62
	 s6V8mBXzCqD6bNj+U2JKeS1XH/P+/5UTvmDeL6Xsns2fOSJU4DwmshKxwcmufRlTW5fLk
	 wza/ppUJ2hKogHV0HB6oISNS96KuyWH9QQWBXS34Iz0GIGMvo8BBl2jN2ap2t5wNgO2b4
	 i1zxO9pFO0pvYWiSkrHhA3bXjAfuRuVtyR04FACKEPF4pN8zdS8zi8eNhWF1TrvdfKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVcpaXW7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB00606A68E;
	Sat, 12 Dec 2026 13:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVcpaXW7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797083895;
	b=vazTOrBqa5SWg+SBPdKXL4DFQo8X525qNwCV2gND19Y0epGKKmYvZDPIMe0kSXEA2SfN
	 aWQmYcKJ/ZFVhNQubR2joIHaie2EmNL66Ivu0wNqVImhZo+n4OVr3W01qnVSRpFMWZ499
	 9DNx9j8OCDk9S4YAITlO+NtvDaHeeRfsAuE1nhS9HH0ADR0LRn4wvHgc2zuPKwqP/2x0x
	 3VFjBVirswNc003It/4mYUuMFR0HnLPdWS9pSyLD+cJ7Uz6R/m8YWpy4LLNGLVKgDltw2
	 YP4T7zSZQqvUZ9lf0+zLgIgpQGuoORtQ8YlLLhmJ91U9c+PMeAPk/wWOrPfq2SQppDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797083895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eCba3MNtvk8y3e40+Qi7wMdBYfL5ualzF7zCnuaM48k=;
	b=Bo+oZ+y6baMaOuWUa9e1kvpIq3pk/LftJxeYby3fRk1oVTKdMcCgZye9eHTTbDa2rSF9
	 +WBcpvSJHHktxslUU0uM3ILHrhjREua2c2hI4ZVIoIGnUEVAo9dO6OMXG95tjImQA4RNO
	 IIp0p9jJKCo6NA/IBkumMAAciL7qBTYPrMlryqVrAFOqqOasFe6RHLLB+56PiXSBCFeNI
	 HrXs5KCB+S87se8YL0tmU5zSo0oOeif0wjUNoI0uy1LyL9x89JYRo/M8Cz79WkamMnBa8
	 hTxrPgq35Ljji8lB8ZlqnXsXMBAHJ6Y9ejNrGdbl4aDuvA5GGHf0ZBxxbV7L4w4H2AA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C6CF61F01565;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083895;
	bh=eCba3MNtvk8y3e40+Qi7wMdBYfL5ualzF7zCnuaM48k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CVcpaXW7W2FHCUJm5/wI4pezJKyz6/yd7sdIAyCrAVbMKr53IdoGSByrijB5KrP3W
	 RYT6fxzgFNY98bnqPz2kniyGtUOHjBN/wQqhxxidTWclMTnrcyTUBnKtLQrekLQgFY
	 v2xDSZ1lrHyBXmanZJcdkkCg3vIs2TjDspSmdX/34b2qUnkE8xnDt3yuqp5emC8fEs
	 d4BnHeqwIdWs5hycO+1Xv21kNpYMf5SVdETKa+fDiZkBB//WleoaOCeu+jcuZrtfR9
	 YIt1R7dNssw5BlG5cCPSmnjs9oSSp/NhhcKEWZ1V3X5AdSlScnWYhzQtNW1hhRX5wj
	 zvn9PFjE2Kmvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 53B6452EEC;
	Sat, 12 Dec 2026 13:58:13 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 08:58:05 -0500
Subject: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
In-Reply-To: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797083892; l=1605;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=wSZdZQJCnMoFLG97NhB0zKxlFVZjGGnwRufo29W4Zig=;
 b=pXUwJ88WmphBugbxIKfA47Bql5n0baPF0O0EGRwE3XlgG32Nj/D9Vkj0k7+zAfvgqJvdqRZX7
 EvQQbClgZdRC580kfQdTOvVNWdNPryJ3mXCJsZgDbH+a9Yt5RrBC9+8
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

iomap_write_begin() returns -EINTR when a fatal signal is pending.
Commit d1908f52557b ("fs: break out of iomap_file_buffered_write on
fatal signals") added this for large buffered writes, but it also
stops zeroing.

Zeroing is usually one step of a truncate or hole punch that can't
back out. With buffered_iomap, an ext4 truncate-down zeroes the EOF
block after recording the new size, and the -EINTR is reported
through ext4_std_error(), which can remount the filesystem read-only.

Skip the check when zeroing, unless the caller used
iomap_zero_range_killable(). Writes and unshares keep it.

Found by LLM-driven ext4 concurrency testing.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using iomap")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/iomap/buffered-io.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 9bf7eed9b2b8..21432a7a2692 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1045,7 +1045,12 @@ static int iomap_write_begin(struct iomap_iter *iter,
 	*foliop = NULL;
 	*plen = 0;
 
-	if (fatal_signal_pending(current))
+	/*
+	 * Zeroing is often one step of a truncate or hole punch that can't
+	 * back out, so only stop it if the caller asked for that.
+	 */
+	if (fatal_signal_pending(current) &&
+	    (!(iter->flags & IOMAP_ZERO) || (iter->flags & IOMAP_KILLABLE)))
 		return -EINTR;
 
 	folio = __iomap_get_folio(iter, write_ops, len);

-- 
2.56.1


