Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483527;
	b=hLp6ZPMzBDIANtSHS/mgEFPOMWavfSh6sMjp776L5AHT+9GzE9A/x15LIC0d/E4UIzGU
	 B7U3oN4g+enfXJIEV1IAqdN4Fp6mvX8b5WZRY+tD6ut6w+B9itUn1CjCyuFLOgBlvVaKX
	 8+V/LTA+JRvm2rdBemwYco+8r6ti5lzoAWRZAnitbCkFxZ9BmtQEm8h9u9vUAPPXkaEvH
	 hofhOnZ507XCW3puy4xjTK4VhDIESmNDtnOWqH4Iy0W2bYiDPR/lGYfOpnsht9x6/20sN
	 7PQB3sGwgbD17qQ9GrNXK06iIAZenxCJCkL5+kvv31pbOft5hsKt0gzF6zPjLdD0Pow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
	b=gkTV5IAzLjVqFvtraOxMEENWDn8r9LzdTrbF0Z17vt5JflSsktBnLo9xoj1xbo/JkgXK
	 wjp4znurCIC6Fh9kJgQOrYDI38IO4+CmiLUa4TYwiviCiVUIx0A/Pm2I5SFSfIcKj3VFW
	 fXVhs2bgi787frak1Ps7ATHa+0KXRssDaAuzq6k1kzDq64Un0gWF0YMMz/tptg9RGWTXl
	 AxOfM2iQEdQKuk4loBsMCGEcZU7cTO4MNS4lVLmKuRqgwNlTmJad8ZWJ7wJeUzw28SJFd
	 DJIoR6Gul09GZltJ/JdzIfb8KzdtNBQOMjsMsYjiyu1pPdn1yqJtx14MH1Ex3nRuxJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vaz5BJ1Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQQWWgrI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E1C606A321
	for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 04:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E1C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vaz5BJ1Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bQQWWgrI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bOGC4158387
	for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 04:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=; b=Vaz5BJ1Y75AUlrM+
	o2wRTnGkYK9NZS577lEo35UEd3VgU9wQIfIfyCrFIhRiyfr9/iyCDlekQex2+Jyk
	SXIMDHZ3m82nKqfD901+mGfIlgjdCPa89OLRE52LTIDtsfHM1a1de2XQeAwnh+K2
	UbXyeYoMnViSb0Dn8hKSROXD3TprlKUaegdHvQfkWluzUKBr7LYSQSIAKj/IOefx
	P6g0ywGwhy8PGLEzOXhJKF6KAV+J0ysRE+abJcwBAsRK+tID+ePJMjzDvIjOEWV3
	jvcBdbFRQpVRJldZxgONCi5vbTRkbQqSAls/dIdbfw+aRpEK5JpQq+kEQibNOX7k
	vIWKCQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1wmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 04:58:46 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so542790a12.0
        for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 20:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797483525; x=1798088325; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
        b=bQQWWgrI0WczgU8Al0KCMYsKUibTrlvuodMRve0XgRQUbPPayIEdArL8fwQv05FNTj
         m82m0n7qCKKnWxwSzlFgme2rq8Z/T1o2hHsevyCVC4rvntcatNscjB8NoK0kKxBjKEGA
         +BWJhJe0jfx81Df6jcH+NtxOVncjaeQJm1Kod0TExxDUgc449bTuYnyoybU0NcsIt/Om
         IN84AkNzWJTOBWOdzwwdUmFIL0UEQNyOtGxAEsWlOthD60z3WRr4vxTW0acvXL+Alp2m
         2tRmt2wkDhNFntAfvzXwGQNjQTYi1MRzyx7t26l/TQ13lMjdyGekkrpfqQRPUBp8bHeU
         64cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483525; x=1798088325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
        b=0bEWKDCe7fdAMULK/5UTQr/Yf0ttiBMQuN+w/BOeqKklgCXQGvEWh9x3TuOoXn5soL
         g+dBglSNssnbR/3ulLlv7ZXTuyAEP/EGjQyqg9LZu+AAigW2vSsZqU0IXLOuKUyBbeVi
         8JvnoBKSN3/xq0kHUXhYTb+LtpdTWAvogXkVj5LSujPHhrZEa44QVDA/WfXtEMpN9NLu
         U1UZtUJCZk1/Dl/Kae/f3/bhkUrZX9kp0ahTAju9HhJfbBziMofxlwsjTRF/zjFp6Rqs
         xNWxsZbgqWKzTQHsHmQw6vllAMikPmTvp8rbwB7t+ad4xLiDC1P20VQS2LKg10SvDW/s
         Q4kA==
X-Forwarded-Encrypted: i=1; AL+hErEotJ6v1gUJQ/qXq/UOqFzjSwhqK6tvSa3Rj7bFnNvsJLhrA+JT2zWVMzg7zE1IRKsBK8o=@lists.linux.dev
X-Gm-Message-State: AB4q+uH+HZ9wwr+CMVUfYbiI9hghwSwcMrLqRHnEKFeukOwlmaxmBghJ
	d+PgogRIfDtimPhTv8kuc0wCXpOmkNAnV1SOVw+4Qhp4AciKcerAjoDk36Z5wRnQHK+T3xDaGcp
	yIZhqvNijlALuhvdGSUpznR8xjhTyn0+bwTy0Jlw1KajyvJ1oixlDUCAWUMkb4YY=
X-Gm-Gg: AZFdTZdHUJNdVY09m7CmRvNZdq2AejgnQ3JAmB8oMDRrPlWoP6SQp4T2FdkIlmdSvTt
	x3nuHpbolI/s441Pp0aXejZIEnfOZzobTGsjTsZh78qDhlCET7P+sibX/YAMV2eTYjRfU4tsx6w
	yG2zt1p6OSsrDMFBcxEF058SLEQeOWVyF3sTgDcmD7sPvv6CBTB6hrK5Ib5OsdCT87JjjzBSGlQ
	hChu036tS/qH4qVlVSIGDiSLXUAQVhvm2fPByG0ctRdQNwsaFq4Tnba3bqcsiFGI42/HjfnCRn3
	XymScXhVbPcuJlRT9wx6wTn8MUe6oYK3cvjgCQYYhFEqIPbRfFj654oinLfq+JDIMOELoqapyal
	RDN2sUaSxBiybMkN8XhPNtDA3tBrXJu10cpBA8t6t1NWugMvr6d5ctQdoLHbFJb1UFK9bTpIu6D
	Ux4d9LsTTZyR1XbSF0
X-Received: by 2002:a05:6a20:10f4:b0:423:986c:2aa3 with SMTP id adf61e73a8af0-429e5fd54a6mr672232637.4.1797483525333;
        Wed, 16 Dec 2026 20:58:45 -0800 (PST)
X-Received: by 2002:a05:6a20:10f4:b0:423:986c:2aa3 with SMTP id adf61e73a8af0-429e5fd54a6mr672209637.4.1797483524811;
        Wed, 16 Dec 2026 20:58:44 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm3260156a12.6.2026.12.16.20.58.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:58:44 -0800 (PST)
Message-ID: <10e4cf6a-cd88-4b8a-8c19-63938535829c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:40 +0530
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
 <816485a7-5705-4a8f-9817-c91e2e8daf11@oss.qualcomm.com>
 <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kesZ9-223bjkzMNktpAcVyC1NTRfo1LX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX2W8t85l/BvDz
 egMO80eGduP16vU/+79Z8TkIwYlqMKPqLOrMnHdKMKh13lPfc7jGvLSWBayssIbJsq41FgnRYVf
 rWF9qJak5D8E3kq+6jHiFWhsBRaU9Jmt0jLWGf5kwGaQknbe16qqXGTjuQFk4pcvbgWcoVu4BQk
 cmXjgopQquzk0PwftQx4al0Gc7jj99SFYDOkeBUQP0w7X7/EHfwF137+GasXykStxG9kn4uvExc
 nnU2SEUeU40HKvGpKzFo711hm6kcXq7Q98bX+oYu3ds6TZOXUuok5+NPhY40a4UDe0Heu+xA9Ie
 ggurBLyxZn0JxL9/Mo55ivDvcFPkfAl+hficetPAnXg9Q4XgRRt0+hqCV3gs0HlCayE7sD8zlRQ
 5MINExToqiGsc3kKRwbqHTctUHdhpK02a3fF/CxdXl9IxYgHlI54pabw2ErqX5r0bIaZVreyWt/
 EMNf7X1jY0Wn7oNi7/A==
X-Proofpoint-GUID: kesZ9-223bjkzMNktpAcVyC1NTRfo1LX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX0utFBTzUrcpf
 /gle0EX7aIW4isO4rB73flnQayXHx8zCGY9SADNb5ZSEor/OzTyK1P43e7u34/z95CVHkvVqUN3
 27aCJkqFUaU5bujGpykJRJi/u/iur9M=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b236c06 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=z4VyFESXLXqdlsj-eHoA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170019



On 12/17/2026 10:21 AM, Xincheng Wang wrote:
> On Wed, Dec 16, 2026 at 06:13:45PM +0530, Krishna Chaitanya Chundru wrote:
>> On 12/16/2026 5:17 PM, Xincheng Wang wrote:
>>> @@ -1475,6 +1476,8 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>>>  	mhi_unprepare_after_power_down(mhi_cntrl);
>>>  err_unregister:
>>>  	mhi_unregister_controller(mhi_cntrl);
>>> +err_free_state:
>>> +	kfree(mhi_pdev->pci_state);
>> I would suggest to create a API in PCI core, instead of directly freeing here,
>> so that if there is any change pci_store_saved_state, we can just equivalent
>> in the new API, without touching all the client drivers.
> Hi Krishna,
>
> Thanks for the suggestion. I agree that since struct pci_saved_state is
> opaque, it makes sense for the PCI core to provide a helper to free it.
>
> On probe failure and removal, MHI only needs to discard its copy.
> pci_load_and_free_saved_state() would also copy the snapshot taken at
> probe back into struct pci_dev and set pdev->state_saved again.
>
> I used kfree() here to keep the fix easy to backport. vfio-pci does the
> same on its error path in vfio_pci_core_enable().
>
> Would you and Mani be OK with taking this fix as is and adding
> pci_free_saved_state() in a follow-up that converts MHI and vfio-pci? If
> you'd prefer to have the helper first, I can send a two-patch v2.
I am fine either way, I will let Mani to decide on this.

- Krishna Chaitanya.
>
> Thanks,
> Xincheng
>

