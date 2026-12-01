Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125670;
	b=XGiimO3OXqdbCCZmfW660xyWgSPX67KMpeWdTxhcI44bsQmrDqPs+D/DeqKGkjTsLLK6
	 zjlTTrWYJKkVb91yHXoCt6FL51wxc6boNQYzidKzjM2l6scUknX2a0bFin+hK590mXKXD
	 arm/B/fbldYoeu44qMhmZ5WZAWmBAKuCb1J7qbeFmrVhneV+IK22KIUMgNaJ8XjFlktjI
	 FnOXNUa37i5NOfKQFVRWZ9e6zDRiZiIzpBiVw9yDVXm8p7dE7kIdYg64XQH72mwLoiwYj
	 nbUP44MZr8tJ6stQyd08MfeBu96yTvAJJ9dIKsI/wF6yK+C160yHiTp5+bDmif7P4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
	b=2TezU0bvqFwr3+98AL+8oUcpTrPFWOo0Hz9LgrrTHtYT3lfvLdVMzCCWsIXgyIy6QUuJ
	 1JXSsnPrheiuuuJVht/h1qgzpvY+LK5g3dmWij6yhLqF9g79kipl3syIn3gW/u52XiZfR
	 KgfLPf8YeyqAXIa/sZUgHUARAhGRR3dMtte48Q+2mWYyoXwgh/Q17ohbkYuoh+lgrqNFe
	 1PMQLK4HSD/VcAsE5ADPuj29iCU0F6tnG3+sBzBF1/HufYZ60jT8kbHBzK8XHex1jvhNv
	 oujfVC1ljfFtWwKaF29q9dww+TDt08gu/Y4++sDnEjqWau2avELCh3VuXyrX8jLzSmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F33606A325
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 11:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F33606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso4484528a12.2
        for <linux-xfs@vger.kernel.org>; Tue, 01 Dec 2026 03:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125664; x=1796730464; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
        b=SRRvvVzbMTTQMgiEYKpul8pV4WBAnm2WgTISo9SDbQ3N51IRacH3dvHmq8atMpXpha
         F6UdppYESCJpOKVvR+HjbiwuwIGciDL+O0Ew2rb7ZeOPqkM4xpDzyPoTozhiERsaEQFq
         HrShbU3VrZ0NSQvZVxU/pL26TD/3IA9oM0zeG1FQPAeAKbVnaFx4w3S4w4IQ1volnihv
         Cvh1NMMTn4IwM0099aPuesc1TUKcBOO2AsrZ+ce+H1bda1tlY6jhqrXHcjVwlkGPsEU9
         1sAm/wdeZ276niULKlpvNsG8HNce4FN/uWodYnalZx8SiIlS6+EsQ7iqyRzpG4P51VTh
         PA7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125664; x=1796730464;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
        b=z4ictfppRodT2A5h3JIy19qQGW/ifsgsKM5Nu4NFFJ+XcibprxR1ZLb+JBk/IAsTtT
         MMCzVUKRysV1nt1llL5PtpHVzkDqX4c6x6hCgMGD8l63+wybEnDYF/3jhBNTyxsF/063
         IQPKTR4jMkwWJv1jNtzrlEO4r4WLst8Lw3m3O7cjC9wnX1QR6DaEXglV+SJ5OVjfPPnk
         ieGjYlwtfZine/HZasNgNhFEy2tKVxkTUFoCQycRBUHzKxCYTvPxkDTmA8CALaK0vgrQ
         F0CiH5b+RPMZKwGDz2s8D1TaUIFcZ+HEi+3tv6KidqzQWrjpLY+MWiCzaUy3eMZECXJE
         NcuQ==
X-Gm-Message-State: APuU4Z9Kd/ETc3GUHY5gwzg3tqYqs9Z0LyjNwr9R88+tR0izA3MVPShZ
	LgvAlSUZD7BU9D20sefrEt5KDCYli7fFsILs+LRpt6+Oe3D/ZgzpsxOB
X-Gm-Gg: AZFdTZeeoWa1SK3nH2iOL6UTVJz1mxnS9So+4mAxmUg+ceshMvetprtaj+Va9gX3JrY
	ZOvXQN7mJMRX7aMi+4imUdHyozwUp/vHHXQAk7+qpriDwJBLMt5NbL9CDhlkuGup7V9EzGMB/Av
	GHX/tI3/Q5dPcRP5l91DHi3sz9cPGbuxDxaFLebOEFFDmK3CiY6UFLZbVstJsUQ96VGVLIn9nU4
	wNaFjYLzJDIPYDp679nG5tqlF6xuhdZ6CgM82B/Y03Yhji8yDz9267vZoc1PnWM0Y5yf3gP4xgF
	M6y0xqfcfOf4R7nSbgWfS6ZU/3IKGkihO5jG6fM/vGAj4l39J/cBEBfX8pf+hrVQRQ6AzuRPg8I
	1PuvjungOQtFe9Cub1HOog2Q1O6fqc9cjdqqbZuBDrZFT+XQLrIFsswPn0BS0raf/2y7Vng8RGI
	VUi0Io3KCbxv4mUcD0agNZf+YzYTe2nuh17TnoEtPNVtJ6NkIC1Iz2SC8B8Tfy7rZJvHyScsFcg
	ob2scfk8gqGYayxcM0RSh0DKO7asoI7/xRj0loxG75afRE6unBpvbw/Xafh9xI0EUnhS4T8jFWb
	XMvJtmbkrpj9fPljjqRSkccq38pJ2WADKr3ssRlaqCKOdMY=
X-Received: by 2002:a17:903:607:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f03f17d1femr244634545ad.16.1796125664274;
        Tue, 01 Dec 2026 03:47:44 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm179690105ad.59.2026.12.01.03.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:47:43 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, cem@kernel.org,
 djwong@kernel.org, kees@kernel.org,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] xfs: fix slab-use-after-free in xrep_newbt_free()
Date: Tue, 01 Dec 2026 19:47:39 +0800
Message-ID: <179612565993.8180.4618957562824780414@gmail.com>
In-Reply-To: <aw6MR-oAfzOE5HTg@infradead.org>
References: <179594961807.35052.14164978078383342786@gmail.com>
 <aw6MR-oAfzOE5HTg@infradead.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> So the condition here is not "is the file system shut down" but:
> did a defer_finish fail for this chain, and the logic needs to represent th=
at.

I see... Would `if (!list_empty(&sc->tp->t_dfops))` be the right check
here? Or should I add an explicit flag? That would make the change more
involved. I'll take another look.

Thanks,
Zheng
