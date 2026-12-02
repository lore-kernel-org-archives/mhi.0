Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219460;
	b=mnVbddGZnNjWLbJn0kOe5eXj0B4KWRPfD/VhJgOCKxWidIKcEt8ip+B4iVs+Ti506jYZ
	 P2iALSNvTq+KSZpmplY9PP0MaTnl1eLmn9Man+gSVSH/qgT/rw6lpaTB5LSR7raqdv6oF
	 wZnfNgxRG3/pqNHTf89P3u2ybzeiAJbnbujINdd+Md5tkhwVonJ2ERXuafSs24kMIeq3l
	 Fshvuf7+T34o3dgXPBzYPXWADPgiaRqG/yJosfeSAYVEr0f9wCDseTveJyXk4/VvA/LK0
	 lhPWl5+a2/U/mWB/pQIj7M7H/8/VPovY0VA8RoTbPjXIlxGGQTbaHIesMmBtPxQquWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
	b=qwdWR2q0szYj6tEyVEj/6digpw4eobzbZaAwLSzPbYFkIzNuUQcH4Ln04l6p9ZX7l0MC
	 xd3+z+0D9vAFV0iYK0+vibycUdkYedwwg0bvBt2VJ/dYPDdJxILg0eXI3hIAlMkW550F4
	 XuMPpmCdTT4xjTEe2SUqIhAx7pbOGtv97wwhycT6yIxe11P9ZgI6BV/tCCy8FboC8sDKR
	 HAKeLt7BKZUMvUh5mPZ0MEK0FkJiejICFxR3Yu9c92zSsI5nPqu6jRnOMzVqIHpvcl/5m
	 eEXkO34+yNkmiRY0hVYBHkwqqoAzuwqH8wGM+1qyesSpmh+ReiwNe3kfSsuyWRxev5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dksQpIR9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ParKnEF/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFF4606A325
	for <mhi@lists.linux.dev>; Wed,  2 Dec 2026 13:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FFF4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dksQpIR9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ParKnEF/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2BxZfh2201508
	for <mhi@lists.linux.dev>; Wed, 2 Dec 2026 13:50:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=; b=dksQpIR9eL+mOrEa
	tWQ3yS99FVVrjz2omdc+OhA648D1AxlmFAjPswPVhyTQ+HFo4Minl7+cpVbXslSb
	M47Pg/sLz7PnEo/vmlCIdDAgOgz2FVUCd5oRw2N5JCs1IT/3WAnWO7Sa8+aVrNAW
	xTF95HEe16EJFMZCYtP/4Kc+IS3ixO/XcDhP74ejs50zvY6qGWdamQ0othdrbech
	/tlrZ96FGlrKpNoK0QfsxOEjjkCo+oCiPkzBGMVcFbWIB6+vyDFxRkoQROQ/Nqij
	VGZXfiDWDoLmCc5qRoHw7ZRCOfgCIPxb5DRb+X68bqhs4XQTX4IUhuweWcgX6azU
	2A9x+A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3k3bg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 02 Dec 2026 13:50:59 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9212d968d19so206700706d6.3
        for <mhi@lists.linux.dev>; Wed, 02 Dec 2026 05:50:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219458; cv=none;
        d=google.com; s=arc-20260327;
        b=XBU8Blng+MkXGB8SbmgNVSNkPu9JBDRCErUdBCSA/hbM5NgztbenuoBEPxxR8B5eKO
         YAzKj7Eo2f8wFJoGWaViqtGIDrxEVnyU/k1XwR9nwFvHqpM9RVvarzWEh5Ejevj5EIys
         X8oxqHAyCCuAbBmeQDRKn4XqlKXdy6mVCduff6CqqyC9hmD9jt4Plp6rqdvSQw6vUjP3
         5AuQQxZmLKvlNLugKKSW9lOr2YDrWyg08FhROu6Fs4JYspcTOjtvu11xwQOApR3l3IfJ
         0y9G3q2ztoNZ9vntJ+lrHesSWPQPvQBEboqwUzNanUVDDkoRp2iCaPPxOw2EL7ZYin15
         cbOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        fh=OvXOEZOOLPhJXTWUSZucgP90XeidsO0HOXKzisTIvjE=;
        b=SFXNUinHQSAuDIvMlvVPEjZAcHJB2jCJVSWF+42hq29vt//RDicAC6guhw3QvpxEpH
         jxDJebsM9+MO8RXUYERsvVQU/6PX6JbeKGcbh2uR8vyA+wtJichH9buGsFQFUdm8Wxf/
         /n6eptG5BTPhOCvcN16tPy6TTmZlS1m7Z80/dxPhw+2aqEYQH66Em211QgX/0cFHXUtw
         N5vr6sn6jrHJM7UaA3/jPMPIPvQX3qEhBAhXUTw/ZE7Q9Xt8MnnVEZB3h3+5rtmFQ86g
         1nfXszUcY73RdNB+Sr03w6UmQKCHIVA1obnh8Och8+86H1TjznS5vxzjF+CvZmVc44WI
         4PwA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796219458; x=1796824258; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        b=ParKnEF/qXHgyy6NPABj8VAshBH8MCcAnCA21jmssgqRI8lpFq/Tto2XtTPG6hn6/9
         u96cw6eptz5DJLc+bAR81NyEKK2sEC4/ykRQVRFIWEhatDeBm2BIpDQuGbDZdFnscgKo
         /+xtWkrJqzNNFrusFEip6Mxbi+hoJngU7N+heELR3ahGkVjAodkd7kpazFwLbqmZblaN
         ZY0Ruw+IwSP9alNHwTslmAq5UXMy2A7yrPUB7xtFjbtLQ0SbZuHRjXmI2uhgZnZTc/GL
         345hrJxq6BRObjMZ/B8GfZTfqsN5Nt12IW3fUy6dvDUp97fdT2ltrd7eNJQR5hIqggA3
         FO9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219458; x=1796824258;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mLMdeairzoG8n/mDn3nNXGusDwbBxJuyZG/L/u6hOLk=;
        b=p4oRqDGrwDQB3IF31U7SUoebvG7xWxT9aYy6BJKFQ2z6+CAKOn6kkPrqq7zA0y7dOx
         9R9Vdzo4pJcgTs5+TjheLtI51Vjda4FgH8wTEn0SzDvm8lCHBm7heucfEVHBdOlX7qec
         wIAnsVkgNfSYqvU0kft7huPUZG23RC6RKwY+mn3hQlLXTODvPdvpbIW40A0jX5eQrKcI
         7FO9hYQF3vdmyrLVgq4WQPiqpq20raD6m17nWGr7Yzj8CMJs7CHtgvKL3JZAS5Hhu4fB
         2wSm57ChC8DVdcZNF3f0YsdXshkj6qxPcBxyyfpf0pRGJ9iQZsfmWvbT2bdBTHHflsIY
         yqAQ==
X-Forwarded-Encrypted: i=1; AL+hErGbQGc8F9R93fGaE2lgV+QAEPB6REXwfnN4IbsWXL4xRFJ6HyIxwwEDpUDpKbdWCfXXIOI=@lists.linux.dev
X-Gm-Message-State: APuU4Z8GWBKFRrbPqn905sN7aRCZpHQtfF6msX1XnYH1yyfZWo5uCYaO
	w4mklJDemYmO+6OiFRh01GuHm4d6v6X3X8UR21EeUXtAIsgUYYd6auyjQ3uwstAIykPF8mPJxGM
	hLF1NaSAJIEZAG9P5j11G4v2V2QDptXTHiWBEjjNKC4xFZDE+rEm4xwecN11UPtESXnfW8rysXi
	igDZ2GgRPQBoOOq04gydz186YBdxrwCg==
X-Gm-Gg: AZFdTZcbHHdsiNNBsQR16QhZA8wv2lWbgf8Qu7UV3uCp246k87vHd6Fg1ysoZhKns8q
	uW6J2G5vhF0MUOVCWw/wKF7nvng80xba4FZ7z6v4fkdzMorGEzdd1zTtSKAKbyB1lwEcuKDtMHO
	UcZue0fzj9KhxhDagTA1LTlgb5lE3kOTuhSJOrhFPUKmm4osiGDk9gYuki+i2Us065axPBw8D/S
	xWjKGFn6fU0NRFwJ9bX+FtpsslTwfabnOkAzMoCsLXIA3+YXVQcM4yhJnp3fXzef6bC2tIAAbE=
X-Received: by 2002:a05:620a:4713:b0:949:8bd3:544d with SMTP id af79cd13be357-949ba9e9881mr7497192385a.58.1796219458234;
        Wed, 02 Dec 2026 05:50:58 -0800 (PST)
X-Received: by 2002:a05:620a:4713:b0:949:8bd3:544d with SMTP id
 af79cd13be357-949ba9e9881mr7497186085a.58.1796219457685; Wed, 02 Dec 2026
 05:50:57 -0800 (PST)
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-1-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 14:50:46 +0100
X-Gm-Features: Aa3M54pWkLiAFlk4eauAayD8FZyHfLCEnRkFxqTonCYEYeu-Oj9d-R_ZZ4CInHc
Message-ID: <CAFEp6-3JK6rpw=shvWNp-OaOuyzG+=XkvnYZu7Ur6mrC7B8uuw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b102243 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: wd4mkwd1hNkSFoYededfDmKjq9jh0k5o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfX2dZJduPe+8LM
 FTQqKSCf6wN1o8omlWkxDtSCTbt7flJLEW98PUaqEmx7J9YQF3O8Y11u4nHBIoNgEZ53rc/UqVL
 xgqtFyMGZKHfvI+pgsIdJT3SLEZApKo=
X-Proofpoint-ORIG-GUID: wd4mkwd1hNkSFoYededfDmKjq9jh0k5o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NSBTYWx0ZWRfX4C8TI3YDY/9s
 P3RCr6Z74Cq12E1dX4b81q/HIBDkqEYgWcBiNSzo1d/V0nn65g2BbYRkA+8PiQZfURnaTrwttcI
 mMqrgHWZCmtd5zQzveOnyJFXwdAduutH1mj6kTrHvKwepXqYeZF/rwji4rlZkTd7zVC7syInnRk
 7EW3aZEBZRb26y8zpFjoEQ3eOeRW8VIzoyvJbTmpbkbP31Oo636ynfNgvp3oih00GAJ+nebktHc
 p92AEvAIXQw3A22gI1zgcVadZuv5nbnLSZZEurXiLfABs3teJlhDB5GP5TngwOAJO3j4QI8Kt+x
 yNpQFEzkdQIvF/kJojehSRWZ7kEw1h3Nd2BbR1LNC+FMsteo8V7Fk69NQnneb0N03US4kc0fZwH
 XzuVZlIeFzrWcnd19mxeGkY7Oe5oWVapBl9QpmJJl4zKViwwbydpEC1oiQcKd5Xl070N61iyItt
 MIIue14x/vff9wYsvGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020055

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> Currently, mhi_pm_suspend() returns -EBUSY when suspend is not completed
> due to device asserting WAKE or packets pending to be transferred to the
> device. While this suspend abort works fine for runtime suspend, it is a
> disaster for system suspend, because a single driver aborting suspend
> aborts the entire suspend process.
>
> So to fix this issue, introduce a new API mhi_pm_suspend_force(), which
> forces the MHI stack to trigger suspend instead of bailing out. It does s=
o
> by waiting 100ms for the pending packets to be drained and ignoring devic=
e
> WAKE. Even if the device is wakeup capable, suspend can proceed and the
> device can wakeup the system later.
>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/bus/mhi/host/internal.h |  3 +++
>  drivers/bus/mhi/host/pm.c       | 38 ++++++++++++++++++++++++++++++++---=
---
>  include/linux/mhi.h             | 14 ++++++++++++++
>  3 files changed, 49 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/internal.h b/drivers/bus/mhi/host/inter=
nal.h
> index 7b0ee5e3a12d..a11a00b2eda5 100644
> --- a/drivers/bus/mhi/host/internal.h
> +++ b/drivers/bus/mhi/host/internal.h
> @@ -292,6 +292,9 @@ struct mhi_chan {
>  /* Default MHI timeout */
>  #define MHI_TIMEOUT_MS (1000)
>
> +#define MHI_PKT_DRAIN_POLL_US (1 * USEC_PER_MSEC)
> +#define MHI_PKT_DRAIN_TIMEOUT_US (100 * USEC_PER_MSEC)
> +
>  /* debugfs related functions */
>  #ifdef CONFIG_MHI_BUS_DEBUG
>  void mhi_create_debugfs(struct mhi_controller *mhi_cntrl);
> diff --git a/drivers/bus/mhi/host/pm.c b/drivers/bus/mhi/host/pm.c
> index ced83fbb1a51..847774f19161 100644
> --- a/drivers/bus/mhi/host/pm.c
> +++ b/drivers/bus/mhi/host/pm.c
> @@ -9,6 +9,7 @@
>  #include <linux/dma-direction.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/interrupt.h>
> +#include <linux/iopoll.h>
>  #include <linux/list.h>
>  #include <linux/mhi.h>
>  #include <linux/module.h>
> @@ -856,7 +857,7 @@ void mhi_pm_st_worker(struct work_struct *work)
>         }
>  }
>
> -int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +static int __mhi_pm_suspend(struct mhi_controller *mhi_cntrl, bool force=
)
>  {
>         struct mhi_chan *itr, *tmp;
>         struct device *dev =3D &mhi_cntrl->mhi_dev->dev;
> @@ -869,10 +870,24 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl=
)
>         if (MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state))
>                 return -EIO;
>
> -       /* Return busy if there are any pending resources */
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> -           atomic_read(&mhi_cntrl->pending_pkts))
> -               return -EBUSY;
> +       if (force) {
> +               int pkts;
> +
> +               ret =3D readx_poll_timeout(atomic_read, &mhi_cntrl->pendi=
ng_pkts, pkts,
> +                                        !pkts || MHI_PM_IN_ERROR_STATE(m=
hi_cntrl->pm_state),
> +                                        MHI_PKT_DRAIN_POLL_US, MHI_PKT_D=
RAIN_TIMEOUT_US);
> +
> +               if (ret || MHI_PM_IN_ERROR_STATE(mhi_cntrl->pm_state)) {
> +                       dev_err(dev, "Could not drain pending packets, PM=
 state: %s\n",
> +                               to_mhi_pm_state_str(mhi_cntrl->pm_state))=
;
> +                       return -EIO;
> +               }
> +       } else {
> +               /* Return busy if there are any pending resources */
> +               if (atomic_read(&mhi_cntrl->dev_wake) ||
> +                   atomic_read(&mhi_cntrl->pending_pkts))
> +                       return -EBUSY;
> +       }
>
>         /* Take MHI out of M2 state */
>         read_lock_bh(&mhi_cntrl->pm_lock);
> @@ -897,7 +912,7 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         write_lock_irq(&mhi_cntrl->pm_lock);
>
> -       if (atomic_read(&mhi_cntrl->dev_wake) ||
> +       if ((!force && atomic_read(&mhi_cntrl->dev_wake)) ||
>             atomic_read(&mhi_cntrl->pending_pkts)) {
>                 write_unlock_irq(&mhi_cntrl->pm_lock);
>                 return -EBUSY;
> @@ -959,8 +974,19 @@ int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
>
>         return 0;
>  }
> +
> +int mhi_pm_suspend(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, false);
> +}
>  EXPORT_SYMBOL_GPL(mhi_pm_suspend);
>
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl)
> +{
> +       return __mhi_pm_suspend(mhi_cntrl, true);
> +}
> +EXPORT_SYMBOL_GPL(mhi_pm_suspend_force);
> +
>  static int __mhi_pm_resume(struct mhi_controller *mhi_cntrl, bool force)
>  {
>         struct mhi_chan *itr, *tmp;
> diff --git a/include/linux/mhi.h b/include/linux/mhi.h
> index 65e8a397cc50..63823214f3fb 100644
> --- a/include/linux/mhi.h
> +++ b/include/linux/mhi.h
> @@ -674,6 +674,20 @@ void mhi_unprepare_after_power_down(struct mhi_contr=
oller *mhi_cntrl);
>   */
>  int mhi_pm_suspend(struct mhi_controller *mhi_cntrl);
>
> +/**
> + * mhi_pm_suspend_force - Force MHI into a suspended state
> + * @mhi_cntrl: MHI controller
> + *
> + * Like mhi_pm_suspend(), but instead of returning busy as soon as the d=
evice
> + * has pending work, it waits a bounded time for the uplink transfers to=
 drain
> + * and ignores the device WAKE vote. A wakeup capable device can still w=
ake the
> + * system up later. This API is intended for system suspend, where one d=
river
> + * refusing to suspend aborts the whole transition.
> + *
> + * Return: 0 if the suspend succeeds, a negative error code otherwise
> + */
> +int mhi_pm_suspend_force(struct mhi_controller *mhi_cntrl);
> +
>  /**
>   * mhi_pm_resume - Resume MHI from suspended state
>   * @mhi_cntrl: MHI controller
>
> --
> 2.43.0
>
>
