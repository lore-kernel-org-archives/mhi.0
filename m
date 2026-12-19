Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644132;
	b=Ln2mEHwsYverrefKeFNhDwpjF2QpJALyvzUKSb6ViZMTN4TF7BXbwA0QzPR4JqHcj5m1
	 U20jsuMiL6LOrc8+oc4vmFfBo4nEIprpmZBQgyFxj2AB9LUVMBYmPIsTX8VyTa640sWoJ
	 swUNXsygsYs3TQI02+i6EZMqjio4L7hqARZzI29gHHZNOP5DnS1MeRjpz3eQVctKJ83Vp
	 Wr988w2VDy/LvAzpQxpe+tVK3w+6e+rfR78dTbkPnCQ2B1Isp/leuTkOKThbPpAgsV8PY
	 KV9kFsWMZUhz+99eoTjcgWZ79YrW6t38Z+YSpj0jbn7Ni4UW2CQOsiqFViCumrGNMRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
	b=wr7DVKTh8YkdRiOwjWOzrEgDnDbITBl8jfR9E2kGaGXDN/a64o/+tYlnxCD+/KOySKws
	 a6y4ccPHZl9Nox7AUljAqXyxA/aKcXh5DM9o75s+QxLMjKSd0FNnVj8O3GgAk/QdJlT0V
	 Ak90qNfMoYFHNsPt4wCqdsi6RfSvtsYRMi5hNNzoL0PrQxQo4xG31WenfG80F8CZc+Ou9
	 xxqVTtVzOYNFg/bXWKYNX4lWBBk/PqhjqiYy6hmHNmxafi1SKrrRHxyQRu85wO9R4xYDz
	 nYvv6kEOSOqZRDmM2joztwQDECX/2PJz0Cxu3Bc215l9cZgrFlc8KYW6oB7XPxnJQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJmAdHdq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C02606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C02606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJmAdHdq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQu5N2066867
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=; b=lT1Odt1L+kmkNlbX
	YMo0ipBy2ZBF1v+nmySqPhm4O3p3YskJ2me7TPF/+01p6ZPxXSy43t4Os2JpKen1
	YBEWUXShkimkY9jaPYI3FPwiAPBV0EnusbEkEJuq1BJM4dg8o4BUx4YQ4ZO37DOJ
	hALQkZvH5UdaFFl7d8xztI2IdrJXaJI7ohvNDDNVuS0z5GddHtLdKX/w2edKNpeI
	zXllOqekpkTLgYjD3U0FFjgguGgVdBvzg4phN8Ie/ietNO5C1jdwIu8n5Xx9spS4
	xyc4AemFyN+1c3Q8qeWQM516WhcEePoH05xLTt2wIFLWx02rjkHJUttxlH5bR6GR
	O55QlA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0y1p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso791933a12.0
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644130; x=1798248930; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=fJmAdHdqeOgg/XZWaJZOJm1q+qLCAK5BXwv57jVc+uUA6/4fUl2f39Op8f4V2GsgEK
         yQDqyhihD4/gU09JlqVp7cUmG2p1m6SmN7aCXvCXMm7jEJKjmpjG8k3Wo4X2pf9mklZy
         /NTwEbfuHg4TURvGm5QlAMGa86R+LDQODUcNFBfjPNYxmRc6/EKJQ241MTTF3LamAHlc
         8c99Dval0XeoijS3tkBCRjQ3emwjSl+LNkHzU9SZPaePJjew2CCzVZhivqboEpHnLIhU
         v9RhgUh7ORcLRa5Ogu74+xFtiWkym9etKdc0A198AL7LJpXADznWVWXMPnSqpkziFl6i
         mLvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644130; x=1798248930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=MrWUpY7DBvkxwjpIG28eyKvauqjW/j0+Y1yqX861tGBs+GVMwv8Rdq+FHZELLW1ISa
         MI5XgkqYZUujd4dT7NQizw6GsMYokNcJpisVT+xlIPtS16Cadfe2gght3V4eJ3vjFa9y
         a71hbPjB9qBqwvdEREimXg8z8Mo0Agn8YWy0oPFxpi8ugOsCxOlxOtBZ8onXJ/XpXUuS
         SLmB+IJQuhJfReWrFsn9sa8qbvtELNBpwPfXfG9jm7CASsNwMF9Kck4yymjgyLTG1ZIw
         Mdo6RcGD88Qqp2XG7j8UktqY7ybl0YrI32OM14ZrNnkhHWfCwugFWEl2BiINgE+iw6Nz
         Crzg==
X-Gm-Message-State: AB4q+uG7vbioAHN1lFdG5mQZ4Cr7p1cLxi8iXVEhv80FPhETHjpWNjjm
	LCQ/Oy5aeSD+p6tEVhbOK5Ok8SkuD9MZ9JfEF+LYKuAygS4bkvyL2uBtemjKioFFlwwlcsbavlZ
	P7QhoXxkWWAKb5aqPxevc1E+lNZKY7CdXfG6j+qsL9uEwLvwsOLsy3hs=
X-Gm-Gg: AZFdTZcPc3H7MqQ4gnZ0jxN6nTTz9DqJ2ggo9cBO2bAuRzaLMgQcjvXmIcOS/UHhD7w
	8NdqpRl9TUrT/sz21g1rWrtM9XqJ4JPVeuUXjXCHMeyrMumae094BngZreJvPl3ErCnOSkWOl6e
	l1BnxK1XGcM1W447aZCVTHucvEpFSBdssN7fiyKjYtvKxOuL+cuWx2CzPVz9WSWTey8FfwNi43w
	UP0yuicOJMrEOOA9dx7B4y3k0BOVqZ9QlUTALpA7bVgmWGkydDjg9r33JVxS+v9YtXZRBjPkGbu
	3oyBxucf+m0pHoIh75vpqGuhKcaaY9QbKN7SmY+2/lBsTfCXBnwiiw2BxRkDHrLEYRPgw5QKNPv
	fOJuC6S1rLdXFQMdDdQMLiojJwWAhHambYzk6pGMaBSfKZKuKiwxUjw8ESXnuZJwRS03CEzN5bc
	VS8k45lKxLhX0Qj24ipuc=
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1193026a91.44.1797644129743;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1192997a91.44.1797644129280;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:42 +0530
Subject: [PATCH v2 06/13] PCI: dwc: Preserve glue-provided eDMA HDMA
 channel separation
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
Message-Id: <20261219-nord_ep-v2-6-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1352;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=f5KfoZVwc0jh8Pqm82qpezqij36eguXYghN0d5I/VSw=;
 b=eU0NRfih01e6WjYeTiHw0fVn17dp0iPbWY+1WahQzMLGIlmTL9ta07ISuuu5tF2651dzB92Hu
 /ryz+PRU35OBctrp9mbLC4ynPeJ7K7kmL7W6DsAy9mLsYSdbYnCnz5H
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXw4ceErgmqWr3
 jvob084OrQSJolWzZyWiXO0LsU0pO6ZIO9YGFpmLQIBZ5j8I0Cx89+Z7zQCWTDLU8MmsyKxhbNJ
 WxymEO4rFYYJ8lb5CwbBTPmCUDJlDXw=
X-Proofpoint-GUID: Jy_FTiWZK9V_T3azZJkxM9nniAC80lDY
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25df62 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXx8dSE++6SrKg
 f4jZBHmPSXlyLG8t+14N65MtVrCH0qvofSvl1GXMhCDzOaFMmcm+Za6Y1GXw6/yqtqSn/QYgR57
 noYVSonN9k3iCjQxrlBDulO7xl1rqBsWkIkYe45gvz+PpziIQ3wbNoTngRZiql/3fAmQ8SdlEfP
 aUO1930q9B29mTUAhSrKrgKCKdKRvPwbjVlHCp3A0f9Mjm3J6+IakP7h+cxj/E8HWvgZ0I/SchG
 EY2xYGr2PiOYGiqnh+vPWY5wvq3Zbym8MWppwYSe5ltgc/CH710lz1D6BzODy/8hxaBmDnC6/r7
 iXXzPss1/H1K41TowNnnHviNniGVQaDygOTvu9iWEpNhCS3USc+r+AQnb/DvvTgbmq4iGXTo54G
 FDrq1C1DPhJjuApyC67aLuFrty2OtzZhzxjmiQoohtxqvjGDNV8fMqjCdhOgY3zz9+fusOzMx+J
 ZR2MEdhvx0lNYLu9Q9w==
X-Proofpoint-ORIG-GUID: Jy_FTiWZK9V_T3azZJkxM9nniAC80lDY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

dw_pcie_edma_init_data() unconditionally programs the HDMA channel
register space size (ch_space_sz) to 256 bytes. Some controllers space
their per-channel HDMA register blocks further apart, and a glue driver
knows the correct separation for its hardware.

Only apply the 256-byte default when the glue driver has not already set
ch_space_sz, so a glue-provided value is preserved. No functional change
for existing drivers, which do not set it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index b38cf25a8435..3c203d93d4bd 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1042,7 +1042,10 @@ static void dw_pcie_edma_init_data(struct dw_pcie *pci)
 		pci->edma.ops = &dw_pcie_edma_ops;
 
 	pci->edma.flags |= DW_EDMA_CHIP_LOCAL;
-	pci->edma.ch_space_sz = 256;
+
+	/* Default unless a glue driver programmed a different separation */
+	if (!pci->edma.ch_space_sz)
+		pci->edma.ch_space_sz = 256;
 }
 
 static int dw_pcie_edma_find_mf(struct dw_pcie *pci)

-- 
2.34.1

