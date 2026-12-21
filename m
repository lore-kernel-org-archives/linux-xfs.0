Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835454;
	b=K0TMwYoIyDu1i/CHywDRvyWMVIDA993KDcPTktb8uOeMkQDWDhQeZWoTtDN/NL95PypT
	 m29zP1nipMI/Tedom2RXMP9scGeZHUK0rDrk+RJJ6EHdMfDi1MpU+UZlkcUFIBcctuRS4
	 bJD04xn0nRpk73F7+UxiVIHa6ziQzwoNffT87Cl7F9DFO8qoVHYwyrM2SDAXW7MIilxcA
	 9gkfjiZ6H+XSoJEjj1me8GIfIHmD8cSTFF17s2PY4w1A8tfswdwibI85O3CwaK6gceVzh
	 nDO4foNmxVvm0zrunpY71quBGgdHGkpTNlhQ4wFb9gcCEXOZAsp2H0iuRm04cRm00vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835454;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xfJIJwWwikRqrG2VAr4Oi5S2dYrq/j/WiWzZIcPArY8=;
	b=PSXFu1wmmdy5saJ6PkF1P1lLZdNfFy5qSAtkzJxLxU3DZbEtakNkP/ZqkzpWUpxjNd99
	 Y/62vYNoeLuhDc0FlTqLn+/Qy9jhtqw5RP9Afb28uUOrYPDxsfJwJRA0nZIjGfQE3DY+L
	 QtvZgvBGPKHN0JI0869NzQmYhWD4aTPYLBLilenWvfykZ34RTMHsnzlHygZgGQq6+XsqA
	 lUO5XuVkwFf8t7Xstz+g66bODSbO44SObA8fsaFWdk3ZjIh4vSsKOiyiOsncjE+iQBEFq
	 I7lRktvX1fz0J/oBYdEsqqiz5pgNL4tSuWG2wCi5LkytX/vGmTam46Fi6FKCGZTKYIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k6OUA6Zd;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009A0606A31A;
	Mon, 21 Dec 2026 06:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=k6OUA6Zd
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50NFl535595;
	Mon, 21 Dec 2026 06:44:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xfJIJw
	WwikRqrG2VAr4Oi5S2dYrq/j/WiWzZIcPArY8=; b=k6OUA6Zd1C5rN62w+33Nl4
	N4ZTH6ggATEu3MoVv0xrX4ewhSQMJPsRFwI+VJF31vNgt4zUebO8vnuXEgFxDsnN
	qhOiRENDkgx6GreFv06UeJXEr/BtWUwJV5540psr9axwrrEykhv2LdINOAfPdfdZ
	XRVvrAW8VU0TIrTb559JOXo0kNSW4XGQbIMleabuj736r6OaBNsj46B0jHuXz03C
	Vghj7tVw5E+E0pnyszvDTcoVhbP4QrztqqD5Nq1zrvZCOhSgpjjerncHIQN3IsOJ
	u88py6jFqtoM7/K+7YsFodFdBse8MnUXIZBTL2Y4ajrNhmYefoNx8jhhmws10mbA
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmk7aq4-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:44:11 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4bAeC4013223;
	Mon, 21 Dec 2026 06:44:10 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp5rgunhn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:44:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL6iAHA4784992
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 06:44:10 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3A5DA5804B;
	Mon, 21 Dec 2026 06:44:10 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F339758065;
	Mon, 21 Dec 2026 06:44:07 +0000 (GMT)
Received: from [9.39.19.187] (unknown [9.39.19.187])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 06:44:07 +0000 (GMT)
Message-ID: <be7547dc-f13a-4504-ac3c-b7f0cce1371b@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:14:05 +0530
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] common/populate: avoid test directory space
 exhaustion from metadump caching
To: Barnali Guha Thakurata <barnali@linux.ibm.com>, fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-xfs@vger.kernel.org
References: <7c72292aca3a279987feb6722aba2cedfb720159.1794470252.git.barnali@linux.ibm.com>
Content-Language: en-US
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
In-Reply-To: <7c72292aca3a279987feb6722aba2cedfb720159.1794470252.git.barnali@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: Tqs-riGV3gU6iFN4ZzwqJjZtIyGKEO72
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfXyizdI2nfTsPK
 1iILWKpS4jlIPLJK7hwCMAV1nCE70fB6sOyhWV4ANhwQUyplJiI3jGBgrMLyqC4IsT9R+MSfr3B
 6epWmOv+frXTFrzPfH7mpHcdmVzbU5c=
X-Proofpoint-ORIG-GUID: Tqs-riGV3gU6iFN4ZzwqJjZtIyGKEO72
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b28cabb cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=WSmsT4Fbuz7i7ZqihyQA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX8V1hMtCKNynw
 pgepJjtJGMMhT/uF9bIBfcCQ/tuvDa0GgPQQri4BhSpeRa2ensX/nYi3kJ5T/km1xpr4Y04+ltr
 EPIkZQeJ8WB201Bg0heqljlQGgG3+TMUI4GTJ7UEcckGowcUpWawguSyDkf5uMhDzIY7ckY1IGG
 +8m/njlgHkrcnEeDdp21dWI7BA6pKCE1Ij3OzwRZb8haRGYODn+BlrOEIwqi/91GjG9ruGw3G4X
 nlneOib5FKiABY2L5uyxORVIzCYAX8shrTD2pp6u5X6aDSKuk0HoOEqaRgRyxyYbCiVRl2tU7lx
 JswrDg+89crZp3wk1fJrqrTfsH/y6qWYXWAXABxSbTZspcfSAkM4MirZmoPWszjx0uIkNk9ovn/
 S+yEeCfSC0Aqt/eGr0frfYsxekncpqiHZFPhyws1BKDxjaSiRk6lOHkv8Dg73MG+2xQHRf+2uDN
 KnoSoZBryigJMHIn19w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210017

a

On 11/12/26 2:23 PM, Barnali Guha Thakurata wrote:
> Previously, caching the populated scratch device metadump was done
> unconditionally. Saving these large metadumps can exhaust the test
> directory's available space, leading to subsequent test failures due
> to lack of space.
> 
> Introduce a space check in the caching path. By default, only save the
> populated metadump if the space occupied on the scratch device is less
> than 40% of the space available on the test device.
> 
> Also introduce the "FORCECACHE" environment variable. When the user sets
> FORCECACHE=1, bypass this space check and force caching the metadump.
> 
> Without patch:
> 	./check -g auto
> 	...
> 	Failed 46 of 1282 tests
> 
> With patch:
> 	./check -g auto
> 	...
> 	Failed 36 of 1282 tests
> 
> 	FORCECACHE=1 ./check -g auto
> 	...
> 	Failed 46 of 1282 tests
> 
> Suggested-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
> Signed-off-by: Barnali Guha Thakurata <barnali@linux.ibm.com>

Look good Barnali,

Feel free to add:
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Regards,
ojaswin> ---
>   check           |  6 ++++++
>   common/populate | 20 +++++++++++++++++++-
>   2 files changed, 25 insertions(+), 1 deletion(-)
> 
> diff --git a/check b/check
> index afe855bc..2846a52e 100755
> --- a/check
> +++ b/check
> @@ -44,6 +44,12 @@ export QA_CHECK_FS=${QA_CHECK_FS:=true}
>   # number of diff lines from a failed test, 0 for whole output
>   export DIFF_LENGTH=${DIFF_LENGTH:=10}
>   
> +# Some tests use _scratch_populate_cached() style helpers to populate
> +# SCRATCH device once and cache the metadump in TEST device so subsequent
> +# calls can be faster. The caching is optional based on how much space
> +# TEST device has, however we can force the caching using FORCECACHE=1
> +export FORCECACHE="${FORCECACHE:-}"
> +
>   # by default don't output timestamps
>   timestamp=${TIMESTAMP:=false}
>   . common/exit
> diff --git a/common/populate b/common/populate
> index f3672c1a..8dafe45f 100644
> --- a/common/populate
> +++ b/common/populate
> @@ -1177,6 +1177,24 @@ _scratch_populate_cached() {
>   		;;
>   	esac
>   
> -	_scratch_populate_save_metadump "${POPULATE_METADUMP}" && \
> +	if [ "$FORCECACHE" = 1 ]; then
> +		# FORCECACHE is explicitly 1 - always save the metadump
> +		_scratch_populate_save_metadump "${POPULATE_METADUMP}" && \
>   			echo "${meta_descr}" > "${populate_metadump_descr}"
> +	else
> +		# FORCECACHE is not 1 (or not provided) - only save if
> +		# scratch device occupied data is less than 40% of the
> +		# space available in the test device
> +		test_avail=$(_get_available_space $TEST_DIR)
> +		scratch_total=$(_get_total_space $SCRATCH_MNT)
> +		scratch_avail=$(_get_available_space $SCRATCH_MNT)
> +		scratch_occupied=$((scratch_total-scratch_avail))
> +		if [ "$scratch_occupied" -lt \
> +			"$((test_avail * 40 / 100))" ]; then
> +			_scratch_populate_save_metadump \
> +				"${POPULATE_METADUMP}" && \
> +				echo "${meta_descr}" > \
> +					"${populate_metadump_descr}"
> +		fi
> +	fi
>   }

