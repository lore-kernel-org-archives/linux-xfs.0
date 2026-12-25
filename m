Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183394;
	b=hA6pvvzbyd92ZzwUMnDUBjdacuW4RW/ZUKmV+xG/Ke0LRjpBPPBzb76CpK9RQlaoF8Uu
	 jflhJlUEFBzemq6jcRdldgHMksN3haGMtQ57aBnlR8lH/RaGaGB6iaeclpnvlWdj9YRyb
	 RK2vWzCc1Q1IzoN7fqjlkU8fEp9CWaaTAmwDihZX7ShP4SpMv6qZJXnZlni98yoodrBVJ
	 fJ9k0CngFGpZ2oKrYAu6/Xuid+125ko+la3SuxkTPUz8enf3Zo7rTkMr9JfOYwEOndJCl
	 6EJ32KvCMXo3slRJr+MGXgNeYREYDz7emrNRdMIUz7P+AZ7oWw9Od0b6MMrFTib6Ycg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183394;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I68e1WvKA3B82prvQR+wF/gjI7Rzetdp9T8ISLKduL4=;
	b=gjFXk2Ra9Xw6wTW771qCp9Os37EXPenmMppsfZLuogjg1oRk9JVqeY6VvYB6sEE8AqNU
	 l5vBjn3+1zV/AOqgs/cMmWNdGgqTEJsGQNzh3ojoTtifweVVsYsKDnFPLskRuQXvF0RHI
	 4fuGPVsBdhHgOjgP/wtnx9iXWI/6AvGS9JRvv0yD5mHUbWretV9RDFT8ShnDm1Hgtz1+/
	 1bQ+88eQro99G77OTfkibPvPNHn29SsUgpM1NXr0Rr03srjCVbchO+3UsqJONoi/r0E55
	 TS8SECH2fwxXft/IAgJMBJMby6sZVJnd+lI9mNae2fQm6mVXqzVwLLHToEp0mE28Rbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYBcqYTQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1688606A31F;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYBcqYTQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183393;
	b=H7VQYW58TyWNTQmPAb2d7/SEx9BsjieuCYQ98X9V5of3WHL2iDlFm4ziF5/7YhUdyY/j
	 lYozt79Pd1+COpYfEsyBhhWXqigRTdTS44lSiAJRmiOr6XRGqenV88LbslDjuoFcylA6j
	 hfxkp8rFX2snmH1LCUsYGsSDXspcjPT6S0GPHpVhqRLecG2sGhwzVOam0NQ6puggx95tV
	 pdh1+cgNKfwhqWJGZREJknYdTTGzXGdeNFFWlWTVoym2tHv/QXOPyUbnbz602obfqL+Aq
	 jLSmqcNysRpOSm3jV2QXw3ySJWvMcVOk3cmUYOQomWHu/pJ6Zm4fr7MROVlS8ZCVvrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183393;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=I68e1WvKA3B82prvQR+wF/gjI7Rzetdp9T8ISLKduL4=;
	b=bmtXCaV1r9pt+7668myMZ9yXqX+WhY6w6+IT/oLUONP602Uv/50jFgYSdOJHaABHcRa8
	 ajr4E6RaJOvhMyUAynHlu7g7O8eV6xYXH9eRx3OXhyfXyu4kF0NdliZeB6YHmvMrZE47J
	 ZJGV8n2mEq1Dkp91ee2Pg3dM0cXfF+huQiz5cx78wMcLqURMaccZWcJlwpvRyK6iTIl14
	 YnsnOurBUCjibEXhoWq7bsiIMlpVDW2K3TyEGWaMkzq0GcerXRtIduKscJfxNGoaKfstM
	 t7oIKlqJwej1TeMbjrsB9/WKEFYDBgaGUEaOWYApibYfTlyCd9UYM+KOnTT1kGw1K+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 106A21F000D9;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183393;
	bh=I68e1WvKA3B82prvQR+wF/gjI7Rzetdp9T8ISLKduL4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RYBcqYTQNyLOaD2Bj+a33zDmVXvoCRpCkMtNVU7QhKBk0CoXes1EODZB0Z9Hq+3Wb
	 BfsLlpWYkJS9kUVyxqamgGRdUGuDvyqmrxJk/cYFjXdRuGXgCURxqLG4Hk/sFK3LrR
	 EaugIpMWeN8HjOujGANiGv4toEnzBWzHebQmFNYxmDqWi9fRBCWz9G7fAZTc4NIHAL
	 j2l3L8A3BiZMk0fG8ggZLhmGtybW40FxkswBRXNJWe66Cv1SFqC0zVqn3tEikk2Yc5
	 +k1w1rKPtQpZsSkVyQrrweIWJyE2G6T2Zes9R/yEJ/DXGUuQYF+I0kZQw/asU9CWnP
	 ijWxLf0tQo5YA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 637A25789F;
	Fri, 25 Dec 2026 07:23:12 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 00/10] xfs: fix log recovery when new writes have
 overwritten the tail
Date: Fri, 25 Dec 2026 16:23:10 +0900
Message-Id: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAN4ZLmsC/x3L3QpAQBBA4VfRXJti/IRXkQvWYEpWM7WRvLvN5
 dfpPGCswgZd8oByEBN/RORpAm4bj5VR5migjOqcqMJrMdz9isrOB9YbF7nYsHFTS+VUU5ERxPl
 U/kN8++F9P+9zZMFoAAAA
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Brian Foster <bfoster@redhat.com>, 
 Ravi Singh <ravising@redhat.com>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, 
 eadavis@qq.com, alhouseenyousef@gmail.com, 
 syzbot+b7dfbed0c6c2b5e9fd34@syzkaller.appspotmail.com, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=2109;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=tmsuSvfTiQqlmWS5zBMahmMyCDtpnaqw0jqxt9R4i0Q=;
 b=sq4OrBK/LrA86Tuuyn2W2AN4ow2pQ3hbXjgcx79if1I1aeGeprfZa5dNSQ4HhWGiOaAv9W5JZ
 Sl8I/TW098VBU4Awo+rMg3nSJYwzihYdYdCqlFS6n/2QV8Dhr+AEzHA
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

Log writes in flight at a crash can overwrite old records at the tail of
the log. When recovery then finds the wrong head or tail, the mount
fails, or it succeeds with fsynced changes lost or metadata corrupt. The
same happens if a crash tears a 4k log sector, or if the log has records
of different sizes.

Patches 1 to 3 refuse logs that recovery would get wrong. The others find
the right head and tail and clear the records past the head. Patches 8 to
10 belong together.

Patch 9 moves the tail check past the second xlog_check_unmount_rec()
call, which Brian Foster and Ravi Singh are discussing [1]. Patch 8 lets
a lost log write at any distance from the head drop the changes after it.

I tested crash states made with dm-log-writes, dm-delay, shutdown and
copies of a mounted device, also with crc=0 and 4k log sectors. The base
kernel does not mount many of them, or loses changes. With this series,
all recover except the logs from the text below patch 9.

fstests -g auto shows no new failure, except one EBUSY from umount in
xfs/217. It did not repeat in three runs.

[1] https://lore.kernel.org/r/ayPxqxMPIxFqAwrQ@bfoster

---
Daejun Park (10):
      xfs: never replay a log record that is newer than the head
      xfs: fail the mount if the tail of a dirty log is at its head
      xfs: fail the mount if the last log record contains its own tail
      xfs: fix clearing of an unaligned stale log block
      xfs: read all blocks of an unaligned log read
      xfs: factor out reading a log record header
      xfs: recover log records of different sizes
      xfs: handle more than eight unflushed iclogs in log recovery
      xfs: use cycle numbers to find an overwritten log tail
      xfs: clear all stale log blocks that recovery finds

 fs/xfs/xfs_log_recover.c | 674 +++++++++++++++++++++++++++--------------------
 1 file changed, 391 insertions(+), 283 deletions(-)
---
base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
change-id: 20261225-xfs-log-recovery-fixes-8cb924b62302

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


