Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389965;
	b=UCdtRCVseSJqjR5UmQV2kZl51+8gDVEk7qi5MbqbdS4IMf3AM+G+xQKhkl3/mZA0dSGb
	 qOE1bjPjSeSufv7VoMd1YoOKQ4vHVfXIbwrR6O9fudXni6LjooaM5wMUSiBA82OLdEJ7i
	 rQj7xxjqJtMqGO/hZep2CZkmdGWX0ru9htWu2yIO3bjJEAYjbHs6unS52oqsznFr2n46/
	 /x3K8oXKhk3vutKRrr3w6BjdIe1wkv6VD+771Rkb8ogTgvXNTvjboGuOZGJryFsGN995s
	 xRvCCtHn4EdjOcf5Evke9d+8Ix/j7li4tk2k8rqVVFPj/vPibee0IwTFO9p79REOSqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389965;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=6fQBNn7zhRiqKb2Gnz/wsyJ98BraFPo+kkouATsINF0=;
	b=PppRK2Cgpi153peaVnS+s5v7DlVd1JNAx5pPx09zJ1R8IYUuEjT1EukGi1K6uk/ezr/z
	 cOHOvJKzzvYe8O2wLZtF0P5aDU+Tb9LUXroex/le44wI9CVLtNyLxyaNW3zzYkqPGwBao
	 bJfyBoxRLZfNZqSrJ6GVOQjZx/SjkFaA6J3i4J37i04iuC6LjJjyPxAn59VmUFOrluBwc
	 vMVyuMwGo1BheOfCBfY+8abntWQvAApt3ih8IWYJNdxXdz9EViYOxdKGH+mM5GgeB/7OP
	 opl3N/B56xm4L8ZO73wAqNg9DvzC4j6J81ouL8EjHdVDZpIEJYCuO6lIzQ6I2UIoFKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BEfH88hP;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C6C606A31D;
	Wed, 16 Dec 2026 02:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BEfH88hP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=6fQBNn7zhRiqKb2Gnz/wsyJ98BraFPo+kkouATsINF0=;
	b=BEfH88hP6nVfySRC/QnBlH37V49kTu8d1sqI/5tDfpwKQiGfXkpzzZjRoouUbG
	3RWUSj/p7db0qdMr0imRHr+TfpnftR6rWtEdaRa9PQ3jObQPq4Hgsc/RBxYITk/k
	0YoHH9xvyIUkixK3KOkMm5E4EjYtUgDboqjo4TT1Kh7Nc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDHI2xR_iFrpjAaPQ--.36796S2;
	Wed, 16 Dec 2026 10:58:25 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Eric Sandeen <sandeen@redhat.com>
Cc: Shida Zhang <zhangshida@kylinos.cn>,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Brian Foster <bfoster@redhat.com>,
	zhangshida2026@163.com
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Date: Wed, 16 Dec 2026 10:58:25 +0800
Message-Id: <20261216025825.1566940-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com>
References: <20261208084307.33860-1-zhangshida@kylinos.cn> <20261215140236.1182707-1-zhangshida@kylinos.cn> <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDHI2xR_iFrpjAaPQ--.36796S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyrtFyDtrWkZF43uryfJFb_yoW8uF48pF
	W3Kr47Gr4DK3ZIg39Fqw1UGF18Wrs5JrZxGa4kW34q93Z8tr1Skws5tryYq3srAws2gFyj
	yrWS934Fka4rZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UeMKtUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5xH2A2sh-lHd0gAA3p

On 12/15/26 8:02 AM, Shida Zhang wrote:
> GETBMAPX reports a file's extent map: filefrag, xfs_fsr defrag and
> imaging/backup tools call it, and on a reflinked file it must mark which
> extents are shared.

The "filefrag" and "imaging/backup tools" wording was wrong on my part:
filefrag uses FIEMAP, not GETBMAPX, and I shouldn't have named backup
tools without a concrete user.  The callers I can actually point to in
xfsprogs are io/bmap.c, fsr/xfs_fsr.c, scrub/filemap.c and
libfrog/clearspace.c.  You're also right that no mapping snapshot is
atomic, and nothing here should be read as blessing backup tools that
depend on that for correctness.

> Is there a real-world application that showed this problem?

No production report, and I don't want to imply one.  The workload is a
whole-map walk over a large reflinked file -- what xfs_fsr does on files
with thousands of extents -- where each extent currently pays a fresh
cursor and a fresh descent.  If that doesn't clear the bar for an ioctl
used this way, that's a fair thing to weigh.

> It does hold it longer, though - have those effects been considered
> or measured?

Measured now, since you asked.  Single-AG filesystem, an
allocation-churn writer (create/write/unlink 4K files) in the same AG
as the walk:

  control      p99 209-244us, p99.9 1.6-2.7ms
  batch 16     p99 219-225us
  batch 128    p99 216-256us
  batch 1024   p99 215-260us

p99 doesn't move at any batch, including 1024, and the tail is present
in the control as well.  Happy to rerun it against a different writer
if you have one in mind.

> I think that "cursor hoist" should probably be proposed as its own patch

Done -- split exactly that way: 0001 reuses the cursor/AGF/empty
transaction across the walk (3.0x contiguous, 1.7x scattered), 0002 adds
the incremental advance on top.  The incremental walk is also no longer
a second implementation: it's the shared core, with
xfs_refcount_find_shared() as a one-shot wrapper, which is what Brian
asked for.  The diff got smaller, not bigger.

Thanks for the detailed pass; I'll hold v3 for any further comments
before sending it out.

Thanks,
Shida Zhang

