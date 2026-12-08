Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772736;
	b=Aq2fYHTj6LXF2OZn9mqaiTMTznjcaMwewLg5JnYsA0XM9F0sh4z1QA8avL4Jz982VDR8
	 B7RZJaO937juTuU7m9sPs9rip05ZkEqUprXDYev0Lj49RD+8h95hwTgi0PfeWcm5wm0HX
	 Elo6qavMtqXX2mQyRyYaf2xphwhFUlVik52eS2Nzlm+NlpMuodwZRByzIXkMNq4OEp6Uu
	 cSOb1TLWh0HTQ9i9ieyL35AVezVLvaLciX7zsrDxVNSmT5ZNI39WVirh459MpYo0rDFNE
	 0F5hFCdPtZBtCwI7YvxIcZgFLtPTTnwWVbvjFym/INvqfiXCM3Mvx9yEEOgJmOBM8Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772736;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=V3XnPo+tb4Ww6857eGDkTTpaCl1D6g3YKHsEmsVx+fE=;
	b=jL1c36QU255OqI12QPqeZJh0P9gZclrzL0vGjQWHs1jTGah/vuqDUTLmqqyu8LyTi7LN
	 guqDV9ivLMUoszhvnU8nzhsC6YqVnKTcEDJEdRfznmeY/HP8DWhJLT26h00iRiHTim3gg
	 eDfgRG3eRrgRi9LmVyBlNWqIUb5imAzSWfHGbn5ZEFuJZanXZ5sn1aMqVeFz57Ihtf6Wj
	 dt1qRO/3Gfpk9zbUmOZfVP107vUXi8lTKixQBnEnlQUmC9m4R+aborjLL3Fbnerj9wB7h
	 UsTmOcLyJaecozorzgeSIaSgg+EOdvlZjKS9Jd2WQrgj9FCc0U+0ZvSf1doKJMZEMBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dXuQdDWe;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dXuQdDWe;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DB2606A31D;
	Tue,  8 Dec 2026 23:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dXuQdDWe;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=dXuQdDWe
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 72C161FED8;
	Tue,  8 Dec 2026 23:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796772733; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=V3XnPo+tb4Ww6857eGDkTTpaCl1D6g3YKHsEmsVx+fE=;
	b=dXuQdDWe8cujnI/iOyhY/gKBW+AoPhF+5SALbVslE5zk+vhIfsJd8vry0bWwZ17fdFUb/i
	BiAwR9w4+/YdiWONuHPPglbZxV1D8tN2RyIY0nc3zyRau70HT378/o0mvmV3dUm7/MUTiw
	T/uISKVS0l045DoRpJ2gir4BFHTjS8s=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796772733; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=V3XnPo+tb4Ww6857eGDkTTpaCl1D6g3YKHsEmsVx+fE=;
	b=dXuQdDWe8cujnI/iOyhY/gKBW+AoPhF+5SALbVslE5zk+vhIfsJd8vry0bWwZ17fdFUb/i
	BiAwR9w4+/YdiWONuHPPglbZxV1D8tN2RyIY0nc3zyRau70HT378/o0mvmV3dUm7/MUTiw
	T/uISKVS0l045DoRpJ2gir4BFHTjS8s=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A9BA51339F;
	Tue,  8 Dec 2026 23:32:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 8vE+AnuTGGvrfwAAD6G6ig
	(envelope-from <wqu@suse.com>); Tue, 08 Dec 2026 23:32:11 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-btrfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3 0/2] btrfs: always bounce direct reads for inodes with data checksum
Date: Wed,  9 Dec 2026 10:01:51 +1030
Message-ID: <cover.1796772463.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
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
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

[CHANGELOG]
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
 fs/iomap/ioend.c     | 44 +++++++++++++++++--------
 4 files changed, 127 insertions(+), 15 deletions(-)

-- 
2.56.1

