Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821214;
	b=X78qAaCyup72ksB9EYTQZR+WcRr6CoBR0TRLIGh4noQ9g6RaW1oQZaCFCW0uXvTz5c1r
	 OLIunRjMfavH8JNvFG0L1o2RRNlWdD0ZjAQRSp9mPvL3po5Nc60RQ4OjoN40RZhZV2fwZ
	 fX6DUEMzF7wgQ5ngXTKFlC3O+OkPaCAOmPGU7jumiCiw3HAPlPHDhwQc5Iaiy5TXOB4Z7
	 14Blb/pto6rgAjN6AQ6CF21mQatF41ZiuZhhSBwMFvESL1VBtaNAJtqIyTIdTIRjQPbEP
	 qXcxxhcyXSeLLunFM4vf9eNZvoVM2/b5OGm/4PXVXqYNs5fHStcrKBe5+sVSoF+nkmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
	b=cxiEPOpFIe9pDGfJ766TiY5TqoYacnVdo+3LON/Bcl5F5S63pyiZwsDn2Si1MF6Rq+bW
	 Ebf7ghZgeXxZq9vRF/n63iOM3Th62DkYM7ZZlYXWhxHhj0Y3TQnmRH9Nv5svfYgXp2MU6
	 p7LjxOtEOpaboBKT61qhxZJdqKzjuWVP2WZprZHP6apdnP0C+8dLlDVUAJLOzVM2g5XNz
	 JDmTRP6Uco4QvVk13qnVTNKl/iK3GMgraxKaZp1FmFtfjyHxrDE2qYv1ucuj7IaOnpGR5
	 8JOIQ9GxnWWZB6W9c4zYL04YJnVuKE+zQMBbvecyltL4eJPaCjiSVlBjHpGJwGHspnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOzyZlpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gc6qcYlV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F96F606A334
	for <mhi@lists.linux.dev>; Wed,  9 Dec 2026 13:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F96F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOzyZlpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gc6qcYlV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BF7Rs1064104
	for <mhi@lists.linux.dev>; Wed, 9 Dec 2026 13:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=; b=cOzyZlpX5wQVPO7Y
	3KiwjGRkL65e8zLXAuJ85aEwB/NnxlHKD+R9+XzWCCWbCUzluafo420ljKsVsbUs
	+C+hJ/361bgmoARbrN9lKIhfU/0CDMq8A+q1QLp94t476XQ5eHSwoBY3786QXwW/
	wg78hJB0xkobkewOpV97F2zzWX1K4zhOhn0DKyK4ACP3Ev2EmItbS2yMdoe0Go8E
	GybvHmN2u4kntR2GtJASadmTFNg2kpGndFAY23ufSg5km7SK/g9w0djGZGmTJ+yK
	xlFH+xryFb0P7Jhy1h3RER6mXxS50Gr6NyrsMYXjeN383J6+kriwEb4FlmlPcmLF
	O1Op9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqrbt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 13:00:12 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so174990685a.1
        for <mhi@lists.linux.dev>; Wed, 09 Dec 2026 05:00:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796821212; cv=none;
        d=google.com; s=arc-20260327;
        b=KF1bNWy6MObNqfhXzu3pHtktebW70cWIpiWeZuXFQVbCfcApENMmA206AR3fF5tUeZ
         eNVjFLT/xomaWqcoPq7xQFxgqD52IpzyR0tDz++ccCAL2HwB/bX/qkhobeGMTKw8Cada
         2JDwFzFe6on97w9ulLwlrW3zbA9tlZBGMKZt4NYLNpVhhfXH0OmInjLQ9ITMSbjQiHaU
         cL0r8dAOSj8oyjTFdhm6DV0lNwYHSIICh0tTMUW3zJmOFLDS7kL7Ht9RuZvu5nzDAkZC
         4ma+X1rCuiZk/7WWyFOFsv6eEQMgOyNOd9/d1TA/Ao+hiCuETqsS2wecAhhZXa5in6HA
         SpfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
        fh=2pyWosYKlMGuZaJC4Z11Sa6FHsIb3WoUGeQvtN7b6+M=;
        b=EQsxtn410NM5gMkWOeS+4801/r97sf4yI1V30O/+Ngnn/Xx+DtJCtazTDp6fZ71u6F
         S0A7sfVoVfaFLO5paaSyf/9Y4mRqSdeqO7qXku97XXaKAdAuI8yJuJjUTEJhSgXTuR63
         mcomlEUi2xm3+oxaXVjs6QhvQ2ZrvnM/qf+vthHOOH0G+6m5v2JjbZPaJ1H+HkT54K2I
         fRgcaIx5Lek9dNiT4cEEovndsJJ1fFb+NR/fjGP/FwhMwUwlyYN4BYgIVqRQ3BB5iDsQ
         LkiWlp/9AJSnbRMepej4R/H/77K1sb64A4YZgSV1pkHMbFuN6zqZkH/w3IkO6HA1P4yO
         tIuw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796821212; x=1797426012; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
        b=gc6qcYlVjgDQGQdeMiuo7fX0IyTmJsZw2xqxVQsmmYPxKhCGqDSXmYrljUhCESgT3N
         rWVlHN5QYqYNPzf3ii2L9XodpUD24dufDL/76rz6LvBfJY9rnGkjDUALosiOp/FHwTZX
         ZSdnW0bCh+k5/0elic2y1Ap6SmF0txa00Hcdj4P3G6nIBQMmMmFRfZs4zyS3Z3YZU6h3
         FY2c9xr69qlXb2uk9ym+3NBd5A0YSFgqRSXFdT3NmhRfasciXESsbMxnE31hStiV4aAp
         ll7Mq/RTfg1OzrWHBvXYuwNx9movmhBs19xccfSTtqPY1sjVvAgBeUXs2hpD9Y9PsskW
         pJig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821212; x=1797426012;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UdvRPnotZHRqoVik4Rgr5ybg6YizjizN302olCBfj64=;
        b=GEEoUlCR3egiYq3BxNJKFigpDP1QuYgU2pliPnlj+ayp4gJ0y7mAETIhmELEA1kMr0
         18qP9vyJtkow8qi0inKJkPc4NCREMPaXMVKxlbunTns8tIVCH+77cx3I9WAHc8aezv6/
         Z/3SOj19H3C1C4UZ9QBxw8jVS3sTwPi15IzpS/RimgiwsBul3lgXvw/+Mih+vdXOjuUI
         58VD+lLmpu3okOQ7X9YB198dAlfUq+iR43Ho07dBTjKvGl8ghlJ83VDn3iuOHeI+qFzS
         DAVrcDsYOAYBTjvEP3wr10di8RUWWk/vaDWlI79Qe1YxyK6L+4rWFDT8F06D4+GXFcEw
         TBnQ==
X-Gm-Message-State: APuU4Z+JyYlVFybTe7bbKC+zacvAGckDz3EXcY9cxuTYzh8E7rHEbpKP
	CInWrdXEX2yZUgboRaUqrhgjujj7h485MEH/lGbFF9AHUSLVr4Qair2vBALayyRGmEWSG0tFit3
	srCTFVbjpygBX29q6l/e3GYRRH5541L4udH0E2XdxPQJf7t0LDCgPChtYdOWauB6XQ1W+DpcAdr
	getuHcGio/IM4vVieBPLE8bg8335RY9A==
X-Gm-Gg: AZFdTZdA0vGctgPLBwmhTSuByKswR9Tx+CgqaegABqSNtYgZ0liJZnFIb/6mzrdPsmC
	65JNa2VV4tNeQj40J1FQrUiBFHL7mhFyUxa1efjfSbQet0t1ryM8NjOUsVmm+Ar/ko6TRPShzp/
	Jp584l6ZcknA0CW8DQn5Ab28zcL7abNvGjHK5QNXzm8xBb3VMBMQRxH/nTgMa2NDOe9WxrT+QDX
	gb5VU5pflw9tvgt/6er//FnLYS0ZsJTeLprG1RmlvC8YBbF9PIgK23EB37XH1S35K9/84DN3Vtk
	GkJ0PR4/MJ6RWxACdANkxQOXvAQ6
X-Received: by 2002:a05:620a:298a:b0:94a:962a:8b63 with SMTP id af79cd13be357-94ac2ebf5f9mr468662885a.3.1796821211958;
        Wed, 09 Dec 2026 05:00:11 -0800 (PST)
X-Received: by 2002:a05:620a:298a:b0:94a:962a:8b63 with SMTP id
 af79cd13be357-94ac2ebf5f9mr468649785a.3.1796821211199; Wed, 09 Dec 2026
 05:00:11 -0800 (PST)
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1796814618.git.zwq2226404116@163.com> <a5592d4b620ebca6bd290bc9d8d7e3eabd7ee6be.1796814618.git.zwq2226404116@163.com>
In-Reply-To: <a5592d4b620ebca6bd290bc9d8d7e3eabd7ee6be.1796814618.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:00:00 +0100
X-Gm-Features: Aa3M54pndq_Ys0DcYLj7jY32MtEMvnHMAITRMsV3KRmMtjZCiJlPpz3Wuh4KnLg
Message-ID: <CAFEp6-2r_7eD7qPrRTFhkO=th1=N7qhfLKby8qXQt6hPEaTuMA@mail.gmail.com>
Subject: Re: [PATCH v8 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1950dc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8
 a=DCJo_NNaWnCZTIJ_0xEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX+nKGFNhTc1Es
 OPWWNda84617CaUU+EW2O3NmQx9bj6N/gl49Z6jLhDv11rmkk0UaxCdsOfkxe6pkeTTzwpKKnvb
 8ibaJTlcKRZHRdDku1gWHiK6gL93G2I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0OCBTYWx0ZWRfX5vUCZdTu/API
 T7ZuMpjWYumnkhHvCIcR/TXFoUCkbt+paBw1NhE41CkR0APizPD50ZDrbUlwfGLEE4ZQCwsdAe2
 vaA2+oe2rK0mvimEn+gwd6u/K+ebCOU8MzXYWEF4bZk/ZreFwxDUidUSuX3gcu16HjxreVUYsb+
 Hd4ULsYjxqrVokvnc9BsiHaTt7z6bscqjulZPADmDmJF/Qk+/VVE3jkBwE8K7qVPvTUIJCKNjL3
 VbWjQXc7Pj+i3BDnasWCV/2KUPmXp+EPATKo3IQUpoQBMYk9GjmQFjxj+F5TzngLEEtcJO2XJJB
 Y9smlPdSAySyrYPHFx4BjdW5IbF0gJTPyUMQlMDNFs9vZVAHFbH/XuVXkfO0fkJxl2gVl6rpiWU
 dH1q/fJBvz6yARzMBSioqVMUa9TWk1I6d3Ei3R1UypbsNZ9aZhyOUEmKiESPvLIoNPHm31UK2Ww
 x/owkyF6lHKau4LenRw==
X-Proofpoint-ORIG-GUID: N0u_Znto3wEIPyvOFWZgnkebh_35AmCP
X-Proofpoint-GUID: N0u_Znto3wEIPyvOFWZgnkebh_35AmCP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090048

On Wed, Dec 9, 2026 at 12:15=E2=80=AFPM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
> ADB port through the wwan subsystem.
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---

Please carry the review tags along the versions.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).
>
>  drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan=
_ctrl.c
> index a31d8540fbb8..50a3a940357b 100644
> --- a/drivers/net/wwan/mhi_wwan_ctrl.c
> +++ b/drivers/net/wwan/mhi_wwan_ctrl.c
> @@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match=
_table[] =3D {
>         { .chan =3D "DIAG", .driver_data =3D WWAN_PORT_QCDM },
>         { .chan =3D "FIREHOSE", .driver_data =3D WWAN_PORT_FIREHOSE },
>         { .chan =3D "NMEA", .driver_data =3D WWAN_PORT_NMEA },
> +       { .chan =3D "ADB", .driver_data =3D WWAN_PORT_ADB },
>         {},
>  };
>  MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
> --
> 2.53.0
>
