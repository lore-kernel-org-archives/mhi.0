Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797646596;
	b=RkCxNh4Oua0hkjSeTt/HPYhJM52JFVxuXkxupmHtf7/MdA/Qc942mLgFEMqA7MPE2qq+
	 tRoSBkSIjnBHOKV1VtqG/PwhMG1E/rt4PiG88+vCt1sKLdA7jbwvti1/TowalqLLtnXT/
	 bUBzzPakGN92YWLwbW6A9I6dfl8GwCVi0hEvhjOFeduLFLnGuglq1B53aBufum2/UxDcs
	 CprFQLEH5JlwVpcwb1zESz/9x38xO3/MMfpO0At6MQ12g55wFZaxqK3OxKNuXLjpJsOB6
	 mE/Q7Iv172k2GetZwTkJ6FzEXXDXBn/IrmnSUsyiDoOzyqOJtPzkzDIlWVqx98pOZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797646596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=;
	b=srvZ9PQLRWtLO0sN5zHzJ8l/RT9CeV/IFgz1TO3o+ey65+PmJKf6C5mMb9yXoPtlB4gQ
	 tlB/QJNTw8sWq6z7VG53tS5vPGDEqRQHp5xqWfyddC4jdPDcu48j+kpFhYEYzHQe85dVk
	 MylK/7qez1NRVKY4ZWQ0KWdXdEvyFVgYDJaVVbzVv71cGjw9fCJlHD75nD+CQz/xFwdvg
	 NwP9fDlYmkwxUBoo7cI5raRSKjj36k/OnVEc+tha/52DuGyPT10qHE7Yw6wzd5MHkMqWg
	 JMdNLtRukZdXhBpCdoJSa4YxEKAkzu3nDI1DRVcS6fNOrC8SuKT8QVlDfvG4uOkJ42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTf1fDIJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ilK/wBUF";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F80606A333
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F80606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iTf1fDIJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ilK/wBUF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRO87014024
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=; b=iTf1fDIJOaCf0Ly/
	1B16jXyNMUynTyFHKDMGqa8ZD3J1c2lczVFLfFNjJAXzOxkigIn3pWD/8v/gUJI9
	cJCkFY4HndhNb/sWsy76kyIBxQBr5H2ClWkIuImQ6wb/nEorbN7h35+BBKsk3sPk
	a8h2cbR0HEnVvhPnGx21nQzsRiR4X8407ySy74ag7V7DR6A085szYrk7+wrvz9PV
	mRV3a23bK4G6itxbMcbVUImXVq2HZWoJ0BOqqFGdDSdN4OWpUDL4EJWMvD2+4pzp
	iOZkd/AZGMJWY3FTuE98FvAxfUKDSaBHfjbQN7xHqyiTSY2bqLrEcW4ryi8NLaaq
	3JtdAQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1p8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 19 Dec 2026 02:16:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f040c6e0ceso25301885ad.1
        for <mhi@lists.linux.dev>; Fri, 18 Dec 2026 18:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797646594; x=1798251394; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=;
        b=ilK/wBUFsKyVM4GojDezJTMWDWpZCF7v/R7d8G2CggPZh+DfgbXNEBs8sXbhmOkQgH
         3e7n/YuWkamn0n9IScaTkEVLftNE96b59srKueR6GK4oYq6EfvPdAMjl3dBthKEtTB2/
         VvrhfmTi47mPYPkoIRYo7N5BydWYaCOHMaC5PtYyKj9Ha214TbNtNiEYcj3rhiQBfQfn
         su+hbfbEFE6LYZ2MRHjzsbAwfGu3fHsH4aKXdzstP7BbuoHIazwM1H5ZCf33asC9ZOv4
         IX/ptFr+63bgo8A12Rgk9Uv3CNpSzItCaMUpVgPFONkW1QoJq8QFReIr0WL3z8fuN/Z8
         UhGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797646594; x=1798251394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hJc4jIEqbN1Orkdo3vpZjeyJwUDU+LJXuz4zm/q5avQ=;
        b=QpCbQtlddS9L2tdLdgbt+4jiGvBBzm41Czr2RFV6GHLkoduQuPhZYAgPrNEaZCdpyO
         PqSB5ESG+MbfckoII/lMUAWRUmIVKBh2G8elhrI+Cu8e2nbpwLgwqucI8gtItRXz3u+t
         hXxhT0U9aZr424ZLKU6bjHRVl4vX6UD2cpvFYIkfQL8h3sGuiQlCrooKWlUT6yokId1t
         ixYFUILABiZs0+Y0/PJ3Kj8Kl4eH9TDQAnfQysexCs106OrSsHaVWl6CaS+BO5GbgjfY
         tPU9qRMzcuzwv2EW0SdV/YR6nwSk57HYsadoKMlBGmcxWIgZpxpjxuBgjboqUD6KfX4z
         epZg==
X-Forwarded-Encrypted: i=1; AL+hErEzQpUmdN08JccUlAlGV1REdHrM1ge5O5PE/RgHpMhVBUWTj8ptmpUzr66jjZYgykeTQE0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFurlzy6a9Ijl+i4gOfMQF16ExuWt5B2oI/uLb9rLDNkRRHohrY
	vKn5/e+s3x+yTbHTfxJz923goS8E2xedhOaSqkf4ZG0qDPEcUDX/G76VJjafQxxWgiEwnpWFgwT
	W9PCzwWaULDwGK1nwvmBZNVCRJZ19Xa2NazfP9N8td71n3/SpxTRugs4=
X-Gm-Gg: AZFdTZcb4R61vMNOneqTQLR1Q03PZaFEevb0Hlfc0hq/ANi4ETjbQm82ibAfsqjwc/i
	hhPpd577VtMtocQPUsyt7tQonyghWmLNpeCqhwRn0k5BTGhGEmh0yFb1Vxi85AySpGEg7/hLo5q
	VT8GCPTS7BNa2f9g8Rx4KZXa5q9O2TwREh9/xxUwD2E5/JWwyaONLulnZpYTxDtaDJ8NNwH7zMQ
	6JyKHgPXUftT6+93eS3tErkAk3LBYRH9vcBPbKx8bkILQ4kpSyMftjfRcwzsXHDvsubxTAHdWGW
	ctBcgOVUCNOX2swYNYdBPhJTKNqICl4hubtNgEnVYI4HJSDOqQRzxIStsbp1m0iVEBny4OGOgdO
	31IuyscQbdimxvjLsfESXmkcvSUli9SViizgrkkRgIieZiQUcEWgwAF6NaQBE1g9AIfM+NYwvKv
	UQR/nGn+JRHSD6fLbb2lk=
X-Received: by 2002:a17:902:fc4f:b0:2f5:323d:14f7 with SMTP id d9443c01a7336-2f58cfdaddbmr2685235ad.19.1797646593631;
        Fri, 18 Dec 2026 18:16:33 -0800 (PST)
X-Received: by 2002:a17:902:fc4f:b0:2f5:323d:14f7 with SMTP id d9443c01a7336-2f58cfdaddbmr2684905ad.19.1797646593145;
        Fri, 18 Dec 2026 18:16:33 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21241csm2168285ad.20.2026.12.18.18.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:16:32 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:45:58 +0530
Subject: [PATCH v7 2/8] PCI/bwctrl: Disable ASPM around link retraining on
 affected host bridges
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
Message-Id: <20261219-bwscale-v7-2-060f9fa00d66@oss.qualcomm.com>
References: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
In-Reply-To: <20261219-bwscale-v7-0-060f9fa00d66@oss.qualcomm.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Jingoo Han <jingoohan1@gmail.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>, Jeff Johnson <jjohnson@kernel.org>,
        Bartosz Golaszewski <brgl@bgdev.pl>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        ath12k@lists.infradead.org, qiang.yu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797646572; l=3513;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=LhfRApq+R6kHIHBM3q344LA5TuXMB1irqxpvxCLUEfU=;
 b=c/JookaMxgGUTs7ib2yfxDajZR1e0BZMIfxGXu1J+hYxUy3cq9ZuLaGntdS9ftfSvYtLKfXbe
 59IvLGk2whtDUCzOI8xdybqFhhMJfJEA3P6Hk871wg2P3ma190z1oUQ
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e902 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=WD2TCuZuvQOsyOAGIqQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX2Eg+NNwM3UXL
 FOCPCsfNAeZoWtwTn9pHIjX5eonStW2md6L1nlk/y+8Eeddpd6DndmIexoXW9gXPynKGZ2adhty
 MveKMFdpBE/noLnDgY64/p9vgmiCTUw=
X-Proofpoint-ORIG-GUID: Bl5bK74jAFsZoNUThvSdxEi308T-O7Zp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwOCBTYWx0ZWRfX4Z2YiCSGl1j3
 JeqYPQMWfKOURzvWZeT4qNFtFi5YDvjpWK7UBrNMmnEpSO/LQLi82kn18we6fZYdaL+Qqt72VA/
 Fqp1lEsMWFfv0Tn0Q2BlNshuMj4Hin16f/GlKOBMv3HiThXBCwNXvnl4Jn5nkjxeyB4DXgRM3wM
 uh/g41hWyCDvoBbQUT5TxpsrH6vOGnqsUwQ1mU1iawUUDMBX/gPFSRBbdkv9cIiO2FfIySgtbjC
 EgzzhRdGMM9aNeZRxnlXUKA3X54z46jWfn2vMeFOZPTJnpQ7gejs4voPXuPaUnxTwUoqcBOKD7I
 dvRZzFjfDuchXcvkOPj3cshKIc/WI4xO/5VWSU06Ml5JFdwIL0IQGer94IpqLe/OIX0/GRMRT2M
 uoIWc6Bjknr2HN+EAc79HQiObjSeu2XBUU3EhbufOmr3pEIp2V9q7WPgc4BdVUtw8IGB3yqSeZ7
 k8CRxoVjEv7LvhICucA==
X-Proofpoint-GUID: Bl5bK74jAFsZoNUThvSdxEi308T-O7Zp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190008

Some PCIe controllers have an erratum that requires ASPM to be disabled
while the link is being retrained. This is not PCIe spec behavior.

Add a disable_aspm_for_retrain flag to pci_host_bridge, to be set by
controller drivers affected by the erratum. When set,
pcie_set_target_speed() saves the ASPM states of the downstream device,
disables all ASPM link states before retraining, and restores them
afterward.

The downstream device is used because the ASPM core ignores requests
made on the Root Port itself and configures the link through its
downstream device. The states are restored with
pci_force_enable_link_state(), as a plain enable does not undo
pci_disable_link_state().

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # x1e80100-dell-latitude-7455
---
 drivers/pci/pcie/bwctrl.c | 26 ++++++++++++++++++++++----
 include/linux/pci.h       |  1 +
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/pcie/bwctrl.c b/drivers/pci/pcie/bwctrl.c
index 1c52559244dd..c1e749df5bbe 100644
--- a/drivers/pci/pcie/bwctrl.c
+++ b/drivers/pci/pcie/bwctrl.c
@@ -154,8 +154,9 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	struct pci_host_bridge *host = pci_find_host_bridge(port->bus);
 	bool is_rootbus = pci_is_root_bus(port->bus);
 	struct pci_bus *bus = port->subordinate;
+	struct pci_dev *child = NULL, *dev;
+	int aspm_state = 0, ret;
 	u16 target_speed;
-	int ret;
 
 	if (WARN_ON_ONCE(!pcie_valid_speed(speed_req)))
 		return -EINVAL;
@@ -169,8 +170,22 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	 * Host Bridge resources may need to be scaled for targeted speed
 	 * otherwise link might not come up at requested speed.
 	 */
-	if (bus && is_rootbus && host && speed_req > bus->cur_bus_speed)
-		pcie_set_opp(port, host, speed_req);
+	if (bus && is_rootbus && host) {
+		/* Get function 0 of downstream device */
+		list_for_each_entry(dev, &bus->devices, bus_list) {
+			if (PCI_FUNC(dev->devfn) == 0) {
+				child = dev;
+				break;
+			}
+		}
+
+		if (child && host->disable_aspm_for_retrain) {
+			aspm_state = pcie_aspm_enabled(child);
+			pci_disable_link_state(child, PCIE_LINK_STATE_ALL);
+		}
+		if (speed_req > bus->cur_bus_speed)
+			pcie_set_opp(port, host, speed_req);
+	}
 
 	scoped_guard(rwsem_read, &pcie_bwctrl_setspeed_rwsem) {
 		struct pcie_bwctrl_data *data = port->link_bwctrl;
@@ -196,8 +211,11 @@ int pcie_set_target_speed(struct pci_dev *port, enum pci_bus_speed speed_req,
 	    !list_empty(&bus->devices))
 		ret = -EAGAIN;
 
-	if (bus && is_rootbus && host)
+	if (bus && is_rootbus && host) {
+		if (child && host->disable_aspm_for_retrain)
+			pci_force_enable_link_state(child, aspm_state);
 		pcie_set_opp(port, host, bus->cur_bus_speed);
+	}
 
 	return ret;
 }
diff --git a/include/linux/pci.h b/include/linux/pci.h
index 7978f159ce46..491f869ae581 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -675,6 +675,7 @@ struct pci_host_bridge {
 	unsigned int	msi_domain:1;		/* Bridge wants MSI domain */
 	unsigned int	broken_l1ss_resume:1;	/* Resuming from L1SS during
 						   system suspend is broken */
+	unsigned int	disable_aspm_for_retrain:1; /* Disable ASPM before link retrain */
 
 	/* Resource alignment requirements */
 	resource_size_t (*align_resource)(struct pci_dev *dev,

-- 
2.34.1

