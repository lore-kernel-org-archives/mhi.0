Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985118;
	b=innvlLfcOcByq6SVcB9pvxPHz8scTiV8kJRa5MiYBkkVu7rDW1tUO21qms5E8UESf9Wr
	 nJoCdI0tm7LhJCMerZ0FLOml1vxuStZer1Zq3zUr9ANdRHdugVwqLfuwARAd+1iAgtgD3
	 lwVSKVP/pWMJ/Ba1HVv4nC9vWtffjU2BP7PAZj3OKZVxCICjY3FZVKUkSY+LzdHiOAlQ0
	 p1vhTK/nSpo18nDPTkwBQRHgrBSj0bwcBA84c1IaR8GsDEuhOCZvLdxYH8XDQyhOYzooN
	 GXyG7v6kHAhOFD/nqqEePFwk2/gjs/D1N4TJjrcGtAxIzadPfgek4o2QnDSFm0KDLPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
	b=M3Trcv/zoBLtzjrUOgjHj+dPXyBbGiNtywD5YKcjQVkUVkpIAhwLbYeaDUNbYuV6A8jK
	 5WObQsKinulgN/Tv7YCviGoczLR+kv1iLYZ/NHhyJED8Q9vIsuuMSCYsnDs6wubvYBiqb
	 YWhFFuvN/O0kEstNAlmccZ4+G8iA3CYPWYO2i2+c0NtmHZQEKU9Uwcc/3qcP6LtyGXQ9f
	 PUoUlnIpt10mfX35A7lzRwwulpxc184yeSHBKxURMO3selTJaN/waKMKKjAc7jqDPyG7I
	 PaOCsiLlA4GYa3CIToGINiMQ7B+IDNqTecDyw1LFTe+o7n6kapHukl8kkgPZAjEw1lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exhrYElC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747D4606A31D
	for <mhi@lists.linux.dev>; Fri, 11 Dec 2026 10:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BE7r+ZSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exhrYElC
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZLx2956647
	for <mhi@lists.linux.dev>; Fri, 11 Dec 2026 10:31:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=; b=BE7r+ZSgfGQF/6gf
	nQ3XH0DdopR3KEDeG1BJQlh/OBuSE/ZIvhub/hCDU51+amBjsz5lSNwBBv8b/fCp
	vqlKAMYU0i/T20Ke3Q7OxHTpUVchJtv39oHr03N/Rsx/rF4QMq+lbDPWmbzE2esE
	7LRoNbdSAgfCrtmQlbXDkWLe6Qaf1xxtb27cSJIkZbAbNZknAVzKndOW+KijFok3
	NpjhwaanLjHiIv8nOp5stjLDubf8bzIT6B0bftrz8uV9OkZS6SRgL14LpV/NcNGs
	T44qC3kMnmENSET9l2i88jUEydBrUXjuxo7sP/ldbubA89VZrq+f5NlkwdJ7rhGL
	/QaS+w==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2k4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Fri, 11 Dec 2026 10:31:56 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso2276891cf.1
        for <mhi@lists.linux.dev>; Fri, 11 Dec 2026 02:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985116; x=1797589916; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=exhrYElCaRIMzxyKl7a8VPxg1NeuNkFjc6xbb4+zUVYOZ80JUX31Vy7VmVl1bqAGWn
         UOB/Frb+X2AGEyoW9iST2k3t2helJ7OknmpyZIeXzV5N6gIsF0fGjvUMLXD1RIezTl1j
         zusrWGvSOY3Hy58Jfrn7vHoKvNvkENIR93d58hnxX+616wUhwcSgiXJsJqD2faVVZv5j
         RMrJ7oNjqW+fGSTRL2hfvEkiN5fTstKOrCG2djFmIsjEUcIYmNew7M2K4GTfG97fLnSo
         fUARhUnHAr7eXJ5WGoc4j8BqDf+EQw1YseY0hDaYvK7NEA9Yul8Kv4LSSULA1vVvH1Ot
         CDZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985116; x=1797589916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/qZ6w2f331snKy0HVBM5bL/l6mId00Vu1bEE9aGYvM=;
        b=KCywtWZnpbi8Q2lwtmnowkfIlsoQps0OjgjRDBl/TWit8tlx8SffkVsGA3BgCdC5M6
         rSLZint3BmCmZKpChNmTfw1XC091TwujO4q+1kwSJx6PcpR0LhpP+SB4AQow32pMQ0DM
         wupNj9w6FtvQuYOZGOmPuTIsJLUuOslYHGxkgD5JcdF7bw5DYKa5glIBy1IRmW2P0hTl
         bw4akSQ5z09ylXK3670brTV4dMXiFbNef4KdWUpe+/YxfikMM24Eu4T06zoeE6pO20Y3
         SVsaUWfOfyN2Rtz7TWmRSA92AQqmjsrU4AFwORp+PxcDi/A4iyHMUH2PzObA74wdJG84
         Ff0w==
X-Forwarded-Encrypted: i=1; AL+hErHDwgFyozXFHW9vKkLlwfw9XUeSxSVwdT6OL1R7jo0rWYJ3jmNkM2Fc71vYwxfJNFra3PA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/qnb1mDo1eA65eNN1l/UD+e4wKXTkPk5Wzu7iz7ESrzT7JyZtK
	mj3Uwr9IeekH3uPw/1KG9+eaXI/RdmMMwxXXBqoIlOW4ivR+ZNRlab5wSqISrH2qAii1G+ECS4Z
	bt6Fe6oyZ2V0/uAuOdfJ/v3+0Wa4uuGfmOdtuuKjCMAutI230KUxk2UA=
X-Gm-Gg: AZFdTZdYV/kLKMrV+NdlQcGhep8Yr3wYgw+nQi1B3BqC/krlVCXC9zLF/nqCRbRGH20
	6mvb9WrfTBTJUyNncQewHYPgs+ZpmQugKwZD/tiT6gH53OQ+syCNUCVJpPV6JiKltOWfVIlZt5P
	UDdJbsYPAR9T1UFKuX3KKybdh2i7P+qP1q83ARQUq4gIFsIurJ6WVO+qUw8z6yGs5bvXE5AAN26
	4nJKgg+6VNFG901hFi5qtcwJDTOd5GUjMnagZ407RgYlf2oW45qPI7HxZYHMJyeKc+7jX26AJXy
	DPOOn3EeJkw2OtFgzvIXG0DzLXxPtY1ZgrF8oruJZH3wAB275ifTfgte/uyh4bi8ZIanVm1uLtT
	ndO6OLBwMKA3g8eoEvpcG6hmcfP+4D65MyHN48XpmIIqHcS/eplTRM111b78ZqwwXs3ATaMs=
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950481cf.3.1796985115660;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
X-Received: by 2002:a05:622a:1f91:b0:54a:a0ae:795b with SMTP id d75a77b69052e-55e9fcee4admr11950101cf.3.1796985115204;
        Fri, 11 Dec 2026 02:31:55 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15fda1d28sm624404a12.13.2026.12.11.02.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:31:54 -0800 (PST)
Message-ID: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:48 +0100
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
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
To: me@dawidwrobel.com, Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller"
 <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Kishore Batta <kishore.batta@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Johan Hovold <johan@kernel.org>,
        Chris Lew <christopher.lew@oss.qualcomm.com>,
        Daniel J Blueman <daniel@quora.org>,
        Sergey Ryazanov
 <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
 <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX4by0xk49Vtlr
 nQzQvofZaBF4hk0b+SwvEt2znZPtADDcqzLsDJip6srV1yD0RMJ1ueQKG9WQpXPcBKavRvNE7th
 0e+2rjG2Yz8WvvlDznUKNzaPoKosoB6q6w56vQGA0Wyucw1tpp5Pxq9kmYgBozB2Hxp86pQNm2G
 S9UtL+uLHhaeI2vb1PymL5JtnTrGO6my5G0wv9A9i9+TW6F5D5+k07ye0Jr6zGfNBTZ01AJSmO7
 aytsRJOTudZ3LOVJvYxAbJyHsb5KOon2/LIuBlqsSFhswpHGoLqgV11NjDjaaDX7RzPBNpKPzRZ
 y5IZj9iMRiiwR8aXpt2ZF/mMjNEIrzd1SC7FkTKgnNdK6poRHOPa6W2FerOwAWOeuPeFVX4fBSa
 /mD5gaXViu8H6PeRCRwvnCJXmgFlf/NrZLkEQ4KH1u4O1Rz7faZSzAmFDo47/Br5LADXcgAQS3S
 s6oZVfxnBtJ3tWteRvA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd11c cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=br21HGidAAAA:8 a=ALsuQThUxScZ7_nNM8IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=rq5_1Q1BYlbxkLLkNd_B:22
X-Proofpoint-ORIG-GUID: 2sVsb3zrIsYXVZumOvMlhGk1c9HlPFMV
X-Proofpoint-GUID: 2sVsb3zrIsYXVZumOvMlhGk1c9HlPFMV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfXwq0hYxNTRuXS
 OdVAs8+plHl624UXxtp+M3rZ+fhteNikwZa4DVP+1+1uPmxVcjZZClwsdgzOkI/kW6B+UYKQuJC
 VytodcxyKHv2Q6uh9I0ttoc7C5btfuQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/11/26 2:51 AM, Dawid Wróbel via B4 Relay wrote:
> From: Dawid Wróbel <me@dawidwrobel.com>
> 
> Embedded SDX55M modems without flash of their own boot from the host:
> MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
> chain from the host over Sahara on channels 2/3. These modems report
> the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
> the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
> so the PCI ID table alone cannot tell them apart.

Can we not discern them by the fact that the flashless one requests
more images then? (i.e. runtime detection, no dt flag)

Konrad
