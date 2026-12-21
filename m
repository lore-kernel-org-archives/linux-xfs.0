Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835480;
	b=E45OMxd60/T/ltGYAZ2mn79ygU2r2GDwe3Lkcmvk02lc+TUVtGjnTwDFiYVHZSZQBvij
	 /gxmccLNyrmZDGZD3np8C5ntKUPwh7rnUijlPrq893W+jpzaKvQXZlcEaVr6MkHEsbghD
	 fFn6PM0CLccf46lW8PUXDhjrMNT+rYZFwDRbuoZyvIFeSE3RqucaIQgFezYuUmEcttzXC
	 Zpf8hWlUtmn7/PANnZYQAg3IcHxGIz7KmTbhrZqSy+xxiPGuzqsA+gb5M03Rv1Sj51MVK
	 fQ5mikarh1zLZaL5bKCr6GRLuTMRWsR74vXsJVYJ7AbWo7mbzgILlXYLQwDIzF224ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xekCHdH7xkxua+cbGk5uA2tA6RtGje16JEpNTkBo6xs=;
	b=i19uAD0yWtqjj3qbgKybDmv0s3AMoeHQTeNqeUK7vVuMS37fJ11k0X4+Bp6+tCYBLhrq
	 LL2FdzvgZkEOV2xSHjpSvccCnq/nAIIuxWxKALBf2tePA2zkX00yP5LdlmWl9FvMdorTu
	 SzhQCgO+qSRrWcXgNDv8dOdsJoHc+5dXtCrn1JPBbwq5UHNkyKFhjVC2LoCqcKvIHUj0C
	 o6o/C5RBEV5fHxnZk+SMsEEZlsPGu2ebs624EUUiPVaJlfz+Mm7nllTzKgtV2EcABPgpS
	 qAn8pLfLGrUcyhyoU+frGtRpbCOL/X3wxOmoBiJScuuVVK4Dc0MbiUQpYsDd0WkdNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H9jrLq+Z;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02D2606A31A;
	Mon, 21 Dec 2026 06:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H9jrLq+Z
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL50KUs3461206;
	Mon, 21 Dec 2026 06:44:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=xekCHd
	H7xkxua+cbGk5uA2tA6RtGje16JEpNTkBo6xs=; b=H9jrLq+Zq1MVI7c4enU7kD
	33nhNc2dkCz11MHFdWjY8cGiG+RMOeuiAJvbM2buKvnHhYs7+s/1pUPHG2Eu4xTN
	NEOIc21cLVrVjofjs0VcMUMLqPO1FnIyL8EiThd0fzHVYTojC93el5h1H+JH7c8k
	XhAmonmTWH/A5LrC6ShsgFdXEnLfLpa28TmqizTu+6RG0Lhxh3CQ8P8AWKVn+GgW
	eL5fEyQjuOs8Wpz3LltOsEMRE4210iVh1IyWGAmup+ZhL6eYZ7ojgyUYVFAjlLBV
	8xEnsRHlZg0fiv418CEP8A6zekCQdXAcd2BgBi8nPE3OxnzibXPj0ZV+Xe1q1PrQ
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfmmck-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:44:36 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4abOK2159697;
	Mon, 21 Dec 2026 06:44:36 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvbt64-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 21 Dec 2026 06:44:36 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BL6iZqs30212660
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 21 Dec 2026 06:44:35 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 783F95804B;
	Mon, 21 Dec 2026 06:44:35 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 298EA58063;
	Mon, 21 Dec 2026 06:44:33 +0000 (GMT)
Received: from [9.39.19.187] (unknown [9.39.19.187])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 21 Dec 2026 06:44:32 +0000 (GMT)
Message-ID: <5fae9f8c-0982-4c64-95af-443b6f1159a4@linux.ibm.com>
Date: Mon, 21 Dec 2026 12:14:31 +0530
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
Subject: Re: [PATCH 2/2] xfs/601: skip test if TEST_DEV has insufficient space
To: Barnali Guha Thakurata <barnali@linux.ibm.com>, fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-xfs@vger.kernel.org
References: <7c72292aca3a279987feb6722aba2cedfb720159.1794470252.git.barnali@linux.ibm.com>
 <485259ed3afdf26dd68ecd5b567258e3d1f1d35f.1794470252.git.barnali@linux.ibm.com>
Content-Language: en-US
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
In-Reply-To: <485259ed3afdf26dd68ecd5b567258e3d1f1d35f.1794470252.git.barnali@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: dR3nFQeLWyifXai1D4ZKpSpTIRvhVoiq
X-Proofpoint-GUID: dR3nFQeLWyifXai1D4ZKpSpTIRvhVoiq
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b28cad5 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=TT_yqmMsmsTfPZvkJ4cA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0Ewj71UHP9Ze
 9QReOG83KueKfwKiGGl9aHUqQMeEL/oeDnZBPJ/TbzSPyFHplhd80S4DUvvMYxuMMpNqWpx/t3m
 dPGI6xpdtiMX9OIYAtcYHfiUJLSE3zU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNyBTYWx0ZWRfX0+BwomEQ81+3
 QMO/IqBYy5lP+d8LwqcP+iVKB2px9t9992IxGrUddTxe2FooUUDq00gft/Uj8ovS+rlElWkwW65
 x0VUzPTkplf/N9sSMTQeQkDX4Vg73wPidAQuZgPw8Gq0Y2tTHvNm9zQy8hAE/a7yIJJf2xs++hL
 QI2gNjFC3KHgOL+K7ocdR3Dz4paZYs7iYfN5Myi+TmgTF1hcBvSPnD2gOpYO/Dm43xwmjtEJjLD
 FTdxhNJTpxIRm7drq5raAH3sjYC1w5kfmMpDrkrp+iORrUQutynhzPPZNmdun/poJrlawI0/ZJB
 q1+tAk0e3eNcaE1WiFhHlUYaSkOz2pLYK+xejMhNR0Sa8aDa0fzNDAzvga0kDu1PdhaZ1ZrKb3A
 Z/YYVvijKKx8POUqZMxtK+sisnt9mGn64hwnlfMc62YjfEL19Dzw93n1OFJwEGLcIaDy7QXMTTE
 R0rBe6CQTCs8bQKjifA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210017



On 11/12/26 2:23 PM, Barnali Guha Thakurata wrote:
> Currently, the test fails with no clear message when TEST_DEV does
> not have enough free space to hold the copy img of the scratch device.
> 
> Check that TEST_DEV has enough free space before proceeding and skip
> the test with a descriptive message if it does not.
> 
> Signed-off-by: Barnali Guha Thakurata <barnali@linux.ibm.com>

Look good Barnali,

Feel free to add:
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>

Regards,
ojaswin

> ---
>   tests/xfs/601 | 12 ++++++++++++
>   1 file changed, 12 insertions(+)
> 
> diff --git a/tests/xfs/601 b/tests/xfs/601
> index 44911ea3..a30f6732 100755
> --- a/tests/xfs/601
> +++ b/tests/xfs/601
> @@ -34,6 +34,18 @@ _xfs_skip_offline_rebuild
>   echo "Format and populate"
>   _scratch_populate_cached nofill > $seqres.full 2>&1
>   
> +# Check if TEST_DEV has enough free space for SCRATCH_DEV copy img
> +test_avail=$(_get_available_space $TEST_DIR)
> +_scratch_mount
> +scratch_total=$(_get_total_space $SCRATCH_MNT)
> +scratch_avail=$(_get_available_space $SCRATCH_MNT)
> +scratch_occupied=$((scratch_total-scratch_avail))
> +_scratch_unmount
> +
> +if [ "$((test_avail * 100))" -le "$((scratch_occupied * 110))" ]; then
> +        _notrun "$TEST_DEV too small"
> +fi
> +
>   mkdir -p $testdir
>   copy_file=$testdir/copy.img
>   

