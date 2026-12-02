Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206804;
	b=m0zKeizHsoK49tBpok8U8q5isT7GrFEGk+uUmnvQ77nPTSeyGy0B3AXDq9K4Bd/ihpOn
	 S0vzN5X058oz+YHZIo7qCI/suChVGgwzafadlNsLbO6MrmHF0niCCkxGmC6Zt9nYmgXeo
	 SaWmD5M4pColQ/YWlYULprn4Tc5g4dHYQbG2AwHS6ROvHgbEta0/iOdppaCx9ymRm9YUK
	 ZGsRLy19ApQfSoCjODDH5jW9Yp4M1d/k7WdD1mX8eKw87IiZsmm1QW7bn9868VBz8LFf/
	 Idxkg9qM9d70HRwPpOEOeQQ+zx5cJsUe+6Q6WrP6bvWiiIciVzc7HYxjMch7SSdSqPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
	b=0IjixrurSKK8MODjQJwSwSAtjtsx8+wim5Auf75dccFcvwKTied1mIX35IZrtMxv0zIm
	 XjhtnXbvJI+9hUx1U8sNrUNQTMduI2Fp5vRGXiOfmoVUhz2LS7QQtgcmDv+vvF8o5PXkl
	 RsTsykEm8oOPps3+s5y3443T87d3Wd7vKH6SYiea+YRF27JC+/Y2KAUq7QB5kl0TkT+Iw
	 n4sXVTN482Fc6ee5PTRtgxkw5E0GibC2EUwgDVy5XPPU/VZaXuBR2CL1pFHj2V3C30tHT
	 7RUJ62OQVYbag0u2VTOSWlT7vJ7JgfZ7eX8uC0AQrgkcIETR8V4JAfA0/VQ3Fc/cTOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZpLABac7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E00606A325
	for <mhi@lists.linux.dev>; Wed,  2 Dec 2026 10:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E00606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZpLABac7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qBIY1566313
	for <mhi@lists.linux.dev>; Wed, 2 Dec 2026 10:20:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=; b=jYfW0aDTnxTmO7/9
	dnMcrFN1tHL+6lkqqzWsSz6WbhSd/5X/cyGHVSHalmr6ivEUW3c2Ehgf3pmEN9nD
	k2avWenwvZSWNWO/aC5O7PuI982Vo0Mf2UAAFXpZqj7+w2reKfSeDVI35smqeYH8
	0xXkdD1A53gqQv2Iqdxp33aNhHdhyCMwEYkPXWglB0DacfWLz5/24rm83v5GaEZd
	80npmVEz4+/7X/Ysm5tv9GOn1M+8cx0SCR/QNXTxHNaI7ioiSy8yJlpF3pbZoAnA
	yJcSvxZDwqR6ZuplR9skWUJvbX2iiJQz7nezIiLocXT47ZbJef1NYBt+4l+DqDhn
	iV8WOA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8b18t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 02 Dec 2026 10:20:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso109502621cf.2
        for <mhi@lists.linux.dev>; Wed, 02 Dec 2026 02:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206801; cv=none;
        d=google.com; s=arc-20260327;
        b=SD3+JZ1WsuR6L5OwzJpBhIXc9KKkhnFVAzKl/eX+Yi0aATaFhM95NVEjnl9pyDDfLe
         vEtQ7Ux5tT9BQrtBMmnXDGfFYnZi8+HsJ3k4VeX/AOOzXHCf30DEoMZzbChFlMLnEqZ1
         NS7r2R5+d7BiwhaXDMtGuz0CdCA2klbAKqrZ8WD8UMMzSv5IDUrxuG7+DWefEg+XSHFQ
         tf0XQAZFdV6lNHW7a1J1X32U3Ip6wfIxgICYl94c8sacF1r9IO590iURqQ4ErSo+QbcD
         An5XN089B0IlBLfug7y5bRdQ00DDnLmK/HIb+mk/CxesW3Txs24nJgB9zCwL+b1ruz4X
         Iu5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        fh=G9XUlFosLzUJekGwgoiUVHF5HbmgR/qSOuLV1KjvvYw=;
        b=HKsAZcWXf4AB/TSn8m+FXZViQPGcr059KgAvL/kCaBuCiPvTS8to5tjlwY+6tCzLvq
         ycGf3/AtshEm/l53+Ljip/Oxqi27gNY3eh/Ias5fVY8zJKYBzuaKAAOPB6nJ+EfCVlIt
         HL2uQB1HU7ffe36fUx7+n7lm568nXBzwohMI9a75YilYuFWilWeB77goJ5zDeUwXgQrf
         xMhXEpPDJXVI9dKqdn529RUcQXWiwKhkjYXxLwSqy+//Xif7fZAj99ntMgBNuQQB3FkP
         oTVyIf9el+WLDKbzZdcbXJ9nohPA8EZOqD76cBUuzkFqRrejwmkD7ymcZA/Ewm9rVU5d
         o+iQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206801; x=1796811601; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=ZpLABac7xrP9sVCFPc1QwaT5+alB6cimTvsepmDDUK3my7GCpCaZFNva8uIqXoOT1j
         Iy5PAxc3sU1i3KBa+v+1tobT5fECR9ALmwbg+qADRzTvvxYSQAFZXzKH5zukR19U2bhe
         7BhvPk10QFclvR8tCLBGZqK2VYKv6ZrzVFc5snAJCS3MtJEXwycBIYu7u+eRmotf2zP8
         CyTyhj/n9FfLE1761cpJno3WzmIkxfnYA07ujUzh3CmLqYHeFrqwvPEss+YfjvKU1QFJ
         acm/jTlZto0NJpuk58fEdoVaYuXXz/y4niA+rVe/yAzYUL1H+GdJsf2JYfLdrHweRtiT
         UZiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206801; x=1796811601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=a98BP4pyZlHnmGCphmLwG6nn1Wm572Lzr1QvJ6YiXl8fhZKsINU2Wy5+Cn6vEGLMRs
         uOkt0KwoINtDSj/33j98hUD7lOCmVZYKJy9yR5j48nwcU68sdLD8OxQ7XLvdIPOgjbdR
         edw1qWXhdWaS3rzrNiAPw9EQxtFWe2Vhx53t6s8rzDeVbdtb/V/b17U09VQK3EUsDGvY
         CM8JEPAlelw2+HP1OcQ7STyfqSgIINpg3LjMCypsyLJjrnn+RSWIu1XPh7QnI3SEZNK1
         td42MjdVYuiKteT6mpl0bOw/iyzRHlSBB3taCqF4LPM0Mxv5DgS0W8dCoV4GPcIg6uB3
         9W8w==
X-Forwarded-Encrypted: i=1; AL+hErG6D+FUEqXCX/IZJJ/eKrKyCsTRZmRTRa2Dc4JtJQ3Npeo+OkKlqVnHg1zenqFKmWczSeI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/UZ3/uEM84QXu2GjxDmM1ubN9kagjokpZ0dWAQZflsYAx32UOF
	Y/hrZvXVa4JaAmN5ZRYHqRHt5qwqEy2gNDUUW9MvOVEL4D3PaoM6XiXVYC6L1Gm63HP09GY36Mg
	n4A/3d0VkANVUC0W6RqAg6vk5TW1h6teDEs6zV9/d6jnAFTyy1UENLBP9UsgmAlbHI303FdUiM5
	9GJ1Dco2p6XwAtRiCCkK8P8nuM/PrfKiwEg1lH00tI
X-Gm-Gg: AZFdTZcT83p8g2qHvSyOawNoTqd9TS237Ol4Jzrp07c4pBnqOO2uPbXCwmDnjfZzVJH
	ALisXXSWo+SD4qkxTAdJFIdlLxFREcHYIn6URQ/vzEZr8JfhzLbJrUUeARE9bpRsFA2/CSHYxtO
	g4c+NnCbZ73YcyWpIwuOAClRcntLnNPgjMsBsVjPWh9Ukbhzdzg0RZyqvIwhLcpU1Sd7EZuRzMX
	QW9zsauX970u0JyeI3XDLhPb4+rlTdVaIiNo+cxg3VM729Y9RUVKBqhV2zoUFQQUSworadL9j0=
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-55d769b8650mr794851051cf.12.1796206800558;
        Wed, 02 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id
 d75a77b69052e-55d769b8650mr794850681cf.12.1796206800010; Wed, 02 Dec 2026
 02:20:00 -0800 (PST)
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:19:47 +0100
X-Gm-Features: Aa3M54rrge6sHXbXAtYDSyDLxefi51TWj44aFNdphdi1HuPR57lIh19sdp5QBLk
Message-ID: <CAFEp6-2_Zgnj72HgV4Wppe-at1_wK=SiJqeL24LE50AUhoFpBA@mail.gmail.com>
Subject: Re: [PATCH 2/2] bus: mhi: host: pci_generic: Use mhi_pm_suspend_force()
 for system suspend
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX99nZcDG9dW7m
 3Z1SPcWY4rRYzqs6RMevQpbW0EmArmnlAkX9ZluljtQFPzMjrbnkxIWu+lrALJF3zvfya4QPWl/
 qQ4mEmZB46ewYolvltlj51lTep4CjFQ=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0ff0d2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=12edDtJj_M_IHYtpn3cA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 29YxCLvdRtg0qBTnyo94nS35EmOah1kz
X-Proofpoint-GUID: 29YxCLvdRtg0qBTnyo94nS35EmOah1kz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX5E0B7CDM5Rw7
 wgF1VlQQ/OZHTOoirEwPMLElbN693lpXaMudt/QgoxONvyhi4MW4LFFSpGx7W/IGEvdgmYIf7ZG
 N2jIKaWeq2W3LbXCgQLVioYScryyLVJlpqY0xP98y27yvFRFWgyd5Er1ogYcn1Y7pAjl7YdZfd+
 QA0NBAWYhvxrGGP4LQiozaEFwyXJnPVnyvmESHvJSM26P+hM1rls+Tr+ym3h8gUGNoqWzQ3kuut
 LkC3RTiiVSxUw7NpKzdh8eZPdyxrYj5xlD1ZHeSe3hhPK35SuLKkxbftUrDgdvkTj1o2tLOk9Ta
 1o9NzUxwiuXPfg6q2+9TSHG8VmDzLTvY7HoNY3bML7NRg5h8VbEFejm6nAiYrQLDqjTRlWeiDt6
 OvsXQ3KlMedaaQ5W+7X7MhRsC8GxDgvs1PP7471YBnBZV/MzvVW3J85rr4BLA+n82sR7LRB04Zw
 0emKqIZBG6mY4sJV42A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> System suspend reuses the runtime suspend callback, so it inherits the
> -EBUSY abort of mhi_pm_suspend() when the device has asserted WAKE or has
> packets pending to be transferred. While aborting works fine for runtime
> suspend, it is a disaster for system suspend, because a single driver
> aborting suspend aborts the entire suspend process. This is what happens =
on
> Qcom Glymur based laptops and Lenovo Thinkpad T16 laptops, where a failed
> MHI modem suspend aborts the whole system suspend:
>
>   mhi-pci-generic 0006:01:00.0: failed to suspend device: -16
>   mhi-pci-generic 0006:01:00.0: PM: failed to suspend async: error -16
>
> To fix this issue, make use of the new API mhi_pm_suspend_force() during
> system suspend and continue using mhi_pm_suspend() during runtime suspend=
.
> To achieve this, split the common part of the suspend code into
> __mhi_pci_suspend() helper with the 'force' argument. And set this argume=
nt
> to true during system suspend and false during runtime suspend.
>
> If the mhi_pm_suspend_force() API returns an error for any reason, contin=
ue
> the system suspend as there is nothing more the driver can do. Later duri=
ng
> resume, the device will be recovered if needed.
>
> Reported-by: Len Brown <len.brown@intel.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D220020
> Reported-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Fixes: d3800c1dce24 ("bus: mhi: pci_generic: Add support for runtime PM")
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/bus/mhi/host/pci_generic.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b1938c55ffda..9eb7dbb68d2e 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1694,7 +1694,7 @@ static const struct pci_error_handlers mhi_pci_err_=
handler =3D {
>         .reset_done =3D mhi_pci_reset_done,
>  };
>
> -static int  __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +static int __mhi_pci_suspend(struct device *dev, bool force)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
>         struct mhi_pci_device *mhi_pdev =3D dev_get_drvdata(dev);
> @@ -1714,11 +1714,14 @@ static int  __maybe_unused mhi_pci_runtime_suspen=
d(struct device *dev)
>                 goto pci_suspend; /* Nothing to do at MHI level */
>
>         /* Transition to M3 state */
> -       err =3D mhi_pm_suspend(mhi_cntrl);
> +       err =3D force ? mhi_pm_suspend_force(mhi_cntrl) : mhi_pm_suspend(=
mhi_cntrl);
>         if (err) {
>                 dev_err(&pdev->dev, "failed to suspend device: %d\n", err=
);
> -               clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->status);
> -               return -EBUSY;
> +               /* For system suspend, sleep anyway and recover on resume=
 */
> +               if (!force) {
> +                       clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->statu=
s);
> +                       return -EBUSY;
> +               }
>         }
>
>  pci_suspend:
> @@ -1728,6 +1731,11 @@ static int  __maybe_unused mhi_pci_runtime_suspend=
(struct device *dev)
>         return 0;
>  }
>
> +static int __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +{
> +       return __mhi_pci_suspend(dev, false);
> +}
> +
>  static int __maybe_unused mhi_pci_runtime_resume(struct device *dev)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
> @@ -1780,7 +1788,7 @@ static int __maybe_unused mhi_pci_runtime_resume(st=
ruct device *dev)
>  static int  __maybe_unused mhi_pci_suspend(struct device *dev)
>  {
>         pm_runtime_disable(dev);
> -       return mhi_pci_runtime_suspend(dev);
> +       return __mhi_pci_suspend(dev, true);
>  }
>
>  static int __maybe_unused mhi_pci_resume(struct device *dev)
>
> --
> 2.43.0
>
>
