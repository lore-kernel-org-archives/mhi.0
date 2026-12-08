Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733252;
	b=vL6cVuM/URtQZQzdfrEKvghTLVdvQnUMK/Iq1GOaXWR2SLe2r4zWt5ezhY2EkUtg/oJI
	 hJKQcW+S44m+wWkhoveTYjgDJrP+sDl4nsWX2sA4fIMXBlSRyS2Z+iVN4LeSoFw/CB3Ov
	 ZA5mZOkdJjEFg86XyaBIbDzCMtssNtsjviwgHoHvOVNq/BW3mwRpTZCWG/r8YXaMhWsa9
	 60QVGz9BNUSaW3qEA31F7KO4w51q+e39nXsboXSUTQbabeZCojyvBl5sUGVbX1bG+dOL7
	 53JhQfJzesr/OyHLYHg5QWFxdrYiYLF/YH2teuf1wY5YuTASzJgXb4t3wjWIDMksn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
	b=tnhtVF5PJIgKZDfEvkxuOFMPCowbxiGIUkcD2be2dDy778t2NwPKkNeCtre4JGuTHBVs
	 PBy9JUQE/T3NZnWMYlgsOD7rNx8XMpNeuUq0LyaW+ajb1Ctvc+ETqK7xoRu4A98BXxlCO
	 UoNcqi/g32/JbzZ5STOQe/YN+gJDhIaddNjm69hqvv0VGVISz2Y7gho0zc8ZezXZw/yjL
	 nlY5KAG+38S+S4xZOQNiueD35x4Pf2eZilsboH2C8q58yMUoOG6NVHZhk7jdHp47BwMoP
	 Hd3D57Ee2KoAClItDD3YpFNa+jd05FOkNb5AiA50fuEZnyRclJhGGgO5YSB+S8WUkoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g1n8EeIF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0708606A31D
	for <mhi@lists.linux.dev>; Tue,  8 Dec 2026 12:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0708606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NZXHToMF;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g1n8EeIF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQiWs128457
	for <mhi@lists.linux.dev>; Tue, 8 Dec 2026 12:34:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=; b=NZ
	XHToMFpb2SixlnLdhvQIsXeQ/tjJj9VklcOpKnI6yyXWxgzSCPKzWIVXxWXHxR/O
	SYLtpYEpXPDVlEEYsaWTuCS3upYx0NGZ/UPaeEsjHv8u9X0R2BHWhyioQu29JppV
	uxydGzoM8GyQebaRyikQ5jMcqu35/hv0FTd7f0YDmbk4qmGL50BNqSxe6+Mh/WNz
	eOOMT8cx05g9AJ8oqvLu5dM38bw9gF15caaW13W1/Q3QR2WDaKYvdLZNzLOZjM6x
	B3yUX6KVTY7mJJReYeDiTKltXa8oEpMkEr8ptHQ+1Bik2qAJSzCnvH36zV/kQ3Za
	KIurrRvmy+S5gv+bc7zA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bk2u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Tue, 08 Dec 2026 12:34:10 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so14572296c88.0
        for <mhi@lists.linux.dev>; Tue, 08 Dec 2026 04:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796733248; x=1797338048; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=g1n8EeIFcPVMGOmadyfu4O1cb7UwltquGKmPZrlLMR7j7fg1xeczF3OhLKeZ8KKW1V
         Q48SnK322ijRYmJoM1EN/QVSyEggwte5SHxgDwlaNb/defkWspxaJ9PXYDdYUZfae23Z
         Y7Fi4UvAwE8xtdnYanG3QiMkYYwoCFcIBi9vv7QivIFyaUnDVGRhH5mQwXufZqmWK3RP
         Vo8t0gFIfvfecxLt61ectfND9VSfUX8NuHHpS5SRO/AHtiizwjy2Occqeb8K9vNiQtZN
         uGjCmscfb7g8CE4DSTxUslXS9GYJ54rlJb0AypHzI9LNl93OcV/3uLLepjZCZ6yfSUlb
         BCXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733248; x=1797338048;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M89cKpCfx7fJeTK1ZJeF7Kou54q/agSh1dh2SFenpnE=;
        b=L0aJOPO8rEwYa9kTQgy6zGjFPQo2X0W6zwyyK42KIlRm7ZHoLULttiJ1pf6wSyURAm
         3wdeizXTnA7Y6vujdhi99wle3cidx1sDceonbss5AxXy0TfpuPHGAhqCOLPmBBj+zmMN
         GskTlPM0xZzDzW7jRO7wfr8O4ighHYDqFeZpAMsQGpfOUrZL3fMbz28MSP2TbQ5zKlMY
         95luSbVwIVhVXGKCv899ZZruCjh7co4FGfOY3i6J0SR3VPrJoXFXcquKZrNyh+UJaQGE
         ITGvf7dyeL/1QtzT9noYoRGOv4Nq2XF1S1FVfHHBtdq1MWBg98KueNTo0rl5nobCXaB2
         X0Pw==
X-Forwarded-Encrypted: i=1; AL+hErHg6YeiMlESkUmTwajsYWer2fggUfwNdxqLKV7poZuG1690DaF3VEY2HrIXKom0TKDpKpY=@lists.linux.dev
X-Gm-Message-State: APuU4Z/pmB0kAEh8487uvFjkZt+UPDA3JdM7UguGpWsn08/9haqBHRMh
	C3Z9GpZ1OeskeEb13k2EvoDIHS/6qkDD/aDgVNzdvLUeFN+6BJYK66JFirXF8y0Y/WjM8QZxCMB
	B4HNaiePykC5xeH1Vb94hX709pJa0VzYQ7lK1CFpG/pkd0+Xo5+I9c2E=
X-Gm-Gg: AZFdTZc21BHnuXmiItjusEEMpeG3CWOpMdJJmjU4c8bBnslQkJ28Meip+VC3/5ciTpF
	1yf02I6bFri/JidTL+wkQQfU5cnXo4roygJ/u0WpkkpjC1NZ0Q9GXYmaCeBqgK+qO9BKZoevwPH
	dozsdoMEG8IlCx/v2upu5jVX9861ummusFOR9JhM8fRF2YpK+Jk4kjZ7WIVXD90M6WoWkJgNbky
	HVbdUgXgRMGMhHVdyXsm9HwjFwlVcOsQyQ8uTE9t6P4Mz+ku8D5P4Gc4cPeUQvsSO1L58mvYcT4
	DA79z/9nifOfh07Q0P1oh9EQ3qim2JYk2X3wcPVhNzZ2r8+K/FlNL3z3DflU4FTj1AETGxKwoZc
	ctDOECxy/X9KS99ZaLlS5Y9L+d4C6cMOcvSf9PZ0xjscPMznCUeNeJgaWRO4RLCNmR6mu928ROL
	TmbyWGqXRPNCzCzw==
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377578c88.8.1796733248538;
        Tue, 08 Dec 2026 04:34:08 -0800 (PST)
X-Received: by 2002:a05:701a:845e:10b0:154:e9d2:d741 with SMTP id a92af1059eb24-1b5d70ccb32mr15377544c88.8.1796733247892;
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm39737844c88.11.2026.12.08.04.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:34:07 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when the
 MHI device is busy
In-Reply-To: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:03:32 +0530
Message-ID: <179673321262.3664265.778272182013958146@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfX8oMnpsSn7Iei
 JXkwF1R55JBVtaj2MzT1EWOS+HzpHYU861+OIRDDjZ/dNuCOpr4Ut2ognincreFG6nCUkNqpvSY
 EXKg3DIgulRGQPofKPHshJYAeLTRCcLS8GY7dFr1nbyx7lxcVEmv5kUAZMHfst96OUifr7B9zSo
 fZGVZEQZOvCLXuJYSKT/jIw9qJYUpE4vR7gxMw5rWnQtNa4/qKY4847+24nirulkqYMM76pTSni
 YGnSGKaIfzKFM9hs5sYUpY3cbyPKOj5BYIEZywGo3REiDtz/G6KagTjP09xXDgfbkE9IkT4rmCX
 9SPueqi8vItOnq9sGfzpkgQGWVnu/LCPOkeDaTDo6LTLbT8gYBTyC2lJ1sA4RsTrUcJtk51Y/Af
 twN5X7vxxYSoCWP5f1W2ykSuAFamqgr5zMVhFuaTGItcyV7qcj6dM/5rU9ne5p2H192F50Q7sTj
 bGXn0m7sXVseLanoLVA==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17f942 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=RVTm2-ItYQUtVzha:21 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=clapZQLdMtV72h6GJrYA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: T1MB0TmStOMEJzj8IwjlvpPvsOSzKRVX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0MiBTYWx0ZWRfXwBLWtxBvsTkG
 l2m0E3fvRNEDEke46S+YyzuhT4N3OnB09VYtUvbjI6oMhCU+084rJZR9ioC5yP09UOCaxgJhfkD
 xlCNpvJP7eTgHP8g7IqyH3ZW7P8LxtI=
X-Proofpoint-GUID: T1MB0TmStOMEJzj8IwjlvpPvsOSzKRVX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080042
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list

Hi,

I tested this series on the Glymur CRD device.

Tested-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com> # Glymur CRD
