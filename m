Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644093;
	b=pXSKTDNkhbDiYIvkXpTZA4oDW8rqHLSeTT+xz9SkS1l47Y6h31XtNaHzK9EwQUK5L8W1
	 /TM0hzJYeSaLq5P8pP9niZOUvQV5yBy9Il1v7SLau59Nkv4uMw4F3wJ2bbbx09JcusIQ3
	 8RhVmQlfRVsBFyCbTNbjh938MroEjHPkErhhWH9PieoUYCymTNgI0//bNTBXn3GfCQMJm
	 y++V8OxSo1oG8otV+0DRItNFbamYFeDjNc1Zf6Ucty02wCcOcpFTy/P9WKKfdNpfOmGGm
	 eUZZz8Ng9nNufV4oGOofmsbReskfKpQsEBiCdeN9rq7LJnMcA1XMC7DtdkyjLV5IVvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pXEt9y9TD9ZqVRkDQ+lXyTldBD54ZBREgeQgajo5HkY=;
	b=O7qpYT80ZQDalxOVm3WVcQa9Bawhc3iT080corlJSaBZASKCeMPIVnH0OjGUDwlZrN3K
	 VD6oofIJLylxhV8UJEc4ndns0VgSEdi5gjE254v7rXTJdrAVCPr1kJT0zOEH7XwBKJGsb
	 ibISzXDLj0s2OyTko7eMLMSKFfdCcpE5gCoCxlTNrbiUMcNyXZ91OGIAgKc5nKfbAEXqi
	 YMATC/FJwqgafScE3h5VcSLGe5ztnGYWGijXr5EPkvXQ9bCRRjqLjXPhQ9uHhM7omJRQM
	 oYOCdzKHlPP/la1HLdl+gQBRgMlISSOrOQtbQea/AogHFAa+k1+EI87NQqve++YtRPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6+8Htbc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=io1QYpk2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7771606A331
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7771606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6+8Htbc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=io1QYpk2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRPxW638219
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pXEt9y9TD9ZqVRkDQ+lXyT
	ldBD54ZBREgeQgajo5HkY=; b=B6+8Htbcn0kEv9KGeJ3jP7zW3zhQ/VOHVvrJgl
	3BDVPJY8n92wFdsEgLoTJLVNiWth9dlFCUXpJtkHY+dQYotGQDODKETdXG7DE+Rx
	fi/Bzz9O7H+ZFlOunrNf/i9ZOkrudP/tjooUuXgYWgPSST7bJmkhNHywmxa5w7S7
	WZQaOufJPBvQvVzuTIjF9S2EelGi/gMiccYJYIJImHi+jOwxYZ78hWl7ojC9xpDn
	5sBE4VrQfpkPl3B0yiTn9Qok2v1qshbiTz3F15KvFF7foRoClZjWOK2UbxIyPe01
	QMy7Bl0oSpR8zuo2NNbRaIvgF9NuQ2FDWiYblKDT+Kvoncew==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk70r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 01:34:51 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1799121a12.2
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 17:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644090; x=1798248890; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pXEt9y9TD9ZqVRkDQ+lXyTldBD54ZBREgeQgajo5HkY=;
        b=io1QYpk2X4YhxDeIlx93DdA5iZUADrPP5a9EnhsrIyBKvS+26zHZ8fDAeVG4Y1/52B
         FNy/GuDFSBSRAjwslCf+jOmU7bSjM+0PbMzX5+tyMae7NsDVJBn0ofiuD8XuGOvadyWp
         hAzfKGZXmQqVt02Nu2qW0SIcPDji/XRwMMRwEUT4BqC55dXiY0Hi7EtUkDQ+HSFF01Jl
         A04KsPreaiAuZ6zs7QGlDduup1tmENfD4iMnaBvDEzv7iXfH3grNyxuAzNOdgBWb5YU2
         S/eL8BaQrkja8jDejD6WbQQzFGq1s3Ll3bIEnmpEkTQN/i772fiYqg45dqMFyLNeX1FH
         LzjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644090; x=1798248890;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pXEt9y9TD9ZqVRkDQ+lXyTldBD54ZBREgeQgajo5HkY=;
        b=OaUO19qrMQjdM+XZCZiVy4r1EEgXHqDUwo9smWitQlUUiIgN6YBgEFmlL6+aDXMUdH
         WiYHPAUZn3j8M9A3Mb9k8gmyxHg3gKZDdKR6uWZgGNMkE/9wD2xYFSynODBoS0WW74BA
         +ngniF/VbDatMHZezdgH35IAm5YOqomu9fO5hB77/Dq5pjazD78RJ2oJnhdc9Mwpm1YD
         mDa2aWhiVvAioMrUEmQUAFcxnqLPC+GELvCUpFjKwoNbbbALqAezRVH8RraHKC1Lc11p
         loBSLw4zfkaXwqcJKHlLrbPpnhPVC8XFH4MsySvlzGgL52sqN2r7wjwCIqFTdvz/8MNn
         hWzw==
X-Gm-Message-State: AB4q+uHeQM4LQw1w6CPRUqQDQWKNknb/sizpIjb+qJRqHnNaBGOINR7g
	G809IENbv5osVSmIY/VBMuHFxpCAN42adFXuVbEpbwZFt+mvA5LypYkh2dNelpWK8SlcR+GeaVl
	UQLBcOBB2WXYpZxpIDtIEU654LrY2kS5pJT08VF+3cVPj6elS87y9O3o=
X-Gm-Gg: AZFdTZci22913Ge1ryDUmNFNSN81yFKzYdO46LBhIuIuSlcQU1WgaVDUPRezqDJen/S
	eGd4cqVTw28NGku9UulAjqZCMIk/o3lZfKZX3rtuqWGgZi1POQWRKARZzug4QvObR4ifZOSrI4w
	B793uu47u1RQ4B7NFvp0K58kH9K2eRRMLZVHoDBChUR6yCNfnK9OFz/cvz3wJIU40pP/aRZaHua
	wt85WhGjx+HmgMKBS0koWBhfmJ7+lfswIQRR/rmzNrvvAJbKOCwF4w6ro+z8pXit6j9PAGQrvoR
	rL627JDlYEts4l0J4db2tZ/Xa+a70I5doZfHTFIp/EYzhTS7bdxhY6c+VJ6v8Arq7+JYPDzq6Je
	9gV3eoMkYvlJNoXqznXOOVpsEsZgoEKFdYDYM2aUrnfnx3xGc9AMLHPJNIU0FvUDsbozk5rSIyg
	dU034RqJQYxJrGlREV/Nk=
X-Received: by 2002:a05:6a20:258f:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-42cb6ba8a10mr335007637.37.1797644089721;
        Fri, 18 Dec 2026 17:34:49 -0800 (PST)
X-Received: by 2002:a05:6a20:258f:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-42cb6ba8a10mr334973637.37.1797644089123;
        Fri, 18 Dec 2026 17:34:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:48 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH v2 00/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
Date: Sat, 19 Dec 2026 07:04:36 +0530
Message-Id: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACzfJWsC/z2NXQqDMBAGryL73EiSgj996j2KlJhsako1NquhR
 bx7o0JfFgbmm12AMDgkuGQLBIyOnB8SyFMGulPDA5kziUFyWQguSzb4YO44MltgZcq21oKXkOw
 xoHWfvXRrDqa5faKetvlmdI4mH777qyg276gKKf/VKBhnhamqc22tqpW6eqL8PauX9n2fpwPNu
 q4/U5V/ObcAAAA=
X-Change-ID: 20261027-nord_ep-f6e8d7b9c107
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
        Anvita T <anvita.t@oss.qualcomm.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=6146;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=yAoleiYf0tU0yRONf7EzVHys31kHdit8Y0+okls1XIA=;
 b=wQdXd7Aj94RpqGxZEHvprSrvFujSXo40vMIuj4Ya85fE2/6rcegmUa5LTethLMrfnav0qhudl
 XwAWZn7NnwmDXquK4J8pBMs79iAEGqoZVB3F1XOPEVJgxej8f+jONpz
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: ulZIUNeJ4Hw7NTXtWAsiXlW2GsHE0aw2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX+uKv0e/0ex0O
 zD4OvGG9pNVDpfh4WhSGy4ZkGv/6sv59omq2P7y2MEIRFZce7PRsUe+8NPutSPpkKg60qn4i1ts
 6rBJtVcPdQs79hIOBlU4Qg8upmYdsxfHPBZvVBB65B8c7//PR4RvN+Y+i0KBVn77fJ/Z+z+dMox
 ZUPVyPe7ulDn4g8TSzGo8WalTwevY2uMam9Y8xAyBj7ReV0cYbI/dIxesw8+KUPHS2fziQshv2W
 vDL5kF6ffW18hXr5H4AT0qCqcIx7iycDJMSqAcxlMWPsgcI74JlntIppkRWVzyTqkUK3KJgCP0Y
 5P3UFf/W/ALGfEvrrBpb7ZUhip4g8tnlv5Qe5FWoVpe95FfmB6rdkv6S93AzK+FxdSLqK7gBIfo
 0nIR/m2/4sPNLbzwjLGkP/ihAu3TU/dLnmArJ8z6dVedYwQKNl4N/xSqKMCQCEMfcKFvX+uI/mw
 HakDR6PWic7LFnYM6nw==
X-Proofpoint-ORIG-GUID: ulZIUNeJ4Hw7NTXtWAsiXlW2GsHE0aw2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXy1pZifZJsbZ+
 8oYD2JVpT4Zw+f4lFDjx0wB/9yw6niWu2rWf6geHnqavhTRQ4jkHvZNRHzQ9WmjPAE2t8XbXaJS
 e2OpWkm7A0jzaPv35QPyejw+TsTuU24=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25df3b cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=5Y6AVXKrw_CjE4vrcpwA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005

The Qualcomm Nord platform has four PCIe controllers (A/B/C/D) that can
operate either as root complex or as endpoint. The root-complex support
("Add PCIe support for Qualcomm Nord platform") is in flight; this series
enables endpoint mode on top of it and applies on the base-commit noted
below.

Bringing up endpoint mode touches several subsystems, so the series is
arranged as a set of generic, independently-useful changes followed by
the Nord-specific enablement:

Generic (useful to any platform, can be reviewed/applied on their own):
- PCI: epf-mhi: Pass the actual number of MSI vectors to pci_epc_set_msi()
     Fix a pre-existing double-encoding of the MSI count; a prerequisite
     for the MSI-X patch below to request the correct vector count.
- PCI: endpoint: Add MSI-X table auxiliary resource type
     New PCI_EPC_AUX_MSIX_TABLE aux-resource type; the DesignWare endpoint
     core reports the MSI-X table region when a glue driver provides it.
- PCI: dwc: Export dw_pcie_ep_raise_msix_irq_doorbell()
     Export the helper so a controller driver built as a module
     (pcie-qcom-ep) can raise MSI-X interrupts via the doorbell.
- PCI: qcom-ep: Add MSI-X support
     Select an MSI-X-capable pci_epc_features from the SoC config, route
     PCI_IRQ_MSIX in ->raise_irq(), and expose the MSI-X table region via
     the aux-resource API. No change for existing SoCs.
- PCI: dwc: Preserve glue-provided eDMA HDMA channel separation
     dw_pcie_edma_init_data() hardcoded the HDMA channel register
     separation (ch_space_sz) to 256 bytes, overwriting anything a glue
     driver programmed. Only apply the default when it is unset, so a
     glue driver can describe hardware that spaces the per-channel
     register blocks further apart. Builds on the recently merged
     Channel Separation support.
- PCI: epf-mhi: Add MSI-X support
     Let the MHI endpoint function raise MSI-X when the controller
     supports it, placing the MSI-X table in a dedicated BAR whose region
     is obtained from the EPC via pci_epc_get_aux_resources(). Falls back
     to MSI otherwise.
- phy: qcom: qmp-pcie: Add PCIe endpoint mode support
     Add a .set_mode() hook and an optional per-config EP-mode table
     delta, applied as a second pass over the PLL/TXRXZ/PCS blocks when
     the PHY is put into endpoint mode before power-on.

Nord-specific enablement:
  - dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
  - PCI: qcom-ep: Add Nord PCIe Endpoint controller support
    (HDMA, NO_SNOOP override, MHI RAM parity-check disable, MSI-X, and
     the 4K HDMA channel separation via edma.ch_space_sz)
  - PCI: epf-mhi: Add Nord endpoint support
  - bus: mhi: host: pci_generic: Add support for Qualcomm Nord
    (lets a Linux host enumerate and drive the Nord endpoint over MHI)
  - phy: qcom: qmp-pcie: Add Nord endpoint mode init sequences
  - arm64: dts: qcom: nord: Add PCIe endpoint nodes (disabled by default)

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
Changes in v2:
- epf-mhi MSI-count fix: correct the Fixes: tag to the MHI EPF driver
  commit 1bf5f25324f7 and reword accordingly (Niklas Cassel, Sashiko).
- Expose the MSI-X table region via the new EPC auxiliary-resource API
  (new patch "PCI: endpoint: Add MSI-X table auxiliary resource type") and
  consume it in epf-mhi, instead of reaching into the controller's
  platform device (Frank Li).
- Split the dw_pcie_ep_raise_msix_irq_doorbell() EXPORT_SYMBOL_GPL into its
  own patch ("PCI: dwc: Export dw_pcie_ep_raise_msix_irq_doorbell()") ahead
  of the qcom-ep MSI-X patch that uses it.
- qcom-ep: carry a pci_epc_features pointer in the SoC config rather than a
  bool msix_capable flag (Frank Li).
- phy qmp-pcie: store the resolved EP table pointer instead of a bool is_ep
  flag (Frank Li).
- epf-mhi: make the MSI-X table BAR selectable per function via a new
  msix_bar field instead of hardcoding BAR0; Nord places it in BAR0.
- arm64 dts: nord: correct the PCIe-EP MSI-X region (base 0x40002000,
  size 0x4000) and add it to all four controllers, enlarge the addr_space
  window, add num-lanes for PCIe0, and include gpio.h (Sashiko).
- Change the Nord MHI device ID to 0x0142.
- Link to v1: https://patch.msgid.link/20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com

---
Anvita T (2):
      PCI: qcom-ep: Add MSI-X support
      PCI: epf-mhi: Add MSI-X support

Krishna Chaitanya Chundru (11):
      PCI: epf-mhi: Pass the actual number of MSI vectors to pci_epc_set_msi()
      PCI: endpoint: Add MSI-X table auxiliary resource type
      PCI: dwc: Export dw_pcie_ep_raise_msix_irq_doorbell()
      PCI: dwc: Preserve glue-provided eDMA HDMA channel separation
      phy: qcom: qmp-pcie: Add PCIe endpoint mode support
      phy: qcom: qmp-pcie: Add Nord endpoint mode init sequences
      dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
      PCI: qcom-ep: Add Nord PCIe Endpoint controller support
      PCI: epf-mhi: Add Nord endpoint support
      bus: mhi: host: pci_generic: Add support for Qualcomm Nord
      arm64: dts: qcom: nord: Add PCIe endpoint nodes

 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      |  38 ++-
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 377 +++++++++++++++++++++
 drivers/bus/mhi/host/pci_generic.c                 |  13 +
 drivers/pci/controller/dwc/pcie-designware-ep.c    |  77 +++--
 drivers/pci/controller/dwc/pcie-designware.c       |   5 +-
 drivers/pci/controller/dwc/pcie-designware.h       |   4 +
 drivers/pci/controller/dwc/pcie-qcom-ep.c          |  44 +++
 drivers/pci/endpoint/functions/pci-epf-mhi.c       |  91 ++++-
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c  | 123 +++++++
 .../qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h |   7 +
 include/linux/pci-epc.h                            |   3 +
 11 files changed, 742 insertions(+), 40 deletions(-)
---
base-commit: ede28ff70c83622a376bf51674b88ed9d8ac1a4b
change-id: 20261027-nord_ep-f6e8d7b9c107

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

