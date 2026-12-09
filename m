Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809243;
	b=uXmNrhtNC8WT7T41KZ30qhnRN9yiOnTkDDNE/7nuJGFoE+Yy/7L7DEKuyvOpFdSCMH9d
	 iKnKXKkJ57+xa+K2zZZQu+PFkwvAXx7SiJJXq6udYzQ5tzvMH78Dp3RzVFCEbdvEJ13Hz
	 Tx25OCJHe/8k6tpQNSsG9F9fwA3St1QrCIzSLyiEvLBkVYfDIJNapVgOq0h+/83KkdJOL
	 g1n3kh41eWAco3QChCF5r41Lcdv3eVho/EfA2q2cRVxFdc6FXQ2MT/4MvYip4h6/5eo0U
	 xXMlwZp3LBGtrrBbAMcuogB9xwKRQ1bzvZL+kdocVXkMwrBanaqmPDacD1cG2I5q71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=;
	b=03mEWpszEe7AeXaexVY3SqLdZth/01PngVtG37UGEJY9uzaOBFx0cwSuEaoI2P1kv7lO
	 Mk4wJpmsxBUvmW/jxur2pVLTEnlTDGLY1U8XEj0BPX+EOZuBrKw/PIqdzlCoWTBQWXdXe
	 SnsEnsCDbgsQlYU5RDgdt2VXGXIAGM1azG8NAYy75Ee1WKXE52SqPkys9jnAWCUpEd5/3
	 ynfw1ZDtUs/7/tRz5FAgE0zUJX+XrJph6GStv0S/4emXtFN63PL/+gDtAdV1Sy1h7U0fX
	 51zYOKf2SXCdQzt6CEojHjlIIRJsYpECGvsRqUrvSBM6MkLZbzYSCPe8vibpizuC2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pydj9uUM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6kwX4ME;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA928606A31D
	for <mhi@lists.linux.dev>; Wed,  9 Dec 2026 09:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA928606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pydj9uUM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H6kwX4ME
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGcX1467424
	for <mhi@lists.linux.dev>; Wed, 9 Dec 2026 09:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=; b=pydj9uUMXsiz4T1B
	dJU1eWHLQyA+jCUz/mVIvhWq7/roKhY4/CctY4MWTvviHgj3sBTtvtQ1iYdFm+m8
	3l9gStfHEGxgF272SLDLJMH8JKJXSkvcKWizaUNCVasbiz0+vay1vinApGLlKGbS
	BTcYUAYhMFlTL2oOGGvE4Opf8C8+A4ReaVZ04R2DNaHEV+Vrtm+UIx9KKcrnzd6o
	kh8Jj407KpM7LJ525+Q3MKf2/5T+R63ITvbWVisPOM3aMYLDwaXm1xGfvHAUqSI6
	OT7PkyJ+PdjT9GtgFcN1l5NBeDAQaCPK3hL0j537wp+wpu0Je1W9jKxaH7f1Sn81
	a8TQ9g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererar5n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 09:40:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a39a014daso8776885a.1
        for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 01:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796809241; x=1797414041; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=;
        b=H6kwX4MEoyjN7wHCwal1389X7giU4/VhU+hfu3qEijQCZHZaMouM28Q3+ucllh9mMZ
         mwtf1tD6j9yYIc4bQRaDQ/VPnrk1FwczFDI4U7KM69ohjzQpQIMb3lkOq5U7BK8+gdTR
         tK6NvKhMWx+bjdq0Kgkmfch+rXqtexCj6nbQAPaQmT0ji8O+x/OpcjUMTb1RZ2SiDInf
         TQuD6rOU9+8XUA4VwYXDa2KnghXdBDVD/mNlM+3GX1JGcByHsM1JaNR2NW1jjYvtsN4J
         qRUE73G0CRM6nS/w8BuGy5wFvQpz1tbMLbEXUBJnnqvXjsHdg1dlNE/dZfTj+rDw+SCD
         v5Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809241; x=1797414041;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m1NoTMXs0xszFroIpyLeFOXWbjvw3UlAcIJALtqZIbk=;
        b=XseTShhmyDihnaUxpMB2Qfko1PAepbamWMpxQdy9l6LcI80GB4cCDEhw3d+SIvvKgK
         M0TF9xil5IqTwKq3qPqPOeAFny8A7VKriSFoqN4z8FiHLy/LeAoDkMFT0yTVvbqiXMG0
         mSoYdoh1OZD8OsMAtrsWrG5PWfZxoV13guhRsx0GH32w6mwKPFyH68jdIVA1sSMNY3AD
         0q8dD9At/ba9U8N+0XBeMFY+2ASYqGIGep3xM0aLEi/QpGiQX8JM1rYEzCfvPwzEW4Y4
         S0UB/pzajkEOdQ3E+tXfmX3cW6OHhpfmQqXxJ8+HWOCXbtxG+n6WKm8k/WL2i+dPXuNR
         l8rQ==
X-Forwarded-Encrypted: i=1; AL+hErECOF2R4XKIlogxG41r8N9RRJ/QTkMOdd1I98zs0GPLv10xTo3rduk9ogXuXkUkwCJA1p8=@lists.linux.dev
X-Gm-Message-State: APuU4Z8V++D5eH8InOZT51TsD87V8rN/cpUbTgM01tszH57Flr9P3Zl6
	UGATyDvhxgRIyX9VDJISNZ3AZKlkWkUJAfKOoMxpzU96sMhdOcwWsayOjEpOYFzTA8nmd49ny06
	A3y20o6RRrcPPHn4f7huUw+qzc4X+pSOo/f7I1kr/5hZhEXOTaTf5uOLOZe807fE=
X-Gm-Gg: AZFdTZdzDwNq/kl/pCCwRAMKrYHxHTut9PpSVrOiH+z3nXds4lipELERWKIjivBPjo+
	WMRZEtpLEN0HNbs5lbL64KOVBhDRTzpTluOl5XQb8EajV2wG0qV1BRycJ1JphB7dkUnQEBtPScB
	XbHES0iu+TgnC74sFrl78tYlDEs44ZkLsjsG7Y0E78Meowl3WjME2/RFLu8J1R+kwycXxx4oacz
	mQmTqrZnZBC7DWmZ/xtPoo4bIargoqurWTlIGwaEJ4CqO/CPQDd9XvixLKvDUHC7ypawnkctbgj
	vJXSaZyGEfehgsFzsMY+AiXcptRbGEY0CAVFZLR54szueMjNCfOkw1fZIzJZBhHeDX645sz/yeB
	cyjqLaXJgbMXJNmxsgdANDDDW0wN84dsFgZvwe9ZFTgc28+wvlLrVeAxLrrd7w4x4+YhxSQ==
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr146572685a.5.1796809240847;
        Wed, 09 Dec 2026 01:40:40 -0800 (PST)
X-Received: by 2002:a05:620a:4623:b0:949:7a4f:1604 with SMTP id af79cd13be357-94ac943f9f6mr146566685a.5.1796809240101;
        Wed, 09 Dec 2026 01:40:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666410a3sm542267a12.17.2026.12.09.01.40.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:40:39 -0800 (PST)
Message-ID: <2352e127-ec5b-4520-84bd-c19b0a440d44@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:40:37 +0100
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] bus: mhi: ep: clients: loopback: fix double free on
 multi-TRE DL buffers
To: dankdown10256.dev@gmail.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org
References: <20261209093116.39035-1-dankdown10256.dev@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209093116.39035-1-dankdown10256.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfX7DKIbBiqxxyB
 sD2DcnHfhO5g2HuI7Ei50GCjdq2w+SsgtcDXkQc94rNR6lBdKGygF5PDSdDW2hKNi08uRNhfE5B
 MOku4kIgsvo+Tqz1i69b1YDa5NnuQVMF1zByT2iakmcFLXz+u1ISiUtLgXODT2zV53jaXd6zCuk
 /bm8Qd7Q8kILplFo6/MqEtrME2EDj+Tud6XUC8jNs/V9mc34f06F6haivcp6b79KN79BvVh3VB/
 edw+2vV6u0paiKjf0bJodGME2fE/KfKsLAkl3bIdlNKzUmlyCjov/vRD9wz1Gs9inZtYBdIUMKa
 Om+GFfCAU0QWyEYIjkeWTThBKxa0eQuojKqyLqEjCThnRg/HkowrSf1UG5ERr/vrzvwC0UCBZUb
 Y0fvLx234rSONafqXqGiEitQj95KfviSymD4vJeMNm68PMbpbpmlKuMfXjBenO9R7pTKXaAz+iy
 m1E9vTwV/+tWzyt+2vA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNSBTYWx0ZWRfXxoEM+Pqb5EEV
 kwGuidQUZP9MayvG5A/hHrFDv+vAs6VJkuIbPL+v+dWdvJul8uWj6GtY2pSBqUWbgF2JFCbLoUU
 pIN70oQ71Cwo1Iwg8ScQHSYWhusx9ks=
X-Proofpoint-ORIG-GUID: U3jFRmdz2u7JgTVVdGJOyqxuK9jxS_ef
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b192219 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=HyhCOzS-3OcrjAo7uegA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: U3jFRmdz2u7JgTVVdGJOyqxuK9jxS_ef
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090035

On 12/9/26 10:31 AM, dankdown10256.dev@gmail.com wrote:
> From: Lucas Poupeau <dankdown10256.dev@gmail.com>
> 
> mhi_ep_queue_buf() splits a buffer across several host DL TREs when it
> does not fit in one, and the DL transfer callback then fires once per
> TRE, each time with the same buf_addr. This is documented in
> include/linux/mhi_ep.h.
> 
> The loopback driver frees buf_addr in every DL callback. When the host
> provides DL TREs smaller than the received UL data, the buffer is freed
> after the first chunk, the next chunk is then copied from freed memory,
> and the buffer is freed again. With the iATU path of pci-epf-mhi this
> happens synchronously and deterministically.
> 
> The same double free happens when mhi_ep_queue_buf() fails after some
> chunks were already sent: the completed chunks free the buffer from the
> callback and the work handler frees it again on the error path.
> 
> Track the number of bytes not yet completed in a small header placed in
> front of the data, and only free the buffer once all of them have been
> reported by the DL callback. Also ignore the disconnect notification,
> which carries no buffer.
> 
> This issue was found and the fix drafted by an AI assistant
> (Claude Opus 5.5). I reviewed the analysis and the changes.
> 
> Fixes: 0b1883ca75c0 ("bus: mhi: ep: clients: Add loopback driver for data path testing")
> Signed-off-by: Lucas <dankdown10256.dev@gmail.com>
> Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>

nit: double sign-off

Konrad
