Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=S+BhZyyksk8ejmD/XkmHcDfAdA5JuUalVe7l5SX0EEmhA1sbzhrfEmebO23+AgBm63aQ
	 516YH8ZXI0Ma/LtdnhL7EpoBUo+ykEx9xgEhQ3CFcmu42KotsNeuVooHl44Eyp6MmmmzV
	 rLMYAb8XoiDbeZiq2I+PShRvduPPWC+79i4Gs0hfESY6WYJnrIU6AvOrd8vtOj0mB4tuD
	 LvopypGsjvI+gYoHo94OXxCi8O+PYKomWQWaJKNF5X/RQjNWxbht9QEWW3PHklIsEC5n3
	 ogZh0KDO1JDd/4ctK/ZEWrKWIwPTwqcxSC58O/STtxjdqZamzX39w8f/P4AA8guxssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=qCwisSYIpmpPi4VlaJpmoELMq2k2jHluJIW2zMVHT3UMiJWQ5AmLWu/QfAu2Xif3IlFw
	 g9cAt3P2pWzAU747/yE3raFBsHYcSDpaR81vGH8YEQEykcx+TgtxteV/tlsnKy1dtJ/NM
	 4D5Dt0PqAqIIFyc7FZBo2rPCFKDkQwjSj/GnLBURrIkG34pifWgH0N4ujiXrOPpgjLGne
	 mhAHKgHZ4VOWphn+etshUIu2Ep0i1kJi3hz58XZoNG8s5HSZp6PioTHBU9jm7fC39wn5m
	 ehc1YnrnoYnmkMlrfJaCCS/RyjXdXnBrrk96MPMUJfEMwbOr+rilUqz0PRMQvVm3APw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBSXjL7N;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723B3606A333
	for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723B3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBSXjL7N
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtpvD2105985
	for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3s7ym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a489564e1so2300337eec.0
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=NBSXjL7N8VyYlCzFc19805MDFlxfwN9WJlSIXFt56pqH0ZWppIybeSsxPTmISLOVhQ
         M1NF3PFDu016PoRNNRPu7xkZllFCq1c5Slg2jxKVke02e6tnR7WJ+2tXcfxDzXm7UwcC
         TNBgfKUlUSHSQR+vR+tGH9TXV1QikzYQyl9JRZ7KogEcg9weZDJ5nrcAvW8mvDqZkaZ1
         rxTv2riTovfv7GvaQjBYA1fFS8k7D3XRin2wLrr4P48dwK5LPZVoVUXNUwhHd9x8kFIw
         cLPZlKT0t9x6Qs6o2QLDZU3N1LY3X2CtuL6HUczldzU8zxggyrs+2K1gO4+yfS5BFcZG
         92Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=u3FPfPDtNl7U+upeZBd+FJ27JuZ9sWQLK4bK6WDEA4O3+JnhwQ7mk9uTVJRS0xm9DE
         cZaasNXoMJR3cFT18wWVHBviVB2Bw4sUJvQpQPTUpv3vKx7xOCvOyK8Mn8X7m/rqR0kc
         DkoxZPh/6fYNA6J4v9Nmxf4Am9zEoYtYKBzBHCOH2nry+T6+reID/zYSsj9livY/kBK5
         qZmnHaFQKImCxhCFrfpET4ocjDAepVDEe9Vc9LgnQFPjD62bG8hZqepFH0eEO6DzTl2X
         FKP3pZ1bwg8vR4fCZR5yfaRB9xXaL9javQhYkefspmRvi9fQLDg7YiT8ozBcqc9N6wYr
         3lNQ==
X-Forwarded-Encrypted: i=1; AL+hErFkRlQtZ+PXGbxG7TGy8LVFtNEYd6KqbqIkCGz6bdKJZNpgDx7K8BVcNsCfzfidL0OlncI=@lists.linux.dev
X-Gm-Message-State: AB4q+uGesH/iC8g8K5D9nbf8HjRnZIyeW0iKZkMU6yz04l2ptpFQ4YPr
	0xYlvJVtfF+bl1jta5WCAue8hZoICO9Cw7IlyRcH5aiGOJbUjbDjQZiRP5J3JdAG2M6b+J2putv
	mtJhAYMmH7u5pjxbsnFZ23LabxSO6EYQpJvHPrYBz+hRFYjdzeb+bIsA=
X-Gm-Gg: AZFdTZdcb54o/5AiEfoLuW7SxJf/cRwU8ag1AEAioibZ9nQkFhUbCXSY9Uv1lqqxHrA
	X8MuSmRi4rSlGhec7gfl0v3CxirJwtt/6E8FBe1tcl/Yax68q0lDZrm5o0eiu28+F4UPwq9wc0S
	plWTkLVsk8pYFNO+N8yRhEjTWEo1LFpe/zMkKnrwqdnvyzpoiaXQZurZkceytu2J8caj7np/66Z
	a7rl54J4RmZbH+58rqGTLgawFpD1EQ54+vQsdvJY3dkAWFGKOOj3sUCYk155Sfd/eIqd9D/h1UJ
	YbMqszN26lSYJFa78iFC/Dq1wSdFnSsyPNQeVojVy31yZO5CDHyO9BNixJuKbpYkDy9W1Ao91+o
	xrI0821y3d5Z4fL5gScW8D+G7XQ7uNTg8Ebb2mbuzvDWb8/TyXAXgQ5iH7DloJwSSnNANd4NulH
	cs9/cHDOyt89d54Bw9GeQL4wOQqUO+rKAO0Q==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010675eec.28.1797616175954;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WCvrcP_qPcv8csgUPH5jcXbNheFb30U6
X-Proofpoint-GUID: WCvrcP_qPcv8csgUPH5jcXbNheFb30U6
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX5Ay13h02hrNi
 ETj1pjyA3F7pTm7IV2PLNOucwLKmFdP1bndX7UERNgHqO7Ho2xQ+dNPVTMCYdNx/zLtyIdrCr9V
 NtLrLibgIVwiYPw8kFqmOdIrmleGCvxQT/YSC+7s+nxgVIcF7/YLRJGGeCovd1jYYjzRnq+/7Cs
 dhT06RJ31KwOYtnR9PXLq+FbZ9bqfsTbyD3GMKGnXSh8pCox1GfZegE2XKWuXhe251E3VwAbpJH
 mE1p7DVPo9e9yfywxJj2qil7jMyhT2tCyRyEeuII98dUA4rkOyLqJKsI/CmzjcsQ+KgD6fFGWDE
 fxdMCv36Eus+ssyB4jqR/t/M+ioS1dbWW1bVbTJ2yALnJd1th93K7Qjk2sDxfGRqvatRW+2uGzK
 xnCh869DEo+LvUDOZMmuR6xYu9NiEgvm3yJjFdL+6cKLQj2PktzeC0INerLVPPVpaDUIAutFENk
 m1STZTCts6f0B01HPqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfXyhSOVTTgz4CY
 xrevDDb0/CuEP0C/MTGg8m0OE+9eeyoor12mJtLC4sQhLEfYgynIrEc2KjbcMUPBiT/NWE70DG8
 Mqvj3T7mvr/Ga2fT6P3zpi0owtOQ9zQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


