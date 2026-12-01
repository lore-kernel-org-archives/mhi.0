Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136236;
	b=aJ0xaMrLQjNZ5WqZu/qGxtILfiCZZsq3GBB8ZVD6WpikdeS9UOsonqwVmPSZ63U6ESNA
	 Hr12AzDrMMwugLuYbb7e3JctK/8ArTeG2kUc8u9RUjh7ClwVQjpjBZSFmyCRgJQUEbIEp
	 8bC7QVpp6DCTJrpyBXICXbsFBSFAZbxDo4WOIdRGluLLGFwZS3skQS7W/ZGgg7HVkCN7K
	 H2dzPtGtqKCJ+9a2cUyKAhmCReK1YFJAC8j3jdpJeOlduO7oZM3pUaGvpq/LDoCMX9AGQ
	 ep57xysDFFseHfINUWs3tjzSfKKu171WUkDui2OSp+GLNr5htcvNOcNsfxK44Wye8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=;
	b=XITPFKWpkD1dTo+faU6zFuSe4uUzRGBC7F/vUc6OpaR0Os9d+9bMDYI5qxgZCOHwL4H+
	 o5sFgovGHmciMO4Dz6H8kdX/GeBncK6abttlvyPnC4j3eg4ObLJgJ1JnzaMSf2V4RZcSo
	 3LGfFELV76wtZcZ4AVqMCAQNLwVs56JyMPDGtGQQ2jnxoLOLa2fNel0L1Cvuc+Aomjia9
	 aqQM1pIj+NtOMpMsaNZT97X3qOxAb5LmSF3egXx+621TIWYWQeBY5Q0iqtWm5hp3hxxU5
	 TFoMb43YqMhQNQklk4/cZFP8RQxTlimUwSlK6LGU02g7rnncSCskkvE/OebSaH9FLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCffvHIG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVyviP4P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A62E606A320
	for <mhi@lists.linux.dev>; Tue,  1 Dec 2026 14:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A62E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCffvHIG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVyviP4P
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1WuT2072092
	for <mhi@lists.linux.dev>; Tue, 1 Dec 2026 14:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=; b=eCffvHIGdeC34QGx
	yqJgYJaOw/sKQ001ca8fSsU1/H9+SH2T8nDzBcdvFOsmaj/ZZTZPdvqZgZR3zUIo
	6WWlNUOJ3tJOCyrkLK29TJRMJb6xQZyVtp8xuggKjpngnqbpMSVHdDSqTyseMVr0
	5F92AA5ho1Awkw0KdzNuTtNtvQ3fTpuTJPUm6exK/RdSLltYUvT1sXbxnhPlcJGM
	wORCNrMakkGVlIdvxQSK33zZw7cRuAgv765aJpLZ4twLjTsEz63MkCel8cdnu1ze
	7+Bq/ZbGVoz4qDdVc18M//9LNnNGQ5RfDh2kFph3OMf5e5YLPSamQPO5xfcaoBxt
	rIvjGA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadhwxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 14:43:55 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99beacb773fso236648241.0
        for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 06:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136234; x=1796741034; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=;
        b=gVyviP4PjgDwD4B6djZZwXbuPnAvqP+9jGIMup12iM824Nxaig3Ff8UD2r5+bws2B2
         puXZj7TAKJAIImNH7cHn4Jcl1pWLUi72slpP02XElGttv2WhQECG5Ov1qxK+b6RfCT5F
         gNoh2WsBKrVwSdVNY/jwF34X7syXNkiZLq4snKWpXuPNjy3aZuc6oB8c6dhqjuVYADQX
         js8OxOHnCeeDdMT958QPEk0j4qWdA+zQM9+zSzzYCiekwJU6Im6tVhaRlK8AgrIIDLIs
         E0S6upYM5ZuT8GHab6DI1lKhgjOf4kOw/DRceREtypTm8jBTZ8G4Pp34SQdUO7s/ojX1
         l+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136234; x=1796741034;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OOoHkO022sSFqHdSHE0dn65OmTkMyAcA2chM/aUXQJ0=;
        b=Ju6arQ8jHd0TlVaDWZGxEq7b6y79GCJGzjXm0IskCYFsC1tmiG1z6G0yfNAfQSu9yt
         Q1fAd64c8ugozy8m7NLG505xLUwp2AGzNMSKBSaMGub7JiRn/qUBfaG6QSYv/b+jhXkc
         f2xTPOjaZ32uGDhLcE2/mPG0ralXGnqb13tPS++q+4Wp+8zHUs/aKN7ZLMM98wQYIgvm
         n8o3his76vUv43a98biHEJZDpXorygpBeYt8sz+x0W/NwWugwovHjLgRqk7gp0JZ+LV2
         FdmDilIk9rlw8Hu5z7ABMzyALzx+YQGx/8HlssM8yzcJgLFpepZfSSZk0/Cfb8R8BBff
         /MoA==
X-Gm-Message-State: APuU4Z/kMTglAcshuIofXT8CaBXz7d3dUpwQkvd0iGbB3wpNElNqJ520
	WkcABvO990Tkj7oMi94PrLSWyEX+/LN7YtiUCyRbMyrc+iXDPSkBJA9t3cxcxhpmQr/k5lnB9SB
	CMAyYoyh3wIUsBMuNJWeJpeThUI8DWB3lRY80eRRSwSJaupAyDIYxOGc=
X-Gm-Gg: AZFdTZdCmYLC6hlYMN4kBa/2eFVXp06IyUKaCNGU9PcnC3TXheCSXbQtsMrkdAnYb8E
	0fyxOfDH8o4E4usyWnfQIIXFG2hD528YiQLqu/jndPBC0KQ+5PuxZ6dPE0ev4B4nOi5bWlSnuce
	ppv+SZ4zZ/+rxBKR4nbPBKvL7cs4MbxCLbZAwew0i+PfcmuEjB3GNuq8PYtWzG/rXsfNQC/kUdd
	6lb+662sj6eHMa+TYCmpV+xxe7mT8Fd5Do1GmIXDaqjx9WF3Cksg79jd4e2DKg3LrKtVv+E6fdt
	F3HXXcRTAwhU6S9NGyj023HCwzuZZ1KBDj9xrMl7yQI/LpayBq9YtBEOzKINYdDhxyg+lKhe7G2
	Fn5lhMmucueyYt42tqoOSag2JN6+6Tm4FEXd08WcDgHF/gbITul4Z6ac=
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr1022506e0c.4.1796136234066;
        Tue, 01 Dec 2026 06:43:54 -0800 (PST)
X-Received: by 2002:a05:6122:1250:b0:5ef:faf9:5fc0 with SMTP id 71dfb90a1353d-5effaf96dc1mr1022444e0c.4.1796136233153;
        Tue, 01 Dec 2026 06:43:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afeca8dsm1290340666b.75.2026.12.01.06.43.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:52 -0800 (PST)
Message-ID: <533e9fed-1d9a-4bde-aecd-c44d480191ef@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:51 +0100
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Avoid graceful power down
 when device is disconnected
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        ayiluri.rashmi@oss.qualcomm.com
References: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: pfDhjL2XTuc6Dr8jGbJhmSlI5DzMUlb5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXzIJominosl2q
 KbdRezO7CL4X6NfuqP2iLXXEz/3Da3WffozL3JA89KlylYEZXL0ip02l16PS+R9lrjykgw4N/jF
 yo9CUMsCNgKU0c5VLDg0idHeMZiGrEQJOhDwubvJVGjJv684nzNqUblgLZeWj/KjGvrJmSddYcf
 Tk+NRsx2TUJfjzUB/Cpw0/ljzf5Eyuz4Aymw7J3dLd8KQt7leIgtMS0La/OArMeQ5/qehKr9UIN
 A9Pt6btlh9Ji0selFUuf9JHHBmNE2VJt+980UaOZMXR5K8y/rFrxDR5yHyNSwswBfrq0kpNWQna
 22+68nmgqb/nHopQ0lxFWCvMypywgksb98rpFTARsp9gqoHi11T1jtQi/7+FulTIIEK4DhqfNXL
 y890aSfsWH0qlqHC0DzeqaS71Ju8olCj10hFB5BvpzBUeeAhR6OZsXpKyIKbYYSmDOJb875Na8N
 pLfrH9mNjNSf5VELYww==
X-Proofpoint-ORIG-GUID: pfDhjL2XTuc6Dr8jGbJhmSlI5DzMUlb5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXyl5CglvnB6pD
 dAZ5Rek0UhJs9h98wOJaJO1/0RQLovi8lC/F3ggUc2mZGPz29+ENdee9Z5gIOQnkSg/1ye985uW
 T8rLbU8Mm2iD42nFqEpKVFOblhkBtEI=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0edd2b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=sUfP9uNOrQfIUmVW2YIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:27 PM, Krishna Chaitanya Chundru wrote:
> When PCIe hotplug is enabled and the link goes down or the device is
> disconnected, the hotplug driver removes the MHI PCI device. During
> remove, MHI currently performs a graceful power down, which involves
> accessing MHI registers. If the PCIe link is already down, these MMIO
> accesses trigger AER completion timeout errors and flood dmesg.
> 
> Avoid this by performing a non‑graceful MHI power down when the PCI
> device is marked as disconnected. This prevents MHI BAR accesses after
> link loss and avoids spurious AER errors during device removal, while
> preserving the existing graceful shutdown path for normal remove
> scenarios.
> 
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
> index ca9ef4aaa014..6db7fd2bed7d 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1512,7 +1512,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
>  	cancel_work_sync(&mhi_pdev->recovery_work);
>  
>  	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
> -		mhi_power_down(mhi_cntrl, true);
> +		mhi_power_down(mhi_cntrl, pci_dev_is_disconnected(pdev) ? false : true);

"!pci_dev_is_disconnected(pdev)"

Konrad
