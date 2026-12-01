Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091601;
	b=SQY9oO0oNRbvoN/kZYgCzMlfA3m0KxLbQTL16rCttd8Spa0xI1IQfZa2BbXk8BjiL94i
	 e7PB8sziwoZsOJZItHVeq+1gU4Nndzygb6C5BFjpNhrL0iRTE6y0B/j231oLrwAev+lLk
	 AIH73BCQDADJAf+09dgZdbL3nVVr3Jmef37mhNHXxIWla/4WlQRkQtxGtt+2ojAmS1mr1
	 oNNsemiBWsXrtRHT6SWGRqYQXqtdx2U5zby/B3A15/O7WAS1Yxz55wWICbJxYMGxD6jDO
	 sWNHsSP/TwAVmMqs5jpcyGU5isVlMQvoTBfhXZcUUfBmqqQ0SNum23+0fkqth2ZMYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091601;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
	b=PRPjznhHf51/h/m2fEhKT0TGnISuqPj0pAHBxSBle+mzYLeJDy+BdN75zIEwc+h5VzOB
	 ERlDxcNjaEjLF4G5kyhiia+0pQyBMRM8LVmZR0D0krLOveZ2AVn4Q4jXvZ14cEDz33+YH
	 oDyMWOckEtb2haGnuEH9qBTSp/R4x8WS4kVO+anpUOpMyasnqlwr8fuITrmE8jeEl1CZw
	 6nsnPC5KbhlwR+qB/6YAkp6WH7beIUcXkXIg3lXvGn39vzWeW/hNhaKDYqnP+DS7yTR2m
	 7cyivD0n2vmfge3FH/gZYmbNmjVmIGKbKyWTnrgO/ToJOhKWfFhV5JPEcd7FaBfJFXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTTX94rm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E1B606A31A
	for <mhi@lists.linux.dev>; Tue,  1 Dec 2026 02:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VTTX94rm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Z8tk1719004
	for <mhi@lists.linux.dev>; Tue, 1 Dec 2026 02:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=; b=N0nxAUaI/ggMQSkh
	2vZXEYfG1VJzvUaodsN/A7pfv7RTUb7zBW4JlB4LYltf7u3S80Qo1pYVZS4MrcCE
	iPqd4VLSH3QgnQL08YPMFHyeJmJC0xQMMgS3qcEUM3ggDUmjoQlUmKfCLnEzWNhA
	BStlbpk55iugDFbrZdu0dqZDZFwRntnDvkGHX+Rwl8ECbXnVY+0umG0/T5UfX1G1
	HtEYyg+HqV6l0GjnT6aI7wW1e52AsG35C2fM6jIRUxQ6H0RG+P4BURQTsa4pYYG2
	pJ1eP1C7ShOZNZhY0sZHA7BrYqMT3bsi8aZNWeiF1HOVSswBxfiRgz4wi5b3G53W
	/okoPg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cpht19y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 02:19:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso11051540eec.0
        for <mhi@lists.linux.dev>; Mon, 30 Nov 2026 18:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091598; x=1796696398; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=VTTX94rmOk4XqVuYTOkLGYsk67w3SOMkAkX7fDsEsqR50FTGlLohRDYqDIpzQeQWOi
         ziWL5+YCH0EyKCiZc/PqgtKoJqpuNPSnYIH5XoAPR6EPWEBWKahJjJg09XJps3/+EK1a
         bVY73mO9vkN8eJQyjAijLot/6sNYc7J94gPZMG6JTOlhvTwIhJJBnEeoNzBy2Vw9NGy3
         udSrQbPQZwa7Pidcf1TOWIYL6NBXRr478csMuwR3WLoI8BtFn1K1nyBsmPg/75Gcqvt2
         qqB4WHqgKREQVM4oPL5B3ln3A9OK/UaZGcYovPMKx0imf09wIdCVKkINcMNvlVL7RqO6
         sYBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091598; x=1796696398;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=sEaMcC1QgJws4jK9Z1G4VO8KwqwFd6EhnJo/HL2AuMqS//AH6eaE6dKf2a6BzBIBoo
         mDkdZehAib0bwVpwYoaOSh/OKYv4Q9baQBwuxEvkO6QolcDvV8+A234YnL47WoFI7UTN
         DG9SxyHtmEIE4cVPSla1rTavOvTO75eA9LM3ABws/w0DYcwqgGJ2oZM7zeIfdkwRlbGR
         Ug2AI6xcUekHrYYLcQhvavQXTYTC/1XeqOugwVrIp3LM4pds2KkKWlIfcik0t2805gQL
         1s/UIEjhy6vtr7REDPYvlb1sBE9kJx5YooOQXaPivzYqePTCFOB45QjPSooIfORgeKxt
         0HJg==
X-Gm-Message-State: APuU4Z+zfWSKy/lWeuAc6FQlf2OlQR6j+Z4ckRRyxZ3uQXC1LuNScx+9
	Y/gKcH+gZepGFgHoTIdrWBfogFKlGJ0F7Lqy/dXGkVVGnvH3hwxdWX9CiX89g4EtxHflXC34YzK
	vIOTNt7jJY6QESfkSR0qh77csc8n5QtjOLhhVKYBz2EVewRphQZvVfdE=
X-Gm-Gg: AZFdTZcwDDRJNCQ2Ba8KbmlSWBQ6l44YMcLvoQodHa3uAQPoVLjeFw28zjsUAcINize
	dpwiMfl2wITpVkKzjHQnMakgEsPBn9KYlNSafkuZDs1K0AN5tlENaOJHjly4xW8OUBw60O43je/
	jkGmWu8a1NlFHWQll+2X1XVTLKMkfVULbvKpzE0jYxnAMUkDHxXHjkjbYZ/p1PPhjyOKe3y4hMC
	KAbp4o/xXOk61yMQWuzQ+4SnNoi2fT0OnQmpYjwZR1OjYEAcIQgdqor6ruoHILVnz4wditVw27A
	fAGJ+hurJDZSd2H3I3tLjWNagz/UcTWL6ckZDPWAeLRb8SvghMEuUdBZmHFPWsqExSttJcpP1Qe
	J0QLrdpnoeq/aA7m9v2Hv9pfUbjIh+DZNz+KPDUlEP9V7badpHE3bT5bFiC4aBiQ2FTfJ06bT6p
	6rXnaWhA8wjKFR4GN4SMOToJ4=
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608750eec.36.1796091597944;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608730eec.36.1796091597422;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm70938532eec.9.2026.11.30.18.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Message-ID: <79129bf6-5103-4a68-8b41-aa447a55b4f2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:19:56 -0700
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
Subject: Re: [PATCH] bus: mhi: host: Fix uninitialized status handling on
 BHI/BHIe read errors
To: Ian Rogers <irogers@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
        Elkin Cruz <elkin@google.com>
References: <20261119170424.1512172-1-irogers@google.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261119170424.1512172-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e2ecf cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=vlpPlc9-J1Djpf4wdyoA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: _4t50ShCCGfqpdys5HOTNK8AGfqn43FS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX/wN1IWWW6tAL
 SVbbqQt6OM34Fxquik9R5SpqCatt13dPZ48SfMPAyIQ0zmjFST6Ykn69nVC5tI1v6JSkv0aEwVw
 EO1Y5g7TUH7UMjH/vcQxifFDVu2vF5M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfXzmnq74fUsNma
 O/w/TACYi3K63bxdLN4WhZqcE2R32a9xDC5/nVMGF1FHuBpDXkmmEFnvd2686BNolBWkCC+3VQc
 BxWLvQMJqJPEaazEj2n/eWGzPvqjBwbsg4mh+igA+cBcftyKp07tiRuKRmsGyu0BYSHQTY3A7YJ
 857H/shEYRsO+LGwNh/JccsCTPZGRClKTij8iEwzmkjJy75BRb+HwNOOXKSyuD3eqXQ2WWg4Vnq
 HJ35aHuE/UQtgOFjfCZzggSfGSALEsF8hS7pYXTAzlFBr/b9AxlTdKhSur5NxAQuw/BnXqMOBoj
 L5WbOi5x5M6lGy4ZQw+JNDdlxN0kSz4XRZ2Zs8w81WQ1sBLhY1ua0/id1qlakuHMPN+GeFQV9FZ
 fm8OUgpPJVk9W0OQMvgFDmDx2/nZqJlZPcweXTCL5m61jKqaJvekl5Ko0UunD0WS4TFQA8Xri23
 ftUgcQi6ypP1zLprXXw==
X-Proofpoint-ORIG-GUID: _4t50ShCCGfqpdys5HOTNK8AGfqn43FS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008

On 11/19/2026 10:04 AM, Ian Rogers wrote:
> mhi_download_rddm_image(), mhi_fw_load_bhie(), and mhi_fw_load_bhi()
> poll BHI/BHIe status registers inside wait_event_timeout() using:
> 
>    mhi_read_reg_field(..., &status) || status
> 
> When mhi_read_reg_field() returns a non-zero error code before ever
> writing *out, the short-circuit OR wakes wait_event_timeout() with a
> positive return value while leaving status uninitialized on the stack:
> 
> - In mhi_fw_load_bhi(), only tx_status == BHI_STATUS_ERROR (0x3) is
>    treated as an error after wait_event_timeout(), so any register read
>    error where stack garbage is not 0x3 causes mhi_fw_load_bhi() to
>    return 0 (success) despite failing to read BHI_STATUS.
> - In mhi_download_rddm_image() and mhi_fw_load_bhie(), status is
>    compared against BHIE_*_STATUS_XFER_COMPL (0x2), reading uninitialized
>    stack memory if the first register read fails.
> 
> Initialize rx_status and tx_status to their *_RESET (0) constants and
> require tx_status == BHI_STATUS_SUCCESS after a non-timeout wakeup in
> mhi_fw_load_bhi() so register read failures reliably return -EIO while
> genuine timeouts still return -ETIMEDOUT.
> 
> Found by enabling Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build, with AI coding assistant help to audit the warning
> and prepare the fix. Build-tested with Clang; not runtime-tested on MHI
> hardware.
> 
> Fixes: cd457afb1667 ("bus: mhi: core: Add support for downloading firmware over BHIe")
> Fixes: 6fdfdd27328c ("bus: mhi: core: Add support for downloading RDDM image during panic")
> Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
