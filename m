Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644111;
	b=u26hE4/bLRVsUJ5A0kn9xZWv7q0w6tz/VWTNRk7Ec/6k8Yql/M8pifj/NggheX/Ahxhv
	 g4C5kdR29yrh9nqfFIFpEMIoG40NDU1h1UspJL55ZI2+14fbl5wfeIL/+z+lq+cS6LkjV
	 Esf1W6eMQhbvuK4qDmAB7F9VDdhT/cipTBRZ30Z87WqZYF6xoaYEIH1pLXVnHB+lys1yr
	 eqwIBQ94xw3rFeorZzklmf4ym5ach5TXRSiBfmqt9/aHO9augR6yna7CUcC74+N6fhLLD
	 /mcLZjy8IHyg7xguuSY0ZQwSfOMRioCORfo+2E3uj0PjRj7c39BneAtnz9ulg2BapAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
	b=DWxJ+6cTnkJayG0rZhoorG7ubiTlu+27VcSEJc84cpJku8AURgkSpDB9tBB/SYMAbyBU
	 P34l0zCnNHzOHbg/3qkVVouagA4B5Bb7gH4UEyLJiFDgJKg4mMpjhFFD8Z/h6ZQq/vO3T
	 ZLo1Lvg1YJlz217SQ2hdGg4C6w8MJeuKZznAjbRwkajDwHQxoq5tjoSJ40bXPymEypiem
	 hZ7GbUNsuRZIhefPE1PxBG9eF+1nvoMxpJh+6yvzme5Yem2A/7d3fu6OQ6H7oeg+B4X8I
	 FhMq/ZO0UAsN57kMU+/hs2Bq4cOpMGh1xHMAFD7war8QIBCWJV3guG9On4g+0ScJc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hrd54HQB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E130C606A32E
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E130C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hrd54HQB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQtnB1129464
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=; b=kgM54eVptU+/TcOS
	P7lKmlH6kV68mZNPNoupnDLGbwKj3Dcb8RBLKcv32GxVJoLUdP1OFZdkFkydNUX6
	OzmLAA0Vgl65HNY7xcD4y8IxtrKzn6lvIWMrx/UPevaL1QQy+9vnlxUipZzLEpsh
	fAPnlB3E3vQTfGkmh3pZs41Bbtc2BVcnaFlI4fDVUIBJV3A2I3bwtxAFpaV0vC2u
	DzaADMYuYF7TLl+yDMsIoYgI74sk/2J2MTPz8rpntwUX/C32nkv7rIbzN2YUXcg/
	XH8VmUc9Ok0F4fimT2FgXqjh7rah+Q3jOL0lsNDSpW1zdgQ1+R0DYyJvEWc7Ev9d
	zMbvKw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0qxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0ac2d8225so23495315ad.3
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644109; x=1798248909; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=Hrd54HQBeCUIsEMs0Y5oPr+TjH2D2MUGSUdO6m9WQwwlDOb5LfiLXR6SZ28yIn8MUl
         m/vhyNFoCZiZN2+6gj7Jtbu/d9fCfxiyHXo997rm5EzpKIk4lKtjtnczrdtyoAOhhL8D
         mSg1MPTpcRZq4CydwrDRd0cADt1nemsbj63xUp+0zYG1VhJV57fj5NGciWx6Ot+L0ANM
         4ykBPapJFoTJPi1t+BX+IohiBdAfATwYFHYU6PpARiNfO2vTmm9Bkyd6MkIab2yF6I+b
         BTsP9iX5TAxjWBuUUBi8YNm+une3tPgYpIqLT4n4LyaUGZyJEFKhla7FwHM6HzPS9Snc
         MzAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644109; x=1798248909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=e/ip7IyShclbVV1flCy3nIjnZyBUFLJJImwZZEX+mfkf4KuROdIINWKDQ2R1cozcFW
         xdzWYTAFQT6FYMCfxOYBmr6DC667BCWLfz9h89PhKhG5iGYD6MZYxoq1wQQndeuE3ATk
         7HFk8bTcYA0foym6WGr87x1U6nPbB3cxTm94cMUBEnVJyOArFGd+ADQtm6usRwX60ZtV
         02VGo2mv5lRo23tKSq3b++yu2QzZrCnHeCzxFmCLAeq7tZjlHYokKJAawPWry3Ip9wfo
         Ga0Fm++JU90BDPg7YqhOilThvZ5vIMQhj2SAhbl8SDiKd2w0uNekwXf1PMJfDxwzJjtE
         53tw==
X-Gm-Message-State: AB4q+uEbRBLcA3xkXJZQ7k+X7DDU1X+J6ocvyshA9eHT0+Cw6HE2OUhb
	gEX/+Qvt+c1v8EDcshbkTyQIQd8PEdBCEO98ZdHLMCK+3xzo+mx2n2R21dzfTm7XruA8dzzX+nj
	BbpA8QLo1bvCzNG9EdkNafXqtclCTINIhBICifcQZX0vApvtSmPrP0N4=
X-Gm-Gg: AZFdTZc6JcXoWluUk7KHyulBSLde2k/Xa+n46tOYjKVIRr3I/N8gpSIe8Z7dhOBqkS/
	ZFbtjBT/Wnx2QRq+doz0WWmw1d+tqAxO6Bzu6efynNY6nOfB1OjOSLIrntokGPS24BFkNylN9Bi
	IQJqDjEN0xKOQnBV3hNJJwDW4UOWodcqu/CrIXbGHjUQwnwaNa+P8wol6k4eZcK9r76uuz8nEbD
	uosLpNKiK3MRww/cA5abvlAQHMu1SO3zjG656UpRTd2GQcxxUIUQUF+hNO7x0cSUnkx30Gqimdm
	iboBOUoMMs9hQQF8WSVl0PnH9bNzdS6O1qsatKyzYNlSAOTzvUKcoobkTAMOKX6/qP5XhFepGar
	ZBQa8MVVrc20X2LPVEiV2wzknMQ6xKcCofBcDd8uv7dJNDId/XK+QIiAEhkB4E5jlBsK0MSKJKr
	ErHwq84fu5kFRTvnvF3A0=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161256a91.3.1797644109343;
        Fri, 18 Dec 2026 17:35:09 -0800 (PST)
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161229a91.3.1797644108884;
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:39 +0530
Subject: [PATCH v2 03/13] PCI: dwc: Export
 dw_pcie_ep_raise_msix_irq_doorbell()
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-nord_ep-v2-3-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=940;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=t0V/J1Gi50dkKHuPcfjC3HnGBRXFsxAOUWmHoFp+cn8=;
 b=CQO94Q5ulbNwsHYra63efVIT4DIJ+LkSnSUVLv6h9AEaTETiNBy6H4tnPBcyVqo070K0h4MJz
 w+BsozOoIsFC6rtEGnBuMgmP8nDib0RcDf8x4CKpt03BX0hMp0MAMSP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25df4e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=sWPuQUKRFby7b3gGRUgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 4VCep37dl_a9LFGhKAJEOTpg6u4wIRWJ
X-Proofpoint-ORIG-GUID: 4VCep37dl_a9LFGhKAJEOTpg6u4wIRWJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX6kXGzSmtD5Ex
 oyDN9ayQg21pTlemRGg2+/lLLTAqbwxjcImLRXostOtiJZIwDsxB3ivaKf1l5GOHCgTY6Bc32zB
 G0Vz3IQZF2j+XeXj6MsTu0Z1VS36gPezhegTB9eN836oxUaNaQu4i1HcU4SiyH9L+au3ZEtYeYm
 9lTMnPF2MryL6HZTU5diEN6Va8c/mJbIVC13uGJUfaBQVVoESnkfQwVPc25aU2JoZ15iYpiIYJq
 tqLEhzSxQajxUzp5NTzDe5rHjRsQheXFKVHmRSIBpghlgmBesg0omn9F5gwN3ntN/xTd/m3o9IF
 7DWo12vcsmhntW1OcEQqXAQ3/79R4DZsMq/26Y50Q5JmiuIw+1t31cVDPz1fE2QXJn757Y3fjNs
 7OeGpT6oBhj+lOFSg1GbFe4E6FUV3mn3GM6pQdBlit6Cfxp334dvORFngb4+hD+Mw/qRJZfkShN
 tnQXwB61Js+Bba/18/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX6SGr4kSJmXW/
 eiew7KP3gM6+MrIpEWNIo8/zJIH5LeBs1i3JFGX5fHE7k6BK1ziAb4IzFLuwKBAEQPHQ7llc2Br
 PTit4Rggka16q+4V7uyVpseIFZ1zRvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_ep_raise_msix_irq_doorbell() lets glue drivers raise MSI-X
interrupts via the doorbell. Export it so controller drivers built as
modules (such as pcie-qcom-ep) can call it, matching the other exported
dw_pcie_ep_raise_*_irq() helpers.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index cf7082b6a32e..7b5789a02ec7 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -1095,6 +1095,7 @@ int dw_pcie_ep_raise_msix_irq_doorbell(struct dw_pcie_ep *ep, u8 func_no,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(dw_pcie_ep_raise_msix_irq_doorbell);
 
 /**
  * dw_pcie_ep_raise_msix_irq - Raise MSI-X to the host

-- 
2.34.1

