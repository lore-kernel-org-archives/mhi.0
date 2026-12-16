Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425027;
	b=Q4B8J2pV5jOuKFMIoAKTadBIr5MLGQtQ5TIIpH3YQPvwydR7alQpWWk/CTrFKNQaC8cE
	 5G8E3ZLFZfi71YQ164fp+uoY/53Y6l+eXPjbSzj9ZlleLssJ9Eu1ARjaVaQykuXVC+Q/K
	 bUs+8CBun7Ridu47XB7rVe9GUsJ0XJri4N089wdu/v9Wt4FwC9u36DncS6+AqzNp17xlR
	 ZHJv5tmIrmkW8jhjqE0OzcRf7MMA2yRHX+klUnBwhLnv2vc9nLyDVz7h30CJRxdrvwzVF
	 smnRJHHCnpaMBzRMzX+VGBTQ7l9Kq4ycLvPxkpa8MaRj9mdGjgKVEJJsQBRURtfdd7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bhzE443m7Ngj+qVFIOzTAVIjKKR5bwA4ZC9MNPtGHBw=;
	b=L7yb3cIdJ3HTRTl1hAJy+8zksVn11YRh3d5VqLBPph7DbKdfzIedSG9+WHxu9j14s5OW
	 aKfznxu0tnjhChFlt30aTqimEl9Wbr18uH5OdRXKibYWwtws8NXPEYv7dFSkYQS1yZgSM
	 Wgr9froQjsKwLs//wXJ+oemO9VBi0WowbCXVLEZIz96CiYrPMGi2qeoIf9krV2pMWpGIV
	 OR2A7labc/Zgd6lct+INizgF19k+21G5gQuE8r5aiKTVaNU+lYeTD1O8w8h5+h86aS3Ce
	 TGpIxqlyfRHgB0QEaeF6pepR3qY93qysqaTsaDYVTtCp5VUixZxtQQQD6mc5kykJ5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYBr7x9z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AiYPQiNq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0752606A31D
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 12:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0752606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nYBr7x9z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AiYPQiNq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEsu2331030
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 12:43:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bhzE443m7Ngj+qVFIOzTAVIjKKR5bwA4ZC9MNPtGHBw=; b=nYBr7x9zxNwxCtoZ
	4glH4OsEJsuDIY2v31NsiYL6rVbLEI/jwedAUuzXXwUx0T33eBi2IGDoivNOCp67
	wt5YEpgPbgDum8q+qMkX4/asZvbJVZhP2tQ4VFbwS3a90K1msxM/4cyFMSwGRtk3
	93CTqsVkUSmsyyRm6sNVL78VN2GX7YbPdKwh89Fr/B6pBGeiFQPZOX7mYFsxLlAy
	GN4DMvCRDKYRAhdq24aUjepMePejGQrEjD1dCbMNDBvb+zCMZxzBh979vx9OCWyN
	C8Zk9hiXKyXEbqTvfQlruFwatHa25/L0duvHVl4rJqGAED7BdtObMkREYp6y6Cq+
	VmZbIg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53tb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 12:43:45 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b574438300so2473010a91.3
        for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 04:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425025; x=1798029825; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bhzE443m7Ngj+qVFIOzTAVIjKKR5bwA4ZC9MNPtGHBw=;
        b=AiYPQiNq1joTPcCRxu0RHZ1/0bA7mvm485HJtYvwQ7jHWDJD1RdKowuZM3DZKLyTj4
         mbSxOJKVGbeQA6g9/G3iss/4BmC2I68tyxIHl4ymrdiC1P55ePlhthuEUeDjuSNcvw3m
         bJATBsdnGTLdDdKocI5LJCGpKAviyikYkoH8hZuhWZe7RM7aUcgFOmFFoquLopO0Xhyk
         FQ/pbEi9l389AoXNYKLZTNJbw69sL60H0kMn+Ms4iRaGsEymx1SW0lxi5zYOcT5U/AYq
         jdZ9yz/S5OL+m2aM0oHWnDMwMIO3+YFfJbxTyWHTq0a1ygHEzUjElrovXFlkE/0MsgFl
         CC8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425025; x=1798029825;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhzE443m7Ngj+qVFIOzTAVIjKKR5bwA4ZC9MNPtGHBw=;
        b=mpJI7IPYj9klDWXthLANt422SOVt+ucOmtdhC/66/rDWIC+Ff6AOqtGFuOzDkgI2Ct
         lMwxd5bTeIwTLSUp5r84YeTmIammuy0l3E8WQ23Ubq91uBUjZ+QDYJXtGx+Ww0Pnvj04
         GGMJ+RqYIFDRXfmtS3pjyAIgofi8SI5UxJsBq2p4fZhqT6eviqdnYuhIJZWr3d+m8kA+
         CDHACs7k/Rb3RNtftpR1X1UjwWuBN8skz9LD0h7eWS3fwuUa//qZHGJfHtm2Vp2RVa2V
         OXDv9vjqPhoxSa1utysW6EaiX+kjcUa5ZIitELOUKQcuc6BKD4KiV3qw692nXJ9oJkjb
         lxeA==
X-Gm-Message-State: AB4q+uE5Gm2JUsXTDfQyvi5ERXIFbSqM0JXdmFN/AXTi8dPOjBBkmE4O
	rbqS0d08meyzIiqFsu21WQWNupEJUyeN5pqVJfOcMc6n1Zq2NgYEAvhxKiEiYTBdEpnkbZ0O55V
	ncB7bLtik1rBBBEfW6juR8Ns2hTfAqSpkZ4plgcoi0CmJ9j4YSaJKCB4D54YNYOY=
X-Gm-Gg: AZFdTZdB2Y0XoSNYJQAgfHeKID1TzLvaqo1aVBKByNrM8QoMQ+N+3ho6kA+kS1RLqri
	nFmCb1odeKT/x6OnLf2gW05aGbHSPfn5ZaPLSuTRqzWRkSHZZ9tMqMjFv8HkZMS6Dzm3BDZSGLr
	uXrxqCfPqkMJu7JoFITAZooOPNXpTcxueXITux00Xkb3TUQmiZRFCwE8hHcSDuGkruiEGKAsxEJ
	eBKt3pE3oFWFI8lyIu50Onfnip0h+T3jQAYvBGZp3vOffnDbYBjTZQ/QaEpDPoAK4gJr6xafztB
	vOFxkVnEeEIvUSb/v1AuLhhIZEoVVAPqaU7/+PV7pyptOZR5L3V8uSx+eqACILNDo82qhSdWCyg
	4/WFpsVyUVM7fiIZwzr7zs4K1uJHNkPdaRQAc3ecckosLXrHOD7YfWuNxZbTxreCQbB9FI9mi+9
	RIN/3VizfVXPBA3qgn/r8=
X-Received: by 2002:a17:90b:2683:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b94602e690mr2422595a91.20.1797425025205;
        Wed, 16 Dec 2026 04:43:45 -0800 (PST)
X-Received: by 2002:a17:90b:2683:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b94602e690mr2422572a91.20.1797425024552;
        Wed, 16 Dec 2026 04:43:44 -0800 (PST)
Received: from [192.168.29.63] ([49.43.224.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b930521528sm4972138a91.4.2026.12.16.04.43.42
        for <mhi@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:43:44 -0800 (PST)
Message-ID: <816485a7-5705-4a8f-9817-c91e2e8daf11@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:13:40 +0530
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
To: mhi@lists.linux.dev
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rhOluyJHGEBWBgZQRmNT-9n1m-j6Y_oy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfXwEA3DdPNIBQN
 GKq19LlqZjWrB9pR8czMsJUrv7Noj+tQt3eL7+3RwRzTbKTAVea5ehcX3VEiZMZN17SS31rBTXz
 DdalJEtLdNOlnYFgaerHs4e3SkCdAR8=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228781 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=W8FUdM7S2ihg1w7pWsVfVA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=co1PMgdxHp4MlRfJ_gwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX3vd1ehV+sjLc
 Ni8lPCOHf6Z+Gt9g2Hpwkeu49Cpkp/1EhwPklZZmcHPVtkDkbhn8YgRGZYs1cfmILLLHGJuUN+M
 +LdXEK4S/TL5ZMFQZ2vPkffyDZkhpwQ2zR/vqtIAHWyiTLgYxn0uIWCNsdTBg5JmBA/+0et0tVC
 2NeAcD3CiahA0cLHipwTSN6BCaJjqlXMobcLAsi0gXF+UuxxFgs5DG50zmh6ZAOUY/OkURBbwOi
 r6B9DIW2UeeTGo9+erPH7GxWgOjW+vAgsYzrr1J8nv+R/N+iV7Ofk74RSphKtv3EZysbCb2Ri59
 XCIqmzY+ortzjBpzxy5/a6ulHNUT/NZguaOa1fj1ngsTlOi9vfZvnJBPfdVFzDX5f/EwAw3QiFC
 H+hFR3SSu+eB7rE+8q003y4wczS+CafR1lZR4hGM1yM0Okm4DajnCQ/VVsFoJ/Kr0S2fVkXpWhg
 7DOYtD0DKdFkD77HCZQ==
X-Proofpoint-ORIG-GUID: rhOluyJHGEBWBgZQRmNT-9n1m-j6Y_oy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050



On 12/16/2026 5:17 PM, Xincheng Wang wrote:
> mhi_pci_probe() saves a copy of the PCI configuration for recovery
> and reset. pci_load_saved_state() leaves the copy intact so it can be
> reused. The driver never frees it, even when probe fails after saving
> the state. In one test kmemleak reported:
>
>   unreferenced object (size 96):
>     backtrace:
>       pci_store_saved_state+0x100/0x220
>       mhi_pci_probe+0xce1/0x1510
>
> Free mhi_pdev->pci_state in mhi_pci_remove() after unregistering the MHI
> controller and on the mhi_pci_probe() error unwind paths.
>
> Found with syzkaller in QEMU. Compile-tested on x86-64 with W=1.
> The fix has not been runtime-tested.
>
> Fixes: 8ccc3279fcad ("mhi: pci_generic: Add support for reset")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
> index b636e2c23..30fff82fc 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -14,6 +14,7 @@
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/slab.h>
>  #include <linux/timer.h>
>  #include <linux/workqueue.h>
>  
> @@ -1440,7 +1441,7 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  
>  	err = mhi_register_controller(mhi_cntrl, mhi_cntrl_config);
>  	if (err)
> -		return err;
> +		goto err_free_state;
>  
>  	/* MHI bus does not power up the controller by default */
>  	err = mhi_prepare_for_power_up(mhi_cntrl);
> @@ -1475,6 +1476,8 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>  	mhi_unprepare_after_power_down(mhi_cntrl);
>  err_unregister:
>  	mhi_unregister_controller(mhi_cntrl);
> +err_free_state:
> +	kfree(mhi_pdev->pci_state);
I would suggest to create a API in PCI core, instead of directly freeing here,
so that if there is any change pci_store_saved_state, we can just equivalent
in the new API, without touching all the client drivers.

- Krishna Chaitanya.
>  
>  	return err;
>  }
> @@ -1504,6 +1507,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
>  		mhi_soc_reset(mhi_cntrl);
>  
>  	mhi_unregister_controller(mhi_cntrl);
> +	kfree(mhi_pdev->pci_state);
>  }
>  
>  static void mhi_pci_shutdown(struct pci_dev *pdev)

