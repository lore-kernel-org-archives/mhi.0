Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646131;
	b=rxyankNVEJkKj1Xv4RSXNU+h20lnnZip71PE6ur43Rc3ownqL29O0sBvGXbgvIQ4eqcR
	 LSqCj8HnnIxXxXhKUyjq4OMcm30jyG5z3u29pz1jYzoaFIyPDINyQz099yOfaM8NtptTQ
	 6CMfmhVj8LJegguW0jge6JyakkvY8akgi85CSzQx5k6/a5GwBPEq1jPxP8Q3AxZd9vLdb
	 +otbI4mMjmIAIeRojDZnSJxcMHxnn8H6prv7tGIHKBhhfrQItY0y41aDrbuDv1TXSi6q3
	 MJwFXZwWx94KyaSdKsUyormIrLV/VmNG4T84UOr/B4789gUI3XMmbgcl1eqkYm+CYig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
	b=kR3pHgjN4WyZArSSneI5WoBjmfRweIH5kAPIte78SnV1x3VCh1cfFQUCrvh1Ij0Esyb8
	 7rqlxOU0/Wd8/O05yHvbAoby3dPsO8TMI/Pq5ABYTvMO7Cr8l0cN47lzKpCevU1fybE9C
	 FyanRdVhoSlWjSKVN7nrW6HHzQc/aWP0lYO4U/2M+soXRO4Gfp5ZCN6CX++nyOEFXoAfM
	 jxb5soSuiOB30FTC2pxfgQi6D1FYfEx+9C53f7hTzB/vhhlDLWUUcLtW8o37gFn/rucpr
	 bzm+avLU1lL0+uC7gQ5PPJCAAWgBUnQtrI6LV1/Q/eA5WmwtN4X1PdIRxfHjKDM5DyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBdQnJ3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE54A606A32D
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE54A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QreJOpeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=awBdQnJ3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINREWA4053767
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=; b=QreJOpebm3SwmHMC
	p1twLO0ofZdn7QiFg1ur63WaTq78wDczOg/fCUEC8UnfC0QqJA20GfMaxY1wecZ1
	3LIeIsezRKo6CdcO4b030eUp2KmsIZdr3qWVTMLsfjAEyQbAxxle0Xs/rXq/BgYX
	8lwbgAHTqMzHfao8ORevYhohiWi6DzeQwQrsU8ny6ieMowhnB8XAOwfVKrDihcYs
	a1Z/d9BI3oVleps9bv12dDwM0DX+CmwZq1pM22QjpGkISa1tWHcc/omhweViJ5TM
	iOHk7OCeXr43w59QWDfaFSezMazp5gBW7sOUNKFaQXkXUgZD360v6OWxVIrz2nyj
	4XjMgw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rs1f7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:08:49 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-383ec96a7deso3449164eec.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646129; x=1798250929; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=awBdQnJ3XPohT6wKUBuo3lvPNxuM1DlXFMArI8KfBbAmir/yfDvvxfk+Aj0LHOwm5E
         qx0KZk07wAQOJ9UwGyXI3/MPfGJodinhJ3w5VLNjevpm2uT2UKer4omJzCzh2KK6waSA
         WR8A6jUps+b66e2unSgFUz17wSwHwlSjSnqLz5nITzHPwSVMLQYsLuI9Fm1X1ifoCiNb
         bFUzfTpCa/5tDA1fHba+5Zh5nR+kRMxMymKGyh2m1Y+hyB7Xe6tCaLPi0AHCkzZKGO6S
         0m5JSA1SSKLc20QE4hZan9ehwR6p7+6VRoTJmKZF+HrFt/N8P/ae+SisNYdfGZW47qeR
         jibA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646129; x=1798250929;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2FGKPi2Y3+3tELGLyKguoRKK54knUyg7XCQz04nlPc=;
        b=om6tK9VcCjpe68j4z+PeI5epI5rXeMy7aax45tCaeyqNWFlMWAU9jXWDOkOOL8/Rfl
         yMw0SdahAxrSNDwQYuqnHXconn8bK8bWZYfWb6TOYZ8exXMDXTMO+GcFL61O/wC6e0/Q
         GcZ19EHQlG+BPdOzzQsWxLxfKiKDPxlt15b4K1GSuu3i+Asmb5RPZgUcZNvf6bYPMVZ6
         O0TGKqdFnqnFBvVV22H8ztvyLYXhT/cTkCIGKvUn994TwFS2tTkm3OYjEaTGw5rzJZNo
         YFu4K8W9pMuRFtCOW5Iwgsyx9OInUrYVJBFDT693Az+W1F72zy9cLdtuvRXaYI0UWq7X
         1V6Q==
X-Forwarded-Encrypted: i=1; AL+hErFNEI3Kh/RlHPsPb5p/sahYSbyYH3GmDSFSeWvHIrVcygWTRXa9cPy4OiGzHJ39MDwGYhE=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfKb7Da8LyprGeuT6gcmwBfBESoa4N5ddILx5/92c2wA0DhAN2
	AsbVRbEEGSQ4XMR3mabhg+m4HRujeIFrvhocnHZYSjP3wuCjHRT7tcj8kuLRbXxYgKT01XFYkLW
	PTrd29lqbQeScBDlsAQnkkXXqdEWFabHXvnrIhH5dWY7MnzaZz0MMtQk=
X-Gm-Gg: AZFdTZcgVMWwEH1BC8An2P4VHSdet0iq5b/qjn+tBgVBH9iQrKbbfsTP9LPvbwQy02V
	F7d1YUvc8SfgFfb1CeZs8uUkwU5AmYlgl2snOVAHxELKko6cuceWHvzEKHBssBz1aixsAdqrVQ8
	r/QanP0BV9RCpcmGw/0RNyPmbv9s4CDrxDJ77xR5E1o5OLgDpi+RsP8v9+98d1k4yFYjhB5Ornv
	XSU+3hKLGuZFFUw740nyaGSMXwubx4f0vZzzUBBaTR6ZsxSZ9k3J44Q7bATFIaxP5+eEXVEr9+l
	mctyQfIo/X0noNnjb4h3Lp/N1PJH3s1UUwWECN2DMi5lt3B59mOYkorSjh3Rb/W/sFetQAYf4tE
	U3Z4tyaHF1a3P85uR4+a0exRbKpvXZhTP1+PLxgRZe5Yz9aadEwtsXi2E9g6T5AJ+V1ixYK/TUf
	upL2fbS532AVKmb5vcdQ==
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200278eec.9.1797646128555;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
X-Received: by 2002:a05:7301:5791:b0:38a:5ac0:89d3 with SMTP id 5a478bee46e88-38a9cf5b131mr200246eec.9.1797646128074;
        Fri, 18 Dec 2026 18:08:48 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm1156287eec.3.2026.12.18.18.08.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 18:08:47 -0800 (PST)
Message-ID: <f5673cc3-dd96-4bc4-a0ba-99a63e84fdb0@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:38:39 +0530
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
Subject: Re: [PATCH v6 6/7] wifi: ath12k: Add support for MHI bandwidth
 scaling
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        qiang.yu@oss.qualcomm.com
References: <20261119-bwscale-v6-0-9a9a715fcb46@oss.qualcomm.com>
 <20261119-bwscale-v6-6-9a9a715fcb46@oss.qualcomm.com>
 <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <b777e26d-98a1-4cef-96f6-cdab7918a1cc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 6a0tFQ76WM4PmKpZ0OjFlI293o3__5wK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfXzFCQR76HHAQz
 F52MLtWAI3PYcnCZF6HnyqdIUuKY2uAdMWJpbIeeLW/nM4kdgYQPQ5ogyb5DCoO1UU821kB2SeM
 86n4KWovTKdYNHT3xEHVHZDI2Y8NYSqUzpu2EIe6xkZPXYtCdhiluz/TYm6DpDksRceEcAjU4e6
 ktlYmBhbIOYqCbuMnl+I4SxSRj6U72L4bReqcXswiJlX++4Tc6Rx9vLheaGAocoblB7oFzfXSzA
 n4ODwZjzq6RoKCk32DJQgfITahz5ZqUhKDg68YzgJm8vrC2mgz3tQQu1ICD4ffaiaxX5iXznf+r
 ciGZNDX5dyC+dEvLrqHbungd63SgXRkQkRct944njGE3IxZeLZqmkz/EHZWK7GRcNpLmHcYFAN6
 VRkN0psV3eHNcan6+aMjQRPdoIL4lRZxC+66YDeIN8x2H26URrii4Uy+kvtVUQC299QUmaM8VUY
 5sgzmN1+zPLS3UM1dUA==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25e731 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=592zgw9_dL0iBQcN60QA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 6a0tFQ76WM4PmKpZ0OjFlI293o3__5wK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX6DUyUUiERDL5
 M+6Tk0CT+xUd5BStpH1KYycwWKH4NiQLRqHzNgEVJyZVYF7kQFVZT/YYk2Z8MrherRq54sERnSn
 OSPVX9mQI2E+zERCv5zQ3bNYlorejXQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008



On 11/23/2026 9:02 PM, Konrad Dybcio wrote:
> On 11/19/26 1:56 PM, Krishna Chaitanya Chundru wrote:
>> Add support for MHI bandwidth scaling, which reduces power consumption
>> if WLAN operates with lower bandwidth. This is only enabled for WCN7850.
> Curiosity, not necessarily a blocker - do other ath12k chips also support
> it?
It supports, we didn't enable it because we didn't test them.

- Krishna Chaitanya.
> Konrad

