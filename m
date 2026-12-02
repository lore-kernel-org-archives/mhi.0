Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206561;
	b=ocrAe/o0vxOWaU6shh8tJ1mYQrw54NLvUdomCZxDjHOqqD5y97HfmyRNSOE9cvijYlk9
	 FGv96Bpc09Q3XdsgTdB6th1UZlPEKGKXeBv0UdOPn99qUSjqHqpnnBSCPooyTnUsgVRmm
	 mm4+28WUZ5410M727Ark1+dSYmnEGa0YG8WlF2407ycPdG3nW2Tf1ACKag6Tq4KbMFz1E
	 GTWox3wnhIsSgt3OUviN2txWlxlTWgLH9JAaQzMM5xGz5LCd7Z6SkHQ15aIRrZdSiYDx0
	 vk7R7KTl7EZyzmVZrn4OMsEQE/BBoWs2849nqg08Zu22ks8wBuGimsGAs1W/uOWDSvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
	b=EwzaCPSwdXCKnN1ngytoJ3eVGxvjr6M3+IB0K+kvAR19lz1UTaKze6MSG+DBPlgkLKKl
	 HqUBYK6Q065Ny17XEF0cXw17g7RDuz0fRmQHiJrYaKXa9hZWwg85D31JDCQqMONNVo6XI
	 43PhDNeRq/zxvapwgVOpBnQJdgvKc+kcs5oxnsCl16O5CUxPl/8yL3j6EyhakfNPj44sI
	 mfOv3p2SwNW8+MdU9o/ygUhqmQWEc28vbg1l+m0ieLsCnn/6YFLdOSuZMTmON2zpNmrKp
	 CfX5kwmYNHVzARsRugINFl7Fqi1enSCwlISk76MFVu0ztIcSEj0SXeyMIvOU/cBOU3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aTDt9/PE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgqG9TPk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF0E6606A31A
	for <mhi@lists.linux.dev>; Wed,  2 Dec 2026 10:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF0E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTDt9/PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgqG9TPk
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRKx4111147
	for <mhi@lists.linux.dev>; Wed, 2 Dec 2026 10:16:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=; b=aTDt9/PEbA7goA89
	KGyrk6woyhLmPSW3yZvcXtnnd1xCaONSR1MSmh1CcUuwHlWR6c0eccl6EKdmcD+5
	yCUdUTmK2X4JWMcikdvDfFTdlh40qljZWs7Spoxzw19P7PsAhc1sQ3bJ/oEEwNXi
	OJONIDnBgS2NGT4jVqXXKhqZITZLmJuu8VjfxdyL3UQu7geRalDaEuHDPl5rQQf+
	NgNdFWZnRLud9mcATYsVeAPsfO0SMTpHWa07AVj7Kw9z1w5UsvUfR5kA4X0zcY0p
	uuW5LvrrvowmomapVp3r8pWBI/xz2/lnA2oW/O4ZEpd+US5LhZ5bF/lsRIHFrKnz
	RTFcjg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vksjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 02 Dec 2026 10:16:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so2824300585a.1
        for <mhi@lists.linux.dev>; Wed, 02 Dec 2026 02:15:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206559; cv=none;
        d=google.com; s=arc-20260327;
        b=RlcXwixqdwrQxVWf8iiLmsFnzDRjEC5cDQasaw00Ptbsi3Fc2Yt58OHbTHFRKkyKw/
         TRwkBE4rsr8eZLmVM7b2bIYvUFrJ5mvA2w03liMXOWZV1A+obRKqPfLGuCummCciKyjz
         Lq+/afz7gf8uGZ0kKJetOoJ+eDPkWp+78Ldc3KUj/cqpy9L7AiSqwPZcT6Hb+eTrMbEC
         lefzDmyc1qNC39qVvLXkSAkIGYPHgGiiCCaiJdvECQZ+Ork61nQRs5JgoD8LZdW9EQjR
         ZdCptJ9Xb+cQXBR55oqOEyM4a07KhwC0bDFFvFwTeBs5oippozXslbaOPntKb4SwhJRa
         I5sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        fh=o0+nk5njHCibzZoHol8JgMwytVJ5c2Tb+3adMJh1bHM=;
        b=SaCZkhvhc2pUiqY53jbc67UVqnmLjzrGx0IHX7u0MbQ7cpz6qi6OinE2gFlW5RLJ7f
         mrisev+cku+llIS/EmEzGaCJ4V1b1yiZ0izuJTpLEhzC8OsPSYl5m14Dd+3XF3AcZuIQ
         8DWb/m6i8+VlyuhQyXEttxLS3WHtNFdF2rEbmuq0ow0rWIlJDlS7ikJA7rwtHXuxCqV0
         pqWw3ra+4zGYUiYoV0L8PHWRf63akblCSxmm3NruK86ddf0kS+WyuLhAd+nvm+STgOs/
         DZeNYdFODIvlgEPIi3cxmCMiUAhrxJgZ3seoNjllHoot9I3G1jNzx0Ng44bbURvJaiaz
         AMPQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206559; x=1796811359; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=QgqG9TPkkh/jgSIOxe08jx1tNZZeUa2BhNqrhYf1ETwRbyr+hzt8ixLPG4hkCxPdoU
         r6RewIzOIOXfBb714im0P0VlvpKnCD6ucWURvGlHMj8rOdsU26AOdNXpxKWMHEOkLiWX
         hZHGEs0U13Y4LOVk1pT93z++rK6rRygNtkyj0VrES2XfFpvrLvi6ZAFsli1xMkzXk4bR
         8iV4iGYw1FREFiJAr/HBxLnhDVEAOsebrsEU5i1Tf84IrtsdyRf/ykdXkyI3JJ8CdMuP
         kTDqY3RDR75bQi7lMKf1mc2sGwrppMN+i4Q5cNdjAO6iI6Yk/QICgb8788pzqik/AmAU
         GKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206559; x=1796811359;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Dk+rxp5PjbYIIFd/7tMxRFQh0keMVzt/YNwwHTXxUc=;
        b=RRh97szVts9xg7oWuANSNjE8fBZUsg5WYqU2eMBsZHVPgW1XI30oNqIdoQ2mzHJvye
         N6TYp2KWkVM7AouIvvmnDQdSv5hDhZL2jKUKq510vUwW952SUfA4qzX1ZTzlURORmW80
         PIkxTyBUpBamoB+l5uppvz04V2DSqH5rxvror/ECkjzESOx59ImDfFrBH3CP/3L0S8L6
         YoBVvwqRaeUVX3VLbtxH4dnhE7vS6bw42DMurC1244ZS1K/l8fPKEVIXtMu/bpNrRxEc
         W5nH/3jAEH/Zb07R8IsYVFdNQHalhyxIwwTj+pl2aoL7XMXeRYf9Mh/5ZY+JTfhyW1wi
         GF1A==
X-Forwarded-Encrypted: i=1; AL+hErGuqVZhM7ojxYrVPiagBHR2NXd2N89fUSxJb3ctEsx7JgoOy3SuN4o7vvXbOfZhOUAfLg0=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ZQQLZv2754n9JuVE1EcBBAQLkKXmjCPQJnatzw0DvTofo0UWT
	B3uBb9zHIw/MTUIfA80QIljiYa6EDNiOh1X5917JQzs+3KvrvUK7ed9+Qs/YonrRD0KdgwwurjY
	nOKcyYIbwUNzQt5BmiaS/t3hhZKuFZaM8gpAIP6bePjKm2kgK7+XwM0AK0vs6kwavYONczvdC5S
	A6qryAoadYGsma4HNxtbIXECd6sUb2vQ==
X-Gm-Gg: AZFdTZcQwxdB9jdJ2C6Y2lWIpbBkrRwcJ0HBxw8XkcPjMd2ml/ZwwBJKaMd5PUcU5SN
	trFT8NFfyEt0AyLjrY8KzowaZJPnrqmibcVFs7qBox/koLC15wQ6KRtiio7t+sFS8ICR0+UnSTi
	AqgktIEgwT6uMrYdvKB5R3+arPjojpUmVW5Ji0tjVxLir7cSl9GVXoPp0C1Eld6NUICDRhDWRae
	xyqYeMNm7D3QnfCgzT7hVRVz9JwJZC1qWO8bR8Bwx2vdT7SlGXBFrI6UH9Bpd5KNuP5L+xFqlU=
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id af79cd13be357-949bab0ee9bmr7581146185a.57.1796206558897;
        Wed, 02 Dec 2026 02:15:58 -0800 (PST)
X-Received: by 2002:a05:620a:1725:b0:93e:f931:a886 with SMTP id
 af79cd13be357-949bab0ee9bmr7581143285a.57.1796206558379; Wed, 02 Dec 2026
 02:15:58 -0800 (PST)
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
Date: Wed, 2 Dec 2026 11:15:47 +0100
X-Gm-Features: Aa3M54ow0lTccGXG3wcPxKQrQeKYPmodzDOZ6lDkH8bfuLAaEE95zmgdpXRuxfU
Message-ID: <CAFEp6-1xoB3j1QEXZJHe-1ektFxXdg=cr6=mwGbUuX0XB0dEvw@mail.gmail.com>
Subject: Re: [PATCH 1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXxa0CPy1+lwq5
 +cqnUFPuupHSKbJALfYzXz+mqhCjiRMkJvUBKyR7utcfgH/CxP9eamegGrRTxZsnRHr27zauX/U
 4FhROeMXtnctEJmNjpBhF40P1yYc6YsCawwcZL1AP+lRAxVCw9s2wbqGzQMv9wpZvmAh5YRub3I
 IZFWrhGbmpiKJydfS4MZFn//Au5XRm6XCgOuIHW/Op7YaqKDuqfAKgwjEMEobH+AljMn7bLFmij
 46Qy43v7qle2uXTsgmFYZH+VmiTjUJ3Ww67Vl9CqXkwOLB+VRvW2AJuhGCVvZGOK6WE8fBHvKCJ
 ht+m1638Z/XoU46+Ho6q+LoPUAueUQeerpH075AnEnBwKMNqwejnDMGKmLQfSJ/0EpFqnwsORc3
 rXXBq4oPWNJOe6chtnIjWqQFO6Z/Qhla5GYXZ0g/XMcMTWzo4SfEDvl94vSHSu/jdM4GIh3nbMl
 vlMt5oe07ALZALAGp4g==
X-Proofpoint-ORIG-GUID: ZQ9K7cq2guD-kQMn8NEJ8YQ1I8y1fK3k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX1EfjNC1sYH99
 4WgbHrzNXGzWxc9T2k76SsaWNX2FNFpt5XMH5xB2Z4y7asd6Fld51rF0UGpjAaHffGypgIbvvNp
 uZeOB6pEJ1VHqvGa8j3QLHnYk6IVNr0=
X-Proofpoint-GUID: ZQ9K7cq2guD-kQMn8NEJ8YQ1I8y1fK3k
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fefe0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=DRiT3I104j46ApGga5cA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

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

Why ignoring device wake? can we have more info on this.

>
> If the packets are not drained within the 100ms timeout, -EIO is returned
> to the caller and the caller is expected to handle that failure
> accordingly.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org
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

That would probably deserve a dedicated flush/drain helper, but
otherwise looks good.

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
