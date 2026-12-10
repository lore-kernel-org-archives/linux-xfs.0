Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.72.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873828;
	b=eY5/rooXm3zhc0jw9NesxCWDpV7T+8mYjgVK8ysbyvZFhcmy98fqvDUGkIBs4AKwhmP8
	 6wHCUyQRn3G7lbDx2arnb6jJt4BKdv/OJ1Ge9zctz1OQf1dJkT6acqrvtK300JdVsU9sA
	 M+sHLK4IDToP4Ns2hM7udhD25MVCbGVsteBfjvY71jM5NDNRObnhZg8Wyx3SwFD/00JCK
	 pyk6bs0Taw2XNfRtfp7hS7l3GRRShyRxRstDZ90Grm1SitBOH7KgthgD3l5nzF0eJ8Zbt
	 lG8ZHv+Ft9Iiqlgz+h4ekdFAJoRHyZZ1eczMc0Dz7YoRytNFPPieUgEQ+uNbZofKoKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873828;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Info-Out:X-JNJ;
	bh=EZUHSwbHpWmKrh1p1uYlYmJ8PhV4cQaa+3l2tKARcvQ=;
	b=kU1pefQCoJ2rFod95cEudw9exPJMoWBDfPx21wsrIIfHvsvCasu+ZZ+CuuWOtMizy4Mq
	 B9cca7W6m6ZFVFsxNU+atI+JfxGWuLIklaFYyuapYNJiNwGyo/ZANUkB1jTZEcIASkXxA
	 N1eKTEZpXeA6MKOSzgvcHdZtSLU2F8T+mfKwMvAan2MaO60kBLkT2zJJ2OOsyWXVPReQQ
	 U82pWiSKfCie1u32nRNHHWASR4DlUH1Iiwat28Pk4bfrRMSF2pM+FTlI01UB/5XXEXskD
	 7QIXqOyveia2iEojnZWS5bMifnG8qKaII8/JQbII9xnJUz/huqz91Llg/rP5KgGsc+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=VZP59iNC;
	arc=none smtp.remote-ip=57.103.72.113
Received: from outbound.ms.icloud.com (ms-2005k-snip4-11.eps.apple.com [57.103.72.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA1E606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 03:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA1E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=VZP59iNC
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-8 (Postfix) with ESMTPS id 33E0318000AE;
	Thu, 10 Dec 2026 03:37:06 +0000 (UTC)
X-ICL-RepId: 01a25e06-af70-7542-940c-a6903e8b93f0
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796873827; x=1828409827; bh=EZUHSwbHpWmKrh1p1uYlYmJ8PhV4cQaa+3l2tKARcvQ=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=VZP59iNCB/jZLDJXls5n9oOW0k/ksHDgbSbGLgD/bPWzYfmpZlIwVzloDbYL6WM+hkv+QWsuYmuEmDBQlVIDO5h+TV370ulfs/gwfITC6YwRyhUuOiV4pIjHWAvkdvUbX2kTlqr+pi/4xI/CoRcnOjLro8mDpo8gHyfox1IDY5HU0qyuPC5dhMsO5mLNKUVXUpfWwDfApmTYyIin8kDRwjxeOboI17PY1K3mTQw5ubepXKrSP0aBEpoa6HJkFk9Gj/XkTQbcv9t7v/2BGNfTs++SARHfvA1AnoqOXKW7H1I8YyxUpsXSl+vR/+ZpWsm3q646b9lfbAlj+KT1Ivj5XA==
Received: from smtpclient.apple (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-100-percent-8 (Postfix) with ESMTPSA id 0FB951800213;
	Thu, 10 Dec 2026 03:37:05 +0000 (UTC)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: fiizemanperez02@icloud.com
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Wed, 9 Dec 2026 21:36:53 -0600
Subject: Re: [PATCH v4] man/man2: introduce man page for file_getattr/file_setattr syscalls
Message-Id: <CC90F483-18DA-441C-B654-5C24643E40FE@icloud.com>
Cc: alx@kernel.org, djwong@kernel.org, hch@lst.de, linux-api@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-man@vger.kernel.org,
 linux-xfs@vger.kernel.org
To: aalbersh@kernel.org
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfX3usQcEWR5Zy+
 /8g9UaO7dXeGFvSuh0FqCEiZ+sTOXiJ1/fFMQV86z+qIwOBCSq3oEFE18bljizwqX1qtw+lmQUR
 FPf59q9TviJpVh4361OctRsZK5f81ZIPbq/obbeQIA3/JLpuaNrZkJH1Oc+sX8J9QH/1ohvNyZh
 OE6jLBK8l3qzsZR6BwCYpCJ1To7bldoAcu2naslervj13h85DurXyl1uiMstDSRPwwf+iXsouZM
 gG+iA+e3U48O8LO+qddZlLnYITJ+Rd0iAvDoKFeB8ThT7WEAjrsRt+WFpGohs1ZPVvw7bBT370d
 bhcJPkjGyOk8ru/j+r7O3XTRkMXA3xREsJf+jzgju8FJZt+2EWuiopSGgSxzfQ=
X-Proofpoint-ORIG-GUID: DTZwEZqi6nl756srRyQKC-u0cK-sH-A2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNCBTYWx0ZWRfXyn0bMXzmfUdQ
 dRXlOCvxiEvr8vA66rbspiz1BTasRZgZ7gRlRKjTTpIVHGpYuHnmveKS71DpxKlH8ryuuJufyHm
 IOK7u1DwcJRq/fHpa8KMJjmphQuFyco=
X-Proofpoint-GUID: DTZwEZqi6nl756srRyQKC-u0cK-sH-A2
X-Authority-Info-Out: v=2.4 cv=d4dgWhjE c=1 sm=1 tr=0 ts=6b1a1e62
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=USEUNg7xlNMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=51JdnUhQRHFq8RItG6ly:22 a=H7SFQoNpLJNAuO5utOd4:22 a=FARbIGBttzyj0tAlLVMA:9
 a=CjuIK1q_8ugA:10
X-JNJ: AAAAAAABzoGIS26KZS78Kfn9T6wLELlvKmNP/nybtbbhOHeGkgtJpceglHp07xo7qdR2VK
 68G/ZZHhRDrBHpsdsSVlyYJQOaysm3y88X7d6kzCt43jTDROp7nd0Uws+WDmRY7VW5rKyt
 tHXJEBmc7OYjpGxvHbK3uKBB+GEPFGBZipIZhhCvgaS4mEsCWmi/ugEUTbZ3wWBNr8ltUp
 UywfFzr04mgmp+KIb9kvfxh2ou06reIdZVjrWFTS1E2R4yb4L8oDtkMDvPof1mJ5rPuyGh
 Ct90xKKYZoD+0J7BseKT2wZYhhXZ4vRJp4R/B+lQeJ5jP282G/fZyMjNp2PCadeUJPHyEc
 Zc/iHPm5ptC81FoYbHB9/RJyvEVTJAuKRVFRnq2ZHQA3UsKtciLxQ1sw/jIFxNPk/wG8wS
 AEm1sOAdrIyMtDpXV2kyL7hGLN4kmigSuWaJRp7l3CGhODx68McUeL0zwiaU0QwXD6BrKx
 1a5Qz3x6+oRVRG8TONNpCNMK5kggu6omwOSGycOGRyjAE98VzaIxz8262tKSqEnaz4jVuL
 cqMraUWjz4lqgapBP6dPDF7lSSka2ffaA5Uqo7nr8kghO2JnHhmjtNZPA3m5CHAlJytZtk
 pO62HXiGRFZkwkBharc9Dd3Ef4y9FHYkUoe6bdNgk9Pveon8lJxmXqimz3iLImqI6aRuAz
 PxlK5+TjRdJ6uxawBA4zVNGFuxzf07HNGPsqjHaSPRfy3918yCR2LXpzp9JzWjdiQdm8hj
 qtdcFDM1RIFxyEtQ39X9G1vA5eVB5XfwJTEDpE2XXjz+jael2CjfJX/mEoFwUoAOjo7mPI
 jXIE+AIYoQiDA3kyZzWcZvHiZsnZCcxoET+LGFrWM2BIkdC1ftI5RFrOHBpIgyw++pTnoL
 5krGvdW5Ij6klI+qV7Q9U3e9ylBcR82bT7epVZSdfNn4Imypa70jCd3amxY9OgaBmo7io5
 lRxdVDo8djzBJlOLCcWVIDH+3LOI4o74ek91xKjnyAXxqhGfWoQO4HWGN5RjiU2viQTtuZ
 AYqd4iECzrDrLfAKzHx1LrM1pCPbvEg6BRZZoqYUs5zZbFqyQuC4bs4IXIugys5NlhFk8M
 +L9fzE+QD1zrdokBQQs+HiRoxcdhVXYnkSCpZS7XUVO+HVjs2+D6VNHD9UmANDeyC6DE3P
 DkBa6Ln3hRFlR+AF3Au36n0DX5tEQQ+jbYY7cQXZiiVkjWd8DmrTeBoPQwUTERlg9+zoM9
 dlevreCljblDHBeTWbqKZp2I3EQMkYRvt2T+Uo+nBKK5a1+1LWaCtOKDo3uncaHx26vLgR
 zzOXcF+2Qjo4AkZXaJ3eDlFiexvyEv


Enviado desde mi iPhone
