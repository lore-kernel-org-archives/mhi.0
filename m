Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411400;
	b=XZS4Z6fFCjREW/4C2Op6j0d40joHIQaoFD5YHt75ktVR5sEaQkvTdCd8Y+WNXP3d5bB+
	 CK//plSFOVofUvSStWMeACqgJrp+AAtGHQW0nZXUKfhOlOnjSIYr9Kr0rV96jvBTpdrSu
	 BcbycSHuT7lp1ZMj0w4kvEQTt9sdMEiagPBUzonRC6KkmS+XKa44IPxkq5JNDvFalvhB3
	 SKgpDXGvIXQtxJx8ckv42TKCPMEgA5mza5BuuePuWhkA+BHNKs+0pffeOrjYWKnWxbBIh
	 a4uV8EgKTeacXio17rP1AnN0eg1zWZqUQy22eksnihmJRdBkci7I8T2Kdlev76Yr+Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411400;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CB1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=;
	b=UE/3vPLwZAUxJ+ZpYiCvJwwvCFaaCWTbwsqaB4seJ0BRlwqRBAke8sVBUgXPOduFTR7U
	 1pG6Hv27XZYkwaBuDnejhfRznM2BwXMrUDPgGXc+E3tKLWsdLVLlFGO6PvPJJ3Yu953xH
	 EZoOOCjKjZYGUhLwvKpVPjCjGZPigAaHZPToBLO2on3GOLa52oBrAMdZxnwdKUC1Sr0ZJ
	 xOPhU7A0RgpXMetm0NQnwVyIkAClFWPGoJUfhfMyFEbF7IqX69dkfx6OfxHykwpn4jYyN
	 z8HL9xnaoa5GGvM2FCDhAk3M1Fp8ntGMu54dZBrC1HcaACme60kCCICTd3QztnAx4gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jKGbWvIV;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D121606A31F
	for <mhi@lists.linux.dev>; Wed, 16 Dec 2026 08:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D121606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jKGbWvIV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CB
	1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=; b=jKGbWvIVVYJmM0LRL8
	uMbhOrl9Y59wsjaPmMY8oU3dFVW4DiqFtKG9CkXyxcIkf3yYsIWPtM5mdXyCCJTi
	itNBgpIZEUCddV9ytzVsgGqiLnDgZ+YTVJeBkhrgUs8tab0UDb83uWFfYPOadhT5
	12TEFnpF14IZqIpLD0cFvBy2E=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3P9MsUiJr1CNnOw--.57435S4;
	Wed, 16 Dec 2026 16:56:24 +0800 (CST)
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
Subject: [PATCH v10 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
Date: Wed, 16 Dec 2026 16:56:05 +0800
Message-ID: <c012e36daebdff47e0b5affeaa76172c05682e2d.1797411130.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797411130.git.zwq2226404116@163.com>
References: <cover.1797411130.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wD3P9MsUiJr1CNnOw--.57435S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFWkXF4fur1xKr4kCw45KFg_yoWfCFbEg3
	4kXF9rJrW3Ja40kr42gF43uryftw10qF4kXFn3trZavry7XFy7W3WkZr4Dtr90yrnruF9r
	WrnrWa4Fyw1fJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_2Nt7UUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8xkGXWsiUjlSRgAA3H

Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
ADB port through the wwan subsystem.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

 drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index a31d8540fbb8..50a3a940357b 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match_table[] = {
 	{ .chan = "DIAG", .driver_data = WWAN_PORT_QCDM },
 	{ .chan = "FIREHOSE", .driver_data = WWAN_PORT_FIREHOSE },
 	{ .chan = "NMEA", .driver_data = WWAN_PORT_NMEA },
+	{ .chan = "ADB", .driver_data = WWAN_PORT_ADB },
 	{},
 };
 MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
-- 
2.53.0

