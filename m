Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939065;
	b=JwTdyfWo9kM6bI6J0e0iEUGqiiXCfetZjK0fAyzzsBN45aH68gONBzSZmXt+nbDuFnZJ
	 +/fCOYAHc0wKOk723a98x1fF3g8Ri66ZyVAa8SORiFu8db/sN1mfA35QVpD/JlDYhYZFe
	 zBV+320GMekHrrHQeNInc8S0nTQIILpA5DBP2VVsJ+D3I4XWNQrJPqT7OBmv2onhT0d1o
	 u7ZRGGo5MVueeh1fGTh7laNqNstcd3C3w9XrNbAM6AFv8fFoZmLjlr03HccyQBOyKK7ph
	 qGjbsDDpVM7RgfRW9qI7UIx9/GsKUAq3SGajtlfmB6AITddGpKHCkl+93/Uzmj2kCzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939065;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XqaSlJ5Ut/BgUo5ouZONe3GBRu7G8I6PT1IAgFOtg+I=;
	b=wOfvcUNQsFFXYavJbQViwy17K9V10Pm8Ay4xM/KgujRx4C0bYyBbndb2JN8IZU3/ej2+
	 74gTzxnhMk0Ep3tkzBvyN2IMxdre9huqiFyuysDR3agSd+rHY/LgjUP3UZzpRRxwQwouB
	 l0KZfg/Vyqk/3AmwzhVnxemGK0wjeza5I0dU6UzaygUvOt8pbfago16XcGnRIHvO0hBj1
	 nej75qHXyWOfKkbxLpk7A8SLh+u+fABEbpuRPBxcUiJJp/pC5MKgiZBxIiiBD3BJkHyL3
	 CNWOaQ2wmqM/+WBFjy9nOSzr11n0ipvQl2wPIYsOY6A01tyZmBtl0nGfdQqP3DIvVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IoRDrFgH;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E39606A31A
	for <mhi@lists.linux.dev>; Tue, 22 Dec 2026 11:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IoRDrFgH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xq
	aSlJ5Ut/BgUo5ouZONe3GBRu7G8I6PT1IAgFOtg+I=; b=IoRDrFgHme7tNA2hjG
	gSM/FakjRdD4TzZzP7vLHvpOddITTIo+ME5yBImrvrC28U4/7XDjYP3RYAd7e0Vp
	FVGwPXDlnvKkP9sITZseM3X0EJPlH6XYYzAIyQuwjNf0s7cooJoNmZeyMAwuaS7I
	0ggPJfa0zINUcMMQK4NgYUGao=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnD0FeXypraFUZQw--.42683S2;
	Tue, 22 Dec 2026 19:30:39 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v11 0/2] add Rolling Wireless RW135R-GL and RW151 MHI support
Date: Tue, 22 Dec 2026 19:30:35 +0800
Message-ID: <cover.1797938360.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDnD0FeXypraFUZQw--.42683S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrWDury8Gw4DKry5Xr17GFg_yoW8Xw45pF
	W7Kwn5Jr40vry7tF4fGa1xAFWrWan3Gryjqr17tw18Wa98Kr1Fk390gry8Kr1DW3y8Wa4j
	kanxWFWFg3WDuFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pREoGPUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9ABVrGsqX2AQQAAA3j

Follow-up to v10. Address Loic's review: MBIM SKUs use IP_HW0_MBIM for
the hardware data path (mhi_wwan_mbim); SP QMI SKU keeps IP_HW0. Carry
Loic's Reviewed-by on patch 2/2 in the commit message.

Earlier revisions (v7 through v10) listed IP_HW0 for MBIM SKUs. On
Rolling RW135R-GL and RW151 we tested and confirmed normal MBIM operation
and dial-up/data on that configuration (MBIM control via mhi_wwan_ctrl,
data via mhi_net on IP_HW0). v11 aligns channel names with other MBIM
modems in pci_generic; both IP_HW0 (v10) and IP_HW0_MBIM (v11) were
validated on hardware. I will follow up to understand why both channel
names work on this hardware.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>

---
Changes in v11:
- MBIM: IP_HW0_MBIM on channels 100/101 (was IP_HW0 in v10; v10/v9 tested)
- 2/2: Reviewed-by: Loic Poulain in commit message (v10 review)

Changes in v10:
- modem_rolling_generic_config; PCI_VENDOR_ID_ROLLING_WIRELESS; PCI_ANY
- HP 0x103c:8fb8/8fb4 explicit; 1502 before wildcard

v10: https://lore.kernel.org/mhi/cover.1797411130.git.zwq2226404116@163.com/
v9: https://lore.kernel.org/mhi/cover.1796868087.git.zwq2226404116@163.com/

Wanquan Zhong (2):
  bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151
    support
  net: wwan: mhi_wwan_ctrl: add ADB channel support

 drivers/bus/mhi/host/pci_generic.c | 120 +++++++++++++++++++++++++++++
 drivers/net/wwan/mhi_wwan_ctrl.c   |   1 +
 include/linux/pci_ids.h            |   2 +
 3 files changed, 123 insertions(+)

-- 
2.53.0

