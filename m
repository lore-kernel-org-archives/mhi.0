Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644138;
	b=FD8Zt/piFq1MHobWW6JRTPgviTAgmsp0LDodaxHS1K8CyFl/x33cQYokctdCI2/JSnV5
	 HC4qWrNZUXIc9vSt8VdpfVdRXmaYBptPLE2obSDbBuM4CUfvvg9SSAkAXT1wFUNI3wIdc
	 9cSXesBLnU6D4OECnphl3GN8ZYGLLg6kuI4l7tXifMbfvH3Y9XHs8+w9u8LgL5KgHn7Uz
	 m0kz9frV0XPP0i+5gA3/ksERfMZMjP08+qN1ecUISttzH4JUN7Z3XaRmh9SNm5qMnh8Ym
	 wG0D1NRMJzsp7+9U2Y2/iSf1mpKlldAaH98jG8uUcN36ZMDubwSsfgdp7BmSa/Zs5aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
	b=tTw9ANSgZ0eF6aL8HTrvbugXWLa4Y7DWhfQokXXLE6qFaKU4aHBZ6Dmt9UxuLmKq1/NW
	 RnszKRw+uGvxAPtSOCeAsTJ1PJNkcqkgpjGOY/P30sRjJWeQ20Mrfhj7HNKXRRHzp8QTG
	 iox5w5t0QuhCeU8mhJE+QdMhtJAe3qCLN0LrJ1VgxiplmM34uq6p122/oTL5FiacV0wnW
	 CaqZ4TRy8tsW3lkg7UZWETrWJ+1dP5EwfhnCqnqhazzMv9vVrq9SbNfVcb3MdaA73Fpw2
	 ukmcDXR5MwbL4AUVeb6W5qrSfqbsktlf/57lcD/mBBTNbWHq86OuX0HvtQCuMUAMQPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDZUSgif;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21FE606A332
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C21FE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FyuMMIBU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IDZUSgif
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR9663118990
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=; b=FyuMMIBUv08AsHoK
	rc0PjiMwQiINb2lzdly6g4dx/o0Y9siOm96qElBVoR1U3mM0W1aVhR2x1l+8XJYv
	/8lInkOReXt2doQMePqRY7Ee418Dmu/N9Zh3RPfL/uTIPwc8uZ8cLAK10x7EX7y6
	w015fGb7InnwGlYhEnIH6dM0zg7w8iNIOqyDtqed+JlTCRDA+P0ihCG/PqANg/sy
	j/A3GPy0rsNPC4EFkiucALGvLEvqinbpRaReLQ1rwJMUYxsYBjvPiUXVy+4v9maH
	4GJeyGzQJlKgKoq9mpB3YBFMqkpN4z+UoItoPpAGL5KwHwwfGT+x8GivA4CLRo4j
	UNKUQQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmjm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:36 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1539754a12.0
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644136; x=1798248936; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=IDZUSgifY4Tsawy21QEVHb5Zve5JkTBbjhu6xF2FgNFpm8HnM2dcranJP+tBtWVtn+
         j1OudQz2wuYKLybgl4izA2aWSiGEJv5GQvM8mgI8E0UENlJUBb44werHhzkZ3qphtAtF
         xYtQ1pn0B5we1bJu/dJTApEG+RYPvH4wxcLaOFYf8/IkiltOK6iJzudh4qixklvVNRND
         XLE6BwOSIwE8vN49idt/Ys6LZjyOr6bOb8k/IlEL7jXb333wOnZ3q+bDIJFr9y4Mbz8R
         QBtw9SUMk9cmLBEHCiIxHPpn0XMirrw8iA1Wi1vRM9gfrTNrn2uT3nDCHH4t4t5U3Uw3
         Xu8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644136; x=1798248936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O8EsesalrV9cXuLK9u7g90yCjkVxo627eRCsyrBfsSc=;
        b=FkITnMJt2PUj6oiR7ylN/IPiDpauyLGTPrfq3Z4EMreEKXeSjs7FieKpRYKiLhtqHk
         2Pg5ah0Z7C6+aNvzkBYxV88RMT7gU6iqySOl7eZLGNBU2jSToLJCAjXV7zarWUzHz2Bo
         njQB2jRAlkhGfVCvUdThy72GM513d3dHzJ6buSgwsQqJIEaHKkBJhX4HEZR+wBNi+do+
         BrJM88dvKXdlys3ALZbVdB22KFNKzshvLmZACySXxMLT+xnI6W9vOWEM7F+dt0adFrkP
         ZfS0dUU6/gfMZLpc8XN+2EBcGvzGwXk5wI5BEyUEBgOaY4wQkWs3zGHKEY8lGQDEvUps
         KCDg==
X-Gm-Message-State: AB4q+uEEkqQ47X4569/0kK4wWHOKcM6w87ZOly5oRzfpz7jlU6aQL9Fq
	XtbgrtYDRRpMPwn3gtVNZJzCeWv1ciiGC6lzp+527YJhNoLLurqwnGefvtFta+TNem4KlJNUW9c
	pEscsA6xXvYzI86kZQmygd0W7kvta+X8q0GTgdkTcXgtkbFm5AGF1ZFQ=
X-Gm-Gg: AZFdTZeUif+YMC2lOi/m2CKUYhvxMHC3dXw4+yVDeIyRVXdiGuo5RCMzkSJWGx9nHn9
	p49FurT80+mwrLAIxuVcfikhQG1LhnM5Q9f/fj9WQVKOu4BMrSuPSLguXEdTpj06lcl2YJjDxT7
	Xyy1XVa3JuY1GQN02vWw4BKmQtHaJp9CEbL2bAOjCz5sydQXCvB+QFxm8hvVD3N5BAdBT5ZANjI
	Dv9OPI9aUG8ipLFwzGDmHQbbSIopdR7m5Z89qMetXdyUzlE+W9tqk3z+kqZZsK2d/C9/oVGQJo7
	hLJZUaX+x/GDGLd/qxzCbezHEEN2o1hhb54D9Gk9YQhb2XV/BeI6Ksc9+Agodueo/Q70wMjbZ84
	m1oQKIYyZcYbI34ypErpFrOTx798WdHkSXcoTSatZ3tL/PNdzYKztoGjiYHoE5K8qPqjAMmUXvI
	ALR0vM+h/4MP8KrDxtjcs=
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212619637.22.1797644136331;
        Fri, 18 Dec 2026 17:35:36 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:3f6:11f0:9508 with SMTP id adf61e73a8af0-42ccfd8ad66mr212593637.22.1797644135843;
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:35 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:43 +0530
Subject: [PATCH v2 07/13] phy: qcom: qmp-pcie: Add PCIe endpoint mode
 support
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
Message-Id: <20261219-nord_ep-v2-7-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3292;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=52DEYufilcetmGPQg9Wd6e+ZAnJ+pWP+5tEDcbdtlHI=;
 b=c2p1MvRXcBLoC1T8rndBWQmr3qnxUH+aRfBnacrVlbt2YqcGWlRa4/TnEvILJoG3OOl0uc7Ud
 JLMAsC2hTWgByG0At/VazSM7B5z1rcxcBzS8ewKvwif4VyXAwRj8RsM
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: bSy1Wp6SOVCkkxh9WlvznMuVMfJarbFz
X-Proofpoint-GUID: bSy1Wp6SOVCkkxh9WlvznMuVMfJarbFz
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df69 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=6UplpfP5sh12OrJsvicA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX+LZ5D9UrBnHb
 2kwPoD5+uRwx1StWk2YMM2nTALZWFpNYiosGqhV6TaCOHw9QTOUrZek5tH1XKYW3/HRMXwm0emb
 UrN1GjuwG5ttwkQ+W7CxAnIWvCwjPdl7khKrnhpWCzjB29pcH3t+tfKQxCgCqqgj+k4Mf8dLPel
 9cVvanQwa2xYarRiTlyE1Cj2P6YlmcOZBmCoXQbx/T19HsA3rZQ4yQZsiw4j4fNt9Hm750oPrSR
 JhPTB1h5ByTSxJhSpQvgsT8dK1ekJ0lboWZBjPcnS7CDPgOb6UKoXPuSNz7J7PpZcIGah4G4EAH
 AOj2bFvFgn1JGj3I8c1ERY6HHNg/shtiNQCL2W3bU53veMVVXtoXZVCaBgagQ7uM1Y0LR0nshsT
 JPcG0ejfRPYHSk3svzO5u6lh29oEAc52G2MIqYQUGiYL6Y+AXozS7sTmY+atLValcySYZXg6RQv
 N2er+939m6h6akMSn+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXxZDe68X2cUm+
 lBQFOqykEeLpymfbS96lHJpppamtODwwe8A7N4jHln2l/kw0SkcyOnoGS4q7fKywMdknvXy3lTO
 n5IAzWE/5OjLaeroOd9GsP1nPVJbu88=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

The register initialization sequence differs slightly between root complex
and endpoint mode. Add a .set_mode() op that records the endpoint-mode
init tables to apply, and an optional per-config tbls_ep delta that is
applied as a second qmp_configure() pass over the pll_common/txrxz/pcs
blocks when the PHY was put into endpoint mode before power-on.

Configs that do not provide tbls_ep are unaffected and continue to program
only the root-complex tables.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 26 +++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..72a4f1e5f10e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -13,6 +13,7 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/pcie.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
@@ -89,6 +90,7 @@ struct qmp_phy_cfg_tbls {
 struct qmp_phy_cfg {
 	const struct qmp_pcie_offsets *offsets;
 	const struct qmp_phy_cfg_tbls tbls;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 	const struct qmp_phy_init_tbl * const *pll_tbls;
 	const int *pll_nums;
 	bool port_split;
@@ -121,6 +123,7 @@ struct qmp_pcie {
 	struct reset_control_bulk_data *nocsr_resets;
 	struct regulator_bulk_data *vregs;
 	struct device **pd_devs;
+	const struct qmp_phy_cfg_tbls *tbls_ep;
 };
 
 struct qmp_pcie_multiphy {
@@ -930,6 +933,7 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct qmp_pcie_offsets *offs = cfg->offsets;
 	const struct qmp_phy_cfg_tbls *tbls = &cfg->tbls;
+	const struct qmp_phy_cfg_tbls *ep_tbls = qmp->tbls_ep;
 	int i;
 
 	for (i = 0; i < cfg->num_regs; i++) {
@@ -957,6 +961,15 @@ static void qmp_pcie_init_port_registers(struct qmp_pcie *qmp)
 		qmp_configure(qmp->dev, port + offs->pcs_lanez,
 			      tbls->pcs_lanez, tbls->pcs_lanez_num);
 
+		if (ep_tbls) {
+			qmp_configure(qmp->dev, port + offs->pll,
+				      ep_tbls->pll_common, ep_tbls->pll_common_num);
+			qmp_configure(qmp->dev, port + offs->txrxz,
+				      ep_tbls->txrxz, ep_tbls->txrxz_num);
+			qmp_configure(qmp->dev, port + offs->pcs,
+				      ep_tbls->pcs, ep_tbls->pcs_num);
+		}
+
 		if (cfg->port_split)
 			qmp_configure(qmp->dev, port + offs->txrxz,
 				      tbls->port_split_post_cfg, tbls->port_split_post_cfg_num);
@@ -1179,9 +1192,22 @@ static int qmp_pcie_disable(struct phy *phy)
 	return qmp_pcie_exit(phy);
 }
 
+static int qmp_pcie_set_mode(struct phy *phy, enum phy_mode mode, int submode)
+{
+	struct qmp_pcie *qmp = phy_get_drvdata(phy);
+
+	if (mode != PHY_MODE_PCIE)
+		return -EINVAL;
+
+	qmp->tbls_ep = submode == PHY_MODE_PCIE_EP ? qmp->cfg->tbls_ep : NULL;
+
+	return 0;
+}
+
 static const struct phy_ops qmp_pcie_phy_ops = {
 	.power_on	= qmp_pcie_enable,
 	.power_off	= qmp_pcie_disable,
+	.set_mode	= qmp_pcie_set_mode,
 	.owner		= THIS_MODULE,
 };
 

-- 
2.34.1

