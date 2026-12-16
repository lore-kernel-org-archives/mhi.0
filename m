Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439702;
	b=2mkPgiF1HdHwMxJe3n8sAiDzvK/5vGzDzDxu/FdfkrRCIesl8m7Yj+Z1BzWlzwk1jZq8
	 E3Fb8J+x6ulO91JH7I86rGsHLYxRi9zz3ijWgRQbY+ET68aswqSh8l2drc3vevSFvO2s+
	 4Qd3Y+dF05d8zCiyrLl91uQHbxmkvP25wzNJAGt3uOg7zx6g9KkCKNsV/2oPvpHe/RQfx
	 r0LbtKco2hNr3eJhy19oN/ikS3nXc5IiMa4OCc2QRw59jFVBW6YGD2S/hxVnL8aXfoVGz
	 XG/Sv5HAgQbMlegPVqs2SDKh6VuRunt14MQ/Hv1ObamwceR7khN+wSQs9+w9+O0+aOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
	b=gdAIfJ8WTD/9LYDJPbUSZmBTJGem+YgGjERUvzfegmwCWXXwAjsJSjBZigRFEJ/tTmYp
	 W80oCVxtS3bPny0CRJ723G7OyBw7zbJp3MexwsNQkz3U32sy4DkRv4+7kGoTgWOUJK2TB
	 AzzWNPQoEEUpYeJd3e3v9++w66yzDSrXsRYSmbJbgyfb87/X5HmOtNAZN3ySJIBrAOT03
	 E8lAahh+GwtR38Rz6P/mtlUVDamWhpflnQtMjVxq0Zkcx4ouYvys2dRGIbz6Huzh2md1G
	 dpHEE939EQKPszHaxoVi5+Axf32M8iRBgiSgzIdZcJPGewajtR9P9Qjl+otmYerShnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcMJ2lp1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iy0ZN2uC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B86606A32E
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 16:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B86606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcMJ2lp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iy0ZN2uC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpLZ2831867
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 16:48:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=; b=TcMJ2lp1rbuyDNZ6
	G0gT/3BszCyQ9M9nWpJulXM/5UvNCZbCcKb6HVnYQI4IJZPngTbzKk7/jRnjL1qX
	Fl7D24Ss6oiKSzlJQPTyDCRUrI1wIu61eNHfAChqVkkpfXtKig5NtfjN9nwm9rkJ
	tEX8uctPZlrSCJWHXGqNxVVJiYZIfPzzqXBDrm9NBCBmNU373LCW+DmNHUqha7OU
	A9RFBuSS5iTd+y6VLuTC2zAwq3VevEcOe/hg4YX2E9tpUGLCCaIC0sZ57FtWNEHd
	gxvtmJSeM5WGeLu1Zni/Uo/6XRy+XgfD17Cl3mNN4BP6f8PQwvW55bl/tSm3D+s7
	ab9+Aw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0hsyc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 16:48:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so412195585a.2
        for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 08:48:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439700; cv=none;
        d=google.com; s=arc-20260327;
        b=ZH1jpKgXrGgVHsBetir11q/J+Frpa1c+T27YnhpX9cCuF0YdLbrmuLAnmKgnm6sxQH
         2ppBEHa1uCROihmYfA8JULbjkQcyFcjW8eHf6Q9aI1QMCgqoBzpaluLk20aJncHUsdev
         9DBFWQ62uKzSprYkB40LiVdHazJdGpIwInmoT0ifbvzyE90Bn48K8/BwSKUZXPOIjs07
         Io63IYpU6YOFVBScKdwGnv0+OM92uKpBd1faDqLfhM44cCEMWJYopbalCB5yVEIj/W6Z
         1qBJCP0/+yfFy2A5ypLAzP5mRUD2XOHQydw4o+Q9gBtRiftb1b2xneB8ydVb8aiyPirO
         snFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
        fh=2pyWosYKlMGuZaJC4Z11Sa6FHsIb3WoUGeQvtN7b6+M=;
        b=fTvPsZjKD6vEVIpFDDKbMIg/cas9tx45577Yru0R3KDJBgnhvuX1hz53SLySz4aQTy
         B3dwApL3k8g+q38adTGntLvYvWkJYyv9KPmNXgmkkTJhlhA+plF8nDq4s76DPem1N70e
         Re7+kXldkO3o5rUZJZ4GGpfij4Zeh1f72GeGwqIb1FK/5kGexzUjlTxoQTc9owZ3SVue
         sh9A1e4mgjxjX9fOI41drr9tdAY21tNdJZ850N5c1rDrqlBtZZJT2o6hHb/CibOxYXbz
         kLrhFcWPXvUtlxkTFfO6xbMpHY/6834LR7Or7lKBxM0+3HbexwqfN7oqjugYM6Iz5iLR
         HN1A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439700; x=1798044500; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
        b=iy0ZN2uCKLXqr3c1wUPV97Ucwdko7xmwz+7KHpykNopTIQpBGeS0F7GcFnJsA4ePh0
         F5rawEM7n11F19TfIQKTgoI6Mj2mOd+BARYWHRLS1hB2szAKlBiMkkpVdv2H/oFvImpI
         GHyBfEi7H/sfpb4OLApEDTq7FLXOAeWMkH8qXB+lI2RYRgbzD8NNhiU02OPodGLU8K9R
         kAhYUAlpQFidYuU56xQXA3uq0YmeJ8s/mJ8XiHG5SnWijcMtLxBI6cEQrbm8aNzvbKJt
         XPgigaR4cLGkxGseD5rr7DJ8HPEI2MdktD/V4yP6MgxcDYSiC//HfUXaoEjzQy4crIih
         16Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439700; x=1798044500;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=co1wpWOzZPDkk9lpvWvEBEB7Xdgy/rFdGenTuCXJ8Ak=;
        b=er5kdp6qNHHGJo/HxfqI5+hMsVVlKC03SH8g3haFHN/FK6Gh/4cdD4/owPNeNngjvx
         GrE+JznJBmzK0gk0fA6pc0UabmGlYk7917r1vQC2MVmvUBIFw9uygLAwUMT2OKZ9GviO
         aR85qiBK95JvmAmHhn7cbSOQ1YYt6HDssaArAVl+/ZJBbgqgoLoYtAhegI5PxlSGgi2z
         fhTs2G91QW45DDoFhrbkhihsP6JjOdLhwoYGGXzss73Gdvm6M/GdHrWzZKoKq2jOOqaC
         06/E9rCF/cmmgMvkwAvPtIpWkKYcX1P9GJRqO1KajAyA+7U0em+/192Cvphe/8rnarGy
         rr1g==
X-Gm-Message-State: AB4q+uEzYZNosX9sbai4vJeXp79EChgR2LdmamZvBuw6SkggvjpTACob
	yvcqrNA2oIJRUJjnY5fPAGIoRu3tG59c3w7So0TM2rvndgzN9oG0+7PEJWNqElQ6ZizIyEDq2e4
	CPxXeDrSwvqDB0f28aXsGMABAnlQVciF7qz7nsZFhTq3AXxcjqlsO26X7AOlymnljjaooZFzGiV
	or+BiuDv8lx7brLZbCNyEAoPtC+X73bQ==
X-Gm-Gg: AZFdTZeAluTEBW+BHo9aHCP65uvbxiWYBzUDLhSpxL2fJ2xknPhHV057AAA1TgDK57K
	GluLKlsljMOVxQSPWIxV06MueQFYey4qYSXGBytupn1w83CXOR98pG4Iq1dOf4o2121U7rn0PwU
	GSkLJxyTdmkzxsZDHiV7fmJvYfJ3ytvbf9OkCPjyKUlL92p2InfmWhKAwWzlPDWRJOBsUOpjiFK
	QO72E1nj0aP9ijnV6khGECqmw7+8GJ1lKDDGWhzXsjr90ogWK0PnC9zV/dN3WcXF3CA21R5z2+u
	YxK++2qbrm7Sd1cIU69CEkmRb2qfxcT/XT7KnOY=
X-Received: by 2002:a05:620a:aa17:b0:946:1219:89ee with SMTP id af79cd13be357-94d480d3530mr474990185a.45.1797439699544;
        Wed, 16 Dec 2026 08:48:19 -0800 (PST)
X-Received: by 2002:a05:620a:aa17:b0:946:1219:89ee with SMTP id
 af79cd13be357-94d480d3530mr474986185a.45.1797439698949; Wed, 16 Dec 2026
 08:48:18 -0800 (PST)
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797411130.git.zwq2226404116@163.com> <485f1c4ac4569826d3e27042e8947e7549cd1355.1797411130.git.zwq2226404116@163.com>
In-Reply-To: <485f1c4ac4569826d3e27042e8947e7549cd1355.1797411130.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:48:08 +0100
X-Gm-Features: Aa3M54r8gxtmA7FKTTjPiup774YpalInfMKH25BeiIxeniVcbt3I2f3jrk2BBAI
Message-ID: <CAFEp6-0Ovq7sF3Uoj7E+8DK8YQnNOLXEgFTH=+-t3km5-ktAwg@mail.gmail.com>
Subject: Re: [PATCH v10 1/2] bus: mhi: pci_generic: add Rolling Wireless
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
X-Proofpoint-ORIG-GUID: yN3mDsaoFhpFnEflSgIBIZk5fmiJaGYg
X-Proofpoint-GUID: yN3mDsaoFhpFnEflSgIBIZk5fmiJaGYg
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b22c0d4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=Byx-y9mGAAAA:8 a=VsRPBQn_YAjjwQw9mr8A:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX48E2k8eTJKkl
 e2gXrOOKKwPy5OaRROqajEYfvdMJAxPV/giLenA/zj71ChdSX4h5xAkGF8e+U8pjM1nVJqBHXiE
 oCLPkdSVr67Qy2EXyb1vaS3esiHS82A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfXyQ9U+olyp4Rq
 7G/shROYA7cPuGkN1j/YN++DNfNugix1V/NQtTSlfCaeKrcibiaKXOmbcDKtoYmjyO7tu5CpTzG
 n7n1V/rN1sUFYGVxZXTAQBGwAXinc9DrCIap2U/wR5pSOXpHZp9mSkUMdBIrh6cB4lCs8G0CzIT
 G025xVQxzUElmoKCORwKi82SZi3rhJlC3qtfTWJOt3E9+CqGFVBogiCkbmLloTEZNBMn+TJGC2G
 +oLMHyWbOrQIKJYlILFVj8goZ1HWBEzYZbyZyvvvZD1QLtrlhdP20ibwr6T3WHIyU2W2EKMHYeA
 9/LD2qsCLO3ODIFwq/zHSYiEOJ5XOiXJbNaj/PKs/RQ1f71q+GjeddjeRyJYSo4CH2pkTvoGpzW
 3rgNFdYVj01MoFcaD8f3OPr3DWN8MQ2dSr7uRQCcgicJ5D5mnLN7Z3iFUQG+WoFcGpCvo1NkZdr
 l64z0R4BAt5YDzkZi0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160066

Hello,

On Wed, Dec 16, 2026 at 9:56=E2=80=AFAM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Add MHI PCIe device configuration for Rolling Wireless modules:
>
> - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
>   NMEA and IP_HW0
> - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
>
> Share one channel, event and controller config for RW135R-GL and RW151
> MBIM SKUs. Keep separate channel and event tables for the SP variant so
> SP-only tuning does not affect other Rolling modules.
>
> Register PCI_DEVICE_SUB on QCOM 0x011a and 0x0309 using
> PCI_VENDOR_ID_ROLLING_WIRELESS: PCI_ANY_ID sub-device where the MHI layou=
t
> matches the MBIM config (same approach as Foxconn T99W696 in this file);
> explicit 1502 before the wildcard for the QMI SP SKU. HP OEM sub-vendor
> 0x103c sub-devices 0x8fb8 and 0x8fb4 use the RW151 MBIM config.
>
> Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h and use it in the ID
> table.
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
>  drivers/bus/mhi/host/pci_generic.c | 120 +++++++++++++++++++++++++++++
>  include/linux/pci_ids.h            |   2 +
>  2 files changed, 122 insertions(+)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b636e2c23b4d..36e2b5ef8c18 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -948,6 +948,112 @@ static const struct mhi_pci_dev_info mhi_netprisma_=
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

Have you tested this? I'm asking because devices configured to use
MBIM for the control path are generally expected to expose IP_HW0_MBIM
channels to transport MBIM data frames as well.

Typically, the configurations are either QMI + IP_HW0 (QMAP) or MBIM +
IP_HW0_MBIM.

> +};
> +
> +static struct mhi_event_config mhi_rolling_generic_events[] =3D {
> +       MHI_EVENT_CONFIG_CTRL(0, 128),
> +       MHI_EVENT_CONFIG_DATA(1, 128),
> +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_generic_config =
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
> +       .config =3D &modem_rolling_generic_config,
> +       .bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +       .dma_data_width =3D 32,
> +       .mru_default =3D 32768,
> +       .sideband_wake =3D false,
> +       .edl_trigger =3D true,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_info =3D {
> +       .name =3D "rolling-rw151",
> +       .edl =3D "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +       .config =3D &modem_rolling_generic_config,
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
> @@ -961,6 +1067,9 @@ static const struct pci_device_id mhi_pci_id_table[]=
 =3D {
>         /* Telit FE912C04 (sdx35) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe912c04_inf=
o },
> +       /* Rolling RW135R-GL (sdx35), MBIM SKUs same MHI layout */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, PCI_VENDOR_ID_ROLLIN=
G_WIRELESS, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw135r_inf=
o },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x011a),
>                 .driver_data =3D (kernel_ulong_t) &mhi_qcom_sdx35_info },
>         { PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0304),
> @@ -995,6 +1104,17 @@ static const struct pci_device_id mhi_pci_id_table[=
] =3D {
>         /* Telit FE990B40 (sdx72) */
>         { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x1c5d, 0x2025),
>                 .driver_data =3D (kernel_ulong_t) &mhi_telit_fe990b40_inf=
o },
> +       /* Rolling RW151 (sdx75), SP variant (QMI); before MBIM wildcard =
*/
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLIN=
G_WIRELESS, 0x1502),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_sp_i=
nfo },
> +       /* Rolling RW151 (sdx75), MBIM SKUs same MHI layout */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, PCI_VENDOR_ID_ROLLIN=
G_WIRELESS, PCI_ANY_ID),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       /* Rolling RW151 (sdx75), HP variant */
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb8),
> +               .driver_data =3D (kernel_ulong_t) &mhi_rolling_rw151_info=
 },
> +       { PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0309, 0x103c, 0x8fb4),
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
> +
>  #define PCI_VENDOR_ID_PICOHEART                0x20fa
>
>  #define PCI_VENDOR_ID_HINT             0x3388
> --
> 2.53.0
>
