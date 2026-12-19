Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644151;
	b=j1GRJ6jvrxtkBOXkwt5RG6dnpU9hlllKqgBd0heOeG2yaS7cWFviPBXfV30xtE3USjiM
	 rPDQP/K8Mi6GsAgpo4Vnh5hmcIz4zIbRQjS5wGda3Q7OM/U8Xn6EWjlI5FrDjL67KTqQs
	 eBg64P0RQp8EcE/fULGz4zXdZBPe6d7zLozCRXl2qH3s+DqMcyX+tvDIFjBWsq4HnrCi3
	 WNOPKzyqDsJBu3SWCXiNeJW9sj4gLy7+xRmOxe8bKKh3g5A1ZYy52q58KNTUvhXh9MkXT
	 36ZVKa/vIYc7xHfgsgaKbTEgOw23jacAyGUMTTwf8IbiTT2xum6Cga48z18izExRrjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644151;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
	b=QkIvKRs4RCP9/LPHTpKzdwDf6Fg65d1ahZwu/7biSLAPruGleAt8L5KSAl7ituY3kxXZ
	 q5otKr5+OjpJHQGxEwMBpa7X7aKMU72dGVQ6748PIqV/Cvj960YBhKguFw/Ysm6by7rRv
	 mVT8UiS8TdnY8VwBq9pc3Q8rVv3bQI2+nF9iC/yrE3ye4/rcfGwt2Xhr+JzjZe6EECYzJ
	 hri+Aqa+VbXX7AMYkKC5IppBSge4cIQc4RRLusI3Q+wKaYQVYR7WMpwpmW73tqM21iTqi
	 fJ/lwNvQRzwYPq78IN+ZsG4zAQUxEblu5ozJIq5PXAzXY6T+CQkSKMayLQf8TlsXZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kpzBiLEz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E531606A32D
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E531606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlqPCHgJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kpzBiLEz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR9693118990
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=; b=VlqPCHgJbmoxFzwo
	xNKM72gn5HhuxMjMZgIJd3QIn2ZNT0S9bgZ6gn8DIzj8iIx+/nNi3eDTaBdkRn27
	LdVJDJmeklJq8HVLfAktkJsBOBDuHRgFTSN86MjSBDDTrg3bfe0xhRWiZUWuQmNZ
	QhnDvOJiUwFHuf4rA3EC2xLmQIobKmlOh5DLtFrAwWSwN5nGSZ6uPX8rhXgm8QIQ
	2iAlWMhvVEReoQO2YK3R7KayUISX96KiX17BEH41MjPErvj3c4jmFoFf0ihQK1GP
	3Drw+gVInE4uDqFCoqPzQR6fHq7yIizx+iIoNN9V60SoFFyFbDxHweKOjxIb61Cr
	3hSXhA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:35:50 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1918338a12.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644150; x=1798248950; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=kpzBiLEzM9niK18IY3us+7yvPaQ1fWvhr3B3+zwWDbzNyLx/l+qS2369e8mAijOZJ1
         JxME3YHutIpiaL/VvjzSozJVGOOlzKTdQSvu7t7fsaZKfqzeJFo4bBBAwQDSBFKTX9S2
         jA80PJ6A4EIZi5HNqC9xX8DPbRJHQHuhxzTjtjHyyAcOK150Sk1C4G3h+liGo5pbbmm3
         WQ9CRCrMi00Anp5yCzqvo2yZUUvTWxl4dhachIdqHYUwt++Ry4MaLg3o/cYtYc1nT8iZ
         g+6YBeqXG6X3OEbc+nNEO5mMPJmmtS42rfrQYvIQXA94vAGp0a/ihqvnCZBDvpNjALiv
         8bSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644150; x=1798248950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88uzHf6dWoX3j0807rYS5PX/FxTZriDzZUvEhoYVRQw=;
        b=rzOnmUfgq6mFVT8EKVuN6dlbivTfs2PB915q+5wydAzas0CRYGKG9J42MJ11IvL6gV
         FEUewpbhRUwyRGXjiykoyHvqSitNkMOs4CqKMe/syccpMaBJHCuhlD+kDPBEYPUVSUnX
         181wYvBaoNmxgPmpdsrC+JAQ9bVOP/vkAc7VmF+HVFaY0iavaj78s8hpjd3dH5LjD0lV
         gQue3QU8GExcQqnivprwRM0t3DWtmZYLdXLfzpJP6K0ieyjdaX1JrIlzoj4GXij5FeVD
         xsjMRacfqcfMSGWKs8WIyCXcNhxw7qjxy+zvz2JYzrTLnAW/2P/qvqbKhFOFsQbLiAe/
         kNqA==
X-Gm-Message-State: AB4q+uGpZ8Eyi9P5RfrHd18NbHSyMNV866sMg9KDpZ+kURSZxv/FpD4P
	1BSwxMtGSXWFtCjPji3X9iRg0SdlIk1vqpqNWZ9UIxA9avUELVJo4cjTT1rGV31jS5j39TPgTcn
	Kni+COn8P/VnHpuz0qQPpLOvERiFy2g3Y0JqrOr3qUzy18L+fIElzfPk=
X-Gm-Gg: AZFdTZfbRhHAH46wvihqwF4ROPAIzxoB2As4tzwlEo42Xxodk7vohTIRUsGjd5UAhW5
	y4Sn1odhff+iyFsOF0aRllef9aBlxmF7SZ6eldiM2VDYgUUvvpMC9cEo6hRzqgboztmngCcUQ4v
	2EqtG4uXw+K/culLHpY2n7GfFf3fbelbQKpswcilaOx6t1ck0pv9dfsIDAfFL6FHKWdiYncxVj7
	6j3mrucuQKZld1UZ9hF5FlvODfU0eG0vXbAIWWk7HpfrwvGJg6JTKoq6w2tRsl6KgeRjehFsvCi
	x3obr0UNTYryvyvp6g9qe64oL0MM5pigCXtFn3wPDdxvkQuXhiBVx1FCVu6wprXbGB3VocSy9nB
	ky6WsSj1VOD38TEDvQQo0sA2IS9kxiVBQPCORJqVW61LXL1mOVBsdKDqW84irdbpZZTo9/oatcs
	jKdydEdL69/BbnxVe3D38=
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327245637.17.1797644149939;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
X-Received: by 2002:a05:6372:4591:b0:425:fb91:cc00 with SMTP id adf61e73a8af0-42cb6a9f6eamr327226637.17.1797644149443;
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:49 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:45 +0530
Subject: [PATCH v2 09/13] dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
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
Message-Id: <20261219-nord_ep-v2-9-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2688;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=4/FRjVdFxPPmWyB6hDlAiOERHV0+EVw5S6f+7IvxUPo=;
 b=pkbm9g79rd/9KBS5J4IyH+d+yOcU30VWhmplq+aDIezDU+aojVmVshFE80JyX9jOgtmyiPe5U
 ui9vD5NV9dXCz+r1uARgLX6mXupgLubeRsRPKbl/x3YDtm8EQX12iZB
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: x11e3MmeEXTOIP67tI511XV1Elyi31Hu
X-Proofpoint-GUID: x11e3MmeEXTOIP67tI511XV1Elyi31Hu
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df76 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=BnhYePjR7n-mAfQZQesA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX0VF30H7mvlNN
 Oedo9Dl9Bbx4WF2CTT1F1TDJwEqNRtQbfTrU85bUa15sQN2LzD8AK7uS+tT+yn0B7u00dIZqZkh
 SsFp3rCK8AhBnsLSty3hTVV/P+EsYw+XF5XECURyovpt4ynnUKZyY851y2aX4E8x0TDW3pn77RT
 gkAiAaFKImsoCMcRSHr+ldQrhv1n9KrgXYsO4XhKaYOY/5j5anH9K6LES18nPe0RcSQScrRCI+J
 kU4rTscRt4StLiHlyyTMSA8dcT/UUfXMADaQXCipawQMiLhmwb4/CCkf7nwscLsbgUqhOIyte38
 1XtdF7CT9lbyc4bBzQCpQKIaQncIkEzhYxZiaNbPw/lZwvarC9PKZy6mC8qQZbaET2KSGrWeaFD
 N53IlEfThzRdr5W1u3vJ9B+qtYjVIumfMyt5k/zd+wJBwjmBQYlNq6eo5DECj2XFym0xJyhxLrD
 HOagHrt344GjDChp9EA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3U5eKoln1vFj
 Y6+L/vxn1inzwyOODjhJsfO+RckWal1IcSQSuhF03CFt9P82lLga1+7i6sY4ClTOkQP7ci0b3Vy
 3x8xC33/P2N8rviMkZrsQXEwSy0Bd98=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Add the qcom,nord-pcie-ep compatible for the PCIe Endpoint controller on
the Qualcomm Nord platform.

Like the other DMA-capable controllers, it has three interrupts, requires
an IOMMU and uses the same five clocks as sa8775p. Nord additionally
exposes a dedicated MSI-X BAR as an eighth "msix" register region, so
permit it to carry seven or eight reg entries while leaving the other
controllers at seven.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      | 38 +++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
index bed9a40b186b..9a6a7f6f7f62 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-ep.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,nord-pcie-ep
           - qcom,sa8775p-pcie-ep
           - qcom,sar2130p-pcie-ep
           - qcom,sdx55-pcie-ep
@@ -31,6 +32,7 @@ properties:
       - description: Memory region used to map remote RC address space
       - description: BAR memory region
       - description: DMA register space
+      - description: MSI-X BAR memory region
 
   reg-names:
     minItems: 6
@@ -42,6 +44,7 @@ properties:
       - const: addr_space
       - const: mmio
       - const: dma
+      - const: msix
 
   clocks:
     minItems: 5
@@ -185,7 +188,39 @@ allOf:
           minItems: 2
           maxItems: 2
         iommus: false
-    else:
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,nord-pcie-ep
+    then:
+      properties:
+        reg:
+          minItems: 7
+          maxItems: 8
+        reg-names:
+          minItems: 7
+          maxItems: 8
+        interrupts:
+          minItems: 3
+          maxItems: 3
+        interrupt-names:
+          minItems: 3
+          maxItems: 3
+      required:
+        - iommus
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,nord-pcie-ep
+                - qcom,sdx55-pcie-ep
+    then:
       properties:
         reg:
           minItems: 7
@@ -263,6 +298,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,nord-pcie-ep
               - qcom,sa8775p-pcie-ep
     then:
       properties:

-- 
2.34.1

