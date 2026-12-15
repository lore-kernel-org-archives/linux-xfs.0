Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300347;
	b=sih2vvEpX/xPHCbG8J5MvqD/ij1OsgqIVGeTEdFws+kh75jvjvnF+Uu/0aN7G3iJD5U1
	 /H7j/OUri3R0gAp3GC/KTjyEKplInd0fyyd6J7prtK5fXD5czNM8osdzsIsxhRCxn6PQh
	 YFveoBF4hcW7xJBQrCj9VCsDmE6yQ/dZcVlUZQQpi+vf9TCOc8XYrKuIF4lF9R0bYcjTr
	 cOLGu1+qzBzZx6brsfei9YrWZXl0jRuMwaIiphJQGAXdfujqb9xPqGmhR40eyIFQgoAUd
	 XxdkZLNe4runH2mnBk+bGkAhTqlcKBTZTErezcw6eQQYH/lrkGGcux9NJoSi1UtZM7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300347;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WgaFe6RqBFj+H3b9OL7WKsq7i1TYYnKovoQYuQl29ek=;
	b=v3/lFLi+pIUrT+1GsHHURCjko7bdRedH1rH4M2+l6pKyfFtMySc5VULcFn+TJLtn07OD
	 qf5F658GJ+kk5F9Z1e+4rxHBaUsAHDOsRvBOPLgipT5/99AwoEsuqV6HOaTWVY8I/su66
	 hdIaaAq2ahwn3ML2DrLLB4KP85dXTeqQK2/dMdbxXEhQYH4ShDm+ybCHMCD11pzZGWUDP
	 sJFeXlXQJuiskTyiq0KgwHZLzCC0HPQZzwZ51/Q7aJ5+FtiADH/JvxHntw0t5SXyf4z95
	 3wv937e7+sYATb27h83/J9FnKrzhbCvfvUBJWTRLY+BcuZMLM92TCndiZ/c0Vb4Af2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6pVaoyr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E881C606A69D;
	Tue, 15 Dec 2026 02:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6pVaoyr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300346;
	b=sfu/OlyiDcw8TuhKBTNbIh36V46FloB/HR0PiT59sG0CLd/WdoeZzBepEGewJc6IemhR
	 fyP6p+JqOK7ZEZ71CFPSDdNnue+V5d6umtxto6TkO63Kl51y+ZLak1RD4pewk7it/1gni
	 rv/mGdgHVUE/ddy7SYOgpDYkofbs8KzeYUV/wwRooGQN/ZMIkXwJgsSPDy/bg1aVmoIU1
	 7Z4GMOMEAPXWUqmVAdXO+GybKVn09pv+HQr0BesjhG6p/s+SiGS2WwG+pzSjMfQEEqIBR
	 HPJSzGXRlTvVTlIC3GTS9drFw1w0BBOg1y3BF5759qzmfuZM171i7fy8QEZEfq5XFJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WgaFe6RqBFj+H3b9OL7WKsq7i1TYYnKovoQYuQl29ek=;
	b=mwglmasIp+VJZ4aFuwO6cuNJI7Tvm5Jjsl68ZCeqChT1QfgL9KJI6ycx7DQMocYDBcvI
	 ISlL8FyLkgn67tFliqGc26d/nHvhjfnr3Lcof/Splu7yW/C8NChJSWTnvtwFIh+ogW/aM
	 Fc9HvHbFk2sQ+XTVeyKPK5Ckhh5Tgx2McOC+I9PozMLcT+qPQwNXOQyd/KTNOjYrby0Vm
	 8biJk3UYShy7hov42jvP2lOPY+cc8JFc8HvDLFUY+SqA7UN05sMBCoK484zffgCwubn6e
	 +1wcSXsiuARzffV+Rn0J6pw8N0e54y1F4yWh99tkh0ddWDmsngyqHreYxp5UUWVY/CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B6AD1F00936;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300346;
	bh=WgaFe6RqBFj+H3b9OL7WKsq7i1TYYnKovoQYuQl29ek=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H6pVaoyrYF4UlyKLGQ6NQqLVKdkmBW6/cxKg7znQKX8o7RlztrHzLISXVgKoCs739
	 aNsGcsWMozqnuDdPQDBSlT3p3SWPJxzyOBWFyEPUSKUuDpzS7e9PfnMfbT4m5RwTyd
	 lejLkttaZjTA2qxbXd/fEg7RIs7yKx6OhukaaVrd04IiBVkEruvNRkHeRH5LvRIybK
	 JG24d4nLtyZ67+lR01SzEpMhnPzSUtUptDOi4au/n+6Z6LcS+/B+lBhVlQHNksvR1g
	 WjNMD99nTyy4E52WaNfs7AOXIEDbYPDiiPlhYlT8BOux1DvGb/YDXpL7z/zo11sqSG
	 pej9AZJ4GDfaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C94353F0C;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 14 Dec 2026 21:05:44 -0500
Subject: [PATCH RFC v5 4/4] iomap: don't stop zeroing for a fatal signal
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
Message-Id: <20261214-b4-ext4-eintr-v5-4-8472d845919d@northecho.dev>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
In-Reply-To: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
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
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=1355;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=FUpNrxf+WIMsaIpnhXe5TL0OS8qwTLj5QuANGkmNdbQ=;
 b=orD8sbsDAmH26agzWckUiQWvie+R197JBbqndKaAXIad0i8zvKWDYETK1IUuRyYmHVAB9Z6l4
 87jEt6owVeVAFRist5k/jSu8g+bF0viyf+Hmir5Uo28BJf3vf5a9/m/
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

With buffered_iomap, an ext4 truncate-down zeroes the EOF block after
recording the new size, and the -EINTR is reported through
ext4_std_error(), which can remount the filesystem read-only.

Only stop when IOMAP_KILLABLE is set. Zeroing that doesn't pass it,
including all XFS zeroing, no longer stops for a fatal signal.

Found by LLM-driven ext4 concurrency testing.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Fixes: 68738d77ce86 ("ext4: implement partial block zero range path using iomap")
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 fs/iomap/buffered-io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index c736777d7ce2..203d11f3ffb9 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1045,7 +1045,7 @@ static int iomap_write_begin(struct iomap_iter *iter,
 	*foliop = NULL;
 	*plen = 0;
 
-	if (fatal_signal_pending(current))
+	if ((iter->flags & IOMAP_KILLABLE) && fatal_signal_pending(current))
 		return -EINTR;
 
 	folio = __iomap_get_folio(iter, write_ops, len);

-- 
2.56.1


