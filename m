Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880068;
	b=a8ID6nqRv0ivkoasjUQdh7390WAlLDDigSdRkRDJATqR+R4Kcl6kYKwU+5zyatFMAPgr
	 VwJI9Il/Xwrddv02GdS3u8qhzfVQ76mHbaIqibkUw2jSVa4n2uSPW91AScyn6vLWmSSHk
	 TfEXn1mcelKNEy2rJUCxQjVWLGJEUtfE05lYlqvL6mHopBDO3+I70jPduBmQvRLN74PNw
	 Ni4w8eq7jUYK1WH3cru9sjFjL0lBVOBVH225NTy551Shbu03CMDkpzrmJxbPZ4whHIX9T
	 EXlDEAznoST9c73yA5EeAwPZV9//+YVfuhR0uLS5dDGuxh23852jgsTm+VYlb9Kz6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gTaVa6FiuWhts65LKkv/xEQNPGVSiIQXA9JzwxCWkLo=;
	b=zUrhEzkwFGevYxc/o4WVrOwcUWHXziCExn/Yzn/Caxco5AHuWbe1oSUgCi1gddD3kqv1
	 q0VvhUC/JiJDB35Ac3BijI0anvfD7PxTduxHaur1fjiLMQMoR2vaqSi1DxvfydGo2TXFz
	 hQUu316MkQvkpRL09MwHhF6hNb8Mom4qUWQu/gBaITEZnbGjGjzryBcp7OMqM79LR6y/0
	 TJNvJLlVTG9t06+jyWCxMzMKw5bg5ziCKleoh5PYbKj4Eb8Iq2aM1CS1FBbyB43oUum49
	 d1JmoNK+6PGqSItg+Lb2v+mHuZ6q6/7F6gKtTNGSRGeCz0lgHDt09ua/E2f33agZWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX+cquy7;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C94C606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 08:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C94C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YX+cquy7
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1aefd1bf74aso8838773c88.1
        for <linux-xfs@vger.kernel.org>; Sat, 02 Jan 2027 00:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798880067; x=1799484867; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTaVa6FiuWhts65LKkv/xEQNPGVSiIQXA9JzwxCWkLo=;
        b=YX+cquy7/X3Z02j9R0H9Za9uQR8jjcmsPWXb9I7ydYTbDZFysdZDg2mCwaFmeD74VR
         vThm9WMjWoSRAnnNXDz/1ZE8VAiGAgPw6v2Jz8qCfDB7Gb4o2dNTJsaedEIelhxCVT3h
         mwGUYpbamgw/FDPvO1O9d6HYETIpUWOwDsD6p8M3x2Mv0RJ68Zzft+wdhJrBnJJaiewD
         sxy9UN0SPUpOZN7wxeGSWeLA+OdRH3Xiltom+YbUc15oQdI+9Fah6oTC7Dmy3JBnF7ou
         8szxI9bqZDA7hu7CU6Zon4FoYQMHBFN2EYrY/3j27iYiWzAwdU5qo1zeS/gbJcnO+ah8
         cqQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798880067; x=1799484867;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTaVa6FiuWhts65LKkv/xEQNPGVSiIQXA9JzwxCWkLo=;
        b=dXMk0GCW7mgxMTLQJrOssolh7QIPP+sU00aoLEywUjYDgXbIGbH2EF8fGvcNV5Zjkq
         8O350a0b07mLMSWRnLOE+dJxuGo4Xb/zvqKM4wKXwhpk93+3f+7HE6qdUc+wsjiHSj5s
         I1q8XLamBPYHzDMRTAndEY9tp13lxyOeytX97SsHwizhhKI25gWGqQDTe7V0Cb4KOD/d
         jlEHgr0QqV5OaIxGj1qmJo41l5tPcAFY1Qs89qHm8AMYoZ1IUr7OF+zvTvjIRRutMKGl
         /kxb6c8fcMLl6Z2BZUafRwkSCYwRMjDg1IoyojC3akv33qDqdUlK860cK34A3xJ93gbA
         Go8g==
X-Gm-Message-State: AB4q+uFzZ3y881IdMObNzEPJFSKy+nr/kM3vqmOa+lhRCnJNVx6nGIHy
	tPPfn/qfH8BB0FlQhjgXHA+C11BfINfFwptfW873H8cD2CTuuZP2FizoHv7BKhiMQbs=
X-Gm-Gg: AZFdTZenzaW74WtDGpp54SERa6ScwRnt96MpIcRnqn33bUk+Kc5wi0v0Qvgz/Shw8uA
	5Z+4eWJkauwqB2pZn8CEsbLj62nrpp/gxMtcP+JJtRdbvRclwEyRbazuVNRvwYWgGcBUf46xWph
	9XRMs/29W9kxcKQx4JCmGAG0HbO6s8obrcEPYQhcomWaYoE9rWh4HzsJJcKB+1EQRLSukjkYjiK
	KD+ydw8lZPk+rYGeBErVh6X4343f6l6zUCeMOZgFl6xuOm9aWk7bLb8n9oqBCOGBk31h0lZqMq3
	433YOCYwf81a10qo9TxUbpNMBvPGN5d1U1h1ZzQjvgPzKOMyGoH7R80/XQD5npTU+uXqLeGNTeL
	02WhNq6y9g2yidcAcnO5emESBa8mGbjzc0pEImkh8Xr8BKmSz0ZVdeVKTfZbZJbCrqUf/xa9HRF
	FrDA+rOBHatfSd0d1u3osqPvhsvZ02zd8EhEfWYFg84xFr3X+F8A3FrqaYEN9T6CytAK/1+NpsN
	Sv0UPG6UMlj4N/rHgPuU9Q+0KbBCK7UYC3/ZvJasHh8FAgBR6i53q2ms4sabjK4WX8BkzQYwlR2
	0jZFaP7Ip5RQUmWe0KnpOuE6TUFzEgjHGNhV9M/6Wo36icDIwXj9RBFe1jk=
X-Received: by 2002:a05:7023:e4b:20b0:1c4:8bae:3c88 with SMTP id a92af1059eb24-1c8b5463ab3mr35862363c88.4.1798880066461;
        Sat, 02 Jan 2027 00:54:26 -0800 (PST)
Received: from [192.168.1.199] ([167.179.65.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm138877253c88.11.2027.01.02.00.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:54:26 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: initialize bb_crc in __xfs_btree_init_block()
Date: Sat, 02 Jan 2027 08:54:16 -0000
Message-ID: <179888005643.26716.17721733321251015775@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When initializing a CRC-enabled btree block header,
__xfs_btree_init_block() zeroes adjacent fields such as bb_pad and
bb_lsn but leaves bb_u.l.bb_crc and bb_u.s.bb_crc uninitialized.

For xfs_buf-backed blocks the write verifier fills bb_crc later, but
in-core inode fork btree roots allocated by xfs_broot_alloc() and
xfs_broot_realloc() are not zeroed and never pass through a buffer
verifier.  During xfs_bmap_extents_to_btree(), the uninitialized
4-byte bb_crc field is logged via xfs_inode_item_format_attr_fork(),
triggering KMSAN uninit-value reports in xlog_cksum() and a
kernel-infoleak when reading back the log through filemap_read().

Zero bb_u.l.bb_crc and bb_u.s.bb_crc in __xfs_btree_init_block() for
CRC-enabled filesystems.

Fixes: ee1a47ab0e77 ("xfs: add support for large btree blocks")
Reported-by: syzbot+2fdbe744a0798c3d3a14@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b32904b.cb0b2b3a.6cf20.0076.GAE@google.com/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN infoleak in QEMU x86_64 with the syzbot C
reproducer, writing the fix and changelog, and verifying the patch
before and after the change.

 fs/xfs/libxfs/xfs_btree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
index 5d1d73f99..476f51bf0 100644
--- a/fs/xfs/libxfs/xfs_btree.c
+++ b/fs/xfs/libxfs/xfs_btree.c
@@ -1256,6 +1256,7 @@ __xfs_btree_init_block(
 			uuid_copy(&buf->bb_u.l.bb_uuid, &mp->m_sb.sb_meta_uuid);
 			buf->bb_u.l.bb_pad = 0;
 			buf->bb_u.l.bb_lsn = 0;
+			buf->bb_u.l.bb_crc = 0;
 		}
 	} else {
 		buf->bb_u.s.bb_leftsib = cpu_to_be32(NULLAGBLOCK);
@@ -1266,6 +1267,7 @@ __xfs_btree_init_block(
 			buf->bb_u.s.bb_owner = cpu_to_be32((__u32)owner);
 			uuid_copy(&buf->bb_u.s.bb_uuid, &mp->m_sb.sb_meta_uuid);
 			buf->bb_u.s.bb_lsn = 0;
+			buf->bb_u.s.bb_crc = 0;
 		}
 	}
 }

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

