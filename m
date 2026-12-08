Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768406;
	b=WumxdbWU2V5dGtB5VtMELZ9+2s5ExcE1pMY63cJmQQ9FNBWFkyPzTMhl8YOY0LvshZrA
	 64o3KKhh7Ikkk5pujVcSa/5NX7B9rfjxxxGV4iirMoDEZSaN85DmpXLnLRc2XCGgVj/Jj
	 H67S4XBI0n3bRNq0cj9HAU051dr255MZAiC24ZpdZBrTQzg2t7waWIf8qqDwuopYbDTfy
	 JuMf3GibyANW9jDBcLGkYtIu3rE3Q3SpDtvGReerZ+2J9nAesnCDpI2YJRmaqud0tYe0Y
	 Pv3MRaxe1NJ+/kjdzBRaJzYd6S7YGELpjpZpmwrNRyjOMBZxCYwMx/O2dgH7YKqr3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768406;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=LJcCkJYMbbtmmASs0XPxqraIuZBpTvSx6cwosFHrUd8=;
	b=BFD5uNKnclz/jkyGXnhZllGZlkSgGPy085Fh8Za+NkT+2/W5sDPQrOOqI8mV7so/0/Qh
	 xZBrRQvOeAggJCenx6G3xQqW4G+R5y3V1t20KQvqXYl0JR9bhCNCv8FrQodmKV1YeJHuj
	 jUFPelvp4+mkig6HYwBLsbNIcWxBgQm1jIJOytxPf2nZXJNJnJ0Ctqa+pD2zUkZAgvozC
	 D0lkmXuMVM65XKFBgZvBeGP0P/u8nSnrNxs7FHPCQE8xNb1ihwS+DYXb/rAoUH9MIIecn
	 aGyWRqR/Yzzdb+KKcjXBa2aUSRTZYjkuff9UCsuFQgJtew11LiicSoGatORNTH7x5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CNXioiRI;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ffUmEeRT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7BE606A31D;
	Tue,  8 Dec 2026 22:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=CNXioiRI;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ffUmEeRT
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id B40AD202C1;
	Tue,  8 Dec 2026 22:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796768404; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=LJcCkJYMbbtmmASs0XPxqraIuZBpTvSx6cwosFHrUd8=;
	b=CNXioiRIdt6Tn6djl+NhRouyadJdYdtG3YV9vvzTRgeFzlYwUhjy78xga4f+bhBdWs/Iga
	MVEHlHYsv4w/nukPto7OC3+b3kr27LNjm8f4BMNAdOgqtcxGLsF6UEtWXAAPR7f3LqDyEK
	6FNyHo5P+fcOVLNuIbyO7ymwTFx7rmM=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=ffUmEeRT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796768402; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=LJcCkJYMbbtmmASs0XPxqraIuZBpTvSx6cwosFHrUd8=;
	b=ffUmEeRTPNq7wLXY82wXeccp6pRfu2z023dC9RlT1sRKDmk1P1rIUFfJa3mz3/5o8CHaUn
	+o7Tihq72l/MlxJl0+un/tVbwLWEshjaP+XTnvLWL+eoAtqR5LWVFbdUnRA9LUryDrQAnl
	DkPK/kU8kvYsasUuFEZU17PzxjW6as4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 75B52134C6;
	Tue,  8 Dec 2026 22:20:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id mBw/KI+CGGstOQAAD6G6ig
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 22:20:00 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v2 0/2] btrfs: always bounce direct reads for inodes with data checksum
Date: Wed,  9 Dec 2026 08:49:39 +1030
Message-ID: <cover.1796766946.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:dkim]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: B40AD202C1

[CHANGELOG]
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
 fs/iomap/ioend.c     | 30 +++++++++++------
 4 files changed, 117 insertions(+), 11 deletions(-)

-- 
2.56.1

