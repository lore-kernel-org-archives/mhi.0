Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431159;
	b=fLsz8GAs84NfK5x8pRkENDxTQwR/0rJQ9GosW7uK6c5nYK2HSfWI6T5+gP2crMXlOwM5
	 IHzSBmEJOHzqwi6J3sdisNyO4nzud2JATmv2ciGuB8sdnhBcMTMZCA57Qb0ozA4H4Luio
	 asDq7L84BnP2tEFpGGn8IC01YDPhrr2w4LLDZMiJnDTT4qi182xo5yVlYiW9/XzVcd0Y+
	 X8r1fT54cFXX3M3CWMOYCIUuGdMRYn5t4VqSLPOWA7cJGONZJ9vtZ7DTFNtGmgCkUVFgH
	 yhnnXXJIOnA2BVD45xsVMWUWwRZF1QuCNGKY1gD3Tw9ZunX22RDjJWWAMJO5cHsBs6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
	b=FZKvOfx9BkzN3wPAAhqK84sjTSAAmxoNvJlVojfEezN/kASMbVijdpqXko6I75jUdcdi
	 niq41bk5z50zCwca0AlhwoWk3n9UV5K58/ZZQQfCeWNY9b7OVvCRaLfgsZ/8Zr/oKD16i
	 U34s5KtoPs+dziFnFGe6qPwHbAgZJjOO9sbJc4ZH+vgxc/rHDJNfdBxXlwnU3u0KjpbNR
	 5NdX6+mfsPdHcvYKKfnU7zpIwU7zKFvuJElulxmnmfUWmAF/71xRsreXx1nldgI6ZNo/w
	 rrbwG0DAIjl34xZfpc1JIhDP4yyQuhV+Qo4xkCr2b/4XyTMJYA+Xc7JwSnuFtBtY2yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3knWnXO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez59OCPC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975A9606A320
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 14:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975A9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3knWnXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez59OCPC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbOCk259016
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 14:25:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=; b=K3knWnXOlSEfDbbI
	V75DcncPye2kECpx9UySJyTGfLTMQuDej3/GjLopggcFtW+MGCAo5xRxNpkYC3FJ
	BoDQ/ieRU6zLGyMTH4FMZzOi+z3AKA+9T8cI6n+Mqewlj5WU5KmLjzpgLTumRyRH
	073wa68DTj34VD2PB3IYxZ8v0pqD44sbGeindrUyIZhY2Bzaajshuu2DLQmV18xC
	gm0IfmzpNu2E7RANuRjkR8ZNkrU0LU5vK2GtKXzz4mMPObMBNd+dxoTzxn98VWGr
	s5+QPBUBFcB19vs11fXAdazhJy6umGIl8IMmGqpEPWlm7JbJZqlqbx1Fs8PEoELR
	6Yxsig==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0h5ss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 14:25:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so329296285a.3
        for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 06:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431157; cv=none;
        d=google.com; s=arc-20260327;
        b=Aicwb4PIO2Mx4ajNAB4vGOsQMuaOaDwYSdtg9ZBwqoQ/ZbwoN/N/XrxdTVPrj0v78D
         LGuDXVgka0iKi3LcqZHf+agYL5yThT6ShEndYcfKFu85mRpdQfJDYpzJJYAHGVSZfltd
         GBUPaXDRINDp85pFH5Y17HThAlzqYfcLAZIdZbwqKg3NzU1fINab6sF3qujCjnDfQ3LY
         jK+3VWaONcPmkVmxi7BPNB11AK3UHYWoNbZ1ZMbbGCWINlgnXYNSQMRN6RzAHR6N4EVa
         tGKuZnSIDEEM4Xpne7pQzy0sNv4j22JKAzChGl0Pqa77q+7jqRavSqQivAg5KDWPavyL
         gYtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        fh=2pyWosYKlMGuZaJC4Z11Sa6FHsIb3WoUGeQvtN7b6+M=;
        b=idM6AFtstN305o6g+lhxEtOYl6n6/QGCLraZLMDbxk5vz/bpn6PBB0aLrFNuUlISF0
         61+CcnVyY09MUHkD6YF+7bTfA49aBF/99z22mT5NsStMruxRmaOphQFEqVFQd45JdhNM
         Lq2ov1FG1iwyzRJlkUG7PvIwVPGM7LH+hbzbrqIi9t7rzG84ADqXIWW23lkX7RJZXIYp
         qdAVNmo0YgzCG5PnQ4ZiZumYAoZK3JKS2edzMVpNwJqvEh1D4wzGhEvviKGMW9qwqYKp
         hRLoe5Rd6F4Zim8Q6gk9qw57HYiSzvQr+Ti6RZLECgJU8dCclpBuepndN5ow6ZE7Zz3k
         7j3w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431157; x=1798035957; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        b=Ez59OCPCVvC0QcIV4n/iZNRQS8eybP0fA0+lzRS15VCJ7x9dzY9IP5Qu3hVMVfpiAs
         lyvKnmEcRw3HL2xci5doB0YuD5BfH3Y8b9D3+xzgzGyVqifsVH2uTKj7aTtsP8sAPNow
         QZspXA7szULbyNn38EVfSbeM5oXJo3LzYdxvcHYjxjHK3WzpRzVFuB1KXIwpjx0apc8Y
         WasZ8XXOOAz2bCTclW3cTfNV1/TpkdGlKTjLeyjYaaToeFyNv9Irxt30HuHTUd6U9qtj
         J+JZBQrHkxBsic/QcozRJFV+01g9fu3OXZxJIIahpdX/NkOmlnP/TNw/kn3b5J80g0kN
         WlUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431157; x=1798035957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//8TRa1n/YPTkaLXncUk347ejBXIkFmmwYjhtUNN39g=;
        b=LemOxY4615JZOXRx9pyfKNpP/5GrRxzXcWJ0qnoY9uHXKodjh9aYOC45/eQIvG1K2I
         osXbYeI642omHK5g3HGxnt0SornO6v/l+LJtG0zeKH5S3vs+SAumbeC+IJ3A75lds9mM
         rq3wzgB5Tn2VLDgNvl55dgtF4vl2pUxe2rCvcCU65fEtpqS26Yn2Cj34jCTNHsq0GiuO
         9wVRsthOAT+ceZx0AvqmknEg1SIJcpqOpQheEj9ELhtnQXwmCQWIeKulB+bBcI512jfn
         55aed7MqcwRjiwdfnkUIStbNdw+azlGjR+svwAV4ztbjcOAVTWAnmWdxQR6XvcI8KAgI
         JIUg==
X-Gm-Message-State: AB4q+uEncg+kYpJzcheFX3w+d+D5D7t1qxJgkVzluAXUun8sQuGSAIFD
	tiJxctjzQzTqXYgaIJF7jXDlESYKllpaUbkdItv2ueZbVSeu28fzS/vmwf3lTYD/uiIzLvYvOS9
	Lqo2E/l1880EgFcnD1cB7+1+GpQgLdR071W61eSzU62alCzYZ5oZ1vLGeWy7PVCRjaCi4DkN06S
	mslgsIh/ZHLMwCykqjEtrSXXEKDhS0bP42zSq5cySk
X-Gm-Gg: AZFdTZfCcxR2t+DFpnoHASy5gKE+OMLNUhixUSgt59lmt7kINA9vs7xnsqMzy/pYbTy
	e+nRqHWfa/GVNsnVvxUHN6XZ+gG7/NIdxpNnNnIiDSpWuxFutNKd2wUXIQ4+XxZ6I//HJi/Jn2r
	6Ht+TyPU6GccHhLPP/NLyZek1G/in9L5JKao32mJV7bIwjpEQUmpVs/Dq8QSbmfydc3X3qpyFqS
	dmMb6JhHFaackJPmH9ltlgH1xuIvWvUNDpDGKCVVi3iL09utku6OixXL4bzXw3ExTMcCxlXVO5z
	wKFnRzwePJedppKJ/Uk4NVu/AfguT0D853ztWd4=
X-Received: by 2002:a05:620a:8c8a:b0:949:7781:6a31 with SMTP id af79cd13be357-94d49b0e7fbmr334930985a.76.1797431156707;
        Wed, 16 Dec 2026 06:25:56 -0800 (PST)
X-Received: by 2002:a05:620a:8c8a:b0:949:7781:6a31 with SMTP id
 af79cd13be357-94d49b0e7fbmr334926985a.76.1797431156250; Wed, 16 Dec 2026
 06:25:56 -0800 (PST)
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797411130.git.zwq2226404116@163.com> <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
In-Reply-To: <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:25:44 +0100
X-Gm-Features: Aa3M54oWTIn5eMLFZk4UhOTjzDF35o0cXVjkekTA7itLx5mMIAg8NSA4WHtMikI
Message-ID: <CAFEp6-1pta2wqCGkDfTRGCcs7tQRm2pCpZyCJ-_K-P1GCmkj4w@mail.gmail.com>
Subject: Re: [PATCH v10 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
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
X-Proofpoint-ORIG-GUID: xTma1hnwctRsc6_kka1STRXOILxy9cFH
X-Proofpoint-GUID: xTma1hnwctRsc6_kka1STRXOILxy9cFH
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b229f75 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=Byx-y9mGAAAA:8 a=5FWdBngzKD2SJBRUJUoA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXzqbj4EL1haHw
 p4OwTfJh800ZwSmuAoU+qWVY6eOtCx5miuVROJwwjAnv3Ri6FH7mg4OpwHEhnsV/o438LpPi1hD
 wJcBYmMveszF/jU4U843sNoPnMrqJfk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXyzQOfYfAl1qw
 oWMrQmRsDdOlQqkZ9C0+Xdbwb98F559Py1u5g2+CEP6oEHEaWJv69cJ3hdwS3IkM+6okZTRC/7h
 +Z98wy/nq+kJt9ax8kMIxI1ddYXqhFEyTs0II07T7sKX0rTGqQoZHvfPOOW90DmjI8ep7+wrgkq
 LUXJ1umGBwZL5D7TAMHjXwalui1pL+Jph09MDpKiStPdFAzhZY3CHacRj65kOZhoxe2HSQ0qFqA
 1EFT7FIBOccyRglgMNNrCbwxCwwHOlF9CvkXS2cFSi8cMwRAWnDzh42KxPdZCm/1xu5LVrOI+7q
 69UmnzlKqipVlIXgHl1vPL+ZW0u2dFMbiWbzGLJwiTUwfGLs+KxhDjD8k7tJCDjWTzL+WuP5k7R
 ROSb/E98fKiaUgKal1KyU4Z46wMOHj6lMXGKpFZ4Rl1Qe35sF6ZZq1Of4l/+kLf+1AQypqfO0CU
 c7jFsrXrZ9GXXVi2mqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

On Wed, Dec 16, 2026 at 9:56=E2=80=AFAM Wanquan Zhong <zwq2226404116@163.co=
m> wrote:
>
> Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
> ADB port through the wwan subsystem.
>
> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
> Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

Again, please carry the already given tags properly...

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
