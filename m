Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543931;
	b=VxSZ5rB5b5gy/VahB28fUavfVyRChNpkU+OSz9csShjBaxG/w/edK6OiH46Lsz0WTIel
	 40MfusVGA9lCBZxxdih61ovRd4bKIQB+B9Y0XZygofn1H8mGb31FNLAHIhp1wpGqX5Bth
	 4esInFxV7zL2WsifTwRhRLkvv3NwEbApkDXf3FnW0/45Lg7MF3/Wb3am04+v8RKWmRVj2
	 XHBcetyoo7yEKpt/sxfBgYaFCayj+F6qsUJrwG/NLRSCDLw4+vWh2L5FpIDrzrwW5DQC+
	 VKGL1ap/7tG6K16pyNo5McCN8cUNmfq0NzeST84aMvRHyGSMbCFoKl2mIMYaCPCGSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=96fFkVeW7ZBwsbMGL0yLOoJPRu+l7LMVFrL0SlBo040=;
	b=Y1Chn3jVIZy2JSMwhC/qQP4LUimUdlCcis7wSx92Ee15qe1SdZDGIMk96G41nxY3hJkP
	 0l9n4BBeRKAoGz1gKQeptYtOAWgWyyEaz+z4/qztg8rWKYkw23ta72epk/huk3ZL9B5zF
	 aQqpPt5x0K7VzInxe4q5ss7eoJ3/VKlQu4Y3sjPLywqP7ZQsTB+o3ey0LSByw88cY+My8
	 lgSgqF1tb3j7g2hWLjzg9+AHAbQopBL6tIygyr0EbjyjYRg8kRKApn9C4gowBlShIseyD
	 7GS3jaHbpEzASzY2lPWgIWaRJRs/u18HAybKd3REZUz3o17KPx+0+KWrS2aSy8k9gww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LEqyrIeq;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24A3606A321
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 07:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A24A3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=LEqyrIeq
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38747f42472so3799062eec.0
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 23:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796543930; x=1797148730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96fFkVeW7ZBwsbMGL0yLOoJPRu+l7LMVFrL0SlBo040=;
        b=LEqyrIeqxvACpgoXLe7DRnWv6J0pnWixtpJ7UoSAAcuVA/EIhWpG/60R8UDD7UwWVu
         Hpmu4uYNI8CxVAO44f9anNYUMEihWy3FCp92LBFf5woKpjf0V0p9WK+sBqhEDBR0iuBI
         RY4PNxtUxtUrhQJDXUZ/ki+IegOlc/TdSWVRg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796543930; x=1797148730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=96fFkVeW7ZBwsbMGL0yLOoJPRu+l7LMVFrL0SlBo040=;
        b=cPQG4ydNl8i6OxgNdPOhgYZp1cGlC2d7ViJITVr/FFTQ6uMMfBfyGz/o4lOuUMEtkY
         eWBGzZ/6JPd0roC7lOip2qJaAHF/pD6d9KkjCjqPNUgSxWT6xWN4KQWedXFRur5Y7shy
         /LiWCMW3ACMg8/TW3wEJ53hGLfZSyUirym1Ozj++O1b+79i06KRlWvETik1Ol7cIBu8R
         4rayMj0+K49OLoUKzM8JBuaeF/uXyCab4ZRKg1PPUQjdRB0k1VNyVY7bAh5qZPyc6mcn
         zLH2nJKjWyhNXOvptbVHcu2Pn/7AgI0zRmHEaWh2E8qnaxwoPW/6U0aVAoNKGs4SpQ8G
         MywA==
X-Forwarded-Encrypted: i=1; AL+hErEeUHSltzUZmS2X2LhpOFROO/T1wQFIRjIfQgKkXYNwfjwW2vIr78TS6FthsGJgwqoc2zJY9zJS7as=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE04DTom2rqJ5ZmESV5cnu5IB3seK2aVo0VkFMiEJlXVU3fe+t
	FZY21zn93bXPtMbkEFnEC5GTOdiHGOKh5ziWTBEr0N9r5nvYEyhg7A6S5n8KDwK35cs=
X-Gm-Gg: AZFdTZfp7OrWaHZW0UbYQ7Bkfd2yaBR5Q63Y6tFdpKwIy46MgZwjddd7BR54pfv20Uk
	ifkjWKvQ6+jt/9SS7qu4fAanBhYyz/aYPmX8LVAQ9ZRMx3sU9CtqxKYjUoEc8m1rUZyG9WjOXb8
	ts+quS7RgH1dCGb00TZy5WiKJt1wWAvCbE8g9gg3xgokSFIjbi7q3n70q4YjMK5j+W6+9uRfi3D
	iTFi3YKTaDO0YSNh4pR5J3ZR4pAgzCdQzGyYJFDOxb/erwhVOtzqcJm3LDItZsbGza5q628UmHa
	1pr6gkbbOjOewXeiyYOmxT9qIUEqZynzVrQtile+NUU3bSfEFasT2aHm7qWZFtl3qVEDoThgMgr
	U43Omp1+4ldr75nMTniThaV2ImqTa0lMM0Cq04oKUucq9CRVwam0hR9L9COLvAw4c8+JPHsqqCm
	QD93gERuk2F4qUmEvJrqn2MwEo0uA4ubnyWkPYgHnLJ8eA9sn4qQNw+8zwftt2MpF19DickpkVR
	5Ew6QYuWb/K2qFYYmHvNk+oINEnoIXVy5LXaGuImeIhh+AkAVxuJaqHbh6U940JVaX2VE9bi9Oo
	tggP4M6UFWb0SGeC60R4ymClYKMa46d9LQn+agy0TnInwPQ9LJff7YgrnBahGOjD5tObc4+Q5jI
	CTFLjPQCJyAMG+8uV3OvHmiuNkxiLSro8XqSyVAzCJN8pkfIqzFyvPrMMVph/St5c
X-Received: by 2002:a05:7300:148b:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38752164a67mr9478308eec.15.1796543929719;
        Sat, 05 Dec 2026 23:58:49 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm30551832eec.19.2026.12.05.23.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:58:49 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	Long Li <leo.lilong@huawei.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH] xfs: bound the attr node entry count in the other dabtree walkers
Date: Sun,  6 Dec 2026 13:28:44 +0530
Message-Id: <xfs-attr-node-count-cc.20261206@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206074739.958022-1-piyus@iiitd.ac.in>
References: <20261206074739.958022-1-piyus@iiitd.ac.in>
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

Adding Long Li and Aldo Ariel Panzardo, whom get_maintainer.pl names
for this patch and who were left off it:

  - Aldo: the patch extends your 3df5e5aaa3bc ("xfs: bound da-node
    entry count against the correct geometry") to the walkers that do
    not go through xfs_da3_node_lookup_int().

  - Long: the xfs_attr3_node_inactive() hunk is in code that your
    b854e1c4eff3 ("xfs: close crash window in attr dabtree
    inactivation") gave its current shape, so stable trees without
    that commit may need the hunk adapted.

The report this patch answers:
https://lore.kernel.org/r/xfs-attr-node-count.20261206@iiitd.ac.in

Kapil Vaswani
Piyus Kedia
