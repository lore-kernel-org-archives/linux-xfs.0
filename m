Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980599;
	b=sHlBM4P0PcwHlhmD9gPBMTX3r4lXqp6vP0Ixk23ggv80vBCWY19lfx56UuyvUi6cxWSw
	 EIhwMzx5kMZcOEF88BXQ1luWua3jbC5WcOTbMQQUNdYgRGobpgSyKf54519ufqkYFzR9i
	 IDRHgEhV1H7eFoi2jq2uHKk8Qnv57ghTCRcSuGlnzl2JVQisoRqPoUGfxbkZGbAu3WHn0
	 wXFzGqw1ru0blroxf+Er8yZgJQ1KYKfyQfdC5CjXQhu6r1RZ0fIE7jjTS6Rwrn6zxfpwP
	 zla9fXDzfFm25onsDxugTGBkNORIzz10RRy+T7MF+JMxdNP9mNrl+QdlzRcqBRB9vLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980599;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=/QC42rDGNPPOZNF4+xnPJqDHseIaWlGDmHlBN7cbZIc=;
	b=yb3BJu1cQH0snvoywnzD3S60ohstV5nmBmCpKYubWmUH7sKRXBC1giZfATCBXp9TWPhM
	 wYcsNNIAcSy8en7f2kQM4A83XcP5nEiX3YlCJaYevaHLCWpaf4cu1LcQIuTJ76pKoIJxY
	 Ph1kt5xr6eUR2f5GwdoxFRidh4lUhDYleSrnr/MztOb9mZFR3LRUhlym8W2S6ZLlTwIiU
	 5Lfr6EsDTcY5g6kCZSGzyxMgo/9UeAHp6LAhyLqrRKCma6wu9hOnI/sxh1u4fooE/q6+t
	 wpvf75ELOFkVx36Kcw4QKtYYG1l7GHNvAvtz358ev+1ppjGaJaLPFCXPYU7fr3pig0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f49yP4x3;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f49yP4x3;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843F3606A31A;
	Fri, 11 Dec 2026 09:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f49yP4x3;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=f49yP4x3
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 154A922027;
	Fri, 11 Dec 2026 09:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796980530; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/QC42rDGNPPOZNF4+xnPJqDHseIaWlGDmHlBN7cbZIc=;
	b=f49yP4x37ee+QfdO23Jb3n0HuyummMauCY0kmyz9NR4qL1gRp+zp1j+6wyYkmpX3UXYsMr
	MXy/0Eiyf9TRvWOgWaDAup662TBFvJ32W+ee72AGwPqaZ0hd5DukVVIfLRlWoisr0hYix2
	L1vaw5Bb17kO0t+Ut1HslEAhNy1UPvA=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796980530; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/QC42rDGNPPOZNF4+xnPJqDHseIaWlGDmHlBN7cbZIc=;
	b=f49yP4x37ee+QfdO23Jb3n0HuyummMauCY0kmyz9NR4qL1gRp+zp1j+6wyYkmpX3UXYsMr
	MXy/0Eiyf9TRvWOgWaDAup662TBFvJ32W+ee72AGwPqaZ0hd5DukVVIfLRlWoisr0hYix2
	L1vaw5Bb17kO0t+Ut1HslEAhNy1UPvA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5F4AE13533;
	Fri, 11 Dec 2026 09:15:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UjGPKy6/G2vNLwAAD6G6ig
	(envelope-from <wqu@suse.com>); Fri, 11 Dec 2026 09:15:27 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v4 0/2] btrfs: always bounce direct reads for inodes with data checksum
Date: Fri, 11 Dec 2026 19:45:06 +1030
Message-ID: <cover.1796980162.git.wqu@suse.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

[CHANGELOG]
v4:
- Simplify the fix in iomap_ioend_unbounce()
  Follow Christoph's advice, with a minor change: only call
  bio_iter_iovec() after checking to.bi_size.

- Rebased to the latest btrfs/for-next branch
  There is a minor conflict related to the recent direct write extent
  size change.

v3:
- Hardening iomap_ioend_unbounce() to handle error cases
  Now iomap_ioend_unbounce() can return error, and mark the original bio
  as error.

  This is to address a Sashiko review, which is focusing on cases which
  is impossible for now.
  But still, hardening that function doesn't hurt, so I go with extra
  error handling for the previously WARN_ON_ONCE() branches.

  But overall, Sashiko recently has a much higher false alert rate, and
  are marking existing bugs as new.

- Add a fixes: tag for the iomap patch
  
v2:
- Fix an out-of-boundary bug in iomap_ioend_unbounce()
  This is exposed by Sashiko, where previously I just implemented a
  btrfs internal version of iomap_ioend_unbounce(), using the same
  iteration code, and Sashiko reported the out-of-boundary bug.

- Use iomap helpers instead of implementing everything inside btrfs
  Now we only need to clone the bounced read bio into a btrfs_bio to
  submit.
  No more need to use internal functions like bio_free_folios() and 
  bio_alloc_bounce_folios()

- Reject NOWAIT reads only for non-hole/prealloc reads

- Also check BTRFS_FS_STATE_NO_DATA_CSUMS

Unlike XFS lazy bounce, a failed checksum verification in btrfs will not
only output a wanring, but also increase the error counters of the device.

This means a false alert can have long-lasting effects, and in the real
world it's not hard to trigger either.
Just a simple Windows VM, with cache=none libvirt option, then regular
usage will trigger the warnings.

Between the slightly dropped dio read performance (~7%), and increased
error counters, I think we can accept the performance drop.

Qu Wenruo (2):
  iomap: don't rely on bi_vcnt when copying back bounced reads
  btrfs: always bounce direct reads for inodes with data checksum

 fs/btrfs/bio.c       | 17 ++++++++++
 fs/btrfs/bio.h       |  3 ++
 fs/btrfs/direct-io.c | 78 +++++++++++++++++++++++++++++++++++++++++++-
 fs/iomap/ioend.c     | 47 +++++++++++++++++---------
 4 files changed, 128 insertions(+), 17 deletions(-)

-- 
2.56.1

