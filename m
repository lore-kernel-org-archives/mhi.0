Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092047;
	b=mKY4B422M99xlDQl4NmgI9LFuW89DjPBlAppvgG5FBjWVgYQLocHe0LcNNZONxDQVCeN
	 qtVV4gWYXfoGVDZ87KiV/CqRcjucChaz0gsYQf1GOKEjfyn4yt4TktWfXM1GcMgKT40Cs
	 Hn9XUGaE8k9UqyE6N/mvYgqxw1/Yr49otjJRp8RVTo3NtAGJFCYUBV/s8jiy0bM1+NyV3
	 /FBEy6M/MJH2KvbYhtPZjVmA8QUPe+MNJIdmotAwjsYU6uvkZolvFkgPMocrfJi5/hlxh
	 48Vx6m89Hz0gYbK4p/UMjkEPOddfZkysZwVMEHEYAFl/WyFIFu21IGrqo0rh7c4bzLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
	b=4X8e66HGGVgcsoEJrVymbiQvcriJjnAi8TUrtPN1Qh11gpMyYWk/+PyR4a/ih5z1DlNu
	 mw6pZv/LUjD0fjhIczzlQiJe4jt14DM03LGEyyQ4H2jD5yI1FEMyNd8+0xxRDULd3N+So
	 k2AIZ0Xfay0SLWqPlh3P5/Xt7sCB/g06PIjOgx5ZK/IgHYdbC33cTi6fQcBsbHr+ocXji
	 s1Unlh9T9nspxl171ZdxMVI8SMJ9ncbgjPbHBPywP/BfyWsOY6ARHhXH/BlIiGw7tbzAy
	 ay0STum/8D7sX3tfNZmyvXTxAp73yoCJZGjINmnTpk/duSMKpZEbSWXq/p2/TdDAFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO5f0Bds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOHo5cBC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053B8606A320
	for <mhi@lists.linux.dev>; Tue,  1 Dec 2026 02:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hO5f0Bds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jOHo5cBC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9I3024662
	for <mhi@lists.linux.dev>; Tue, 1 Dec 2026 02:27:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=; b=hO5f0Bdsl2V2NnQ7
	WGC+75cOFOKrZ8UGqcfbA8bWiy2Ev1uqVmeaj+SiE/s29x91Dkm/TLt4DLXh7LnE
	xTb3j+AeG/1s4JDBhgWknbBJyxABiOC5l6aaU3pX3sC9F6x6yymkAyUqlVGE8h4Q
	uY1QfvDcLKo+6Z0k+yubhaHMLUh+Q7u8h5Nxe6FE0qVdaBJjX9in3/lZHB0ehRYO
	05as7iRRh++9ZZgCztKeU6uyTv5wXrKRNdeHmDThkSNge0fYzzr3Kwbctgpnr7FJ
	TWTyLnmxcpZxMCRCMHVIrMuOOG8NBrPQ72mAaCkakylbpmvp33KUBqKehJjPtZ0M
	MlBdiA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgs85h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Tue, 01 Dec 2026 02:27:24 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b588e4bd7fso6756144c88.0
        for <mhi@lists.linux.dev>; Mon, 30 Nov 2026 18:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796092044; x=1796696844; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
        b=jOHo5cBC7+hduUDttOz6eLYxm8hxST8u43XPg8MwV65L5ATznrqsbn3Xn8EuJ2r+ce
         MGo2hFtI71N9EY0y/v3kobG9wog4UGrcJiYx+CLb44xJpoCQ0Z6/0T6l0bwdLnWPApHu
         yWLv+cZp6o+mLT4D4MghLV/kKViJiNSsbO2jHIGByoqcPwdnUcTdIybd9XLAVMKZhdky
         BBK5sKP7TGtdt995ZEntR1GwrBbXc48J59c2VM+oFH5hIpiZKpYl/8c2SfxJznCJ8NuE
         3g/ur2yGA0CVNE+RIJV9gnGiSLh2oRPqC2YJUqIA5KoKIVIDz+YyDbS0ZPOCQXtgY9CP
         ePSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092044; x=1796696844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ui50j/zZXrZfqavREgSFA7vVYJMQW/2EMVQ2qQVVJ88=;
        b=ZxKOySsWuQy/hSCJgSAGR66BOXY6WmdDyf0SXK2pJXBLEURbsFp/Z/zaguD4K08Kwk
         ppxkUOTEhUMk0utdX4ieePScNlmKv0o6PO/BhjRkce4EPhMJ9paxa1NdaKFCodnOsJXV
         Zh56pr7ka2jULH5qeGDjlO3yr9ZoC/XyiEjy6idhmnTkxLz8Vd/h1wFFPo3LDNKkaiVF
         EtopgN9JPKHXfseNU30YJu3SXYCAanHIwSDldaMMSM4ssHM6tM+ojfV0eJlAuCUs4d5W
         TQNlljA09ayJwSX7KSE2u5A3pxAnx0/pEky4+HBAuksk9sez/evAnUxc6KXWPcfR43DG
         s7Zw==
X-Gm-Message-State: APuU4Z98HvG+gN0e52QQOagT6EIn/drnCChayhSxXl7WO01JjhC1bOL9
	ZLMaIA4W/OutHiOCvHQRKaDq+JmgHzJnmn6b9jnEp8Gh2LkDLICurTtKejd/24jA2QOMe7fYwah
	CifP5fvG77Hqlf+zdZkkt6uYH5sI8KgHMeHMh8AtHktTvyrfA7pztq70=
X-Gm-Gg: AZFdTZe0A21EydYZtbEdjE5m6A0JwtEl9dY+bFPuUkCKxfx5Js9k67eZxbFkQGaC7Vs
	EnhD9Pxz8ayuXGwc3+1ZhDcw/JrCn97q/hB5iSd5kE/bC8jAqWOb53HF5vJ4XnULNQPAneMH2HQ
	Ks1j5xVA5bHcHsu45y3CrbysoTfUaB5vODuoYUqIIxpkp5jfF9XLNBtcCeVG8f2scSzm/UYmiF+
	CMfvmpMl8QwsXK6Qhzw/BHkzIarYuoK5zGgNW0mvyvllI08190OneCOPHK1UKhEaT1EZBT58k6h
	Hj0jawOL05X7r3C0/FaPcaSXzD3JwANEoPtch2COn0Bx3zmAUJrWMUn7qD82ZHv2ctAujE1q9ZG
	rvDILeGorTdyhNBlYDdHxSRfNuQcHeEyrZDywpAJ+trB2JKiXsDatRECO42GbGw2uX6drPkVxwK
	Ra/Kt90GC9E2DjauNgf9QXoww=
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr35982888c88.28.1796092043754;
        Mon, 30 Nov 2026 18:27:23 -0800 (PST)
X-Received: by 2002:a05:7022:1585:b0:15b:7f7a:730d with SMTP id a92af1059eb24-1b55690c5a4mr35982860c88.28.1796092043181;
        Mon, 30 Nov 2026 18:27:23 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm100005774c88.5.2026.11.30.18.27.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:27:22 -0800 (PST)
Message-ID: <7a87f13c-784f-4850-8409-1c3bd6718d9d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:27:22 -0700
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
Subject: Re: [PATCH v3] bus: mhi: host: pci_generic: Add MBIM-mode config for
 generic SDX65
To: jimmie.lin@gmail.com, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, daleyo@gmail.com,
        Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
References: <20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261120-mhi-sdx65-mbim-rfc-v3-1-20741d24da0c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX2A/bLMBQx2Cw
 IPT3qOJv1/p683JOtUhWM1qyZ3fZBRgCcijZrGxewS+4RFjjrA6yzhVzprMAinbbcduPGSzqFy1
 7Ymois4s67eiN1CqPPV/VPHKTrEnBbwfFxjiBo7e9v+sBxSwaP47WeD0n35ZaHQEHqfgSyBtHR7
 q50FyDFK8eOCWYbHvDiGj6gE3VACVbDmGxS3Vzq1gxqNCNmo7TJb65gWqSybWy+wRnjbJXai0BU
 DmfsU6ef8+wnUAwOqMNsAH7yz9+sBIyLRAJ+/1h5ztYHDPST0o90MXFSPnnSmSZy6U8Rwpxj6YO
 xE4UjI7EBZut8q7IqWmr5JA2gYBiA3bGr489tqGMzu167rtssz/aF2eVclsLthfSYAk+Gf/S3of
 hssCkvNiT324/MEfXbdow7Ar+Kr90u9WMhHkkeQJgnU5vcXIqIr25C6D2Ugk17kp6yanfvh+lyy
 nT2Xo7vUjWtZIC3Pfaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX+KW9iJ0i7A/v
 aL1/wrc41iTN5XKbfA9/V4pql/YB1/2FSaeuPAo9XC5IyB55jERTfA+Lh8z7Ti37EjIzhjxHFmQ
 xot4wNYWmX4k6xdpdliBSiD8DcZU+HM=
X-Proofpoint-GUID: 6BoXkZr7SlAi7h76L17sLivg9rYWpVrZ
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e308c cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=y2ZT3rVQtDScxoNAE1MA:9 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: 6BoXkZr7SlAi7h76L17sLivg9rYWpVrZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010009

On 11/20/2026 9:30 PM, Haipeng Lin via B4 Relay wrote:
> From: Haipeng Lin <jimmie.lin@gmail.com>
> 
> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
> firmware it ships with for Windows.
> 
> Control is MBIM only (the QMI channel never answers), and data on
> channels 100/101 is framed as MBIM NTBs: the modem reports a WDA data
> format of raw IP with MBIM aggregation, up to 32 KiB downlink.
> 
> The generic qcom-sdx65m entry names channels 100/101 "IP_HW0", which
> binds mhi_net. mhi_net expects raw IP, so no data session can work.
> The MBIM-mode modules in this driver name them "IP_HW0_MBIM" instead
> which binds mhi_wwan_mbim.
> 
> Boards with a Qualcomm-ID modem in MBIM mode have so far been told
> apart by subsystem ID, like the SC8280XP CRD's SDX55 (17cb:010c).
> This modem carries the generic subsystem ID, so select an MBIM
> configuration by machine compatible instead.
> 
> There is no known way to query the modem for MIBM mode before the
> channels are set up. As a limitation, a separate SDX65 using generic
> IDs on a matching machine (e.g., via USB4 PCIe tunneling) would also
> get the MBIM config.
> 
> Like the SC8280XP CRD entry, reuse the Foxconn SDX55 channel config
> which works with this firmware. The MRU is 32 KiB to match the
> modem's downlink aggregation size.
> 
> Tested on a Surface Pro 11 5G (Surface_Pro_with_5G_11th_Edition_2077,
> modem firmware 251216-DE-dc49bb9-00197) on a v7.2.11-based kernel:
> ModemManager registers the modem on wwan0mbim0, uses wwan0 for data and
> wwan0at0 for AT commands, and connects over LTE and 5G NR.
> 
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
