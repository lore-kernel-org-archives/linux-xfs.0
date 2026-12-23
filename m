Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045332;
	b=dYDG1KxkasqtFR7gaCw29FK1vw+I5JtlIMTaUelngV4WHq4nOfTKFbT3GKRuIKU/oMGf
	 GtrDwL0tKoksH/cYU68nTfvgcDWdsKKLiIIivvC6ZsF67dPbEssimdYmHFnYZ1/giDj4n
	 K9/2EL3gv2CeOYawY64cNcsNMHVOdPaReZYmj8ID1NrOogeLAv8VjPolKAkb1F3GSYjCW
	 JJMvb16WbonUvxM87kUlvtmYA5tvBpBA8ARbK3lIQk9xyBh5IA3WNkmSyxeRlbYxJAukM
	 Vk6tZRm6kNBItRwqGr/YcZpjWXXdkSRwfY2yHlo6Ldye9/qoMu9qTleh/ypjurxChVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
	b=fD/wJGTldm+SARO7qPCtHXfC2e+cXMz1g2fSHADYE8F6iuXRFMS+vB66P+b1Gq5msAi+
	 YyNDVO7SYkutbzceP28lLaiz0THDm23wQi909wwbEH5jSA2/4sH7cQDJYV8pM2EQUd4bG
	 TytHCH8Yf531qSPltCZ0OgJWssLSTtIdHrRKD/8ejdV8FNDZhq+Go+YxaKQ4DlDYNcOcO
	 K5/qNcs+wA3lX2Nraz6s1Ka5u7giLMQtthJjsBETUYQOhGIcVpDJ08WWqSiIbrfi13e2b
	 R1N8ybcrn+6bqSscTxOieqJIBp0UeTBwARKLLV5wooT62htOe1E79ZUiu2V7o2C0lyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAO10vnW;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA693606A334
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 17:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA693606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAO10vnW
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2784849c88.1
        for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 09:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045331; x=1798650131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
        b=FAO10vnWMe+HXEz7b24IrXJVmMANsjPV7Zksmr6qmku8w8lYPUpq1QNAC4cBmvbkMa
         I3Oy9E6gP4r/cJxJknWSDAR8X+MRwWZlVcrup8q0q/m9VQF34BNpwPtmENGeyZdY9ZHM
         43MP8XswDaRJrFVePD7g7QsIeK8QKMF4rMjEalL01hyT2AOMU1xDMkYW3j2y8S+8JCMS
         5AW6CzJpxJTJpSsDMesK5tbHa+5LinHi1nghi+3i5bxqIhxghxCnIXi3Pn/VtiuMxQkS
         5naN4fN+iUOuD3zDdXGqW4ODTpIhojoOlqiE+OBjVFmHN1zyI5IHkbZMTPsYJe5hPrGu
         MIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045331; x=1798650131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXHE4NnGUMz1FjChxpwON3iZVZiLq1Z9CU0AKeY/ibw=;
        b=rBy3jQeLsZUqWbazqVzvGXzQxFEPZCouvipY/rCXHp0G+/9WcWIfgFUFZ1GKY649Hg
         Phxkzeaz67nf6GbChfFck1Ccc5s8mUKWewbFmGezlEBeT2OOE0jZQtbYkMEIpR5aDu7+
         rc6DTc6CfSz5VzLJDRCqM1jdwHg72j1JOipbVWrshPkusjMIhUsV35aQsNizA6kPT4Qm
         4MJAo95m59c/toYyeugYlVUvqj3B39vMD7hllZCMOGf3QroKCu8Pxe3t46g5alLM9hm4
         HUpuLQ4fcGoZrDxUPdQa+SN9dowylX9ZlEIg24wpXBL5nCEyTvpCSxww29zY4LNejCPH
         aAgA==
X-Forwarded-Encrypted: i=1; AL+hErE7TP/OUJhRQf7ef1sMZFG3W3LgAjMjhPv9Go9zgJhfHMMRcDR3cPIDjE9+a8pBcxvlFw+yd0Ml8ik=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4LleSS5zksTB9JnbgFx3lmImwi91Zyvw8Sand4O7YMebG73od
	UrZPakBt887uppdPsgQDQdK2b6PqSEtyPjdG7a/Y8JjWDu6rr+/5On2jV+Bv9jZ2/qAQa/G4
X-Gm-Gg: AZFdTZefNTxxLp5s5fdM1dHhSXNq6GrpPN1uHtg9rum9OyjgRyWvoXPWS0RZq1KMJkw
	N5VieGaH/Uwd+21egR7cjNL5yVkpnpNuadDYb+qJWcRxzNmZ/bDhhCqqTIdX6RUUZI0HwIcP/6t
	e+T3JsZlWztixr8HXJDfm+l8tGG+35JYqNo/IqUtSy4ul/92tK3fBMhp3QjdC5ukzdaOBUfCYB1
	fY1xy534xlSgh+PJNG90mFwKSD9qJWExg3Zq8X/awNPpcNdxQQo+H1MvW0KVxyWnvMGk4796XvM
	7VhNUU9+5iIhdGXhVZQ6QI6ZQILa6JKzZQ+GnsiHfTreCUibtQKOJ/tsthGImCNU2N21G9mWylB
	Ggslfb0/OmFU8GvluXX/Ws9ZckcveO+McRpmmjbr4fa2mY4Q7Bt6bGlV95UIi//Dz+E6NMQRk4r
	0FFenxnc9WWRdaItL5pduYExlhzjobH50akfdmiTqSWk1oOuQKKIyEzZB4Od+OnwtTTvlitezsB
	NcSFyy2/FMbGzKdPzf3cSDmBMcYLIrxP+IINGWRqXuNw066AEdpiS+SfE6lYCAnJOWqkMamjuV+
	5sod8Edr9HoU+gmRYdFDpdo6YaAEf4Z/K6DRnpapMSwEDkUdXOPCNa02//jpcOTr+7JXkYdy3uX
	5tj4ZBBnRnnB8W9Y=
X-Received: by 2002:a05:701a:cbdb:20b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c9b8f0ccf4mr5658973c88.17.1798045330644;
        Wed, 23 Dec 2026 09:02:10 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm41530175c88.12.2026.12.23.09.02.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: dispatch zoned write completions from the ioend
Date: Thu, 24 Dec 2026 01:02:07 +0800
Message-ID: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

xfs_end_ioend_work() decides whether to use the zoned completion path
by re-reading XFS_XFLAG_REALTIME from the inode.  A zoned buffered
write drops its delalloc extents when submitted, before the real extent
is recorded at completion, so xfs_inode_has_filedata() can be false and
userspace can clear FS_XFLAG_REALTIME while the write is in flight.  The
ioend then takes the non-zoned path, losing the write and leaking the
open zone reference.

The zoned submission path is the only one that sets ioend->io_private,
so dispatch on that value instead.  Also reject changing the realtime
flag on a zoned inode while a cached open zone indicates outstanding
zoned I/O.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 10 ++++++++++
 fs/xfs/xfs_ioend.c |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ea40d7e 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,16 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned writes drop their delalloc extents on submission,
+		 * before the written extent is recorded on completion, so
+		 * xfs_inode_has_filedata() can be false while the write is
+		 * in flight.  The cached open zone keeps the inode tied to
+		 * the zoned device while I/O is outstanding.
+		 */
+		if (xfs_has_zoned(mp) && READ_ONCE(VFS_I(ip)->i_private))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
diff --git a/fs/xfs/xfs_ioend.c b/fs/xfs/xfs_ioend.c
index 900e959..03c6ec3 100644
--- a/fs/xfs/xfs_ioend.c
+++ b/fs/xfs/xfs_ioend.c
@@ -284,7 +284,7 @@ xfs_end_io(
 			io_list))) {
 		list_del_init(&ioend->io_list);
 		iomap_ioend_try_merge(ioend, &tmp);
-		if (xfs_is_zoned_inode(ip))
+		if (ioend->io_private)
 			xfs_end_ioend_write_zoned(ioend);
 		else
 			xfs_end_ioend_write(ioend);
-- 
2.50.1 (Apple Git-155)

