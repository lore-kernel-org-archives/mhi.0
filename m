Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821704;
	b=MI0q3MHuU8HN8aK6vwbJdYDYw8DkyQT3Q1PCte8/wWEuJkyPe9CZXrKmL40YyddrFYAd
	 ZjfPK05oBMb8H5EbMFV5LFlRrEPrtBue2xOFFcaJ15cJm8z9avke9cQTpuIXGe4dvWCG4
	 bLqf0v3Iplt+y33TrdQO7zEwcORhdkbCl8JpjW/gHBabeiDizHBQuZox+dr7S2F0g4Jff
	 dpfdIxc7mk2unA81s/fkufwEsOLY7LmXlIfj7BBNc7Cr+FVxh4xXoCzLnazPPRb1cZUue
	 TRNCIUzdxQMb/XGWwK0FDH2TCUnQHSMSRK24sIsPmkiNIJwyXv4BVxYARQhN5WYhu+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
	b=eKhXnPm3PvMco6vjmratZl7lMpdHwgJS81GJAxoy/2Je/PsgA7dXdB2YbYWbaJRc/xbP
	 0r1LNqVXB4xoEQRgNjHaotu1CIhcb4NIlu10mzTHwvaabWt9mUsWp1ze52+Il6mJKyV32
	 B1PwEP9/qlzUKmK4WBimMwExhEfRK4HGx7Gbvk3b10uMQ7o4UX9zcvvVRVXB03gR+YFlu
	 bicDH/IslyO6j5TBdergyj/e7KcIPY617dnaia6DjshymvVfq7NGAMEYRFcQLKfEzonv8
	 K4tSn5eWFKCIPp/1PyOhfhOXakTxMzZ7dv9dSOVTs4BU3jf7G+BctJ1nlje8l9TfQAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7jmOEgS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0BSlPKz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B57606A32D
	for <mhi@lists.linux.dev>; Wed,  9 Dec 2026 13:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F7jmOEgS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z0BSlPKz
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVdV3721481
	for <mhi@lists.linux.dev>; Wed, 9 Dec 2026 13:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=; b=F7jmOEgSzcu1c9Yr
	6dZIuUCuFPejV+0pv9G0dhFYKGFYFknPH67BlRbuEEv28rXohVHsna2/ZKCY1hlR
	q1ejdrCuqVi0mmYqfn9emE94koP6PWok6YolBahoZ76/L7Lqhg/jjSXg/rPn1MSd
	4RyiFQ8VJyIYlYhydaYPDGQtm3WESuqdS+wKmZaXLjUab3E9RsA5T9Qamh3qsjLw
	8oe5ijOaqK3+i1xff7JO39suKFueVF9QbDNO4ghO62vFFP56dFVFQ/BtdHQaK7tV
	/+Jh49IfKdk/stksy2bjwbH4EIGaAb0gmhmIUkF4HKtoRb2KquGEBa9uHf0KSCg6
	LwpBWg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf23fxr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 13:08:22 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92106c98714so17333496d6.3
        for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 05:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821701; cv=none;
        d=google.com; s=arc-20260327;
        b=UinoIWmFLt/a3GvxHNpoTf4iqBrCMcOihcgKCZQ3HxXFkVkyU2o5fBiTKejR/SEKVb
         CFpaK40IDhPfbwpuabq2XueZkC2fUFIq8V5Mjmw+TP8TKvbr+4w69Tiua3X9GchX14sZ
         IL+Z3YSI34WFEiB4ezLb0ECFV6vsNeni3Lz2GRGc+ZtitfYcmAlSSvrfgYpiRX7ZLb/7
         ES7exE0SMnt6iEixl75L9juZmqWjCoQiOEINxDMI6EJx/uC6zMmsHuLqZ7rBS1bylIfZ
         CJa7TFXOtpsIgLWQC3BlGS7tZ0jiq8jHqGgNVMJ2t8z+X1TQbmsxi+HVU+GbXFl6coQ1
         05+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        fh=2pyWosYKlMGuZaJC4Z11Sa6FHsIb3WoUGeQvtN7b6+M=;
        b=WVdMgowXsRkeSlyCuwAsLeOB0bv/HLBXho5sTcaqEFTHl0K8wUxqAXCyB6IR5a9ZfL
         G0uJz7FYxsm9JDS0CajT6r2cgO/B/GjWAUZfiNRypQOFhPlarNX1jdqxaCnPEVydMLmP
         uuR7lWE6rXo/trvEVxaTXYva7DLahxBO3pgkDrBAgfpfKLvLKyi4R7BKPzQYU1jt262Q
         ISR2pZXlPF2fmRtesgBIa7hXR713kmvcjWcBuEY7Zpdity8Cj5J5aNv4yGyF6OFIHSql
         SdLAVVUTWcE7Vw7rnuGh2c4t8iIM5DA61WPddv6S7ipVgxRParV/RMaFQKkCSMAjUX9A
         lXCw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821701; x=1797426501; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        b=Z0BSlPKzWnDlIso68nooaCS35VUap75b+1rRc4MdA+RFGhuBPOxhAqgCQ9rS2Rtngf
         5z8S23HwN3JSroGM9/uTOXWbpRSDmLvejb20BPhaEGQ8xsE1ZBw+3pgFbKSAy+Jxhoc+
         f2VNg+qEoSPWvBJ2Otac9ADcGctjjgDujOCAnagBJeyGmA/CmHkIiN4/ZUgx6nxB2Dsu
         O2pzZTRkKg9XgFeu5f9eDwBP+yEQ46iU4QOvO1Cy/s76ZDxh5ay9kRaubGvCQoCiwJAe
         osA2UsXstUAHVdlyfsBF6LDjH5ObuUlWiCd63SMVqHsMwoR8sgO3exqfhVrthRF9NcT0
         N4ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821701; x=1797426501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88vA6s0BXt49p7da2/RbfR+Fc8NGHeUNaGbYjFLNu24=;
        b=SbPBIiGD63kl8dmvPhLZUywmOw+letcDI/pUgTsZCzY7hFxgezuMizhgwH8g5qEyL4
         E38sVj5DdK6x+XJmKt7lnahgMwwSj+Jz/yoxIRf3qVOwXnPHk4HjLtRjUbS8i6+2MC/A
         XcfapWEbiBvi/DAUfWRDY53Ltc7VqM3MZMjATbeFJUXAH80TZHuYM5ZuZ73S8KKho9eC
         hSV159yWEgJ2lKgOR2Q9HMr+sc25wV3QPxqjGOBD3lsbxp/LGZKNsJN6MuN7FlBk6bCE
         /YPenXcaxjvCnFYkcH3DbBc5jeOajNT2Ygg2PFg+ItUgZSxSiRErggP9qm8apR+hua53
         IgkQ==
X-Gm-Message-State: AB4q+uExP86nvwBUrKhjwxMYJMaEuhZGlCJPP15U2tXim46szxIWSBgt
	tSUdx0y9m+BLTstm4z21bGLZGPvZgrVTpmlupwHbFqe92cye38WHWP3ugRPDdo5NJ0B5EfDPWRD
	QJEmLFjNBNvjkAyfFFUFGmLusNxB3NCjAXn+byc9uFphx5WrDeQkbKqOdXwMLU7dao461zZ8gJW
	BnvmapgEzq8ZQZ6FdHzMxVN4+MdY0IPQ==
X-Gm-Gg: AZFdTZeo9o8yhbw/n1n257zQc/Iz/UJcEyfTutM6uEjx5Luipw1t/y0brJG7lOyx2jY
	EDaqcDZiIu4rq2plKHh9WtgmLsvW72PA87PV4dg31n8cR+8QQwCR2ZL1DgcWZNGCs4zyF36Et+0
	XELIX4jsAkMPy0ePLxlonPhnfK498lALBviI6S6GjOoQ2WntPAeXNMNDG7TMWLsj+Q/dTWxiZtE
	XcTHxdugW7vLUdNI7XnymtknbNWpwYhXHAV3CDepkSg9cyaDoBh4FNYzQFmHD2mJ4stZZYE0uqI
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id 6a1803df08f44-923c37116d9mr35302036d6.46.1796821701172;
        Wed, 09 Dec 2026 05:08:21 -0800 (PST)
X-Received: by 2002:a05:6214:400c:b0:91c:74ce:a452 with SMTP id
 6a1803df08f44-923c37116d9mr35301106d6.46.1796821700466; Wed, 09 Dec 2026
 05:08:20 -0800 (PST)
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796814618.git.zwq2226404116@163.com> <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
In-Reply-To: <94f44f8e72db6dd8dd9167e2aecd8309706e1ecc.1796814618.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:08:05 +0100
X-Gm-Features: Aa3M54rmb1iS1rconvUj_s8fI3bhsi9n6OnLxMGskSQJZ5euc9BNyBbB7mS1Cb8
Message-ID: <CAFEp6-0+UXCpzEirgRRVod_W8dn2RsEC79Wb9kNvebTLWRvyiw@mail.gmail.com>
Subject: Re: [PATCH v8 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: XWzYuA00lTcEM9wfj17TsN-GKhIfc-WG
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b1952c6 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=Byx-y9mGAAAA:8 a=XrlltpYZvoYI4AURJBsA:9
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: XWzYuA00lTcEM9wfj17TsN-GKhIfc-WG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX3NWYAONkR+EQ
 9EK2+1kGJQ/lTvpWlN2oHPLHBn1AE7D2ZhmARZfND6EIwmxV88ashGlrKyO6bVE5knzaSzfyybx
 zvkqdigGeFJ7tzF14YLPA/xzW+b3jYAkmiPOn/0nUW1vLIlcWnqDKkSxT54fJ4hfUM79V4PoEHv
 x5+bUYzZpoIRYAGxTa0XcogEgiVQ7v4yrs7b99i72o8nCpdoTBmcz5mVybYyXhdczVvSe/PvuzQ
 upbRsk++0WIK6t06UOP8kSvO46sRn5MnZy2664P0JoDinxbbbFSqHbcaaDXM2UWVkV9QW+toN2V
 B0lYFInMTO3tjMXjA/bNXMirU0iWdjaLelRzGCX5s7LfyNwd9HzMwTrFfYmysLeH0rmMKaj6MeP
 c9+REQPAEK/G896T3gph/adTokkke1qOyvBWxEqt/o7U3D9Szxxf/n9Hi3b8BKCZpgTqAXu9rqR
 xwqa0f95AZzj/HfDFKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OSBTYWx0ZWRfX4REbh26JkD5h
 ZljHiLtZ3JmeWfEP/ECa65zwQ2zSIcn04XUULEgqKSrqj/eIbkd3I7dg+27Z/GnfxzqHltS3+6D
 yZr0VgkfJVCaQhIo/HOgnUpqMrxlLCA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090049

On Wed, Dec 9, 2026 at 12:15=E2=80=AFPM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Add MHI PCIe device configuration for Rolling Wireless modules:
>
> - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
>   NMEA and IP_HW0
> - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
>
> Share one channel and event table for RW135R-GL and RW151 MBIM SKUs.
> Keep a separate channel and event config for the SP variant so future
> SP-only tuning does not affect other Rolling modules.
>
> Register PCI_DEVICE_SUB entries on QCOM 0x011a (sdx35) and 0x0309 (sdx75)=
:
> Rolling sub-vendor 0x2099 with PCI_ANY_ID sub-device where MHI layout is
> shared; explicit 1502 before the wildcard; HP OEM via PCI_VENDOR_ID_HP
> and PCI_ANY_ID.
>
> Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h for the official PCI
> subsystem vendor ID; pci_generic uses numeric 0x2099 in the ID table.
>
> Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
> qcom/sdx75/rolling/.
>
> Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
> Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 127 +++++++++++++++++++++++++++++
>  include/linux/pci_ids.h            |   2 +
>  2 files changed, 129 insertions(+)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b636e2c23b4d..7444b314d635 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -948,6 +948,121 @@ static const struct mhi_pci_dev_info mhi_netprisma_=
fcun69_info =3D {
>         .sideband_wake =3D true,
>  };
>
> +static const struct mhi_channel_config mhi_rolling_generic_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +static struct mhi_event_config mhi_rolling_generic_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw135r_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw135r_info =3D {
> +       .name =3D "rolling-rw135r",
> +       .edl =3D "qcom/sdx35/rolling/prog_firehose_ddr.elf",
> +       .config =3D &modem_rolling_rw135r_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw151_config =3D=
 {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_generic_channels),
> +       .ch_cfg =3D mhi_rolling_generic_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_generic_events),
> +       .event_cfg =3D mhi_rolling_generic_events,
> +};

It doesn't look different from modem_rolling_rw135r_config.

> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] =
=3D {
> +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +       MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +/* SP (2099:1502): same as generic today; kept separate so SP-only tunin=
g
> + * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
> + */
> +static struct mhi_event_config mhi_rolling_rw151_sp_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};

It doesn't look different from mhi_rolling_generic_events.

> +
> +static const struct mhi_controller_config modem_rolling_rw151_sp_config =
=3D {
> +       .max_channels =3D 128,
> +       .timeout_ms =3D 8000,
> +       .num_channels =3D ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
> +       .ch_cfg =3D mhi_rolling_rw151_sp_channels,
> +       .num_events =3D ARRAY_SIZE(mhi_rolling_rw151_sp_events),
> +       .event_cfg =3D mhi_rolling_rw151_sp_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_rw151_sp_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
>  /* Keep the list sorted based on the PID. New VID should be added as the=
 last entry */
>  static const struct pci_device_id mhi_pci_id_table[] =3D {
>         {PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
> @@ -961,6 +1076,9 @@ static const struct pci_device_id mhi_pci_id_table[]=
 =3D {
>         /* Telit FE912C04 (sdx35) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe912c04_inf=
o },
> +       /* Rolling RW135R-GL (sdx35) */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x2099, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw135r_inf=
o },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx35_info },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
> @@ -995,6 +1113,15 @@ static const struct pci_device_id mhi_pci_id_table[=
] =3D {
>         /* Telit FE990B40 (sdx72) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe990b40_inf=
o },
> +       /* Rolling RW151 (sdx75), SP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, 0x1502),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_sp_i=
nfo },
> +       /* Rolling RW151 (sdx75), Generic variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x2099, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       /* Rolling RW151 (sdx75), HP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_HP, PC=
I_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0309),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx75_info },
>         /* QDU100, x100-DU */
> diff --git a/include/linux/pci_ids.h b/include/linux/pci_ids.h
> index 63774ae2bf71..e4c5eb9fa3a1 100644
> --- a/include/linux/pci_ids.h
> +++ b/include/linux/pci_ids.h
> @@ -2644,6 +2644,8 @@
>  #define PCI_DEVICE_ID_SPACEMIT_K1      0x0001
>  #define PCI_DEVICE_ID_SPACEMIT_K3      0x0002
>
> +#define PCI_VENDOR_ID_ROLLING_WIRELESS 0x2099

You add it but you do not use it.

> +
>  #define PCI_VENDOR_ID_PICOHEART                0x20fa
>
>  #define PCI_VENDOR_ID_HINT             0x3388
> --
> 2.53.0
>

Regards,
Loic
