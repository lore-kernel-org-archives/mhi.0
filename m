Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644099;
	b=sISnSuvjL53bEvpQuL1AbTvPByN2oVN14sR8LNxjNnnVB7jjLLVLma71bOv8DEicoByf
	 yWAdyZ92GG6ob7jWw/gw4qq0I6wGNSJk9a0cju1IHZMLGb1uzWqE2RpeaxZw5Gz/xXjsW
	 fHQBnVvPsAhHr0SuvdRRez7Pg1ABcloiny2NxP22l9CE0mA3H7FkwCyj+bq31Lbz7TmjJ
	 3UUZMZnQRCW4TmgYP3IAJ9fpnHY2lZkPPtBp6xrlPQHZN4nhMO3XRnjkJlDJDVLitBXjs
	 MybLxlGLUZ8Ds46+fLlVaVCz4bW4eeSA9S4P9K7VeT1f6vCoiIYLUlLqWbsWIWvy41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644099;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
	b=DqLE7C1OCwN/h8OjtCrGCyiv3UwR5ZvuA2MWdQU4XDEmakYFx/ej581dmCuqoTvfqcV0
	 dOagtTgYv+fGM40ws1Q53yJ7870vrz+mhIvN5juuita1iDfxwiJZ+ZvfEoFBwF+FW6qkP
	 EK79zr73EkG2wKa+DlrfHcWVZ7F6Yt4Nu/LemSdxe5iaOfmBSlyVIvfJ01UArKO1ELRmR
	 Bzs8OCa1ywiSbTGhmgHfu/Jk+tXdQgyLHTjdTNwvNwC/pwjpQWXRhubOx0BSRGhj2eI0w
	 wJHlLjkiFPKMj3iFdj673S46Ktp/2TS4cB8VUlXN6XE1iEQnryelpKpna/CWJRaLWyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V/toplMB";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VDHKvowF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A15606A32E
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A15606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/toplMB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VDHKvowF
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0JbG01308958
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=; b=V/toplMBMsjiwxtY
	JaoO+Ll0ndHCS4MFkQsBjcRMOq9jHMO58MXXHonOH2yWqnaKUB3p9n2W1l54NV5s
	7KK/BVQqld27dcRqtvSBW7bRrYbryCSAHQRB7O16mN9tOvyo77D/CKvHWoJurF3V
	e12nlz6JSNrjrkptMeKEmKz3WG+jt7p2qg2u5AdcuKP4mHVAJBIHpmLR4swLXfSt
	Xc2CWGM6epoEGFetBXBMr+macUWmG74y8s602If6T9o0aK+ohlvaj8so2c6CmUnS
	ATJOeq14cxUZxJDp38a++Oqy0zMg9uYxKH326BV1WpBb2u3eNTmue5Z6XZYzu2yp
	iYLfOA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr56p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:34:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1042441a12.0
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644096; x=1798248896; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=VDHKvowF8vziDHSVGoGFSxaFrjb8758zSa71nQp8H6avwsVjZ2LCLwhO5q0CjY4Xxm
         tj1UMrWQfk+KM0Cg3RRDsVBNF6V2YBgcO8+j5CU00MH5x/zJ3vjvKCqbPjaMVji2toXs
         oOGvQ8NBmFuGNIqO2ozyIK3LOXUKyDB8jASCf4ArNhwVQfpCHbyKD9dPitnVzrwnWA/c
         I5L9drYTqP3A87MEakrjEraaMLie8k3rAq+vcOpHygZxO/PWmGiERzu+qEIYyMMt+q3M
         QVquAeCMoRbiA8wWDE3ElMklS1sdT7O78iURAl0w9vb5eFFVITGnCPpaLFOc9V3aGRru
         8jgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644096; x=1798248896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=GJFPacGs9c8gC2xUApgHS2W9OfTUM/e8QHQU6/INy7FI2faKPB9Qc3cx8aUCEozVbC
         zj+kpZ8bcO2o869cBDFNOxTlQ/oT1xfsk7TyfPMZq0AorM26h2wPdHpjMSkJL+24EPdf
         3yww95W6hSASWDadXLOpjzjihP5ogm2WAax0QoPXzQQaI6uEwVLUa+WQrQSQAnCJIuS8
         3Kip8yMjBePC+kyDYQd4/tqV0Kf9IVOQGttYaj/6Nda4AVK/wDRGeMTPzxw4q6igNUIl
         wTbXu/T//lT+EPfypZPnDi9wgY0ZgklQuatV6eTxgHthQhRRzkUAAemN/DplrEf3Vblv
         1s4w==
X-Gm-Message-State: AB4q+uGM4DLmF8QsTqzJzGIE67GQ071Sg7nVv5LVPvI30L25IboKUHAn
	V91jgzK5S+jDkXe/hVB9BLJCisGEtBfAW3JICtW0ISpBsubRkv14J8A+0+/d8uqdkq5VA+2YXKh
	MkEUvjrvNIzyIRN1ADmSIsGOsCokXvstmow9rCNetYNPqJOutsvihhj4=
X-Gm-Gg: AZFdTZdAQyJvxej2sSbaLRRd5m+tXXXaAm7DYEzXU5492L0ZzTLuBiRxyOqu+6XlJ89
	17roZcQWkItEU+Y7Ktjw5isU+qbtAX4Q1t/ZvZmc4e97myin2Rx9CTHpLGZ46znCJol1cb0Yhi7
	uoFwHzSYZaNYF1N1fLYKQqk1BO7Stc9ZsIYBfKkTTneNiXvJSiVZajx48ArAvxa9Y8hithcUp4S
	v+K6Hng/aZROl97lh2JABMVlwXR8Qs8pKzTF0u2B0RQNhyEpgwfWx6FvYd0gp4v/YcfMraCFySc
	mhKD7UD/yxnqxSmRtL1FNLQ61Qll81nXrzsK1CJ0rwI/NV/xw0xJi7K7IGZlHsx9+iiC5as6JhD
	GGZNXEcMUTmof08q5mB/LfQJOL1GOrvkUDrq6XVFsSxZc0+Z1HnxDyQa/G9OzA+9I0kh5eDsAQh
	tZLlzw+BeBIFOtKEmTdiI=
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355576637.6.1797644096177;
        Fri, 18 Dec 2026 17:34:56 -0800 (PST)
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355561637.6.1797644095713;
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:37 +0530
Subject: [PATCH v2 01/13] PCI: epf-mhi: Pass the actual number of MSI
 vectors to pci_epc_set_msi()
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
Message-Id: <20261219-nord_ep-v2-1-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1197;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=oqDwSMQgr6AK+bPqccG67m4h0phy0oFpUoXOdOLOI6s=;
 b=H8ryA54Xl6yScK0eQMj+XpXnlDd5LfEPj6y2feT6SCSiLVz20GM/RkvJXpbbKwpVBpuGh+MuC
 tSDSDZinQzhB5oYm0GvlwdkY8z1wzSyMUldr7oB8qqnBPP6xc2+lWfe
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df41 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: K8CqgXxJQSuGmuFH9sG78AdTQNH9T-Vj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX627bk2uptRVe
 oPYPS5nXkuSaru3vvsnT9mksjYUHPjhdPJ60O/ZepCx/QfBrer8HMfwVptYJcbrN7yY4g1/duQT
 NBpdOIn5/txzIbI3w6iQkeLEwriLX6NMb6yAYRRQ6ZjiKv1gcYCpLAb0hw02uoj3tXNFGfc4Nwt
 lIuV4XGgapkknd33xho7doZ1WvBPHieKoizyQtvjKB82ShH5pYkifOUHb4mUcx/dUZDbgkOXq+3
 FEFPV8yGHeusvcKIY5hDr7eLrC6GbQOzvsL5wGxMu7c6IzFV3gqlUn/c+DoikRE650UqEo5Qp8q
 HwNkTqZVRbopfHQ5a88jPyKrpvIn1A1E8xRopHcjDfutcNWzCtuA8mBbh80oXYGZoiHeOP+jZb5
 VXatmWKShW17VbceWxgEn7GMY1b7izrlwBI3C89nzSuzoXsvs/F403jdfjCOnNTeiUFtacQ+3Gn
 jtZGb5QeZ2Q8fVyY7Gw==
X-Proofpoint-ORIG-GUID: K8CqgXxJQSuGmuFH9sG78AdTQNH9T-Vj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX1cSX4ngXhKSW
 jBjFDDnNMUuaf1dI1ba0fwYN/mGfU0YiIbNZWC3QjnkQemzEkernR6huRyQ2SMgnQ6xb/4y+3ll
 7c33/plv4Yiw3YDIAFjnEhIDwtTXldk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

pci_epc_set_msi() takes the number of MSI interrupts to allocate, which
the controller driver encodes into the Multiple Message Capable field.
The MHI function driver instead passes order_base_2(info->msi_count),
i.e. an already-encoded value, so for msi_count = 32 the controller
advertises only 8 MSI vectors.

Pass info->msi_count directly.

Fixes: 1bf5f25324f7 ("PCI: endpoint: Add PCI Endpoint function driver for MHI bus")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index a633e47edf2f..52cfffcfd5ca 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -730,7 +730,7 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 	}
 
 	ret = pci_epc_set_msi(epc, epf->func_no, epf->vfunc_no,
-			      order_base_2(info->msi_count));
+			      info->msi_count);
 	if (ret) {
 		dev_err(dev, "Failed to set MSI configuration: %d\n", ret);
 		return ret;

-- 
2.34.1

