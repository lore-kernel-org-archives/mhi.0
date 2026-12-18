Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615260;
	b=pgsdaYJVVoT/EjVWCqQIvGPoOvtMbrEiqdMBIDVgqtpZygv+Nh5rSEaAVSMtnYxah1b7
	 Yvxk7InUWidnu2kqPVIGMsYgoQLn5AvSc4yIQHFIHCzzGc0aqqRZs9+HV5YOBOkE2YPgD
	 /2laBuCagopf8eY9gppF5YNa0FSdYdT8Ksrz+248PbJpvfRJu2TyJr2rmIvc55L5JaUrR
	 l7QEZW2tIq6GIIN5z14jvrG1x5RXX2cHOn0Vwx7lCOLgPd2tS181GaRdv5mLp5mwJbchu
	 23n7vqVg158xVHN4zjazvbjBiXL8CRbOJ4NO0U8/UbyBNF/6YPAHncppaWQcBTPRI0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
	b=ZbIJ4bbs1aGela5jK0gOZK4KLDHSuWTgqrz0M70ee402wvlqBpFt+IbCF4uUqolzrDhY
	 HfkkSdaXnJ7OzDu2EN994xxhQVB4l5Q0+EuetakXprD30Fr2x4kS72qs5cCFiES3YKt3r
	 1Ek9AaS2ngKoaIBOPzi/+EhxHH2tHi084k2jimSLBAM6pQ0FtexioYOLvrZ+ssQdOfIwI
	 0M6WqCxJHMKlt/Bm8MiMX17pq6CUAWZZMeGS7QAJvMhldhToXaWKBt8xC4D5WttXZ5Hsj
	 eclkcXkhWkRg2RltpuU8TlyCESq22E1suoaMStZ0OVvTSSdgCAGS6xkRP0E+KqCJ4Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Roi6sCYE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12C9606A32D
	for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NA8bUncr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Roi6sCYE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtvSG115774
	for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=; b=NA8bUncr7zFPwR6r
	GqC3X5J1Y4fYgk3Y+POt/NnMYZjiaau7GtSDvZ6Qpa9E+YXVontojvFHDUscDxYf
	nkZRgbMFz98zHsdRxBjY04U7S4XK7yrQqwUQmvbQJ3STmD+gNbsnvBNwM95r1BoA
	+h0fkiI+/wOymLt2hZ2TKGFAxYCI7EdsjaSq7UWZuFtnRe1uWbMgDcauAjyFLK71
	6jp16nXnUimmg1p7a2yh8zAVkqgBsW9teGj/uh4029Kr5d4dtwmEKZnMIigWSRDB
	BRBctJumaPvjmqruSInwYNzq4Wlf7r+5jl7amb/223mj+gkYh2jY7QAFkRi7B6ew
	tw47Xw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaakp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:34:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so2503067eec.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 09:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797615258; x=1798220058; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=Roi6sCYEVtcEQzcLlshgjrUusYIe4gRt5ciGW5/e9ukO4elBK6hv/NABNG+uyuf3bl
         3WRjjMj/WzLdk17ToONwz3yzdpKchizgle3WYgpRb5XBJEoAd4WRUARVSMp12yay+/kI
         o1CzrJW50W0g5bWEjsW5HS6pYbDdSVn7Q9fV/u2HjAn21HPDbFu1X2wcc3lvZKtDlwhx
         1QNUqF1QDE75ElI29/Ch+ELB5OrzAn/87OpV4nC1zhHIpngXiFEMDBAso+ujXVGtXlfa
         pIYS3BagvMkyclCK2MDMrxwE1U+oujowguIRVHgqLocdijzBTHHVb/TlgAvjUiv+iZuz
         yvjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615258; x=1798220058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rFqkIO1f4mQkzvDMtIuekHUnilWLAnxt8X37J2B3jsU=;
        b=tcLlcavjusXKKvQYaYkGV+rMSzQQ4VsA3lkQqxfBfhB44Tv3vO9yFMRzCvpmnTEld+
         GoTWVMtHj4nmeJXsX5fe6FCikvrj66IL1TNGV2j0rVtJijHP9y/TlnoLbhNyd9zD5k90
         JoctI2yLFhG/M4UeOfQSEWdLZqJ2FwRhl5YHNRUNzjMPekkj53r7Y31o922g7MgbD+Wj
         bWoHyr3/U4WkKLsvGTqSKtCgH9INLxtpraTPZE1dIijEnEHACzq61dUIpf0UQigr7WyZ
         fzcfaHB6GzEbaHscjkOZuki07SmPqHQVDM35hnC+Tjt0uEA+B6xi2HqHvHS+qysXDWTB
         yoDQ==
X-Gm-Message-State: AB4q+uHxWSyfRMmvzi2KQkoqYUOlk5Ch9SkqSSzXrE04ucpQdHu2WVYf
	MWP7VI9nj0h1eIJsJAbm6VAKBLQnKSIclCiJnBkgR9+NDmZaCarrkEdrkxf8qVnS03RwS9Jr8Xd
	yzb6NDJA1/ZMRtPhZwRh/AQlXIg/MiPhsx+AsZ/e+2WK7MdN5gmWZ9Y4=
X-Gm-Gg: AZFdTZe7GwPuGGUuQArj+VSFmS27MIYHc37FHUfGpyteC1VWcy6nb+SmaGmMLIZF45Z
	Ysonn5Jf/HwqEQA0kjy1p8/2O5KrddrMFlPsE45CaiWXZQ0BK5GD5FpXs5JLnVF/kwfDpkpVQ1w
	8lu8QCaKRMSguL8z/mrJPP+RGYXsQ8etvJjwLIU/8QjAnCQaBaparl1usLM+sn6E0acrNCW/ozh
	MXP9gnCIQytbgPLO976yqEJjvZvCqHwZmfQYYQ8fwbl2/GK2xa+lkcdOYiqPXmQFVD+9AWFQ6Ml
	2C3EhJyQRI+DwG8zQmCJc7jYFXGZ/esUSADBqIxAKeLZLCiaN0Ckr+AQh2I/tK5P1ze0S32yHUE
	+LFwgOREkezek60yok+7kRUEKk9tOiARPNfS6m+Vz3+Kelw+CXX39ajC23KaMw0ef6mUY/1oLAU
	WK04O8qdkb/v8B/TQyH8TndyCIfOxlQGdn3w==
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924444eec.0.1797615258106;
        Fri, 18 Dec 2026 09:34:18 -0800 (PST)
X-Received: by 2002:a05:7300:324d:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38a8496dc1fmr3924413eec.0.1797615257535;
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm23743897eec.21.2026.12.18.09.34.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:34:17 -0800 (PST)
Message-ID: <0c8bce73-43fd-4817-b8ee-5238b2865e6e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:34:15 -0700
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXzykgrQFj1OJQ
 Hku+L0sTG7GtKldbzqwMgJC6ZU/44O6mo0BSQ4nKEoEm1u52yIbD62AyDmLkJ/WqWqnVlrBW2sc
 VgsfI1C/IJLaLiRMrZs4TWo6TTMoto/9enrhTlc37aAvsbrRD5Asb9ixbBScBy5eZgVLgQnCSWB
 P5noGa1xD0jZqUzljUykL7NgEYk0FLXQAH2laIUcFlsgkH2CwEY46VQ0cyOKGbGZPGgjkCcoXC+
 Tg8wE6Fnn+43mPnutNnOWQSPlbWNk1QB6w8/J4I3oFxRKp+5SSb/Ahz0bfYv8aeZ6UDvhgRY+mk
 ZlujzNBVpv44jLMdjjw0qQJeQCnJY2YyyQsuYoirVKg0EhgUajWD9RCPiLJbRaMXmSdhxa+Vddj
 vUGu0rKtn2eN0zI1uQbKMUihm8igKRW545Z5Ap30QTVceU8dq2AzZtYi8SUuUfSIPnws9gEpk7t
 XxS5YykTpVymupQqNOA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b256e9b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BWQC11sj8KLq7Uw3elkA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: H9Zh68sJs__5h7K2j-cabssYy6um2yWH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX7fh3SHvnYHI9
 zblEa2MuD5VZuOPPDXz5KH0XUhv/m6wSPj2n0XWEmza2S2TOR1PiwciW6+L1f4KDr3FmAQOm4wH
 e4+ugNXXDyj/XMhNkrie795eeepre8U=
X-Proofpoint-GUID: H9Zh68sJs__5h7K2j-cabssYy6um2yWH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180069

On 12/16/2026 4:47 AM, Xincheng Wang wrote:
> mhi_pci_probe() saves a copy of the PCI configuration for recovery
> and reset. pci_load_saved_state() leaves the copy intact so it can be
> reused. The driver never frees it, even when probe fails after saving
> the state. In one test kmemleak reported:
> 
>    unreferenced object (size 96):
>      backtrace:
>        pci_store_saved_state+0x100/0x220
>        mhi_pci_probe+0xce1/0x1510
> 
> Free mhi_pdev->pci_state in mhi_pci_remove() after unregistering the MHI
> controller and on the mhi_pci_probe() error unwind paths.
> 
> Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
> The fix has not been runtime-tested.
> 
> Fixes: 8ccc3279fcad ("mhi: pci_generic: Add support for reset")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
