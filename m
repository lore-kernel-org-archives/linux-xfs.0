Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613692;
	b=sj6KQPo2uLCygITZcXwB/MEqHQ7vQ6z61GMOEt1z1XY/ZOZt2mRvs6v53tVYeHP9XW29
	 fdL/Ay84wGV1cKI3iJSBHJQaSCGLUo+JDmd1/wrqGcarY1nc2bGJTSMjUjphRdt4eaJ4u
	 csNKarQmlvBFVIDMXTdvj7jGVjedmV0Nbkm1RjR26Ee4aCLbUZ4TpH2UZuqmeYUb3sim2
	 y7H7WLw6LeqmESrSrtejEVTroPqQyO4x1UGKIuqSTYFuAR0wboPaem+cJRv/+2Q/o/GeW
	 z1gNThBqPqtRg+ZnQxjFHHI2LBp9cbu9/8au7MBEwaPv891SjKfqDOtJSZ5wnQ2Gwhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SJ03pl8awNfwu8yEWQpAs8rw1oQmcE7fn8dkxDS4EI=;
	b=hzMPlAGyBcSg5ShbQbzd0EzTnK74JKkmCx/bny24Pw4Tx3qDYtxwSXLgnpPurgVPv93k
	 Q6QyYIzLoco+D2WRovhPzI2Sw3b2cPze+A67sUDCM7s9Zrcloalv6Bd7UAvK7PyguP9xI
	 vWTDDZmUBsc97BjQ4t8r7AVvpBQft1G+zf2E/+HnFzLmulczhU/Niy3j4vPFvn3M6MDOK
	 v4j1/1eKCZn4r668XUNVHxMZZU49HxklTIJd/YCNEfRAJFjKUh1fpRm/9PRO44Wp/S39K
	 r0JJOVwoxynQYHOb5tOSWL4IWPCOnrAlHa8giKJpiJwQDrm4++gzRbxqfqDXxEASaQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fjaJgrps;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220F8606A31D
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 03:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=fjaJgrps
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so4017538eec.0
        for <linux-xfs@vger.kernel.org>; Sun, 06 Dec 2026 19:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796613690; x=1797218490; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7SJ03pl8awNfwu8yEWQpAs8rw1oQmcE7fn8dkxDS4EI=;
        b=fjaJgrpsosxZQRdL8OFxbiYou28UL136FcOIPpFUETMGALBiHuoQg4St4NgzUaaaqK
         KKQpHbgdSPF8ngHc5MKtOaRM8RuIgxhb54GwrsCYum1vHJVG9ceNoSWOlHuwIdxmQTih
         dTvTV2M0SRzXe20PGXxSlBNmQiOGwqOpnJkq8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613690; x=1797218490;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7SJ03pl8awNfwu8yEWQpAs8rw1oQmcE7fn8dkxDS4EI=;
        b=klz2J+4MZVTAn2ZqMfl+D7Ugpvk2pFnHcybJ8IeQ8kx3AcoPUisheh/UgowXxydC3d
         aGCJfRgyy5Tlgv/nSB7hbD2sooDth+173YWY3P4hqJuf61z6cjDivfjpjR78dSz6VNq/
         J9IoKKstCFe62u8pFJ1cvX12UfLPQxdApzDstSQevx5YM3YxlHEgOzaKPs0Wjf12VS9U
         7cgKLjDFqeOUTBwKikn5TZcKfARLGiP0g+GuTjcACBVwRA12g6BPw4Ai54rshdSJid8J
         dyICFCGaAcV1UYtRd1szLg7egtgyEhhtJgUmb7uk8ZaJNFhCBfxrnIsTA+zfZAR6r7ZU
         0XZg==
X-Forwarded-Encrypted: i=1; AL+hErEnEbON6oZvySaD/msL/l5x2Qh0vY/Gt3I1fOrnMtXYMBz9dSArSKdVgzs1EJilKkRp1F+3fqM0VuI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbxdMA5lpvo8uU5TPrRv7Y+v9pJlYnMoqSVbcVLM3P/3ZENE/a
	vMQO/FFLp0hRqXoggwSMs2IP+QFqoXA3/iytwkS4Oc7h9tY1vVDHTV+ZIDQshK+kG5Q=
X-Gm-Gg: AZFdTZe5N77ep4IIb/oKurexEZgHUe3p4qrmtiyIJXg8bd4d6s6HCajMj+wlIsRWaYj
	qoRiWGP0MFLAXMG5miEAUnkfhaGjsu/6POFHndPbaKBHyUEOaRfJk/Y5J/V27I9//KBs4mrM7h9
	/y+AOV2Rn2A/4V97UrJqct+wuJCVLkZX0QuPvqcmHONDFr95iHMcoDDwgWVrOwCGB6lg4ldKSs8
	s1VCLM01QGxAaTmYtD4MVrIvU/LW3TBA5xQIphq7gb+v9AIof2tX3OI9JAa0lyOwTKSJf8sM92H
	jdvgPga7btcsif7EOkuwO0WWNrFyzzzDwGNs1SqMyiYnT8lQB+7FDmZfaee4MIjzWdyMJusNzIJ
	9en41wkOQB7COJtllTo3K9fL0NWH35bV+gtQGm7YalymxMRkyrg2TbQrl0eTMDzQgSdcKpnzADU
	h8o632ZX18WplkNPl+WXhuU1wG2ni514pm/BeP/m36rk/YUo7bR4lZJewCKX3aS4FF4Hbj+HWgF
	D9VZeprpnOzKAvyC9JhzlNyl5rG9otfSW+uQRBw/KGvy1/FgsL1fFbB+PPy5j6G/ceujXulpN7n
	tDEMbu63Vdarf0o3Sds/Fi+qwo4OJ/O8QP4hgAR7BqS3pDYxSV80q5lOJRA/lcu+GSuouhtjxvK
	ORYixNu0doxotXFWGbhnTrRBVxQyC2ODbq+n3q5En/UFQ/FuvwY0m8/rkQiEqwsB7
X-Received: by 2002:a05:693c:8801:20b0:389:9468:48c9 with SMTP id 5a478bee46e88-38994684a16mr2793010eec.0.1796613690124;
        Sun, 06 Dec 2026 19:21:30 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm40742383eec.19.2026.12.06.19.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:21:29 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Dave Chinner <dgc@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [BUG] xfs: log recovery copies a logged fork root by its own record count, into a fork sized by an unchecked di_forkoff
Date: Mon,  7 Dec 2026 08:51:24 +0530
Message-Id: <xfs-log-retest-dgc-v2.20261207@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axXFWpY0WytxFbkh@dread>
References: <xfs-log-fork-root.20261206@iiitd.ac.in> <axXFWpY0WytxFbkh@dread>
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

Dave Chinner wrote:
> Please retest against this series:
>
> https://lore.kernel.org/linux-xfs/20261116231707.3625263-1-dgc@kernel.org/
>
> and tell me which of the issues you have reported are not correctly
> handled.

None.  With V2 on top of d70570cf8003, every reproducer from our seven
log recovery reports now fails the mount with -EFSCORRUPTED and no
KASAN report: the fork root one, buffer regions, inode regions,
ilf_boffset, dquot qlf_boffset, the inode buffer verifier and the short
first region.  So do four more of the same kind we had not sent (short
inode, buffer, quotaoff and icreate format regions); we won't send
them.  Logs as the kernel wrote them still recover.

Our patches for the seven can be dropped.

> Secondly: Don't make developers have to read a 300 line essay for a
> simple bug report.

Understood.  From now on it will be one short patch per bug, with
everything in the commit message.

Thanks,
Piyus
